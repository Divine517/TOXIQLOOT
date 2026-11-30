"""Build the WowUp/GitHub release ZIP: <out>/TOXIQLOOT-v<version>-forever.zip with root folder TOXIQLOOT/.

Contents: both TOCs, every file the TOC loads, Media/, LICENSE, COPYING, README.md, THIRD_PARTY.md, licenses/.
Never overwrites an existing ZIP. Writes a manifest (path, bytes, sha256) next to the ZIP.
Usage: py tools/build_release_zip_2026_11_23.py [out_dir]
"""
import hashlib
import json
import pathlib
import re
import sys
import zipfile

root = pathlib.Path(__file__).resolve().parents[1]
out_dir = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else root / "dist"

TOCS = ["TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"]
EXTRA_FILES = ["LICENSE", "COPYING", "README.md", "THIRD_PARTY.md"]
EXTRA_DIRS = ["Media", "licenses"]


def toc_meta(text, key):
    m = re.search(r"^## " + re.escape(key) + r":\s*(.+?)\s*$", text, re.M)
    return m.group(1) if m else None


def toc_files(text):
    files = []
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        files.append(line.replace("\\", "/"))
    return files


texts = {t: (root / t).read_text(encoding="utf-8") for t in TOCS}
if texts[TOCS[0]] != texts[TOCS[1]]:
    sys.exit("FAIL: TOXIQLOOT.toc und TOXIQLOOT_Forever.toc unterscheiden sich")
version = toc_meta(texts[TOCS[0]], "Version")
if not version or not re.fullmatch(r"\d+\.\d+\.\d+", version):
    sys.exit(f"FAIL: TOC-Version ungueltig: {version!r}")

rel = list(TOCS) + toc_files(texts[TOCS[0]]) + EXTRA_FILES
for d in EXTRA_DIRS:
    rel += sorted(p.relative_to(root).as_posix() for p in (root / d).rglob("*") if p.is_file())

missing = [r for r in rel if not (root / r).is_file()]
if missing:
    sys.exit("FAIL: fehlende Dateien:\n" + "\n".join(missing))
dupes = sorted({r for r in rel if rel.count(r) > 1})
if dupes:
    sys.exit("FAIL: doppelte Eintraege: " + ", ".join(dupes))

out_dir.mkdir(parents=True, exist_ok=True)
zip_path = out_dir / f"TOXIQLOOT-v{version}-forever.zip"
if zip_path.exists():
    sys.exit(f"FAIL: {zip_path} existiert bereits (nicht ueberschrieben)")

manifest = []
with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    z.writestr(zipfile.ZipInfo("TOXIQLOOT/"), "")
    for r in rel:
        data = (root / r).read_bytes()
        z.writestr("TOXIQLOOT/" + r, data, compress_type=zipfile.ZIP_DEFLATED)
        manifest.append({"path": "TOXIQLOOT/" + r, "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()})

zip_bytes = zip_path.stat().st_size
summary = {
    "zip": zip_path.name,
    "version": version,
    "zipBytes": zip_bytes,
    "zipSha256": hashlib.sha256(zip_path.read_bytes()).hexdigest(),
    "files": len(manifest),
    "uncompressedBytes": sum(m["bytes"] for m in manifest),
    "tocLoadedFiles": len(toc_files(texts[TOCS[0]])),
    "entries": manifest,
}
(out_dir / f"TOXIQLOOT-v{version}-forever.manifest.json").write_text(json.dumps(summary, indent=1), encoding="utf-8")
print(f"OK {zip_path} | {len(manifest)} Dateien | ZIP {zip_bytes} B | entpackt {summary['uncompressedBytes']} B | sha256 {summary['zipSha256']}")
