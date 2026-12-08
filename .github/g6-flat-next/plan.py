"""Plan a bounded witness run or resume an assembly with checked witnesses."""
from pathlib import Path
import json
import re
import sys

data = json.loads(Path(__file__).with_name("roots.json").read_text(encoding="utf-8"))
selection, separator, old_run = sys.argv[1].partition("@")
if selection not in ("1022031+1133120", "1022031", "1133120"):
    raise SystemExit("Select 1022031, 1133120 or both flat roots")
if separator and not re.fullmatch(r"[1-9][0-9]{5,15}", old_run):
    raise SystemExit("The previous witness run must be its numeric run ID")
roots = selection.split("+")
witnesses = [{"root": root, "group": group} for root in roots
             for group in range((len(data[root]["ids"]) + 7) // 8)]
print("witnesses=" + json.dumps({"include": witnesses}, separators=(",", ":")))
print("roots=" + json.dumps({"root": roots}, separators=(",", ":")))
print("reuse=" + (old_run or "current"))
print("final=" + "yes")
