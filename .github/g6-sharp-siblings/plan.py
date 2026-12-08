"""Plan a bounded witness run or resume an assembly with checked witnesses."""
from pathlib import Path
import json
import re
import sys

data = json.loads(Path(__file__).with_name("roots.json").read_text(encoding="utf-8"))
selection, separator, old_run = sys.argv[1].partition("@")
if selection not in ("0023131", "1133020+1133120", "1133020", "1133120"):
    raise SystemExit("Select 0023131 or either/both 113 roots")
if separator and not re.fullmatch(r"[1-9][0-9]{5,15}", old_run):
    raise SystemExit("The previous witness run must be its numeric run ID")
roots = selection.split("+")
witnesses = [{"root": root, "group": group} for root in roots
             for group in range((len(data[root]["ids"]) - len(data[root]["reused"]) + 7) // 8)]
print("witnesses=" + json.dumps({"include": witnesses}, separators=(",", ":")))
print("roots=" + json.dumps({"root": roots}, separators=(",", ":")))
print("reuse=" + (old_run or "current"))
print("final=" + ("yes" if separator or selection == "0023131" else "no"))
