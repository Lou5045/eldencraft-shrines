"""Zips the two packs into dist/. Run: python tools/build.py"""
import pathlib, zipfile
ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "dist"
OUT.mkdir(exist_ok=True)
for folder, name in (("datapack", "eldencraft_shrines_data.zip"), ("resourcepack", "eldencraft_shrines_resources.zip")):
    src = ROOT / folder
    with zipfile.ZipFile(OUT / name, "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(src.rglob("*")):
            if f.is_file() and f.name != ".DS_Store":
                z.write(f, f.relative_to(src))
    print("built", OUT / name)
