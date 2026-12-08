"""Assemble a retained G6 domain from a maintainer-approved replay run."""
from argparse import ArgumentParser
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys
import urllib.error
import urllib.request

from g6.proof_archive import verify_archive
from g6.proof_imports import guarded_modules
import verify_task

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / ".lake/build/lib/lean"
IMPORT = re.compile(r"^(?:(?:public|private|meta) )*import (?:all )?(\w+(?:\.\w+)*)", re.M | re.ASCII)
OLEAN = re.compile(r"(.+)\.olean(?:\.(?:private|server))?$")
BATCH = "FivePointEnergy.Tasks.G6.Batches."
TASKS = {"G6-6", "G6-7", "G6-8", "G6-9", "G6-N"}


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT).decode("utf-8").strip()


def source_for(module):
    path = Path(*module.split(".")).with_suffix(".lean")
    if module.startswith("SphericalGeometry."):
        path = Path("Vendor") / path
    return path


def dependencies(module):
    path = ROOT / source_for(module)
    return IMPORT.findall(path.read_text(encoding="utf-8-sig")) if path.is_file() else []


def dependency_order(targets):
    seen = set()
    order = []

    def visit(module):
        if module in seen or not (ROOT / source_for(module)).is_file():
            return
        seen.add(module)
        for dependency in dependencies(module):
            visit(dependency)
        order.append(module)

    for target in targets:
        visit(target)
    return order


class StripRedirectHeaders(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, url):
        return urllib.request.Request(url)


def download_artifact(repository, artifact):
    artifact_id, digest, _ = artifact
    api = f"https://api.github.com/repos/{repository}/actions/artifacts/{artifact_id}/zip"
    token = os.environ.get("GH_TOKEN")
    if token:
        req = urllib.request.Request(api, headers={"Authorization": f"Bearer {token}",
                                                   "Cache-Control": "no-cache"})
        try:
            with urllib.request.build_opener(StripRedirectHeaders()).open(req, timeout=120) as response:
                package = response.read()
        except urllib.error.HTTPError as error:
            if error.code not in (401, 403, 404):
                raise
            package = None
    else:
        package = None
    if package is None:
        # Public artifacts are also available through this read-only mirror.
        # The GitHub-provided digest above is pinned in the maintainer's plan.
        with urllib.request.urlopen(
            f"https://nightly.link/{repository}/actions/artifacts/{artifact_id}.zip", timeout=120
        ) as response:
            package = response.read()
    if "sha256:" + hashlib.sha256(package).hexdigest() != digest:
        raise ValueError(f"Artifact {artifact_id} did not match its approved digest")
    return package


def artifact_specs(plan):
    for entry in plan.get("artifacts", []):
        yield plan["repository"], entry, True
    for entry in plan.get("artifact_inputs", []):
        yield entry["repository"], (entry["id"], entry["digest"], entry["name"]), False


def restore(plan, dependencies_to_restore):
    restored = {}
    for repository, artifact, allow_legacy in artifact_specs(plan):
        package = download_artifact(repository, artifact)
        members = verify_archive(package, ROOT, dependencies_to_restore, allow_legacy=allow_legacy)
        for name, data in members.items():
            relative = Path(name).relative_to(".lake/build/lib/lean")
            fingerprint = hashlib.sha256(data).digest()
            if relative in restored and restored[relative] != fingerprint:
                raise ValueError(f"Conflicting versions of {relative}")
            destination = LIB / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(data)
            restored[relative] = fingerprint
    return {olean[1].replace("/", ".") for path in restored if path.suffix == ".olean"
            if (olean := OLEAN.fullmatch(path.as_posix()))}


def lake(*args):
    subprocess.run(["lake", *args], cwd=ROOT, check=True)


