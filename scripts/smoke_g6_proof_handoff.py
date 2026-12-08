from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import json
import os
import subprocess
import sys
from urllib.request import Request, urlopen
import certify_g6_assembly as assembly
from g6.proof_archive import write_manifest

REPO = "Phat-137/Schwartz-5PointEnergy"
BASE = "aad42a8e89862a0b7021be1397e952825721f531"
SLICES = [["G6-6","batch-g4-root0-1012023"],["G6-8","batch-g6-root0-1012023"],
          ["G6-9","batch-g10Sharp-root0-1012023"]]

def package(output):
    output.mkdir(parents=True)
    artifact = (16136108789, "sha256:4cbcf8340eae00228298e457edc2e7346e217e2b4356bf70457a7948ed5c2679",
                "g6-1012023-baseline")
    with ZipFile(BytesIO(assembly.download_artifact(REPO, artifact))) as z:
        metadata = json.loads(z.read("metrics.json"))
        assert metadata["arm"]=="baseline"
        (output/"shard-oleans.tar.gz").write_bytes(z.read("shard-oleans.tar.gz"))
    write_manifest(Path.cwd(), output, verified_head=BASE, source_revision=BASE,
                   group="shared-baseline", checks=[f"{a}/{b}" for a,b in SLICES])

def consume(output):
    run=os.environ["GITHUB_RUN_ID"]
    req=Request(f"https://api.github.com/repos/{REPO}/actions/runs/{run}/artifacts",
                headers={"Authorization":"Bearer "+os.environ["GH_TOKEN"]})
    with urlopen(req,timeout=30) as response:
        item=next(a for a in json.load(response)["artifacts"] if a["name"]=="g6-smoke-input")
    plan={"head":BASE,"groups":{"shared-baseline":{"estimated_minutes":12,"slices":SLICES,
        "assemble_only":True,"artifacts":[{"repository":REPO,"id":item["id"],
        "digest":item["digest"],"name":item["name"]}]}}}
    plan_path=output.with_suffix(".json")
    plan_path.write_text(json.dumps(plan),encoding="utf-8")
    subprocess.run([sys.executable,"-B","scripts/certify_g6_shards.py",str(plan_path),
        BASE,"--group","shared-baseline","--output",str(output)],check=True)

if __name__=="__main__":
    action,path=sys.argv[1:]
    {"package":package,"consume":consume}[action](Path(path))
