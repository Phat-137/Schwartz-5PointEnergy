from pathlib import Path
from tempfile import TemporaryDirectory
import io
import unittest
from unittest.mock import patch
import zipfile

import certify_g6_shards as shards
import verify_final_proof as final
from g6.proof_archive import verify_archive, write_manifest
from g6.proof_imports import LIB, PAIR_INTERVAL_CHECKER, dependency_order, dependency_reader
from g6.proof_imports import guarded_modules, ordinary_support, shared_checkers, source_for, write_archive


ROOT_PROOF = "FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0123020"
NUMERIC = "FivePointEnergy.Tasks.G6.PairBatches.root0_0123020.Data"
HEAD = "a" * 40
REPO = Path(__file__).resolve().parents[1]
FLAT_ROOTS = [
    "FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020",
    "FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120",
]

class G6ProofArchives(unittest.TestCase):
    def setUp(self):
        directory = TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        for file in ("lean-toolchain", "lakefile.toml", "lake-manifest.json"):
            (self.root / file).write_text(file, encoding="utf-8")
        for module, content in ((ROOT_PROOF, f"import {NUMERIC}\n"),
                                (NUMERIC, "theorem prove : True := by decide\n")):
            source = self.root / source_for(module)
            source.parent.mkdir(parents=True, exist_ok=True)
            source.write_text(content, encoding="utf-8")
            self.binary_source(module).parent.mkdir(parents=True, exist_ok=True)
            self.binary_source(module).write_bytes(module.encode("utf-8"))

    def binary_source(self, module):
        return self.root / LIB / source_for(module).with_suffix(".olean")

    def package(self, *, legacy=False):
        output = self.root / "out"
        write_archive(self.root, [NUMERIC, ROOT_PROOF], output)
        parts = ["shard-oleans.tar.gz"]
        if not legacy:
            write_manifest(self.root, output, verified_head=HEAD, source_revision=HEAD,
                           group="one", checks=["G6-7/slice"])
            parts.append("shard-manifest.json")
        buffer = io.BytesIO()
        with zipfile.ZipFile(buffer, "w") as archive:
            for part in parts:
                archive.write(output / part, arcname=part)
        return buffer.getvalue()

    def test_manifest_checks_the_dependency_not_an_unrelated_source(self):
        package = self.package()
        (self.root / "Unrelated.lean").write_text("-- changes nothing\n", encoding="utf-8")
        self.assertEqual(list(verify_archive(package, self.root, {ROOT_PROOF})),
                         [f"{LIB.as_posix()}/{source_for(ROOT_PROOF).with_suffix('.olean').as_posix()}"])
        (self.root / source_for(NUMERIC)).write_text("-- changed\n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Compiled proof input changed"):
            verify_archive(package, self.root, {ROOT_PROOF})

    def test_legacy_archive_requires_explicit_permission(self):
        package = self.package(legacy=True)
        with self.assertRaisesRegex(ValueError, "artifact layout"):
            verify_archive(package, self.root, {NUMERIC})
        self.assertEqual(len(verify_archive(package, self.root, {NUMERIC}, allow_legacy=True)), 1)

    def test_existing_numerical_module_may_not_fall_back_to_lean(self):
        self.assertEqual(guarded_modules(self.root, [ROOT_PROOF, NUMERIC]), {NUMERIC})
        checks = [shards.verify_task.Check(ROOT_PROOF, ROOT_PROOF, (), (), (), ())]
        task = {"slices": [["G6-7", "batch-g5Flat-root0-0123020"]], "artifacts": [{}]}
        with (patch.object(shards, "ROOT", self.root),
              patch.object(shards.verify_task, "g6_slice_checks", return_value=checks),
              patch.object(shards.assembly, "git", side_effect=[HEAD, ""]),
              patch.object(shards, "restore_inputs", return_value=set()),
              patch.object(shards.assembly, "lake") as lean):
            with self.assertRaisesRegex(ValueError, "existing numerical proofs are unavailable"):
                shards.build("one", task, HEAD, self.root, check_only=False)
            lean.assert_not_called()

    def test_final_assembly_restores_dependent_data_but_builds_runnable_support(self):
        dependencies = {PAIR_INTERVAL_CHECKER: [], NUMERIC: [PAIR_INTERVAL_CHECKER], ROOT_PROOF: [NUMERIC]}
        with (patch.dict(final.os.environ),
              patch.object(final, "restore_inputs", return_value={NUMERIC, ROOT_PROOF}) as restore,
              patch.object(final.assembly, "lake") as lean):
            final.build_from_archives(list(dependencies), {NUMERIC}, {}, dependencies.__getitem__, set())
            restore.assert_called_once_with({}, {NUMERIC, ROOT_PROOF})
            lean.assert_called_once_with("build", f"+{PAIR_INTERVAL_CHECKER}:olean")

    def test_final_assembly_refuses_missing_guarded_inputs_before_elaboration(self):
        dependencies = {NUMERIC: [], ROOT_PROOF: [NUMERIC]}
        with (patch.object(final, "restore_inputs", return_value={ROOT_PROOF}),
              patch.object(final.assembly, "lake") as lean):
            with self.assertRaisesRegex(ValueError, "Missing 1 archived numerical modules"):
                final.build_from_archives(list(dependencies), {NUMERIC}, {}, dependencies.__getitem__, set())
            lean.assert_not_called()

    def test_reviewed_root_checkers_build_without_numbered_proofs(self):
        for stem in FLAT_ROOTS:
            with self.subTest(root=stem):
                shape = stem + ".ShapeReplay"
                imports = dependency_reader(REPO)
                ordered = dependency_order(REPO, [stem], imports)
                approved = shared_checkers(REPO, ordered)
                guarded = guarded_modules(REPO, ordered, approved)
                support = ordinary_support(ordered, imports, approved)
                self.assertEqual(approved, {shape, PAIR_INTERVAL_CHECKER})
                self.assertTrue(approved <= support)
                self.assertIn(stem + ".DualBatch013", guarded)
                self.assertFalse(support & guarded)
                self.assertNotIn(stem + ".Data", support)

    def test_checker_name_does_not_allow_modified_proof_source(self):
        for module in (FLAT_ROOTS[0] + ".ShapeReplay", PAIR_INTERVAL_CHECKER):
            with self.subTest(module=module):
                source = self.root / source_for(module)
                source.parent.mkdir(parents=True, exist_ok=True)
                approved = (REPO / source_for(module)).read_text(encoding="utf-8")
                source.write_text(approved, encoding="utf-8")
                self.assertEqual(shared_checkers(self.root, [module]), {module})
                source.write_text(approved + "\nexample : (2 : ℚ) ^ 8 = 256 := by norm_num\n", encoding="utf-8")
                self.assertEqual(shared_checkers(self.root, [module]), set())
                self.assertEqual(guarded_modules(self.root, [module]), {module})

    def test_even_an_approved_checker_cannot_pull_in_archived_proof(self):
        module = FLAT_ROOTS[0] + ".ShapeReplay"
        self.assertEqual(ordinary_support([NUMERIC, module], {NUMERIC: [], module: [NUMERIC]}.__getitem__,
                                          {module}), set())


if __name__ == "__main__":
    unittest.main()
