"""Check independently the numerical inputs, the analytical proof, or their closure."""
from argparse import ArgumentParser
import json
import os
from pathlib import Path

import certify_g6_assembly as assembly
from certify_g6_shards import ARTIFACT_DIGEST, REPOSITORY, restore_inputs
from g6.proof_archive import REVISION, write_manifest
from g6.proof_imports import (LIB, certificate_module, dependency_order, dependency_reader,
                              guarded_modules, source_for, write_archive)
import verify_task

ROOT = assembly.ROOT
TASKS = "FivePointEnergy.Tasks"
STATEMENTS = "FivePointEnergy.TaskStatements"
CONTRACTS = "FivePointEnergy.Contracts"
ANALYTICAL = f"{TASKS}.AnalyticalTheorems"
FINAL = f"{TASKS}.MainTheorems"
PHASE = f"{STATEMENTS}.G0.AuxiliaryComparisons ∧ {CONTRACTS}.PhaseTransition ∧ {CONTRACTS}.UpperEndpoint"
NEGATIVE = f"{STATEMENTS}.G0.G0_N_A"

POTENTIALS = {"G6-6": "g4", "G6-7": "g5Flat", "G6-8": "g6", "G6-9": "g10Sharp",
              "G6-10": "g10SharpSharp", "G6-N": "g3"}
SMALL_GROUPS = {
    "interpolation": (("G1-4", "closedProof"), ("G1-N", "closedProof")),
    "local": (("G2-5", "proof"), ("G2-N", "proof")),
    "critical": (("G4-2", "proof"), ("G4-9", "proof"), ("G4-6", "closedProof")),
}
GROUPS = {
    **{group: ((group, "proof"),) for group in POTENTIALS},
    **SMALL_GROUPS,
}


def comparison(potential):
    return f"{STATEMENTS}.G6.FullDomainComparison .{potential}"


def check(module, declaration, expected=None, spec=None):
    return verify_task.Check(module, f"{module}.{declaration}", (spec,) if spec else (),
                             (expected,) if expected else (), ())


def numerical_checks(group):
    for task, declaration in GROUPS[group]:
        group_name = task.split("-")[0]
        module = verify_task.task_module(task)
        expected = (comparison(POTENTIALS[task]) if task in POTENTIALS
                    else f"{STATEMENTS}.{group_name}.{task.replace('-', '_')}")
        yield check(module, declaration, expected, f"{STATEMENTS}.{group_name}")
        if task == "G6-10":
            yield check(module, "energy_gt_14363")
            box = f"{TASKS}.G6.Batches.g10SharpSharp_root0_0023131"
            bound = f"∀ {{p q : ℝ}}, 0 ≤ p → p ≤ 5 / 12 → 0 ≤ q → q ≤ 3 / 4 → 14363 < {box}.heightModel p q"
            yield verify_task.Check(f"{box}.TwoVariables", f"{box}.heightModel_gt_14363", (), (bound,), ())
        elif task in POTENTIALS:
            cert = f"{TASKS}.G6.BatchComparison .{POTENTIALS[task]} FivePointEnergy.G6.initial"
            condition = (f"∀ paths ∈ {module}.cubicBatches, {cert} paths" if task == "G6-N"
                         else f"{cert} {module}.numericalPaths")
            yield verify_task.Check(f"{module}.Certificate", f"{module}.numericalComparison", (),
                                    (condition,), ())


def main_checks(part):
    spec = f"{STATEMENTS}.G0"
    positive = verify_task.Check(f"{FINAL}.Positive", f"{FINAL}.positive", (spec,), (PHASE,), ())
    checks = [positive,
              check(f"{TASKS}.G6.Task_G6_5", "proof", f"{CONTRACTS}.Calculation", f"{STATEMENTS}.G6"),
              check(f"{TASKS}.G0.Task_G0_P", "proof", f"{STATEMENTS}.G0.G0_P", spec)]
    if part == "full":
        checks.append(verify_task.Check(FINAL, f"{FINAL}.negativeAndAuxiliary", (spec,), (NEGATIVE,), ()))
    return checks


