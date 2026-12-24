"""Assemble every NASM exercise without executing any generated binaries."""
from pathlib import Path
import argparse
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--nasm", default="nasm", help="NASM executable")
    parser.add_argument("--output", type=Path, default=ROOT / "build")
    args = parser.parse_args()
    nasm = shutil.which(args.nasm)
    if not nasm:
        parser.error("NASM not found. Install NASM or pass --nasm.")
    files = sorted((ROOT / "examples").rglob("*.asm"))
    if not files:
        parser.error("No assembly exercise files found.")
    failed = 0
    for source in files:
        target = args.output / source.relative_to(ROOT / "examples").with_suffix(".com")
        target.parent.mkdir(parents=True, exist_ok=True)
        result = subprocess.run([nasm, "-f", "bin", str(source), "-o", str(target)],
                                capture_output=True, text=True)
        if result.returncode:
            failed += 1
            print(f"FAIL {source.relative_to(ROOT)}: {result.stderr.strip()}", file=sys.stderr)
        else:
            print(f"OK   {source.relative_to(ROOT)}")
    print(f"{len(files)-failed}/{len(files)} assembled; {failed} failed.")
    return bool(failed)

if __name__ == "__main__":
    raise SystemExit(main())
