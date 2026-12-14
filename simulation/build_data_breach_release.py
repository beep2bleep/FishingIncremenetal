"""Export and validate both Data Breach depots; preserve project settings.

Usage: python simulation/build_data_breach_release.py
"""
from pathlib import Path
import hashlib
import json
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / "FeedingABlackHoldGame"
GODOT = Path.home() / "Downloads/Godot_v4.6.3-stable_win64.exe/Godot_v4.6.3-stable_win64_console.exe"
OUT = ROOT / "Build - Data Breach/Review feedback v1.3.2"
OUT.mkdir(exist_ok=True)
CONFIG = PROJECT / "project.godot"
ORIGINAL = CONFIG.read_bytes()
manifest = {"source_base_commit": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(), "source_dirty": bool(subprocess.check_output(["git", "status", "--porcelain"], cwd=ROOT, text=True).strip()), "build": "v1.3.2-review.1", "exports": []}
try:
    for demo in (False, True):
        kind = "demo" if demo else "full"
        app_id = 4671300 if demo else 4671270
        directory = OUT / kind
        directory.mkdir(exist_ok=True)
        exe = directory / ("Data Breach Inc. Demo.exe" if demo else "Data Breach Inc.exe")
        config = ORIGINAL.decode("utf-8").replace("\r\n", "\n").replace('Demo=false', 'Demo=true' if demo else 'Demo=false')
        config = config.replace('initialization/app_id=4671270', f'initialization/app_id={app_id}')
        CONFIG.write_text(config, encoding="utf-8")
        log_path = OUT / f"{kind}_export.log"
        with log_path.open("w", encoding="utf-8") as log:
            result = subprocess.run([str(GODOT), "--headless", "--path", str(PROJECT), "--export-release", "Windows Desktop", str(exe)], stdout=log, stderr=subprocess.STDOUT)
        if result.returncode:
            raise RuntimeError(f"{kind} export failed; inspect {log_path}")
        export_log = log_path.read_text(encoding="utf-8")
        if "SCRIPT ERROR" in export_log or "Parse Error" in export_log:
            raise RuntimeError(f"{kind} export contains script errors")
        wrapper = exe.with_name(exe.stem + ".console.exe")
        command = [str(wrapper if wrapper.exists() else exe), "--headless", "--", "--verify-build", "--disable-analytics", f"--expected-{kind}"]
        with (OUT / f"{kind}_smoke.log").open("w", encoding="utf-8") as log:
            result = subprocess.run(command, cwd=directory, stdout=log, stderr=subprocess.STDOUT, timeout=90)
        smoke = (OUT / f"{kind}_smoke.log").read_text(encoding="utf-8")
        if result.returncode or "DATA_BREACH_RELEASE_PROBE_PASS" not in smoke or "SCRIPT ERROR" in smoke:
            raise RuntimeError(f"{kind} exported smoke test failed; inspect {OUT / (kind + '_smoke.log')}")
        archive = OUT / f"DataBreach_{kind}_v1.3.2.zip"
        with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as output:
            for path in sorted(directory.rglob("*")):
                if path.is_file():
                    output.write(path, path.relative_to(directory))
        manifest["exports"].append({"kind": kind, "app_id": app_id, "archive": str(archive), "sha256": hashlib.sha256(archive.read_bytes()).hexdigest(), "bytes": archive.stat().st_size})
        print(f"Exported, validated and zipped {kind}: {archive}", flush=True)
finally:
    CONFIG.write_bytes(ORIGINAL)
(OUT / "release_manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")
print("Both depots ready", flush=True)
