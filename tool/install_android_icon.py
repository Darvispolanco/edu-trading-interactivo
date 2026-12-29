#!/usr/bin/env python3
"""Install EduTrading Interactivo launcher icon into a generated Flutter Android project."""
from pathlib import Path
import shutil
import re

ROOT = Path(__file__).resolve().parents[1]
ANDROID = ROOT / "android" / "app" / "src" / "main" / "res"
ASSETS = ROOT / "assets" / "android_icon"

if not (ROOT / "android" / "app").is_dir():
    raise SystemExit("Android project not found. Run: flutter create --platforms=android .")

targets = {
    "ic_launcher_foreground.xml": ANDROID / "drawable" / "ic_launcher_foreground.xml",
    "ic_launcher_legacy.xml": ANDROID / "mipmap-anydpi" / "ic_launcher.xml",
    "ic_launcher_adaptive.xml": ANDROID / "mipmap-anydpi-v26" / "ic_launcher.xml",
    "ic_launcher_background.xml": ANDROID / "values" / "ic_launcher_background.xml",
}

for source_name, destination in targets.items():
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(ASSETS / source_name, destination)

manifest = ANDROID / "AndroidManifest.xml"
manifest_text = manifest.read_text(encoding="utf-8")
manifest_text, replacements = re.subn(
    r'android:label="[^"]*"',
    'android:label="EduTrading Interactivo"',
    manifest_text,
    count=1,
)
if replacements:
    manifest.write_text(manifest_text, encoding="utf-8")

print("EduTrading Interactivo launcher icon and app label installed.")
