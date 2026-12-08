"""Smoke tests for certificate source binding and exact dual acceptance."""

from fractions import Fraction
from pathlib import Path
import tempfile
import unittest

from pinned_source import replay_digest, tree_digest, verify_fingerprint
from search_compact import require_witness, source_records


class SearchSmokeTest(unittest.TestCase):
    def test_structured_tree_and_source_binding(self):
        with tempfile.TemporaryDirectory() as temp:
            folder = Path(temp) / "g3_root0_1023031"
            folder.mkdir()
            base = folder / "Base.lean"
            base.write_text("definition", encoding="utf-8")
            folder.with_suffix(".json").write_text(
                '{"leaf_counts":[2]}', encoding="utf-8"
            )
            replay = folder / "Replay001.lean"
            replay.write_text(
                "theorem part0 : StrictOnBlock .g3 (boxAt []) :=\n"
                "  sound _ (.split 0 (.leaf) (.leaf)) (by decide +kernel)\n",
                encoding="utf-8",
            )
            addresses, leaf_count, files = source_records(folder, "g3")
            self.assertEqual((addresses, leaf_count), ({(): 2}, 2))
            entry = {
                "sourceLeafCount": leaf_count,
                "filesHash": replay_digest(files),
                "treeHash": tree_digest(folder, files),
            }
            verify_fingerprint(folder, files, entry, leaf_count)
            replay.write_bytes(
                replay.read_bytes().replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
            )
            verify_fingerprint(folder, files, entry, leaf_count)
            base.write_text("different cutoff", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Base or roster"):
                verify_fingerprint(folder, files, entry, leaf_count)
            replay.write_text("different proof", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Replay bytes"):
                verify_fingerprint(folder, files, entry, leaf_count)

    def test_accepts_only_exact_positive_witness(self):
        label = ("tangent", 0)
        rows = [(label, {10: Fraction(1)}, Fraction(2))]
        bounds = [(Fraction(0), Fraction(4))] * 50
        good = {"witness": [[list(label), "1"]], "margin": "1"}
        require_witness(rows, bounds, good, Fraction(1))
        with self.assertRaisesRegex(ValueError, "Incorrect strict rational margin"):
            require_witness(rows, bounds, {**good, "margin": "2"}, Fraction(1))
        with self.assertRaisesRegex(ValueError, "Incorrect strict rational margin"):
            require_witness(rows, bounds, {"witness": [], "margin": "0"}, Fraction(1))
        with self.assertRaisesRegex(ValueError, "positive"):
            require_witness(
                rows, bounds, {"witness": [[label, "-1"]], "margin": "1"}, Fraction(1)
            )


if __name__ == "__main__":
    unittest.main()
