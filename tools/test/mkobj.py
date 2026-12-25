"""Write a GameMaker object .yy by hand: mkobj.py <name> <folder name> <folder path> <persistent 0|1> <type,num>..."""
import sys
name, fname, fpath, pers = sys.argv[1:5]
evs = [tuple(map(int, e.split(","))) for e in sys.argv[5:]]
ev = '    {"$GMEvent":"v1","%%Name":"","collisionObjectId":null,"eventNum":%d,"eventType":%d,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},\n'
s = '{\n  "$GMObject":"",\n  "%Name":"' + name + '",\n  "eventList":[\n' + "".join(ev % (n, t) for t, n in evs) + '  ],\n'
s += '  "managed":false,\n  "name":"' + name + '",\n  "overriddenProperties":[],\n  "parent":{\n    "name":"' + fname + '",\n    "path":"' + fpath + '",\n  },\n'
s += '  "parentObjectId":null,\n  "persistent":' + ("true" if pers == "1" else "false") + ',\n'
for k, v in [("physicsAngularDamping", "0.1"), ("physicsDensity", "0.5"), ("physicsFriction", "0.2"), ("physicsGroup", "1"),
             ("physicsKinematic", "false"), ("physicsLinearDamping", "0.1"), ("physicsObject", "false"),
             ("physicsRestitution", "0.1"), ("physicsSensor", "false"), ("physicsShape", "1"), ("physicsShapePoints", "[]"),
             ("physicsStartAwake", "true"), ("properties", "[]"), ("resourceType", '"GMObject"'), ("resourceVersion", '"2.0"'),
             ("solid", "false"), ("spriteId", "null"), ("spriteMaskId", "null"), ("visible", "true")]:
    s += f'  "{k}":{v},\n'
s += "}"
open(name + ".yy", "w", encoding="utf-8", newline="\n").write(s)
