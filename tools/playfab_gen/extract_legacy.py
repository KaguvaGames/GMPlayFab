"""One-time: list the names the hand-written playfab_api.gml (before 2.0.0) gave to PlayFab calls, so the generated
API keeps every one of them as an alias, plus its PlayFab*Args* constructors (games build requests with them).

    python -I extract_legacy.py <old playfab_api.gml> legacy.json

Output: {"aliases": [{"name", "url", "params"}], "constructors": "<GML text>"}. Run once; legacy.json is committed.
"""
import json
import re
import sys

src = open(sys.argv[1], encoding="utf-8").read().replace("\r\n", "\n")

# Typos and cut-off URLs in the old file -> the real call
URL_FIX = {
    "/Client/GetPhotonAuthenticationToke": "/Client/GetPhotonAuthenticationToken",
    "/Client/ConsumePS": "/Client/ConsumePS5Entitlements",
    "/MultiplayerServer/RequestPartyService": "/Party/RequestPartyService",
}

aliases = []
for m in re.finditer(r"\nfunction (playfab_\w+)\s*\(([^)]*)\)\s*\{(.*?)\n\}", src, re.S):
    name, params, body = m.group(1), m.group(2), m.group(3)
    u = re.search(r"PLAYFAB_ENDPOINT\}(/[A-Za-z0-9/]+)", body)
    if not u:
        continue
    url = URL_FIX.get(u.group(1), u.group(1))
    plist = [p.split("=")[0].strip() for p in params.split(",") if p.strip()]
    plain = [p for p in plist if not p.startswith("_")]
    aliases.append({"name": name, "url": url, "params": plain})

ctors = []
for m in re.finditer(r"\nfunction (PlayFab\w+Args(?:Required|Optional))\s*\(\s*\)\s*constructor\s*\{(.*?)\n\}", src, re.S):
    fields = re.findall(r"^\s*(\w+)\s*=\s*undefined\s*;?", m.group(2), re.M)
    ctors.append({"name": m.group(1), "fields": fields})

seen = set()
uniq = []
for c in ctors:
    if c["name"] not in seen:
        seen.add(c["name"])
        uniq.append(c)

json.dump({"aliases": aliases, "constructors": uniq}, open(sys.argv[2], "w", encoding="utf-8"), indent=1)
print(f"aliases {len(aliases)}, positional {sum(1 for a in aliases if a['params'])}, constructors {len(uniq)}")
