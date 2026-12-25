#!/usr/bin/env python3
"""Download Microsoft's PlayFab Party SDK into the places GMPlayFabParty expects.

The Party SDK is Microsoft's (PlayFab terms of service), so this repository doesn't carry it. This script downloads
the exact packages the extension was built and tested with, from Microsoft's own servers (NuGet and the
PlayFab/PlayFabParty GitHub releases). It checks every download and every file it writes against a SHA-256 hash.

    python tools/fetch_party_sdk.py                    # every platform (about 177 MB of downloads)
    python tools/fetch_party_sdk.py --only windows mac
    python tools/fetch_party_sdk.py --check            # only check the files already in place

Only the Python standard library is needed. Downloads are kept in tools/.party_sdk_cache (ignored by git).
"""
import argparse
import hashlib
import os
import shutil
import sys
import urllib.request
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "tools", ".party_sdk_cache")
SDK = "source/playfab_sdk"
EXT = "source/playfab_gml/extensions/GMPlayFabParty"
GH = "https://github.com/PlayFab/PlayFabParty/releases/download"

# Each package: where it comes from, its hash, which folders of it go where, and the runtime files the
# extension ships (copied next to the extension, with their own hash).
PACKAGES = {
    "windows": {
        "version": "1.10.21",
        "url": "https://api.nuget.org/v3-flatcontainer/microsoft.playfab.playfabparty.cpp.windows/1.10.21/"
               "microsoft.playfab.playfabparty.cpp.windows.1.10.21.nupkg",
        "sha256": "566d464f6f4b2b34e6fe83813c90d1a1ae6ab8b035a89222ad99a03ab342df6f",
        "size": 2634200,
        "extract": [
            ("build/native/include/", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Windows/include/"),
            ("build/native/lib/x64/release/", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Windows/lib/x64/release/"),
            ("license.txt", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Windows/license.txt"),
            ("NOTICE.TXT", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Windows/NOTICE.TXT"),
            ("PartyErrors.md", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Windows/PartyErrors.md"),
        ],
        "runtime": [
            ("build/native/lib/x64/release/PartyWin.dll", f"{EXT}/PartyWin.dll",
             "50c316caac8deb43dbebb35a1ce0d28b2b392b2da1c6a2ab8e042ce19efdc3aa"),
        ],
    },
    "mac": {
        "version": "1.10.5",
        "url": f"{GH}/v1.10.5/PlayFabPartyMac.framework-for-macOS-Release.zip",
        "sha256": "1f2d29cde875dda5637efdad12b14bb4a0fd78e35bd73063015a355db3109b87",
        "size": 67795941,
        # only the real files: the build uses Versions/A directly (no symlinks needed on any system)
        "extract": [
            ("PlayFabPartyMac.framework/Versions/A/", f"{SDK}/PlayFabPartyMac.framework/Versions/A/"),
        ],
        "runtime": [
            ("PlayFabPartyMac.framework/Versions/A/PlayFabPartyMac", f"{EXT}/PlayFabPartyMac",
             "1dad35e2879ef0f3dface0b5ad25d6c1776e25f749d1982ca6ce3e33aea7c96b"),
        ],
    },
    "linux": {
        "version": "1.10.17",
        "url": f"{GH}/v1.10.17/Microsoft.PlayFab.Party.Cpp.Linux.Release.zip",
        "sha256": "cc5173d6915f433842bfd9785e3a336234de292df360b2aceec61ff70bfee209",
        "size": 4610266,
        "extract": [
            ("Microsoft.PlayFab.Party.Cpp.Linux.Release/", f"{SDK}/Microsoft.PlayFab.Party.Cpp.Linux.Release/"),
        ],
        "runtime": [
            ("Microsoft.PlayFab.Party.Cpp.Linux.Release/bin/libParty.so", f"{EXT}/libParty.so",
             "c7ff8b7f85ea65ca65df38c0c512bbbc6fbd3de00508b378da8583a25c417200"),
        ],
    },
    "ios": {
        "version": "1.10.21",
        "url": f"{GH}/v1.10.21/PlayFabParty.xcframework.zip",
        "sha256": "add3f2ba89662371e48bc79004944208be20d35a245e58d4457a05ee0fce4f80",
        "size": 11815587,
        "extract": [
            ("PlayFabParty.xcframework/", f"{SDK}/PlayFabParty.xcframework/"),
        ],
        # GameMaker takes an iOS framework as a zip of it in iOSSourceFromMac: Microsoft's own zip is exactly that
        "runtime": [
            ("@archive", f"{EXT}/iOSSourceFromMac/PlayFabParty.zip",
             "add3f2ba89662371e48bc79004944208be20d35a245e58d4457a05ee0fce4f80"),
        ],
    },
    "android": {
        "version": "1.10.23",
        "url": f"{GH}/v1.10.23/PlayFabParty.Android.Release.zip",
        "sha256": "70c9010a6e3e7f6c61a4ce0f686569f361933e69b57f04992ecc8fc1dc77b50c",
        "size": 88719157,
        "extract": [
            ("", f"{SDK}/PlayFabParty.Android.Release/"),
        ],
        "runtime": [
            ("arm64-v8a/libparty.so", f"{EXT}/AndroidSource/libs/arm64-v8a/libparty.so",
             "ccb6e8ed664da25f95d7410c0a8d1be9c0bf88c844718ed715ea55acaef87fe2"),
            ("x86_64/libparty.so", f"{EXT}/AndroidSource/libs/x86_64/libparty.so",
             "3572b61a5670a98d2ca3b6cb8fb54fa770b2f1261b0d141be2ac8e8391d88b09"),
            ("libparty-full-release.aar", f"{EXT}/AndroidSource/libs-aar/libparty-full-release.aar",
             "e2a6a383cbc9404093763c74509a405bf928728f07f92452ab598e873d579f7d"),
        ],
    },
}


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def download(name, pkg):
    os.makedirs(CACHE, exist_ok=True)
    path = os.path.join(CACHE, f"{name}-{pkg['version']}" + os.path.splitext(pkg["url"])[1])
    if os.path.exists(path) and sha256_file(path) == pkg["sha256"]:
        print(f"{name} {pkg['version']}: already downloaded")
        return path
    print(f"{name} {pkg['version']}: downloading {pkg['size'] / 1e6:.1f} MB from {pkg['url']}")
    tmp = path + ".part"
    req = urllib.request.Request(pkg["url"], headers={"User-Agent": "GMPlayFab-fetch"})
    with urllib.request.urlopen(req, timeout=120) as r, open(tmp, "wb") as f:
        shutil.copyfileobj(r, f, 1 << 20)
    got = sha256_file(tmp)
    if got != pkg["sha256"]:
        os.remove(tmp)
        sys.exit(f"{name}: the download's hash is {got}, expected {pkg['sha256']}. Nothing was written.")
    os.replace(tmp, path)
    return path


def safe_dest(dest):
    full = os.path.normpath(os.path.join(ROOT, dest))
    if not full.startswith(os.path.normpath(ROOT) + os.sep):
        sys.exit(f"refusing to write outside the repository: {dest}")
    return full


def install(name, pkg, archive):
    with zipfile.ZipFile(archive) as z:
        members = [i for i in z.infolist() if not i.is_dir()]
        count = 0
        for prefix, dest in pkg["extract"]:
            for i in members:
                if prefix.endswith("/") or prefix == "":
                    if not i.filename.startswith(prefix):
                        continue
                    out = safe_dest(dest + i.filename[len(prefix):])
                elif i.filename == prefix:
                    out = safe_dest(dest)
                else:
                    continue
                os.makedirs(os.path.dirname(out), exist_ok=True)
                with z.open(i) as src, open(out, "wb") as f:
                    shutil.copyfileobj(src, f, 1 << 20)
                count += 1
        for member, dest, want in pkg["runtime"]:
            out = safe_dest(dest)
            os.makedirs(os.path.dirname(out), exist_ok=True)
            if member == "@archive":  # the downloaded file itself
                shutil.copyfile(archive, out)
                continue
            with z.open(member) as src, open(out, "wb") as f:
                shutil.copyfileobj(src, f, 1 << 20)
        print(f"{name} {pkg['version']}: {count} SDK files + {len(pkg['runtime'])} runtime files written")


def check(name, pkg):
    ok = True
    for _, dest, want in pkg["runtime"]:
        path = os.path.join(ROOT, dest)
        if not os.path.exists(path):
            print(f"  MISSING {dest}")
            ok = False
        elif sha256_file(path) != want:
            print(f"  WRONG HASH {dest}")
            ok = False
    first = pkg["extract"][0][1]
    if not os.path.exists(os.path.join(ROOT, first)):
        print(f"  MISSING {first}")
        ok = False
    print(f"{name} {pkg['version']}: {'OK' if ok else 'NOT OK'}")
    return ok


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--only", nargs="+", choices=sorted(PACKAGES), help="platforms to fetch (default: all)")
    ap.add_argument("--check", action="store_true", help="only check the files already in place")
    args = ap.parse_args()
    names = args.only or list(PACKAGES)
    if not args.check:
        for n in names:
            install(n, PACKAGES[n], download(n, PACKAGES[n]))
    results = [check(n, PACKAGES[n]) for n in names]
    if not all(results):
        sys.exit(1)


if __name__ == "__main__":
    main()
