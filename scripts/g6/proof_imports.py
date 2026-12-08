"""Source imports and compiled proof archives used by G6 acceptance."""

from functools import lru_cache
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


def guarded_modules(root, order):
    """Protect checked certificate code, including arithmetic in legacy Data modules."""
    by_name = re.compile(r"\.(?:Replay|Leaf|DualBatch)\d+$")
    evaluation = re.compile(r"\b(?:native_decide|decide)(?:\s*\+(?:kernel|native))?\b")
    return {module for module in order if certificate_module(module) and module != PAIR_INTERVAL_CHECKER and
            (by_name.search(module) or evaluation.search(
                (root / source_for(module)).read_text(encoding="utf-8-sig")))}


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
