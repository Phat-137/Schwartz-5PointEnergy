"""Check the representative certificate against the baseline declaration."""
from pathlib import Path
import re
import sys


def signature(source: Path) -> str:
    statement = re.search(
        r"^theorem cert13 : (.+?) := by$",
        source.read_text(encoding="utf-8"),
        flags=re.MULTILINE,
    )
    if statement is None:
        raise ValueError(f"Missing cert13 in {source}")
    return statement[1]


def main():
    baseline, candidate = map(Path, sys.argv[1:])
    expected = signature(baseline)
    if signature(candidate) != expected:
        raise ValueError("The candidate certificate statement changed")
    module = ".".join(candidate.with_suffix("").parts)
    namespace = module.removesuffix(".DualBatch013")
    declaration = f"{namespace}.DualReplacement.cert13"
    print(f"""import {module}
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open {namespace} (boxAt)

example : {expected} := {declaration}
#audit_axioms {declaration}
#print axioms {declaration}
""")


if __name__ == "__main__":
    main()
