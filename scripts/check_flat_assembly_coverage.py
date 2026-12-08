from pathlib import Path
import argparse
import re
import subprocess
import tempfile

def main():
    cli = argparse.ArgumentParser()
    cli.add_argument("head")
    args = cli.parse_args()
    if not re.fullmatch("[a-f0-9]{40}",args.head):
        raise ValueError("Expected a pinned PR revision")
    source = "FivePointEnergy/Tasks/G6/Task_G6_7.lean"
    payload = subprocess.check_output(["git","show",f"{args.head}:{source}"]).decode("utf-8")
    text, imports = re.subn(r"^import FivePointEnergy\.Tasks\.G6\.Batches\.[^\n]+\n", "", payload, flags=re.M)
    if imports != 52:
        raise ValueError(f"Expected 52 audited batches, got {imports}")
    text = text.replace("import FivePointEnergy.Tasks.G6.Regional", "import FivePointEnergy.Tasks.G6.Regional\nimport Verification.AxiomAudit")
    text = text.replace("import FivePointEnergy.Tasks.G6.Batch\n", "public import FivePointEnergy.Tasks.G6.Batch\n")
    text = text.replace("private def numericalPaths", "@[expose] public def numericalPaths")
    begin = text.index("private theorem numericalComparison")
    end = text.index("private def checkLeaves ",begin)
    text = text[:begin] + text[end:]
    text = text.replace("(hc : checkLeaves r preliminaryPartition r.root id = true) : RetainedComparisons",
        "(numericalComparison : BatchComparison .g5Flat initial numericalPaths)\n    (hc : checkLeaves r preliminaryPartition r.root id = true) : RetainedComparisons")
    text = text.replace("public theorem proof : FullDomainComparison .g5Flat :=",
        "public theorem proof (numericalComparison : BatchComparison .g5Flat initial numericalPaths) :\n    FullDomainComparison .g5Flat :=")
    text = text.replace("retained_of_covers rfl covers_", "retained_of_covers rfl numericalComparison covers_")
    text += "\n#audit_axioms FivePointEnergy.Tasks.G6.Task_G6_7.proof\n"
    with tempfile.TemporaryDirectory() as directory:
        file = Path(directory) / "G6FlatAssemblyCoverage.lean"
        file.write_text(text,encoding="utf-8")
        subprocess.run(["lake","env","lean",str(file)],check=True)
    print("Conditional assembly coverage, result type and transitive axioms passed. Root comparison proofs were inputs.")

if __name__ == "__main__":
    main()