def analytical_checks():
    positive_inputs = [f"{CONTRACTS}.{name}"
                       for name in ("Interpolation", "LocalAnalysis", "CriticalI", "CriticalII", "CriticalIII")]
    positive_inputs += [comparison(pot) for task, pot in POTENTIALS.items() if task != "G6-N"]
    negative_inputs = [f"{STATEMENTS}.G2.G2_N", f"{STATEMENTS}.G1.G1_N",
                       f"{STATEMENTS}.G0.AuxiliaryComparisons", comparison("g3")]
    return [
        check(ANALYTICAL, "positive_from_comparisons", " → ".join(positive_inputs + [f"({PHASE})"])),
        check(ANALYTICAL, "negative_and_auxiliary_from_comparisons", " → ".join(negative_inputs + [NEGATIVE])),
    ]


def coverage_checks():
    names = [
        ("OrdinaryCoverage", f"Task_G6_{n}.fullDomain_of_numerical") for n in (6, 7, 8)
    ]
    names += [("Task_G6_9.Coverage", "Task_G6_9.fullDomain_of_numerical"),
              ("Task_G6_N.Coverage", "Task_G6_N.fullDomain_of_batches"),
              ("Task_G6_10.Coverage", "Task_G6_10.Coverage.fullDomain_of_four_shards")]
    return [
        verify_task.Check(f"{TASKS}.G6.{module}", f"{TASKS}.G6.{declaration}", (), (), ())
        for module, declaration in names
    ]


def load_plan(path):
    if path is None:
        return {"artifacts": []}
    plan = json.loads(path.read_text(encoding="utf-8-sig"))
    for artifact in plan["artifacts"]:
        if (not REPOSITORY.fullmatch(artifact["repository"])
                or type(artifact["id"]) is not int or artifact["id"] <= 0
                or not ARTIFACT_DIGEST.fullmatch(artifact["digest"])):
            raise ValueError("Expected an artifact with repository, positive id and a pinned SHA-256")
        if "legacy_source" in artifact and not REVISION.fullmatch(artifact["legacy_source"]):
            raise ValueError("Expected a complete source SHA for a legacy archive")
    return plan


def check_dependencies(imports):
    analytical_modules = set(dependency_order(ROOT, [ANALYTICAL], imports))
    numerical_modules = {
        item.module for group in GROUPS for item in numerical_checks(group)
    }
    if ANALYTICAL not in analytical_modules:
        raise ValueError(f"Missing {ANALYTICAL}")
    unexpected = (analytical_modules & numerical_modules) | {
        module for module in analytical_modules if certificate_module(module)
    }
    if unexpected:
        raise ValueError(f"The analytical proof imports numerical deliveries: {sorted(unexpected)}")
    return analytical_modules


def numerical_dependencies(modules, analytical_modules, imports):
    small_targets = [item.module for group in SMALL_GROUPS for item in numerical_checks(group)]
    small = set(dependency_order(ROOT, small_targets, imports)) - analytical_modules
    return guarded_modules(ROOT, modules) | (small & set(modules))


def changed_modules(modules, imports, baseline):
    paths = set(assembly.git("diff", "--name-only", baseline, "HEAD").splitlines())
    changed = set()
    if paths.intersection({"lean-toolchain", "lakefile.toml", "lake-manifest.json"}):
        return set(modules)
    for module in modules:
        if source_for(module).as_posix() in paths or any(dep in changed for dep in imports(module)):
            changed.add(module)
    return changed


def replay_dependents(modules, required, imports):
    dependent = set(required)
    for module in modules:
        if any(dep in dependent for dep in imports(module)):
            dependent.add(module)
    return dependent


