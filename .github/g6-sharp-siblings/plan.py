"""Plan a bounded witness run or resume an assembly with checked witnesses."""
from pathlib import Path
import json
import re
import sys

data = json.loads(Path(__file__).with_name("roots.json").read_text(encoding="utf-8"))
selection, separator, old_run = sys.argv[1].partition("@")
if selection not in ("0133131",):
    raise SystemExit("Select 0133131")
if separator and not re.fullmatch(r"[1-9][0-9]{5,15}", old_run):
    raise SystemExit("The previous witness run must be its numeric run ID")
roots = selection.split("+")
witnesses = [{"root": root, "group": group} for root in roots
             for group in range((len(data[root]["ids"]) - len(data[root]["reused"]) + 4) // 5)]
print("witnesses=" + json.dumps({"include": witnesses}, separators=(",", ":")))
print("roots=" + json.dumps({"root": roots}, separators=(",", ":")))
print("reuse=" + (old_run or "current"))
print("final=" + ("yes" if separator or selection == "0133131" else "no"))
