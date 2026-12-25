"""Generate GMPlayFab's GML API from Microsoft's PlayFab API specs (https://github.com/PlayFab/API_Specs, Legacy/PlayFab).

    python -I gen_playfab_api.py <API_Specs/Legacy/PlayFab> <playfab_gml project folder> <docs folder>

Writes (all GENERATED, never edit by hand):
  scripts/playfab_api/playfab_api.gml        one function per PlayFab call: playfab_<api>_<call>(request, callback)
  scripts/playfab_legacy/playfab_legacy.gml  the names and PlayFab*Args* constructors of playfab_api before 2.0.0
  docs/GMPlayFab_reference.md                every function, its auth, required and optional fields

Every function is a stub around __playfab_call (scripts/playfab_core, hand-written), which checks the request, picks
the auth header, sends it and always calls the callback once.
"""
import glob
import json
import os
import re
import subprocess
import sys

SPEC_DIR, PROJECT, DOCS = sys.argv[1], sys.argv[2], sys.argv[3]
HERE = os.path.dirname(os.path.abspath(__file__))

# API file -> GML prefix. Order decides which API owns a URL two files share.
APIS = ["Client", "Server", "Authentication", "CloudScript", "Data", "Economy", "Events", "Experimentation", "Groups",
        "Insights", "Leaderboards", "Localization", "Multiplayer", "Profiles", "Progression", "Addon", "State",
        "Sweepstakes", "Admin", "Matchmaker"]
AUTH = {"SessionTicket": "PLAYFAB_AUTH.SESSION_TICKET", "EntityToken": "PLAYFAB_AUTH.ENTITY_TOKEN",
        "SecretKey": "PLAYFAB_AUTH.SECRET_KEY", "None": "PLAYFAB_AUTH.NONE"}
# Calls whose auth the spec gives as None but that take a secret key, an entity token or a session ticket
AUTH_OVERRIDE = {"/Authentication/GetEntityToken": "PLAYFAB_AUTH.ANY"}


def snake(name):
    s = name
    for a, b in [("PlayFab", "Playfab"), ("IDs", "Ids"), ("ID", "Id"), ("iOS", "Ios"), ("IOS", "Ios"),
                 ("PSN", "Psn"), ("PS5", "Ps5"), ("OpenId", "Openid"), ("NintendoSwitch", "NintendoSwitch"),
                 ("QoS", "Qos"), ("TTL", "Ttl"), ("URL", "Url"), ("XBox", "Xbox")]:
        s = s.replace(a, b)
    parts = re.findall(r"[A-Z]+(?=[A-Z][a-z])|[A-Z]?[a-z]+\d*|[A-Z]+\d*|\d+", s)
    return "_".join(p.lower() for p in parts)


def spec_commit():
    try:
        return subprocess.check_output(["git", "-C", SPEC_DIR, "log", "-1", "--format=%h %ad", "--date=short"],
                                       text=True).strip()
    except Exception:
        return "unknown"


def type_text(p):
    t = p.get("actualtype", p.get("jsontype", "?"))
    if p.get("collection") == "array":
        t += "[]"
    elif p.get("collection") == "map":
        t = "map<string," + t + ">"
    return t


def one_line(s, n=220):
    s = re.sub(r"\s+", " ", (s or "")).strip()
    return s if len(s) <= n else s[: n - 3] + "..."


calls = {}  # url -> info
errors = {}
for api in APIS:
    path = os.path.join(SPEC_DIR, api + ".api.json")
    d = json.load(open(path, encoding="utf-8"))
    for k, v in (d.get("errors") or {}).items():
        errors.setdefault(v["name"], v["id"])
    for c in d["calls"]:
        if c["url"] in calls:
            continue
        req = d["datatypes"].get(c["request"], {})
        props = req.get("properties", [])
        calls[c["url"]] = {
            "api": api, "call": c["name"], "url": c["url"], "summary": one_line(c.get("summary")),
            "auth": AUTH_OVERRIDE.get(c["url"], AUTH[c["auth"]]), "auth_name": c["auth"],
            # Checked before sending: required text / object / list fields. Numbers, booleans and enums are left to
            # PlayFab, which gives them defaults (older games leave e.g. StartPosition out).
            "required": [p["name"] for p in props if not p.get("optional") and p["name"] != "TitleId"
                         and (p.get("collection") or (p.get("jsontype") in ("String", "Object") and not p.get("isenum")))],
            "required_all": [p["name"] for p in props if not p.get("optional") and p["name"] != "TitleId"],
            "title_id": any(p["name"] == "TitleId" for p in props),
            "props": props, "deprecation": c.get("deprecation"), "request": c["request"],
            "name": "playfab_" + api.lower() + "_" + snake(c["name"]),
        }

names = {}
for c in calls.values():
    if c["name"] in names:
        raise SystemExit(f"name clash: {c['name']} {c['url']} {names[c['name']]}")
    names[c["name"]] = c["url"]

legacy = json.load(open(os.path.join(HERE, "legacy.json"), encoding="utf-8"))
for a in legacy["aliases"]:
    if a["url"] not in calls:
        raise SystemExit(f"legacy alias to an unknown call: {a}")


def gml_str_array(xs):
    return "[" + ", ".join('"' + x + '"' for x in xs) + "]"


