"""Build the complete proof from source on independent runners in the current workflow."""
from argparse import ArgumentParser
from collections import defaultdict
import heapq
import json
from pathlib import Path
import re
import subprocess
import tarfile
import tempfile
from time import perf_counter, sleep

import shutil
import os

ROOT = Path(__file__).resolve().parents[1]
NUM = ROOT / "SchwartzReview/Numerics"
LIB = ROOT / ".lake/review-build/lib/lean"
END = "Verification.SchwartzV4Complete"
FRAGMENT = re.compile(r"\.(?:Replay|DualBatch|Followup|Leaf)\d+$")
COMPONENTS = (".olean", ".olean.private", ".olean.server", ".ir")


def git_head():
    return subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip()


def source_for(module):
    return NUM.joinpath(*module.split(".")).with_suffix(".lean")


def scan():
    result = {}
    for base in (ROOT / "SchwartzReview/Paper", NUM):
        for path in sorted(base.rglob("*.lean")):
            name = ".".join(path.relative_to(base).with_suffix("").parts)
            deps = re.findall(r"(?m)^[ \t]*(?:(?:public|private|meta|all)[ \t]+)*import[ \t]+(?:all[ \t]+)?([\w.]+)", path.read_text(encoding="utf-8"))
            if name in result:
                raise ValueError(name)
            result[name] = (base == NUM, path.stat().st_size, deps)
    return result


def common_seeds(index):
    def imports(m):
        return [x for x in index[m][2] if x in index]

    order = []
    seen = set()
    def visit(m):
        if m in seen:
            return
        seen.add(m)
        for dep in index[m][2]:
            if dep.split(".")[0] not in ("Lean", "Mathlib", "Std", "Init"):
                visit(dep)
        order.append(m)

    for m in sorted(index):
        if not index[m][0]:
            visit(m)
    if any(index[m][0] for m in seen):
        raise ValueError("Paper now imports numerical proofs")
    support = seen.copy()
    visit("Verification.Paper73Integration")
    visit(END)
    numeric = seen - support
    replay = {m for m in numeric if FRAGMENT.search(m) or
              (".G4." in m and m.endswith("Data")) or
              re.search(r"\.Replay[A-D]\d+$", m)}
    after = set()
    for m in order:
        if m in replay or any(x in after for x in imports(m)):
            after.add(m)
    for m in reversed(order):
        if m in support or m in replay:
            support.update(x for x in imports(m) if x not in replay)
    if support & after:
        raise ValueError("A shared dependency needs replay")
    replay.update(numeric - after - support)
    return order, imports, support, replay


def replay_components(modules, replay, imports):
    """Keep direct and transitive numeric imports in one independently buildable component."""
    parents = {module: module for module in replay}

    def find(module):
        while parents[module] != module:
            parents[module] = parents[parents[module]]
            module = parents[module]
        return module

    for module in replay:
        for dependency in imports(module):
            if dependency in replay:
                parents[find(module)] = find(dependency)
    components = defaultdict(list)
    for module in modules:
        if module in replay:
            components[find(module)].append(module)
    return list(components.values())


def build_plan(count):
    index = scan()
    modules, imports, support, replay = common_seeds(index)
    tasks = replay_components(modules, replay, imports)
    if not tasks:
        raise ValueError("No numerical replay components were found")

    # Source length is a scheduling estimate. Only the compiled proof can establish acceptance.
    weighted = [
        (sum(max(4096, index[module][1]) for module in component), component)
        for component in tasks
    ]
    weighted.sort(key=lambda item: (-item[0], item[1][0]))
    queue = [(0, index) for index in range(min(count, len(tasks)))]
    heapq.heapify(queue)
    slices = [[] for _ in queue]
    for weight, component in weighted:
        total, slot = heapq.heappop(queue)
        slices[slot].extend(component)
        heapq.heappush(queue, (total + weight, slot))

    rank = {module: index for index, module in enumerate(modules)}
    grouped = sorted(queue, key=lambda pair: (-pair[0], pair[1]))
    plan = {
        "head": git_head(),
        "support": [module for module in modules if module in support],
        "shards": {f"{index + 1:03d}": sorted(slices[slot], key=rank.__getitem__)
                   for index, (_, slot) in enumerate(grouped)},
        "assemble": [module for module in modules if module not in (support | replay)],
    }


    available = set()
    def check(group, inputs):
        for m in group:
            if m in available or not set(imports(m)) <= inputs:
                raise ValueError(f"Duplicate module or missing prerequisite: {m}")
            inputs.add(m)
            available.add(m)
    check(plan["support"], set())
    for group in plan["shards"].values():
        check(group, set(plan["support"]))
    check(plan["assemble"], available)
    if available != set(index) or plan["assemble"][-1] != END:
        raise ValueError(f"Check unassigned modules and final target: {set(index) - available}")
    return plan


def binary_stem(module):
    return Path(*module.split("."))


