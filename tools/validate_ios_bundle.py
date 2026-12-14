"""Check the compiled v1 device payload, not just its project specification."""
import hashlib
import json
from pathlib import Path
import plistlib
import sys


def verify(app: Path, source: Path) -> None:
    def require(ok, message):
        if not ok:
            raise ValueError(message)

    info = plistlib.loads((app / "Info.plist").read_bytes())
    require(info["CFBundleIdentifier"] == "org.anno.Anno", "Unexpected app identifier")
    require((app / info["CFBundleExecutable"]).stat().st_size > 0, "Missing executable")
    require(set(info.get("UIDeviceFamily", [])) == {1, 2}, "Missing phone or tablet")
    require(info.get("NSLocationWhenInUseUsageDescription", "").strip(), "No GPS disclosure")
    require(not info.get("NSLocationAlwaysAndWhenInUseUsageDescription"), "Unexpected always-on GPS")
    require(any("anno" in u.get("CFBundleURLSchemes", []) for u in info["CFBundleURLTypes"]),
            "Pilgrimage URL scheme absent")
    for key in ("CFBundleIcons", "CFBundleIcons~ipad"):
        primary = info.get(key, {}).get("CFBundlePrimaryIcon", {})
        require(primary.get("CFBundleIconName") == "AppIcon" or primary.get("CFBundleIconFiles"),
                f"No compiled primary icon in {key}")
    require((app / "Assets.car").stat().st_size > 0, "Empty asset catalog")
    privacy = plistlib.loads((app / "PrivacyInfo.xcprivacy").read_bytes())
    require(privacy.get("NSPrivacyTracking") is False, "Tracking not disabled")
    require(any(reason["NSPrivacyAccessedAPIType"] == "NSPrivacyAccessedAPICategoryUserDefaults"
                and "CA92.1" in reason["NSPrivacyAccessedAPITypeReasons"]
                for reason in privacy.get("NSPrivacyAccessedAPITypes", [])), "Missing defaults reason")

    resources = source / "Resources"
    expected = [resources / filename for filename in (
        "anno_unified_2026.json", "flagship_routes_v1.json", "pilgrimage_moments_v1.json",
        "socal_la_vang_exemplar_content_v1.json", "socal_la_vang_physical_markers_v1.json")]
    routes = json.loads(expected[1].read_bytes())["flagship_routes"]
    require(len(routes) == 5, "Unexpected flagship manifest")
    expected.extend(resources / "PilgrimageRoutes" / route["file"] for route in routes)
    for item in expected:
        compiled = app / item.name
        require(hashlib.sha256(compiled.read_bytes()).digest() == hashlib.sha256(item.read_bytes()).digest(),
                f"Modified or wrong bundled data: {item.name}")
    extras = sorted(p.relative_to(app) for p in app.rglob("*.json") if p not in {app / f.name for f in expected})
    require(not extras, f"Unexpected data, sample, or unreviewed fixtures in device product: {extras}")
    require(not list(app.rglob("*.xctest")), "Test bundle in shipping payload")
    print("Verified device product: iPhone+iPad, icons, executable, privacy, location and URL scheme; "
          "10 exact data files, no unreviewed fixture or test bundles")


if __name__ == "__main__":
    verify(Path(sys.argv[1]), Path(__file__).resolve().parents[1] / "Anno")
