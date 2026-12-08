"""Check new sharp-potential witnesses and aggregate the archived sharp proof shards."""
from argparse import ArgumentParser
from io import BytesIO
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import time
from urllib.error import HTTPError
from urllib.request import Request, urlopen
import zipfile

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))

import certify_g6_assembly as assembly
from g6.proof_archive import LOCK_FILES, verify_archive, write_manifest
from g6.proof_imports import LIB, dependency_order, guarded_modules, source_for, write_archive
import verify_task

FORK = "qq290637843/Schwartz-5PointEnergy"
RUN = 47987380330
SOURCE = "da9acfe921e3aa6b2a3c4700ecdeffc7be344839"
PRIOR_WITNESS_REV = "396a2b5c092d913c9708b6032b539d3bd1c3ac73"
PRIOR_REPOSITORY = "Phat-137/Schwartz-5PointEnergy"
PAIR = "FivePointEnergy.Tasks.G6.GeometryDual.PairSquare"
TABLE = json.loads(Path(__file__).with_name("roots.json").read_text(encoding="utf-8"))


def configure(root):
    global ROOT_ID, ROW, STEM, GROUPS, NEW, REUSED, TOP, CHECK, PEER
    ROOT_ID, ROW = root, TABLE[root]
    STEM = assembly.BATCH + f"g10Sharp_root0_{root}"
    ids = ROW["ids"]
    previous = set(ROW["reused"])
    new_ids = [i for i in ids if i not in previous]
    GROUPS = tuple(tuple(f"{STEM}.DualBatch{i:03}" for i in new_ids[first:first + 5])
                   for first in range(0, len(new_ids), 5))
    NEW = {f"{STEM}.DualBatch{i:03}" for i in ids}
    REUSED = {f"{STEM}.DualBatch{i:03}" for i in previous}
    TOP = {STEM, STEM + ".Data"}
    CHECK = f"batch-g10Sharp-root0-{root}"
    PEER = re.compile(rb"^(?:public |private )?import " + re.escape(STEM.encode()) +
                      rb"\.Replay[0-9]+[ \t]*\r?\n", re.M)


def git_bytes(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT)


