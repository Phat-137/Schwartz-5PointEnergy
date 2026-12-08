"""Pin structured G6 replay inputs independently of LP solver output."""

from fractions import Fraction
import hashlib
import json
from pathlib import Path
import re
import subprocess


BATCH_DIRECTORY = Path("FivePointEnergy/Tasks/G6/Batches")
ROOT_PATTERN = re.compile(r"(g3|g4|g5Flat|g6|g10Sharp):([0-3]+)")
CAP_PATTERN = re.compile(
    r"def checkedRoot\b[^=]*:=\s*[\w.]+\.checkedRoot shardRoot\s*\(\s*(\d+)\s*/\s*(\d+)\s*\)"
)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(repo, *args):
    return subprocess.check_output(("git", "-C", str(repo), *args))


def pinned_checkout(repo, expected=None):
    head = git(repo, "rev-parse", "HEAD").decode("ascii").strip()
    if expected is not None:
        require(head == expected, f"Checkout is {head}; expected {expected}")
    dirty = git(
        repo,
        "status",
        "--porcelain",
        "--untracked-files=no",
        "--",
        "scripts/g6",
        ":(exclude)scripts/g6/optimization",
        str(BATCH_DIRECTORY.as_posix()),
        "lean-toolchain",
        "lake-manifest.json",
    )
    require(
        not dirty,
        "Restore the tracked search and certificate inputs to their committed bytes",
    )
    return head


def split_root(reference):
    match = ROOT_PATTERN.fullmatch(reference)
    require(match is not None, f"Expected potential:mother-path, got {reference!r}")
    return match.groups()


def source_folder(repo, reference, archive=None):
    potential, root = split_root(reference)
    directory = archive if archive is not None else repo / BATCH_DIRECTORY
    return directory / f"{potential}_root0_{root}"


def tree_files(folder, replays):
    base = folder / "Base.lean"
    roster = folder.with_suffix(".json")
    require(bool(replays), f"No structured Replay files in {folder}")
    return (base, roster, *replays)


def normalized_bytes(path):
    return path.read_bytes().replace(b"\r\n", b"\n")


def replay_digest(files):
    return hashlib.sha256(
        b"".join(normalized_bytes(path) for path in files)
    ).hexdigest()


def tree_digest(folder, replays):
    source_files = tree_files(folder, replays)
    manifest = [
        (path.name, hashlib.sha256(normalized_bytes(path)).hexdigest())
        for path in source_files
    ]
    return hashlib.sha256(
        json.dumps(manifest, separators=(",", ":")).encode()
    ).hexdigest()


def verify_archive(repo, revision, folder, replays):
    require(
        re.fullmatch(r"[0-9a-f]{40}", revision) is not None,
        "Use the full source commit SHA",
    )
    git(repo, "cat-file", "-e", revision + "^{commit}")
    tree_prefix = BATCH_DIRECTORY / folder.name
    entries = git(
        repo,
        "ls-tree",
        "-rz",
        revision,
        "--",
        tree_prefix.as_posix(),
        tree_prefix.with_suffix(".json").as_posix(),
    )
    blobs = {}
    for entry in entries.split(b"\0"):
        if entry:
            header, name = entry.split(b"\t")
            blobs[name.decode("utf-8")] = header.split()[2].decode("ascii")

    for path in tree_files(folder, replays):
        relative = (
            BATCH_DIRECTORY / path.name
            if path.parent == folder.parent
            else tree_prefix / path.name
        )
        wanted = blobs.get(relative.as_posix())
        data = path.read_bytes()
        canonical = data.replace(b"\r\n", b"\n")
        possible = {git_blob_hash(data), git_blob_hash(canonical)}
        require(
            wanted in possible, f"{path} differs from {revision}:{relative.as_posix()}"
        )

    expected_replays = {
        Path(name).name
        for name in blobs
        if Path(name).parent == tree_prefix
        and re.fullmatch(r"Replay.*\.lean", Path(name).name)
    }
    require(
        expected_replays == {path.name for path in replays},
        f"Archive Replay roster disagrees with {revision}",
    )


def git_blob_hash(content):
    return hashlib.sha1(f"blob {len(content)}\0".encode("ascii") + content).hexdigest()


def verify_fingerprint(folder, replays, entry, leaf_count):
    require(entry["sourceLeafCount"] == leaf_count, f"Leaf count changed in {folder}")
    candidates = {replay_digest(replays)}
    if (
        "treeHash" not in entry
    ):  # The previous research scripts recorded native line endings.
        lines = b"".join(normalized_bytes(path) for path in replays)
        candidates.add(hashlib.sha256(lines.replace(b"\n", b"\r\n")).hexdigest())
        candidates.add(
            hashlib.sha256(b"".join(path.read_bytes() for path in replays)).hexdigest()
        )
    require(entry["filesHash"] in candidates, f"Replay bytes changed in {folder}")
    if "treeHash" in entry:
        require(
            entry["treeHash"] == tree_digest(folder, replays),
            f"Base or roster bytes changed in {folder}",
        )


def initial_box(core, shard_details, potential, root, folder):
    base = (folder / "Base.lean").read_text(encoding="utf-8-sig")
    match = CAP_PATTERN.search(base)
    require(
        match is not None,
        f"{folder}: expected a structured rational cutoff in Base.lean",
    )
    cap = Fraction(*map(int, match.groups())) * core.D
    require(cap.denominator == 1, f"{folder}: cutoff is not on the replay grid")
    scaled = core.scaled_box(shard_details(potential, "root0", root)["replay_bounds"])
    first = scaled[0]
    return ((first[0], min(first[1], int(cap)), *first[2:]), *scaled[1:])


def decode_box(core, initial, address):
    box = initial
    for axis, side in address:
        box = tuple(core.children(box, 0 if axis == 0 else axis + 1))[side]
    return box
