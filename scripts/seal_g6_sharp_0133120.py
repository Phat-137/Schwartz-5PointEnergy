"""Seal the accepted 0133120 proof archive without executing Lean."""
from argparse import ArgumentParser
import io
import json
import os
from pathlib import Path
import tarfile
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen
import zipfile

import certify_g6_assembly as assembly
import certify_g6_sharp_0133120_compact as sharp
from g6.proof_archive import write_manifest
from g6.proof_imports import write_archive

REPOSITORY = "Phat-137/Schwartz-5PointEnergy"
VERIFIED_RUN = 47991228004
VERIFIED_HEAD = "102f36b919378452b6be1e0a61b4a7b324b733a4"
SOURCE_REVISION = "92cf350f59db01ad4bf5f1a3cd5c23dc36461021"
WITNESS_ARTIFACTS = (
    (16136824798, "sha256:5b3f4cac00138989dbaad2ffe9e3291a102dab60eefd2a55c3d8e7eaa28f39b7", "g6-sharp-0133120-witnesses-0"),
    (16137051772, "sha256:0510e5313f08940d2d85d9839f970db52c6651afd62439c86d4f75f869ff8cda", "g6-sharp-0133120-witnesses-1"),
    (16135989287, "sha256:67acbf4e39cf9dcb0131a457d8b40c40faba3e5496d1b1dde24dff1c4a3c4070", "g6-sharp-0133120-witnesses-2"),
    (16137316433, "sha256:8ee966674f7f7d906065c6ccaa2f16063c0e79414da2c1370c524665d968da73", "g6-sharp-0133120-witnesses-3"),
)
ROOT_ARTIFACT = (16137962321, "sha256:f0f00cae53c1d9b9b1364cf3ff271d8d16a83a14d4b0eb4b2ff40f7c640a335e", "g6-sharp-0133120-compact-root")
CHECK = "G6-9/batch-g10Sharp-root0-0133120"
GROUP = "g6-sharp-0133120-accepted"


def get_json(path):
    token = os.environ["GH_TOKEN"]
    request = Request(f"https://api.github.com/repos/{REPOSITORY}/{path}",
                      headers={"Authorization": f"Bearer {token}", "Accept":"application/vnd.github+json", "Cache-Control":"no-cache"})
    with urlopen(request,timeout=30) as response:
        return json.load(response)


def check_provenance():
    revision = assembly.git("rev-parse", "HEAD^")
    if revision != SOURCE_REVISION:
        raise ValueError(f"The seal branch does not extend the verified CI revision: {revision}")
    changed = assembly.git("diff", "--name-only", VERIFIED_HEAD, "HEAD", "--", "*.lean",
                           "lean-toolchain", "lakefile.toml", "lake-manifest.json", "scripts/verify_task.py")
    if changed:
        raise ValueError(f"The audited source tree changed: {changed}")
    run = get_json(f"actions/runs/{VERIFIED_RUN}")
    if run["head_sha"] != SOURCE_REVISION or run["conclusion"] != "success":
        raise ValueError("The pinned source- and type-checking run has not passed")
    jobs = get_json(f"actions/runs/{VERIFIED_RUN}/jobs?per_page=100")["jobs"]
    expected_jobs = {"Check artifact provenance and retained sources", "Verify complete sharp root 0133120"}
    expected_jobs.update(f"Check five replacement witnesses (group {i})" for i in range(4))
    actual_jobs = {j["name"] for j in jobs if j["conclusion"] == "success"}
    if not expected_jobs <= actual_jobs:
        raise ValueError(f"Missing passing verification jobs: {sorted(expected_jobs-actual_jobs)}")
    artifacts = get_json(f"actions/runs/{VERIFIED_RUN}/artifacts?per_page=100")["artifacts"]
    approved = {(a["id"], a["digest"], a["name"]) for a in artifacts if not a["expired"]}
    if approved != set(WITNESS_ARTIFACTS) | {ROOT_ARTIFACT}:
        raise ValueError("Accepted witness and root artifacts don't match the pinned inventory")
    print(f"Verified provenance of the accepted GitHub run {VERIFIED_RUN}",flush=True)


