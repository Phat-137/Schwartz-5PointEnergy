from pathlib import Path
import json
import re
import sys

tasks = Path("FivePointEnergy/Tasks")
g6 = tasks / "G6"
imports = [
    "FivePointEnergy.Tasks.G6.Task_G6_9.Coverage",
    "FivePointEnergy.Tasks.G6.Task_G6_N.Coverage",
    "FivePointEnergy.Tasks.G0.Task_G0_N_A.Assembly",
    "FivePointEnergy.TaskStatements.G3",
    "FivePointEnergy.TaskStatements.G4",
    "Verification.AxiomAudit",
]
parts = ["\n".join("import " + dep for dep in imports)]
audits = []

def body(path, marker):
    src = path.read_text(encoding="utf-8")
    return src[src.index(marker):].replace("public theorem", "theorem")

for code, pot in (("9", "g10Sharp"), ("N", "g3")):
    namespace = "FivePointEnergy.Tasks.G6.Task_G6_" + code
    source = body(g6 / ("Task_G6_" + code + ".lean"), "namespace " + namespace)
    proofs = list(dict.fromkeys(re.findall(r"Batches\.(\w+)\.proof", source)))
    types = []
    for stem in proofs:
        rows = json.loads((g6 / "Batches" / (stem + ".json")).read_text(encoding="utf-8"))["paths"]
        terms = [list(map(int, row)) for row in rows]
        types.append(f"\n    (h_{stem} : BatchComparison .{pot} initial {terms})")
        source = source.replace(f"Batches.{stem}.proof", f"h_{stem}")
    args = " ".join("h_" + stem for stem in proofs)
    if code == "9":
        source = source.replace("private theorem numericalComparison :", "private theorem numericalComparison" + "".join(types) + " :")
        source = source.replace("theorem proof :", "theorem interfaceProof" + "".join(types) + " :")
        source = source.replace("fullDomain_of_numerical numericalComparison", f"fullDomain_of_numerical (numericalComparison {args})")
    else:
        source = source.replace("theorem proof :", "theorem interfaceProof" + "".join(types) + " :")
    parts.append(source)
    audits.append(namespace + ".interfaceProof")

main = body(tasks / "MainTheorems.lean", "namespace FivePointEnergy.Tasks.MainTheorems")
bindings = [
    ("G0.Task_G0_4.proof", "phase", "G0_4"),
    ("G0.Task_G0_1.proof", "geometry", "G0_1"),
    ("G0.Task_G0_2.proof", "contain", "G0_2"),
    ("G0.Task_G0_3.proof", "existsMin", "G0_3"),
    ("G1.Task_G1_10.proof", "tumanov", "G1_10"),
    ("G1.Task_G1_4.closedProof", "interpolation", "G1_4"),
    ("G2.Task_G2_5.proof", "localPositive", "G2_5"),
    ("G3.Task_G3_5.proof", "symmetry", "G3_5"),
    ("G4.Task_G4_2.proof", "firstCritical", "G4_2"),
    ("G4.Task_G4_9.proof", "secondCritical", "G4_9"),
    ("G4.Task_G4_6.closedProof", "thirdCritical", "G4_6"),
    ("G6.Task_G6_5.proof", "calculation", "Calculation"),
    ("G0.Task_G0_N.proof", "containCubic", "G0_N"),
    ("G2.Task_G2_N.proof", "localCubic", "G2_N"),
    ("G6.Task_G6_N.proof", "cubic", "FullDomainComparison .g3"),
    ("G1.Task_G1_N.closedProof", "negativeInterpolation", "G1_N"),
]
for reference, name, _ in bindings:
    main = main.replace(reference, "h_" + name)
main = main.replace("open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G0",
    "open FivePointEnergy.Contracts FivePointEnergy.TaskStatements "
    "G0 G1 G2 G3 G4 G6")
def params(entries):
    return "".join(f"\n    (h_{name} : {kind})" for _, name, kind in entries)
main = main.replace("theorem positive :", "theorem positive" + params(bindings[:12]) + " :")
main = main.replace("theorem negativeAndAuxiliary :", "theorem negativeAndAuxiliary" + params(bindings) + " :")
main = main.replace("positive.1", "(positive " + " ".join("h_" + entry[1] for entry in bindings[:12]) + ").1")
parts.append(main)
audits += ["FivePointEnergy.Tasks.MainTheorems.positive", "FivePointEnergy.Tasks.MainTheorems.negativeAndAuxiliary"]
parts.append("#audit_axioms " + " ".join(audits))
Path(sys.argv[1]).write_text("\n\n".join(parts) + "\n", encoding="utf-8")