def build_from_archives(modules, required, plan, imports, changed):
    fresh = required & changed
    # A sealed domain can contain reassembled Data/root modules whose imports were
    # made explicit to match independently compiled Replay shards.
    direct = replay_dependents(modules, required, imports)
    optional = {module for module in direct if certificate_module(module)} - changed
    restored = restore_inputs(plan, (required - fresh) | optional)
    missing = sorted(required - fresh - restored)
    if missing:
        raise ValueError(f"Missing {len(missing)} archived numerical modules. First 20: {missing[:20]}")
    os.environ.pop("GH_TOKEN", None)
    # Lake must not traverse a restored proof's dependencies or re-elaborate it.
    support = set(modules) - direct
    ends = support - {dep for mod in support for dep in imports(mod)}
    if ends:
        assembly.lake("build", *(f"+{module}:olean" for module in sorted(ends)))
    for module in modules:
        if module in direct and module not in restored:
            source = source_for(module)
            dest = (LIB / source.relative_to("Vendor") if module.startswith("SphericalGeometry.") else LIB / source)
            dest = dest.with_suffix(".olean")
            (ROOT / dest).parent.mkdir(parents=True, exist_ok=True)
            assembly.lake("env", "lean", "-DautoImplicit=false", "-o", str(dest), str(source))
    print(f"Reused {len(restored & required)} compiled numerical modules and "
          f"{len(restored - required)} archived supporting modules; rebuilt {len(fresh)} changed numerical modules.",
          flush=True)


def run(args):
    imports = dependency_reader(ROOT)
    analytical_modules = check_dependencies(imports)
    if args.mode == "analytical":
        checks = analytical_checks() + coverage_checks()
    elif args.slice:
        checks = verify_task.g6_slice_checks(args.group, args.slice)
    elif args.group:
        checks = list(numerical_checks(args.group))
    else:
        checks = main_checks(args.part)
    targets = verify_task.required_modules(checks)
    modules = dependency_order(ROOT, targets, imports)
    missing_targets = set(targets) - set(modules)
    if missing_targets:
        raise ValueError(f"Missing Lean sources: {sorted(missing_targets)}")
    required = numerical_dependencies(modules, analytical_modules, imports)
    if args.mode == "inventory":
        print(json.dumps(sorted(required), indent=2))
        return
    if args.mode == "analytical":
        unexpected = {module for module in modules if certificate_module(module)}
        if unexpected:
            raise ValueError(f"Analytical coverage imports concrete certificates: {sorted(unexpected)}")
    if args.mode == "analytical" or args.source:
        assembly.lake("build", *(f"+{module}:olean" for module in targets))
    else:
        changed = changed_modules(modules, imports, args.refresh_from) if args.refresh_from else set()
        build_from_archives(modules, required, load_plan(args.plan), imports, changed)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    if args.output:
        revision = assembly.git("rev-parse", "HEAD")
        write_archive(ROOT, required | {item.module for item in checks}, args.output)
        write_manifest(ROOT, args.output, verified_head=revision, source_revision=revision,
                       group=args.slice or args.group, checks=[item.declaration for item in checks])


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("analytical", "numerical", "assemble", "inventory"))
    parser.add_argument("--part", choices=("positive", "full"), default="full",
                        help="Limit final assembly or its inventory to the positive phase theorem")
    parser.add_argument("--group", choices=GROUPS)
    parser.add_argument("--slice", help="Only check this registered G6 root or batch")
    parser.add_argument("--source", action="store_true", help="Independently replay one numerical group from source")
    parser.add_argument("--plan", type=Path, help="JSON plan of checked proof archives")
    parser.add_argument("--refresh-from", help="In a numerical group, rebuild only inputs affected since this SHA")
    parser.add_argument("--output", type=Path, help="Export an archive and its input hashes after acceptance")
    args = parser.parse_args()
    if args.part != "full" and (args.mode not in ("assemble", "inventory") or args.group):
        parser.error("--part is available only for final assembly and its inventory")
    if args.mode == "numerical" and not args.group:
        parser.error("--group is required in numerical mode")
    if args.group and args.mode not in ("numerical", "inventory"):
        parser.error("--group is available in numerical and inventory modes")
    if args.slice and args.group not in POTENTIALS:
        parser.error("--slice requires a G6 numerical group")
    if args.source and (args.mode != "numerical" or args.plan):
        parser.error("--source is for one numerical group with no archive plan")
    if args.refresh_from and (args.mode != "numerical" or not args.plan or not REVISION.fullmatch(args.refresh_from)):
        parser.error("--refresh-from requires a numerical group, an archive plan and a full Git commit SHA")
    if args.output and args.mode != "numerical":
        parser.error("--output is reserved for checked numerical groups")
    run(args)


if __name__ == "__main__":
    main()