def compressed_bundle(target, modules):
    missing = [module for module in modules if not (LIB / binary_stem(module).with_suffix(".olean")).is_file()]
    if missing:
        raise ValueError(f"Cannot archive missing proof modules: {missing[:12]}")
    with tarfile.open(target, "w:gz", compresslevel=2) as archive:
        for module in modules:
            stem = binary_stem(module)
            for suffix in COMPONENTS:
                relative = stem.with_suffix(suffix)
                product = LIB / relative
                if product.is_file():
                    archive.add(product, arcname=relative.as_posix())


def restore_bundle(source, modules):
    paths = {binary_stem(module).with_suffix(suffix).as_posix()
             for module in modules for suffix in COMPONENTS}
    primary = {binary_stem(module).with_suffix(".olean").as_posix() for module in modules}
    seen = set()
    with tarfile.open(source, "r|gz") as archive:
        for entry in archive:
            if not entry.isfile() or entry.name not in paths or entry.name in seen:
                raise ValueError(f"Unexpected compiled output {entry.name!r} in {source}")
            seen.add(entry.name)
            archive.extract(entry, LIB, filter="data")
    if primary - seen:
        raise ValueError(f"Missing compiled modules in {source}: {sorted(primary - seen)[:12]}")


def run(args):
    subprocess.run(args, cwd=ROOT, check=True)


def download(run_id, artifact, directory):
    for attempt in range(3):
        with tempfile.TemporaryDirectory(prefix="source-proof-download-") as temp:
            try:
                run(["gh", "run", "download", run_id, "--repo", os.environ["GITHUB_REPOSITORY"], "--name", artifact, "--dir", temp])
            except subprocess.CalledProcessError:
                if attempt == 2:
                    raise
                sleep(5 * (attempt + 1))
            else:
                for item in Path(temp).iterdir():
                    shutil.move(item, directory / item.name)
                return


def compile_modules(modules):
    os.environ["LEAN_PATH"] = str(LIB) + os.pathsep + os.environ.get("LEAN_PATH", "")
    for index, module in enumerate(modules, 1):
        target = LIB / binary_stem(module).with_suffix(".olean")
        target.parent.mkdir(parents=True, exist_ok=True)
        start = perf_counter()
        run(["lean", "-j", "1", "-DautoImplicit=false", "-R", str(NUM), "-o", str(target), str(source_for(module))])
        print(f"[{index}/{len(modules)}] {module} ({perf_counter() - start:.2f}s)", flush=True)


def prepare(args):
    plan = build_plan(args.shards)
    args.output.mkdir(parents=True, exist_ok=True)
    (args.output / "plan.json").write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    matrix = json.dumps(list(plan["shards"]), separators=(",", ":"))
    print(f"{len(plan['support'])} support modules; {len(plan['shards'])} replay jobs;"
          f" {sum(map(len, plan['shards'].values()))} replay modules;"
          f" {len(plan['assemble'])} assembly modules", flush=True)
    if args.matrix_output:
        with args.matrix_output.open("a", encoding="utf-8") as stream:
            stream.write(f"matrix={matrix}\n")
    if args.command == "plan":
        return

    run(["lake", "build", "Review"])
    run(["lake", "env", "python3", "-B", str(Path(__file__).resolve()), "shared", "--output", str(args.output)])


def shared(args):
    plan = json.loads((args.output / "plan.json").read_text(encoding="utf-8"))
    compile_modules([m for m in plan["support"] if source_for(m).is_file()])
    compressed_bundle(args.output / "support.tar.gz", plan["support"])


def from_current_run(args):
    with tempfile.TemporaryDirectory(prefix="independent-lean-") as temp:
        support = Path(temp)
        download(args.run, "source-proof-support", support)
        plan = json.loads((support / "plan.json").read_text(encoding="utf-8"))
        if plan["head"] != git_head():
            raise ValueError("Compiled inputs belong to another source revision")
        restore_bundle(support / "support.tar.gz", plan["support"])

    if args.command == "shard":
        modules = plan["shards"][args.id]
        compile_modules(modules)
        args.output.mkdir(parents=True, exist_ok=True)
        compressed_bundle(args.output / "proof.tar.gz", modules)
        return

    # Download and unpack one shard at a time, then discard its compressed copy.
    for shard, modules in plan["shards"].items():
        with tempfile.TemporaryDirectory(prefix="independent-lean-") as temp:
            package = Path(temp)
            download(args.run, f"source-proof-{shard}", package)
            restore_bundle(package / "proof.tar.gz", modules)
    compile_modules(plan["assemble"])

    print(f"Accepted the complete theorem from source at {plan['head']}", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("shared", "plan", "support", "shard", "assemble"))
    parser.add_argument("--shards", type=int, default=192)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--matrix-output", type=Path)
    parser.add_argument("--run")
    parser.add_argument("--id")
    args = parser.parse_args()
    if args.command == "shared":
        return shared(args)
    if args.command in ("plan", "support"):
        if not args.output or not 1 <= args.shards <= 256:
            parser.error("Pass --output and a shard count between 1 and 256")
        prepare(args)
    else:
        if not args.run or (args.command == "shard" and (not args.id or not args.output)):
            parser.error("Pass --run, and for a shard pass --id and --output")
        from_current_run(args)


if __name__ == "__main__":
    main()
