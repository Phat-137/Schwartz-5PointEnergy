"""Package existing approved #354 proof products in the standard G6 archive format."""
from argparse import ArgumentParser
import hashlib
import json
import os
from pathlib import Path
import re
import time
from urllib.request import Request, build_opener

import certify_g6_assembly as assembly
from g6.proof_archive import write_manifest
from g6.proof_imports import write_archive
import verify_g6_flat_current as current
import verify_g6_flat_bulk as bulk
import verify_task

API = "https://api.github.com/repos/Phat-137/Schwartz-5PointEnergy/actions"
PUBLIC_PR_HEAD = "1a80e7d54269702969ccd325a36a6daeee23cee2"
APPROVED_RUN = 47996864589
AUDITS = {
    "0133131": (147255597107, "be1615ab43d971d7910b5b8cae60d7e8557e13989367422f55a9a968e29e9da3"),
    "1023020": (147255597195, "a8e26f6a7eca86e85f7c4dc5a3cd33e3af2157546cbb81065e7a0f97e6af45fd"),
    "1023120": (147255597098, "6d0aabab7ddc0ce51412cb18a7b84796f40f946edd74e9c73b327afeafdbee77"),
}


def request(path):
    address = f"{API}/{path}?verify={time.time_ns()}"
    req = Request(address, headers={"Authorization": "Bearer " + os.environ["GH_TOKEN"],
                                    "Accept": "application/vnd.github+json",
                                    "Cache-Control": "no-cache"})
    with build_opener(assembly.StripRedirectHeaders()).open(req, timeout=45) as response:
        return response.read()


def pin_audit(root, source, local_log):
    job, digest = AUDITS[root]
    if local_log:
        raw = local_log.read_bytes()
    else:
        record = json.loads(request(f"jobs/{job}"))
        if (record["conclusion"], record["run_id"], record["head_sha"]) != (
                "success", APPROVED_RUN, source):
            raise ValueError("The historical Lean job does not match the approved source and run")
        raw = request(f"jobs/{job}/logs")
    if hashlib.sha256(raw).hexdigest() != digest:
        raise ValueError(f"The historical Lean log did not match its approved SHA-256: {job}")
    check, = verify_task.g6_batch_checks("G6-7", f"batch-g5Flat-root0-{root}")
    expected, = check.types
    exact_type = expected.replace(" .g5Flat ", " FivePointEnergy.TaskStatements.G6.PotentialId.g5Flat ")
    constructor, rest = exact_type.split(" ", 1)
    lines = "\n".join(re.sub(r"^\S+Z ", "", line).strip() for line in raw.decode("utf-8").splitlines())
    message = (f"Verified closed type of '{check.declaration}': {constructor}\n{rest}\n"
               "Verified the axiom allowlist for 1 declarations.")
    if message not in lines:
        raise ValueError(f"The prior Lean audit does not match the registered type for {check.declaration}")
    return check, expected, job, digest


def root_inputs(plan, root):
    numerical, _, glue, _ = bulk.module_tree(root)
    new = [row for row in plan["new"] if current.update_root(row["modules"][0]) == root]
    selected = {module for row in new for module in row["modules"]}
    overlap = numerical - selected
    package = numerical | set(glue)
    if not set(glue) <= selected <= package:
        raise ValueError(f"The archive plan does not cover the current theorem assembly for {root}")
    for row in new:
        if any(current.update_root(module) != root for module in row["modules"]):
            raise ValueError(f"Evidence for another root appears in {row['name']}")
    inputs = dict(plan, legacy=[], new=new, retained=[row for row in plan["retained"] if row["root"] == root])
    return inputs, overlap, package


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("root", choices=AUDITS)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--audit-log", type=Path)
    parser.add_argument("--check-only", action="store_true")
    args = parser.parse_args()
    if args.audit_log and not args.check_only:
        parser.error("--audit-log is reserved for the local check-only command")
    if not args.check_only and not args.output:
        parser.error("--output is required when packaging archives")
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    root = args.root
    if assembly.git("rev-parse", "HEAD^^") != plan["base"]:
        raise ValueError("The source checkout is not based on the reviewed root source")
    inputs, overlap, expected_modules = root_inputs(plan, root)
    check, expected_type, job, digest = pin_audit(root, plan["bulk_source"], args.audit_log)
    print(f"{check.declaration}: exact registered BatchComparison and successful transitive axiom audit", flush=True)
    total_bytes = sum(row["size_in_bytes"] for row in inputs["new"] + inputs["retained"])
    print(f"{root}: {len(expected_modules)} modules, {len(overlap)} unchanged numerical modules; "
          f"{total_bytes} maximum input bytes", flush=True)
    if args.check_only:
        return
    provenance = []
    restored = current.restore(inputs, legacy=set(), overlap=overlap, provenance=provenance)
    if restored != expected_modules:
        raise ValueError(f"Root archive coverage differs: missing {sorted(expected_modules - restored)}, "
                         f"extra {sorted(restored - expected_modules)}")
    write_archive(current.ROOT, restored, args.output)
    write_manifest(current.ROOT, args.output, verified_head=plan["bulk_product"],
                   source_revision=plan["base"], group=f"batch-g5Flat-root0-{root}",
                   checks=[check.declaration])
    manifest_path = args.output / "shard-manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    manifest["acceptance"] = {
        "pr": 354,
        "accepted_pr_head": PUBLIC_PR_HEAD,
        "verification_head": plan["bulk_source"],
        "run": APPROVED_RUN,
        "job": job,
        "job_log_sha256": digest,
        "theorem_type": expected_type,
        "transitive_axiom_audit": "success",
        "inputs": provenance,
    }
    manifest_path.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"Packaged {len(restored)} already checked modules for {root}.", flush=True)


if __name__ == "__main__":
    main()
