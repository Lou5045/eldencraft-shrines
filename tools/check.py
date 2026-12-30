"""Checks every command against the Minecraft 1.21 command set, and that every function called exists.
Run: python tools/check.py"""
import json, pathlib, re, sys
from beet import Function
from mecha import Mecha
ROOT = pathlib.Path(__file__).resolve().parent.parent
FN = ROOT / "datapack/data/eldencraft/function"
mecha, bad = Mecha(version="1.21"), 0
files = sorted(FN.rglob("*.mcfunction"))
def problem(where, text):
    global bad
    bad += 1
    print(f"{where}: {text}")
for f in files:
    for i, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
        where = f"{f.relative_to(FN)}:{i}"
        try:
            mecha.parse(Function([line.strip()]))
        except Exception as e:
            problem(where, str(e).splitlines()[0])
        if re.search(r"data modify .*\\u[0-9a-f]{4}", line):
            problem(where, "Minecraft cannot read \\u escapes here, use the real character")
        if line.startswith("#"):
            continue
        for name in re.findall(r"function eldencraft:([\w/]+)(?=\s|$)", line):
            if not (FN / f"{name}.mcfunction").exists():
                problem(where, f"calls missing function {name}")
for tag in (ROOT / "datapack/data").rglob("tags/function/*.json"):
    for v in json.loads(tag.read_text())["values"]:
        if not (FN / f"{v.split(':')[1]}.mcfunction").exists():
            problem(tag.name, f"lists missing function {v}")
for j in (ROOT / "resourcepack").rglob("*.json"):
    json.loads(j.read_text())
print(f"{len(files)} functions checked, {bad} problems")
sys.exit(bool(bad))
