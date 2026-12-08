"""Check the phase-deduction interface without importing numerical deliveries."""

import subprocess

from g6.proof_imports import certificate_module, dependency_order
import verify_task


TASKS = "FivePointEnergy.Tasks"
STATEMENTS = "FivePointEnergy.TaskStatements"
CONTRACTS = "FivePointEnergy.Contracts"
ANALYTICAL = f"{TASKS}.AnalyticalTheorems"
PHASE = f"{STATEMENTS}.G0.AuxiliaryComparisons ∧ {CONTRACTS}.PhaseTransition ∧ {CONTRACTS}.UpperEndpoint"
NEGATIVE = f"{STATEMENTS}.G0.G0_N_A"
POSITIVE_POTENTIALS = ("g4", "g5Flat", "g6", "g10Sharp", "g10SharpSharp")
NUMERICAL_TASKS = (
    "G1.Task_G1_4", "G1.Task_G1_N", "G2.Task_G2_5", "G2.Task_G2_N",
    "G4.Task_G4_2", "G4.Task_G4_9", "G4.Task_G4_6", "G4.Task_G4_10",
    "G6.Task_G6_6", "G6.Task_G6_7", "G6.Task_G6_8", "G6.Task_G6_9",
    "G6.Task_G6_10", "G6.Task_G6_N",
)


def comparison(potential):
    return f"{STATEMENTS}.G6.FullDomainComparison .{potential}"


def analytical_checks():
    positive_inputs = [f"{CONTRACTS}.{name}"
                       for name in ("Interpolation", "LocalAnalysis", "CriticalI", "CriticalII", "CriticalIII")]
    positive_inputs += [comparison(potential) for potential in POSITIVE_POTENTIALS]
    negative_inputs = [f"{STATEMENTS}.G2.G2_N", f"{STATEMENTS}.G1.G1_N",
                       f"{STATEMENTS}.G0.AuxiliaryComparisons", comparison("g3")]
    return [
        verify_task.Check(ANALYTICAL, f"{ANALYTICAL}.positive_from_comparisons", (),
                          (" → ".join(positive_inputs + [f"({PHASE})"]),), ()),
        verify_task.Check(ANALYTICAL, f"{ANALYTICAL}.negative_and_auxiliary_from_comparisons", (),
                          (" → ".join(negative_inputs + [NEGATIVE]),), ()),
    ]


def analytical_dependencies(root, imports=None):
    modules = set(dependency_order(root, [ANALYTICAL], imports))
    if ANALYTICAL not in modules:
        raise ValueError(f"Missing {ANALYTICAL}")
    numerical = {f"{TASKS}.{name}" for name in NUMERICAL_TASKS}
    unexpected = (modules & numerical) | {module for module in modules if certificate_module(module)}
    if unexpected:
        raise ValueError(f"Analytical interface imports numerical deliveries: {sorted(unexpected)}")
    return modules


def main():
    analytical_dependencies(verify_task.ROOT)
    checks = analytical_checks()
    lake = verify_task.find_lake()
    targets = verify_task.required_modules(checks)
    subprocess.run([lake, "build", *(f"+{module}:olean" for module in targets)],
                   cwd=verify_task.ROOT, check=True)
    verify_task.run_lean(lake, verify_task.lean_source(checks))


if __name__ == "__main__":
    main()