def plan():
    order = dependency_order(ROOT, [STEM])
    pending = [m for m in order if m.startswith(STEM + ".Replay")]
    if len(pending) != ROW["keptFiles"] or {m for m in order if m.startswith(STEM + ".DualBatch")} != NEW:
        raise ValueError("Unexpected root import graph")
    support = [m for m in order if m not in new_proof_modules(pending)]
    unexpected = guarded_modules(ROOT, support) - {STEM + ".ShapeReplay"}
    if unexpected:
        raise ValueError(f"Numerical proof in the common support build: {unexpected}")
    rel = source_for(STEM).with_suffix("")
    roster = json.loads((ROOT / rel.with_suffix(".json")).read_text(encoding="utf-8"))
    if roster != {"kind": "energy", "paths": [ROOT_ID], "leaf_counts": [ROW["newLeaves"]]}:
        raise ValueError("Incorrect closed-root receipt")
    data = (ROOT / rel / "Data.lean").read_text(encoding="utf-8")
    live = re.findall(r"\bpart\d+\b", data)
    if len(live) != len(set(live)):
        raise ValueError("Old declarations used more than once")
    part = re.compile(r"^theorem (part\d+) : ", re.M)
    tracked = {}
    with tarfile.open(fileobj=BytesIO(git_bytes("archive","--format=tar",SOURCE,rel.as_posix()))) as tar:
        previous = {Path(member.name).stem: tar.extractfile(member).read() for member in tar
                    if member.isfile() and re.fullmatch(r"Replay\d+\.lean", Path(member.name).name)}
    for m in pending:
        file = source_for(m)
        source = (ROOT / file).read_bytes().replace(b"\r\n", b"\n")
        if source != PEER.sub(b"", previous[file.stem].replace(b"\r\n", b"\n").removeprefix(b"\xef\xbb\xbf")):
            raise ValueError(f"Original proof changed beyond fork's import normalization: {file}")
        text = source.decode()
        items = list(part.finditer(text))
        ends = [item.start() for item in items[1:]] + [text.index("\nend ", items[-1].end())]
        for item, stop in zip(items, ends, strict=True):
            if item[1] in tracked:
                raise ValueError(f"Duplicate replay declaration: {item[1]}")
            tracked[item[1]] = len(re.findall(r"\.leaf\b", text[item.start():stop]))
    if sum(tracked[name] for name in live) + len(NEW) != roster["leaf_counts"][0]:
        raise ValueError("Data reachability and retained leaf counts disagree")

    # Compare the closure of the original Replay inputs, excluding the header
    # transformation reproduced above. New certificate dependencies are built
    # fresh and need not have been present in the old artifact.
    outside = set(dependency_order(ROOT, pending)) - set(pending)
    exact_inputs = sorted({source_for(m).as_posix() for m in outside} | set(LOCK_FILES))
    for i in range(0, len(exact_inputs), 100):
        edited = assembly.git("diff", "--name-only", SOURCE, "HEAD", "--", *exact_inputs[i:i + 100])
        if edited:
            raise ValueError(f"Original artifact transitive input changed: {edited}")

    names = sorted(previous, key=lambda n: int(n.removeprefix("Replay")))
    if len(names) != ROW["oldFiles"]:
        raise ValueError("Wrong source replay count")
    requested = {m.rsplit(".", 1)[-1] for m in pending}
    offsets = {i // 25 * 25 for i, n in enumerate(names) if n in requested}
    if sorted(offsets) != ROW["offsets"]:
        raise ValueError("Replay archive range changed")
    if REUSED:
        reuse_inputs = sorted({source_for(m).as_posix() for m in dependency_order(ROOT, sorted(REUSED))}
                              | set(LOCK_FILES))
        for i in range(0, len(reuse_inputs), 100):
            changed = assembly.git("diff", "--name-only", PRIOR_WITNESS_REV, "HEAD", "--",
                                   *reuse_inputs[i:i + 100])
            if changed:
                raise ValueError(f"An earlier certified witness input changed: {changed}")
    print(f"Root {ROOT_ID}: {len(pending)} proven modules, {len(offsets)} pinned-range archives, "
          f"{ROW['newLeaves']} leaves.", flush=True)
    return order, set(pending), support, offsets


def new_proof_modules(old):
    return set(old) | NEW | TOP


def compile_one(module):
    source = source_for(module)
    target = LIB / source.with_suffix(".olean")
    (ROOT / target).parent.mkdir(parents=True, exist_ok=True)
    start = time.monotonic()
    subprocess.run(["/usr/bin/time", "--format=peak_rss_kib=%M",
                    "lake", "env", "lean", "-DautoImplicit=false", "-o", str(target), str(source)],
                   cwd=ROOT, check=True)
    seconds = round(time.monotonic() - start, 2)
    print(f"{module}: {seconds} s", flush=True)
    return seconds


def verify_witnesses(modules):
    code = [*(f"import {m}" for m in modules), "import Verification.AxiomAudit", "",
            "open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6",
            f"open {STEM} (boxAt)"]
    for module in modules:
        index = int(module.rsplit("DualBatch", 1)[-1])
        text = (ROOT / source_for(module)).read_text(encoding="utf-8")
        statement = re.search(rf"^theorem cert{index} : (.+?) := by$", text, re.M)[1]
        decl = f"{STEM}.DualReplacement.cert{index}"
        code.extend((f"example : {statement} := {decl}", f"#audit_axioms {decl}"))
    verify_task.run_lean(verify_task.find_lake(), "\n".join(code) + "\n")


def metadata(endpoint):
    url = f"https://api.github.com/repos/{FORK}/actions/{endpoint}"
    headers = {"Accept":"application/vnd.github+json", "Cache-Control":"no-cache"}
    token = os.getenv("GH_TOKEN")
    if token:
        try:
            with urlopen(Request(url, headers={**headers,"Authorization":f"Bearer {token}"}),timeout=25) as response:
                return json.load(response)
        except HTTPError as err:
            if err.code not in (401,403,404):
                raise
    with urlopen(Request(url, headers=headers), timeout=25) as response:
        return json.load(response)


def pages(endpoint, key):
    for index in range(1, 10):
        reply=metadata(f"{endpoint}?per_page=100&page={index}")
        yield from reply[key]
        if len(reply[key]) < 100:
            return
    raise ValueError("Unexpectedly large original workflow")


def old_registry(offsets):
    run = metadata(f"runs/{RUN}")
    if run["head_sha"] != SOURCE:
        raise ValueError("Unrecognized approved fork run")
    expected = {f"shard-g10Sharp-slice-g10Sharp_root0_{ROOT_ID}-{offset:04}" for offset in offsets}
    cutoff = time.monotonic() + 180
    while True:
        artifacts={}
        for a in pages(f"runs/{RUN}/artifacts", "artifacts"):
            if a["name"] in expected and not a["expired"]:
                if a["name"] in artifacts:
                    raise ValueError(f"Duplicate old archive {a['name']}")
                artifacts[a["name"]]=a
        jobs={"shard-"+item["name"].removeprefix("Shard "):item
              for item in pages(f"runs/{RUN}/attempts/1/jobs", "jobs") if item["name"].startswith("Shard ")}
        usable={name for name in artifacts if jobs.get(name,{}).get("conclusion")=="success"}
        wait=sorted(expected - usable)
        if not wait:
            return [{"name": name, "id": artifacts[name]["id"], "digest": artifacts[name]["digest"],
                     "run": RUN, "job": jobs[name]["id"], "status": "success"}
                    for name in sorted(expected)]
        failures=[name for name in wait if jobs.get(name,{}).get("conclusion") not in (None,"success")]
        if failures or time.monotonic() >= cutoff:
            raise ValueError(f"Missing successful old artifacts: {wait}; failed jobs: {failures}")
        print(f"Waiting for checked old artifacts: {wait}",flush=True)
        time.sleep(30)


def restore_old(old, offsets):
    ledger = old_registry(offsets)
    seen=set()
    for record in ledger:
        entry=(record["id"],record["digest"],record["name"])
        for attempt in range(6):
            try:
                payload=assembly.download_artifact(FORK,entry)
                break
            except HTTPError as exc:
                if exc.code not in (429,503) or attempt==5:
                    raise
                time.sleep(10 * (attempt+1))
        selected=verify_archive(payload, ROOT, old, allow_legacy=True)
        seen |= materialize(selected)
        print(f"Restored {len(selected)} products from fork job {record['job']} artifact {record['id']}",flush=True)
    if seen != old:
        raise ValueError(f"Missing old Replay outputs: {sorted(old-seen)}")
    return ledger


def materialize(members):
    seen=set()
    for name,data in members.items():
        file=ROOT/name
        file.parent.mkdir(parents=True,exist_ok=True)
        file.write_bytes(data)
        if name.endswith(".olean"):
            seen.add(".".join(Path(name).relative_to(LIB).with_suffix("").parts))
    return seen


def restore_new(directory):
    seen=set()
    product=assembly.git("rev-parse","HEAD^")
    for index, modules in enumerate(GROUPS):
        root=directory/f"sharp{ROOT_ID}-new-{index}"
        record=json.loads((root/"shard-manifest.json").read_text(encoding="utf-8"))
        if record.get("source_revision") != product or record.get("verified_head") != product:
            raise ValueError(f"Group {index} was not verified on the exact product revision")
        archive=BytesIO()
        with zipfile.ZipFile(archive,"w") as z:
            for filename in ("shard-manifest.json","shard-oleans.tar.gz"):
                z.write(root/filename,filename)
        found=materialize(verify_archive(archive.getvalue(),ROOT,set(modules)))
        if found != set(modules):
            raise ValueError(f"Missing new certificate in group {index}")
        seen |= found
    for artifact in ROW["witnessArtifacts"]:
        group = int(artifact["name"].rsplit("-",1)[1])
        ids = ROW["reused"][group*4:group*4+4]
        modules = {f"{STEM}.DualBatch{i:03}" for i in ids}
        payload = assembly.download_artifact(PRIOR_REPOSITORY,
            (artifact["id"], artifact["digest"], artifact["name"]))
        with zipfile.ZipFile(BytesIO(payload)) as prior:
            record = json.loads(prior.read("shard-manifest.json"))
            if record["source_revision"] != PRIOR_WITNESS_REV or record["verified_head"] != PRIOR_WITNESS_REV:
                raise ValueError("Earlier witness artifact revision does not match the plan")
        found = materialize(verify_archive(payload, ROOT, modules))
        if found != modules:
            raise ValueError("Earlier checked witness set is incomplete")
        seen |= found
    if seen != NEW:
        raise ValueError("Incomplete new witness imports")


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("check","group","assemble"))
    parser.add_argument("root",choices=TABLE)
    parser.add_argument("--group",type=int)
    parser.add_argument("--output",type=Path)
    parser.add_argument("--artifact-dir",type=Path)
    args=parser.parse_args()
    configure(args.root)
    order,old,support,offsets=plan()
    if args.mode=="check":
        return
    product=assembly.git("rev-parse","HEAD^")
    if args.mode=="group":
        assembly.lake("build", "+Verification.AxiomAudit:olean",
                      f"+{STEM}.Base:olean", f"+{PAIR}:olean",
                      "+FivePointEnergy.Tasks.G6.GeometryDual.Sharp:olean",
                      "+FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality:olean",
                      "+FivePointEnergy.Tasks.G6.GeometryDual.SparseRows:olean")
        modules=GROUPS[args.group]
        seconds={m:compile_one(m) for m in modules}
        verify_witnesses(modules)
        write_archive(ROOT,modules,args.output)
        write_manifest(ROOT,args.output,verified_head=product,source_revision=product,
                       group=f"new-{args.group}",checks=list(modules),build_seconds=seconds)
        return

    assembly.lake("build", "+Verification.AxiomAudit:olean", *(f"+{m}:olean" for m in support))
    restore_new(args.artifact_dir)
    ledger=restore_old(old,offsets)
    seconds={m:compile_one(m) for m in order if m in TOP}
    checks=verify_task.g6_batch_checks("G6-9",CHECK)
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    write_archive(ROOT,old | NEW | TOP,args.output)
    write_manifest(ROOT,args.output,verified_head=product,source_revision=product,group=CHECK,
                   checks=[c.declaration for c in checks],build_seconds=seconds)
    (args.output.parent / f"sharp{ROOT_ID}-old-artifact-ledger.json").write_text(json.dumps(ledger,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