def doc_block(c, fname, legacy_of=None):
    out = [f"/// @func {fname}([request], [callback])"]
    desc = c["summary"]
    if legacy_of:
        desc = f"Older name of {legacy_of}. {desc}"
    if c["deprecation"]:
        dep = c["deprecation"]
        desc += f" DEPRECATED by PlayFab (obsolete after {dep.get('ObsoleteAfter', '?')}" + (
            f", use {dep['ReplacedBy']})" if dep.get("ReplacedBy") else ")")
    out.append(f"/// @desc {desc} [{c['url']}, auth {c['auth_name']}]")
    req = ", ".join(c["required_all"]) or "none"
    out.append(f"/// @param {{Struct}} [request] {c['request']}. Required: {req}")
    out.append("/// @param {Function} [callback] callback(result): result.success, result.data, result.error...")
    out.append("/// @returns {Real} request id (>= 0), or a negative PLAYFAB_ERROR (the callback still runs)")
    return out


def stub(c, fname):
    tid = "true" if c["title_id"] else "false"
    return (f"function {fname}(_a0 = undefined, _a1 = undefined, _a2 = undefined, _a3 = undefined) {{\n"
            f"\treturn __playfab_call(\"{c['url']}\", {c['auth']}, {gml_str_array(c['required'])}, {tid}, "
            f"\"{fname}\", _a0, _a1, _a2, _a3);\n}}\n")


header = (f"// GENERATED by tools/playfab_gen/gen_playfab_api.py from PlayFab API_Specs {spec_commit()}. Do not edit:\n"
          f"// change the generator or scripts/playfab_core, then regenerate (tools/playfab_gen/README.md).\n")

# ---- playfab_api.gml
api_out = [header, "// One function per PlayFab call. playfab_<api>_<call>(request, callback):",
           "//   request   struct with the call's fields (TitleId is added for you)",
           "//   callback  callback(result), called exactly once, next frame or later (see playfab_core)",
           "// Returns the request id (>= 0) or a negative PLAYFAB_ERROR.", ""]
api_out.append("/// PlayFab's own error codes (result.error_code when result.error == PLAYFAB_ERROR.API).")
api_out.append("enum PLAYFAB_ERROR_CODE {")
used = set()
for n, i in sorted(errors.items(), key=lambda x: (x[1], x[0])):
    if n in used:
        continue
    used.add(n)
    api_out.append(f"\t{n} = {i},")
api_out.append("}\n")
cur = None
for c in sorted(calls.values(), key=lambda c: (APIS.index(c["api"]), c["name"])):
    if c["api"] != cur:
        if cur:
            api_out.append("#endregion\n")
        cur = c["api"]
        api_out.append(f"#region {cur}\n")
    api_out += doc_block(c, c["name"])
    api_out.append(stub(c, c["name"]))
api_out.append("#endregion\n")

# ---- playfab_legacy.gml
leg = [header, "// The names playfab_api used before 2.0.0, kept so games keep compiling. They take the same",
       "// arguments as before: (required, optional, on_success, on_failed) or (optional, on_success, on_failed).",
       "// New code: use the playfab_<api>_<call> name in each doc line.", ""]
leg.append("#region Older function names\n")
done = set(names)
for a in legacy["aliases"]:
    if a["name"] in done:
        continue
    done.add(a["name"])
    c = calls[a["url"]]
    if a["params"]:
        fields = [p[0].upper() + p[1:] for p in a["params"]]
        args = ", ".join(a["params"])
        leg += doc_block(c, a["name"], c["name"])
        body = ", ".join(f"{f}: {p}" for f, p in zip(fields, a["params"]))
        leg.append(f"function {a['name']}({args}, _on_success = undefined, _on_failed = undefined) {{\n"
                   f"\treturn {c['name']}({{{body}}}, undefined, _on_success, _on_failed);\n}}\n")
    else:
        leg += doc_block(c, a["name"], c["name"])
        leg.append(stub(c, a["name"]))
leg.append("#endregion\n")
leg.append("#region Older request constructors (fields left undefined are not sent)\n")
for k in legacy["constructors"]:
    leg.append(f"function {k['name']}() constructor {{")
    for f in k["fields"]:
        leg.append(f"\t{f} = undefined;")
    leg.append("}\n")
leg.append("#endregion\n")

# ---- reference doc
md = ["# GMPlayFab function reference", "",
      f"Generated from PlayFab API_Specs {spec_commit()}: {len(calls)} calls. Every function is",
      "`playfab_<api>_<call>([request], [callback])`; see `docs/GMPlayFab.md` for the result struct and errors.", ""]
cur = None
for c in sorted(calls.values(), key=lambda c: (APIS.index(c["api"]), c["name"])):
    if c["api"] != cur:
        cur = c["api"]
        md += ["", f"## {cur}", "", "| Function | Auth | Required | Summary |", "|---|---|---|---|"]
    dep = " **Deprecated.**" if c["deprecation"] else ""
    md.append(f"| `{c['name']}` | {c['auth_name']} | {', '.join(c['required_all']) or '-'} | "
              f"{c['summary'].replace('|', '/')}{dep} |")


def write(path, lines):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")


write(os.path.join(PROJECT, "scripts", "playfab_api", "playfab_api.gml"), api_out)
write(os.path.join(PROJECT, "scripts", "playfab_legacy", "playfab_legacy.gml"), leg)
write(os.path.join(DOCS, "GMPlayFab_reference.md"), md)
print(f"calls {len(calls)}, legacy names {len(done) - len(names)}, constructors {len(legacy['constructors'])}, "
      f"error codes {len(used)}")
