"""Source imports and compiled proof archives used by G6 acceptance."""

from functools import lru_cache
import hashlib
from pathlib import Path
import re
import tarfile


IMPORT = re.compile(
    r"(?m)^[ \t]*(?:(?:public|private|meta)[ \t]+)*import[ \t]+"
    r"(?:all[ \t]+)?([A-Za-z_][\w']*(?:\.[A-Za-z_][\w']*)+)"
)
G6 = "FivePointEnergy.Tasks.G6."
LIB = Path(".lake/build/lib/lean")
PAIR_INTERVAL_CHECKER = G6 + "Batches.g4_root0_0022020.PairInterval"
SHAPE_REPLAY_CHECKER = re.compile(
    rf"{re.escape(G6)}Batches\.(?:g3|g4|g5Flat|g6|g10Sharp|g10SharpSharp)_root[01]_[0-3]+\.ShapeReplay"
)
PAIR_INTERVAL_SOURCE = "979021c2522595cda3219464563247fc847416dc1422fd79503e3806c8c2e7b6"
SHAPE_REPLAY_SOURCE = "0c02a302f01be79aeb073f500f0bd263da3cdd25ef84c0301e105b39e049d093"
COUPLED_SHAPE_REPLAY_SOURCE = "79c88a2ec68c590637593b6053f47b5fdd5750e8c6b5aaca791a7fe0f0058baf"


def source_for(module):
    path = Path(*module.split(".")).with_suffix(".lean")
    return Path("Vendor") / path if module.startswith("SphericalGeometry.") else path


def dependency_reader(root):
    @lru_cache(maxsize=None)
    def dependencies(module):
        path = root / source_for(module)
        return IMPORT.findall(path.read_text(encoding="utf-8-sig")) if path.is_file() else ()
    return dependencies


def dependency_order(root, targets, dependencies=None):
    dependencies = dependencies or dependency_reader(root)
    seen, order = set(), []

    def visit(module):
        if module in seen or not (root / source_for(module)).is_file():
            return
        seen.add(module)
        for dependency in dependencies(module):
            visit(dependency)
        order.append(module)

    for target in targets:
        visit(target)
    return order


def certificate_module(module):
    return module.startswith((G6 + "Batches.", G6 + "Leaves.", G6 + "PairBatches.root"))


def checker_source(module):
    if module == PAIR_INTERVAL_CHECKER:
        return PAIR_INTERVAL_SOURCE
    if SHAPE_REPLAY_CHECKER.fullmatch(module):
        return SHAPE_REPLAY_SOURCE
    return None


def shared_checkers(root, modules):
    """Recognize reviewed definitions and soundness proofs of the parametric checkers."""
    safe = set()
    for module in modules:
        expected = checker_source(module)
        if expected is None:
            continue
        source = (root / source_for(module)).read_text(encoding="utf-8-sig")
        if SHAPE_REPLAY_CHECKER.fullmatch(module):
            lines = (f"namespace {module}\n", f"end {module}\n")
            if any(source.count(line) != 1 for line in lines):
                continue
            for line in lines:
                source = source.replace(line, line.replace(module, f"{G6}Batches.__ROOT__.ShapeReplay"), 1)
        fingerprints = {expected}
        if module.startswith(G6 + "Batches.g5Flat_") and SHAPE_REPLAY_CHECKER.fullmatch(module):
            fingerprints.add(COUPLED_SHAPE_REPLAY_SOURCE)
        if module == G6 + "Batches.g10Sharp_root0_0133120.ShapeReplay":
            fingerprints.add("dec793761cda116d105dd6b39136951d7d1c13eeed7d0ee600201393f22e1a70")
        if module == G6 + "Batches.g10Sharp_root0_0133131.ShapeReplay":
            fingerprints.add("7bb43e42a39cadecb8c0423bb96c5c4de0d7f8afd6387c98798a92d19cbd7bc9")
        if hashlib.sha256(source.encode("utf-8")).hexdigest() in fingerprints:
            safe.add(module)
    return safe


def guarded_modules(root, order, approved_checkers=None):
    """Protect checked certificate code, including arithmetic in legacy Data modules."""
    if approved_checkers is None:
        approved_checkers = shared_checkers(root, order)
    by_name = re.compile(r"\.(?:Replay|Leaf|DualBatch)\d+$")
    evaluation = re.compile(r"\b(?:native_decide|decide)(?:\s*\+(?:kernel|native))?\b")
    return {module for module in order if certificate_module(module) and module not in approved_checkers
            and (checker_source(module) is not None or by_name.search(module) or evaluation.search(
                (root / source_for(module)).read_text(encoding="utf-8-sig")))}


def ordinary_support(order, dependencies, approved_checkers):
    """Keep the ordinary Lake build outside all certificate dependency chains."""
    dependent = set()
    for module in order:
        if (certificate_module(module) and module not in approved_checkers
                or any(dep in dependent for dep in dependencies(module))):
            dependent.add(module)
    return set(order) - dependent


def write_archive(root, modules, output):
    modules = sorted(set(modules))
    if not modules:
        return
    output.mkdir(parents=True, exist_ok=True)
    with tarfile.open(output / "shard-oleans.tar.gz", "w:gz", compresslevel=3) as archive:
        for module in modules:
            target = LIB / Path(*module.split(".")).with_suffix(".olean")
            if not (root / target).is_file():
                raise FileNotFoundError(root / target)
            for suffix in ("", ".private", ".server"):
                path = target.with_name(target.name + suffix)
                if (root / path).is_file():
                    archive.add(root / path, arcname=path.as_posix())