def retrieve(artifact):
    for attempt in range(6):
        try:
            return assembly.download_artifact(REPOSITORY,artifact)
        except (TimeoutError, URLError) as error:
            if (isinstance(error,HTTPError) and error.code not in (429,502,503,504)) or attempt == 5:
                raise
            time.sleep(min(45,3*2**attempt))


def unpack_tar(package, compressed_member, modules, allow_superset=False):
    with zipfile.ZipFile(io.BytesIO(package)) as archive:
        if archive.namelist() != [compressed_member]:
            raise ValueError(f"Unexpected verification artifact layout: {archive.namelist()}")
        payload = archive.read(compressed_member)
    with tarfile.open(fileobj=io.BytesIO(payload),mode="r:gz") as tar:
        return sharp.restore(tar,modules,exclusion=True if allow_superset else None)


def restore_assembly():
    prefix = sharp.SRC.with_suffix("").parent
    want = {f"{sharp.STEM}{suffix}" for suffix in (".olean",".olean.private",".olean.server")}
    want.update(f"{sharp.STEM}/Data{suffix}" for suffix in (".olean",".olean.private",".olean.server"))
    package = retrieve(ROOT_ARTIFACT)
    with zipfile.ZipFile(io.BytesIO(package)) as archive:
        if len(archive.namelist()) != len(want) or set(archive.namelist()) != want:
            raise ValueError("Unexpected accepted root archive members")
        for name in sorted(want):
            dest = sharp.ROOT / sharp.LEAN_OUTPUT / prefix / name
            dest.parent.mkdir(parents=True,exist_ok=True)
            dest.write_bytes(archive.read(name))


def seal(plan, output):
    check_provenance()
    if (sharp.ROOT/sharp.LEAN_OUTPUT/sharp.SRC).exists():
        raise ValueError("Expected a fresh proof product directory")
    old_members = set()
    for row in plan["archives"]:
        added = unpack_tar(sharp.download(row),"cloud-replay.tar.gz",set(row["modules"]),allow_superset=True)
        if old_members & added:
            raise ValueError(f"Two archives would restore the same member: {row['name']}")
        old_members.update(added)
    if len(old_members) != 629*3:
        raise ValueError("Missing one or more accepted Replay files")
    witnesses=set()
    for row,group in zip(WITNESS_ARTIFACTS,plan["groups"],strict=True):
        expected={f"DualBatch{index:03d}" for index in group}
        unpack_tar(retrieve(row),"dual-oleans.tar.gz",expected)
        witnesses.update(expected)
    if len(witnesses) != 20:
        raise ValueError("Expected twenty compiled accepted witnesses")
    restore_assembly()
    modules = {sharp.MODULE, sharp.MODULE+".Data"}
    modules.update(f"{sharp.MODULE}.{name}" for name in set(plan["normalizedReplaySource"]) | witnesses)
    if len(modules) != 651:
        raise ValueError("Expected 629 Replay files, twenty witnesses and two assembly modules")
    write_archive(sharp.ROOT,modules,output)
    write_manifest(sharp.ROOT,output,verified_head=VERIFIED_HEAD,source_revision=SOURCE_REVISION,
                   group=GROUP,checks=[CHECK])
    manifest=json.loads((output/"shard-manifest.json").read_text(encoding="utf-8"))
    if len(manifest["products"]) != 3*len(modules):
        raise ValueError("Every proof module must include all three compiled products")
    print(f"Sealed {len(modules)} compiled modules and {len(manifest['inputs'])} exact source and toolchain inputs",flush=True)


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("plan",type=Path)
    parser.add_argument("output",type=Path)
    parser.add_argument("--check-only",action="store_true")
    args=parser.parse_args()
    plan=sharp.read_plan(args.plan)
    if args.check_only:
        check_provenance()
    else:
        seal(plan,args.output)


if __name__ == "__main__":
    main()
