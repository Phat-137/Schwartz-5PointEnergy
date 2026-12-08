"""Seal the existing compiled cubic root 1023131 with its original theorem audit."""
from argparse import ArgumentParser
import io
import os
from pathlib import Path
import re
import subprocess
import time
from urllib.error import HTTPError, URLError
import zipfile

import certify_g6_assembly as assembly
from g6.proof_archive import LOCK_FILES, tar_members, write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, guarded_modules, source_for, write_archive
import verify_task

ROOT = assembly.ROOT
ORIGIN = "Phat-137/Schwartz-5PointEnergy"
ARCHIVE_REVISION = "d2622835c253f830c6a3c22316b8384c793957fb"
PROOF_REVISION = "25849de61d76b3099e2d11063689715d57c9d8c9"
TARGET = f"{assembly.BATCH}g3_root0_1023131"
DATA = f"{TARGET}.Data"
BASE_IMPORT = f"public import {TARGET}.Base\n"
SLICE = "batch-g3-root0-1023131"
REPLAY_LINK = rf"{re.escape(TARGET)}\.Replay[0-9]+"
LEGACY_MEMBER = "cloud-replay.tar.gz"
ARCHIVES = (
    (0, 15978711257, "sha256:9341a634e5a7a082c149bfbe8ffc4fb97331c92dd2bef244806712ba142d0012"),
    (36, 15979232403, "sha256:396e0765eecf137a7828c3d0a6a6ef1c7f83a3a7a648f18d7fd74e2f9d418457"),
    (72, 15979286977, "sha256:c6248ab41c55fcd42884eab7978e83b96bc614050219e43f37431d2dad83ef19"),
    (108, 15978386702, "sha256:4917f398480d67bb8cc7ee93a30a2cd4ed8f1642dd1ab814394c3e938764a1a0"),
)
# The same opaque theorem refactor was audited for cubic #364.
APPROVED_SUPPORT = {
    "FivePointEnergy/Tasks/G6/LocalNormalForm/ShapeBox.lean": (
        "cc22c9105df7d66bceb412232353e43f8cadff1c",
        "151e1d301a783056b274654e86ca291756a2acf4",
    ),
}


def old_text(path):
    data = subprocess.check_output(
        ["git", "show", f"{ARCHIVE_REVISION}:{path.as_posix()}"], cwd=ROOT
    )
    return data.decode("utf-8-sig").replace("\r\n", "\n")


def changed_inputs(modules):
    files = sorted({source_for(module).as_posix() for module in modules} | set(LOCK_FILES))
    for start in range(0, len(files), 70):
        yield from assembly.git("diff", "--name-only", ARCHIVE_REVISION, "HEAD", "--",
                                *files[start:start + 70]).splitlines()


def prepare():
    folder = (ROOT / source_for(DATA)).parent
    replays = tuple(f"{TARGET}.{path.stem}" for path in sorted(folder.glob("Replay*.lean")))
    if len(replays) != 116:
        raise ValueError("Expected exactly 116 independently checked Replay modules")
    pattern = rf"^public import {REPLAY_LINK}\n"
    for module in replays:
        path = source_for(module)
        archived_source = re.sub(pattern, "", old_text(path), flags=re.M)
        if (ROOT / path).read_text(encoding="utf-8-sig") != archived_source:
            raise ValueError(f"Normalized archived source changed: {module}")
    data = source_for(DATA)
    archived_data = re.sub(rf"^import {REPLAY_LINK}\n", "", old_text(data), flags=re.M)
    imports = "".join(f"import {module}\n" for module in replays)
    if archived_data.count(BASE_IMPORT) != 1 or (
        (ROOT / data).read_text(encoding="utf-8-sig") != archived_data.replace(BASE_IMPORT, BASE_IMPORT + imports)
    ):
        raise ValueError("Root assembly changed beyond its explicit Replay imports")
    reader = dependency_reader(ROOT)
    order = set(dependency_order(ROOT, [TARGET, "Verification.AxiomAudit"], reader))
    numerics = set(replays)
    if guarded_modules(ROOT, order) != numerics:
        raise ValueError("Unexpected numerical proof outside the 116 archived files")
    support = order - numerics - {TARGET, DATA}
    dependencies = {item for module in support for item in reader(module)}
    if dependencies & (numerics | {TARGET, DATA}):
        raise ValueError("Support depends on a numerical proof")
    for path in changed_inputs(support | {TARGET}):
        revisions = (ARCHIVE_REVISION, "HEAD")
        blobs = tuple(assembly.git("rev-parse", f"{rev}:{path}") for rev in revisions)
        if APPROVED_SUPPORT.get(path) != blobs:
            raise ValueError(f"Unexpected archived support change: {path}")
        print(f"Exact previously audited opaque theorem refactor: {path}", flush=True)
    return replays, sorted(support - dependencies)


def download(reference):
    for attempt in range(5):
        try:
            return assembly.download_artifact(ORIGIN, reference)
        except (TimeoutError, URLError) as error:
            if attempt == 4 or isinstance(error, HTTPError) and error.code not in (429, 500, 502, 503, 504):
                raise
            time.sleep(3 * 2 ** attempt)


def restore(replays):
    for start, ident, digest in ARCHIVES:
        name = f"sextic-g3_root0_1023131-{start}"
        needed = {
            f"{(LIB / source_for(module)).with_suffix('.olean').as_posix()}{suffix}"
            for module in replays[start:start + 36] for suffix in ("", ".private", ".server")
        }
        with zipfile.ZipFile(io.BytesIO(download((ident, digest, name)))) as archived:
            if archived.namelist() != [LEGACY_MEMBER]:
                raise ValueError(f"Unexpected artifact layout for {name}")
            with archived.open(LEGACY_MEMBER) as tar:
                for path, _, data in tar_members(tar):
                    if path not in needed:
                        raise ValueError(f"Unexpected archive member: {path}")
                    needed.remove(path)
                    output = ROOT / path
                    output.parent.mkdir(parents=True, exist_ok=True)
                    if output.is_file() and output.read_bytes() != data:
                        raise ValueError(f"Conflicting compiled proof: {path}")
                    output.write_bytes(data)
        if needed:
            raise ValueError(f"Missing compiled proof members in {name}: {sorted(needed)[:5]}")


def seal(output):
    replays, support = prepare()
    restore(replays)
    print("Restored 116 verified Replay modules; none were recompiled", flush=True)
    os.environ.pop("GH_TOKEN", None)
    assembly.lake("build", *(f"+{module}:olean" for module in support))
    for module in (DATA, TARGET):
        source = source_for(module)
        binary = (LIB / source).with_suffix(".olean")
        assembly.lake("env", "lean", "-DautoImplicit=false", "-o", str(binary), str(source))
    checks = verify_task.g6_batch_checks("G6-N", SLICE)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    write_archive(ROOT, [*replays, DATA, TARGET, f"{TARGET}.Base"], output)
    write_manifest(ROOT, output, verified_head=PROOF_REVISION,
                   source_revision=assembly.git("rev-parse", "HEAD"),
                   group="g6-cubic-1023131-preserved", checks=[f"G6-N/{SLICE}"])


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    options = parser.parse_args()
    if options.output:
        seal(options.output)
    else:
        replays, support = prepare()
        print(f"Prepared {len(replays)} exact archived proofs and {len(support)} support endpoints")
