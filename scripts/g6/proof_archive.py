"""Create and validate the inventory alongside an accepted G6 proof archive."""
import hashlib
import io
import json
from pathlib import PurePosixPath
import re
import tarfile
import zipfile

from g6.proof_imports import LIB, dependency_order, source_for

LOCK_FILES = ("lean-toolchain", "lakefile.toml", "lake-manifest.json")
BINARY = re.compile(r"(?P<module>[A-Za-z_]\w*(?:/[A-Za-z_]\w*)+)\.olean(?:\.(?:private|server))?", re.ASCII)
REVISION = re.compile(r"[0-9a-f]{40}")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def binary_module(name):
    path = PurePosixPath(name)
    if path.as_posix() != name:
        raise ValueError(f"Unexpected proof archive path: {name}")
    match = BINARY.fullmatch(path.relative_to(LIB.as_posix()).as_posix())
    if match is None:
        raise ValueError(f"Unexpected proof archive member: {name}")
    return match["module"].replace("/", ".")


def tar_members(payload):
    seen = set()
    with tarfile.open(fileobj=payload, mode="r|gz") as archive:
        for entry in archive:
            if not entry.isfile() or entry.name in seen:
                raise ValueError(f"Invalid or duplicate proof archive member: {entry.name}")
            module = binary_module(entry.name)
            seen.add(entry.name)
            yield entry.name, module, archive.extractfile(entry).read()


def source_inputs(root, modules, *, imports=None, fingerprints=None):
    ordered = dependency_order(root, sorted(modules), imports)
    fingerprints = fingerprints or {}
    if set(modules) - set(ordered):
        raise ValueError(f"Missing source modules: {sorted(set(modules) - set(ordered))}")
    files = {source_for(module).as_posix() for module in ordered} | set(LOCK_FILES)
    return {file: fingerprints[file] if file in fingerprints else digest((root / file).read_bytes())
            for file in sorted(files)}


def write_manifest(root, output, *, verified_head, source_revision, group, checks, build_seconds=None):
    with (output / "shard-oleans.tar.gz").open("rb") as stream:
        products = {name: digest(data) for name, _, data in tar_members(stream)}
    modules = {binary_module(name) for name in products if name.endswith(".olean")}
    if not modules or any(binary_module(name) not in modules for name in products):
        raise ValueError("The proof archive must contain the corresponding .olean for every member")
    record = {
        "schema": 1,
        "verified_head": verified_head,
        "source_revision": source_revision,
        "group": group,
        "checks": sorted(checks),
        "build_seconds": build_seconds or {},
        "products": products,
        "inputs": source_inputs(root, modules),
    }
    output.joinpath("shard-manifest.json").write_text(
        json.dumps(record, indent=2, sort_keys=True) + "\n", encoding="utf-8",
    )


def verify_archive(package, root, required, *, allow_legacy=False, reviewed_sources=None):
    """Yield selected validated members from an archive with an already pinned ZIP digest."""
    with zipfile.ZipFile(io.BytesIO(package)) as zipped:
        names = sorted(zipped.namelist())
        expected = ["shard-manifest.json", "shard-oleans.tar.gz"]
        if names == expected:
            record = json.loads(zipped.read("shard-manifest.json"))
            if (record.get("schema") != 1
                    or not REVISION.fullmatch(record.get("verified_head", ""))
                    or not REVISION.fullmatch(record.get("source_revision", ""))):
                raise ValueError("Invalid G6 proof archive manifest")
        elif allow_legacy and reviewed_sources is None and names == ["shard-oleans.tar.gz"]:
            record = None
        else:
            raise ValueError(f"Unexpected G6 proof artifact layout: {names}")
        paths, seen, selected = set(), set(), {}
        with zipped.open("shard-oleans.tar.gz") as payload:
            for name, module, data in tar_members(payload):
                paths.add(name)
                if record is not None and record["products"].get(name) != digest(data):
                    raise ValueError(f"Compiled proof member does not match the manifest: {name}")
                if name.endswith(".olean") and module in required:
                    seen.add(module)
                if module in required:
                    selected[name] = data
        if record is not None:
            if paths != record["products"].keys():
                raise ValueError("G6 proof artifact membership disagrees with its manifest")
            inputs = reviewed_sources(seen) if reviewed_sources else source_inputs(root, seen)
            for file, fingerprint in inputs.items():
                if record["inputs"].get(file) != fingerprint:
                    raise ValueError(f"Compiled proof input changed: {file}")
    if any(binary_module(name) not in seen for name in selected):
        raise ValueError("Orphan compiled proof auxiliary member")
    return selected