def certify(plan, head, check_only=False):
    task = plan["task"]
    if task not in TASKS:
        raise ValueError(f"Unrecognized G6 full-domain task: {task}")
    if git("rev-parse", "HEAD^2") != head:
        raise ValueError("The PR head does not match the requested commit")
    top = f"FivePointEnergy.Tasks.G6.Task_{task.replace('-', '_')}"
    allowed = source_for(top).as_posix()
    changes = git("diff", "--name-only", "HEAD^1", "HEAD").splitlines()
    if changes != [allowed]:
        raise ValueError(f"Expected only {allowed} in the assembly PR, got {changes}")
    modules = dependency_order([top])
    sources = [source_for(module).as_posix() for module in modules if module != top]
    sources.extend(["lean-toolchain", "lakefile.toml", "lake-manifest.json", "Verification/AxiomAudit.lean"])
    changed = "\n".join(
        git("diff", "--name-only", plan["source"], "HEAD", "--", *sources[start:start + 100])
        for start in range(0, len(sources), 100)
    ).strip()
    approved = plan.get("compatible_theorem_changes", {})
    for path in changed.splitlines():
        fingerprints = [git("rev-parse", f"{revision}:{path}") for revision in (plan["source"], "HEAD")]
        if path not in {source_for(m).as_posix() for m in modules if not m.startswith(BATCH)}:
            raise ValueError(f"Replay input changed since the approved run: {path}")
        if approved.get(path) != fingerprints:
            raise ValueError(f"Replay input changed since the approved run: {path}")
        print(f"Rechecking the approved opaque-theorem refactor of {path} on the current base", flush=True)

    checks = verify_task.read_checks(ROOT / "TASKS.md", task)
    if len(checks) != 1 or checks[0].module != top:
        raise ValueError("Unexpected registered declaration")
    print(f"{task}: checked source and toolchain for {len(modules) - 1} dependencies", flush=True)
    if check_only:
        return

    # Legacy split jobs removed sibling imports before compiling a Replay
    # slice. List every such module explicitly in its Data assembly.
    sliced = {BATCH + match[1] for _, (_, _, name), allow_legacy in artifact_specs(plan) if allow_legacy
              if (match := re.fullmatch(r"shard-\w+-slice-(\w+)-[0-9]+", name))}
    reassemble = sliced | {stem + ".Data" for stem in sliced}
    numerical = guarded_modules(ROOT, modules)
    replay_dependent = set()
    for module in modules:
        if module in numerical or any(dep in replay_dependent for dep in dependencies(module)):
            replay_dependent.add(module)
    support = [m for m in modules if not m.startswith(BATCH) and m != top and m not in replay_dependent]
    support_dependencies = set(dependency_order(support))
    reusable = {m for m in modules if m.startswith(BATCH) or m in replay_dependent}
    restored = restore(plan, reusable - reassemble - support_dependencies - {top})
    absent = sorted(numerical - restored)
    if absent:
        raise ValueError(f"Approved shards are missing {len(absent)} modules, starting with {absent[:5]}")
    if not restored:
        raise ValueError("Approved shards supplied no replay modules")
    print(f"{task}: restored {len(restored)} validated modules", flush=True)

    # Shared support builds take the normal Lake route. Compile the assembly
    # layers directly so Lake does not rebuild the restored proof modules.
    lake("build", "+Verification.AxiomAudit", *(f"+{m}:olean" for m in support))
    compiled = support_dependencies | restored
    for module in modules:
        if module in compiled:
            continue
        if module in numerical:
            raise ValueError(f"Numerical proof missing from approved shards: {module}")
        source = source_for(module)
        if module in reassemble and module.endswith(".Data"):
            stem = module.removesuffix(".Data")
            names = [m for m in modules if m.startswith(stem + ".Replay")]
            body = (ROOT / source).read_text(encoding="utf-8-sig")
            body = re.sub(rf"^(?:(?:public|private) )?import {re.escape(stem)}\.Replay\d+[ \t]*\n",
                          "", body, flags=re.M)
            anchor = f"public import {stem}.Base\n"
            if not names or body.count(anchor) != 1:
                raise ValueError(f"No unambiguous Replay assembly point in {source}")
            explicit = "".join(f"import {name}\n" for name in names)
            (ROOT / source).write_text(body.replace(anchor, anchor + explicit), encoding="utf-8")
        destination = LIB / source.with_suffix(".olean")
        destination.parent.mkdir(parents=True, exist_ok=True)
        lake("env", "lean", "-o", str(destination), str(source))
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    print(f"{task}: verified the registered full-domain theorem on PR head {head}", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("head")
    parser.add_argument("--check-only", action="store_true")
    args = parser.parse_args()
    certify(json.loads(args.plan.read_text(encoding="utf-8")), args.head, args.check_only)


if __name__ == "__main__":
    main()
