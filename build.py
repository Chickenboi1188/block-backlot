"""Packs everything in src/ into one Roblox place you can open and play.

    py build.py                    build with the scene "last_pancake"
    py build.py town_tour          build with another scene from src/scenes
    py build.py --free             show every free lot in town and every free place in the worlds

Needs only Python. Makes dist/BlockBacklot.rbxlx."""
import pathlib
import re
import sys
from xml.sax.saxutils import escape

HERE = pathlib.Path(__file__).resolve().parent
SRC, OUT = HERE / "src", HERE / "dist" / "BlockBacklot.rbxlx"
KINDS = ("lots", "worlds", "sets", "props", "poses", "cameras", "scenes")
_n = 0
# soft real shadows, and light that takes on the color of the sky
LIGHTING = ('<token name="Technology">4</token><bool name="GlobalShadows">true</bool><float name="ShadowSoftness">0.25</float>'
            '<float name="EnvironmentDiffuseScale">0.25</float><float name="EnvironmentSpecularScale">0.6</float>')


def item(cls, name, inside="", props=""):
    global _n
    _n += 1
    return '<Item class="%s" referent="R%d"><Properties><string name="Name">%s</string>%s</Properties>%s</Item>' % (
        cls, _n, escape(name), props, inside)


def script(cls, path, name):
    code = path.read_text(encoding="utf-8").replace("]]>", "]] >")
    return item(cls, name, props='<ProtectedString name="Source"><![CDATA[%s]]></ProtectedString>' % code)


def pack(folder):
    """Every Lua file in a folder, and the folders inside it."""
    return "".join(item("Folder", p.name, pack(p)) if p.is_dir() else script("ModuleScript", p, p.stem)
                   for p in sorted(folder.iterdir()) if p.is_dir() or p.suffix == ".lua")


def attribute(name, text):
    """Roblox stores attributes as packed bytes: count, name, type 2 (text), value."""
    import base64
    a, b = name.encode(), text.encode()
    raw = (1).to_bytes(4, "little") + len(a).to_bytes(4, "little") + a + b"\x02" + len(b).to_bytes(4, "little") + b
    return '<BinaryString name="AttributesSerialize">%s</BinaryString>' % base64.b64encode(raw).decode()


def lots():
    """Which building stands where. Stops if two buildings want the same lot."""
    free = ["%s %d" % (street, n) for street in ("Main", "Hill") for n in range(1, 13)]
    taken = {}
    for p in sorted((SRC / "lots").glob("*.lua")):
        found = re.search(r'^\s*address\s*=\s*"([^"]*)"', p.read_text(encoding="utf-8"), re.M)
        where = found and found.group(1)
        if where in taken:
            sys.exit("%s and %s are both on lot %s. One of them has to move." % (taken[where], p.stem, where))
        if where not in free:
            sys.exit("src/lots/%s needs an address from Main 1 to Main 12, or Hill 1 to Hill 12." % p.name)
        taken[where] = p.stem
    return free, taken


def worlds():
    """The places in every world, and who has them. Stops if two parts want the same place."""
    found = {}
    for folder in sorted(p for p in (SRC / "worlds").iterdir() if p.is_dir()):
        if not (folder / "world.lua").exists():
            sys.exit("src/worlds/%s needs a file called world.lua." % folder.name)
        text = (folder / "world.lua").read_text(encoding="utf-8")
        block = re.search(r"^\tplaces = \{(.*?)^\t\}", text, re.M | re.S)
        names = re.findall(r"^\t\t(\w+) = \{", block.group(1), re.M) if block else []
        taken = {}
        for p in sorted(folder.glob("*.lua")):
            m = re.search(r'^\s*place\s*=\s*"([^"]*)"', p.read_text(encoding="utf-8"), re.M)
            if p.stem == "world" or not m:
                continue
            if m.group(1) in taken:
                sys.exit("%s and %s both want the place %s in %s. One of them has to move." % (
                    taken[m.group(1)], p.stem, m.group(1), folder.name))
            taken[m.group(1)] = p.stem
        found[folder.name] = (names, taken)
    return found


def main():
    every, taken = lots()
    places = worlds()
    if "--free" in sys.argv:
        print("The town")
        for where in every:
            print("  %-14s %s" % (where, taken.get(where, "free")))
        for world, (names, used) in places.items():
            print(world)
            for where in names:
                print("  %-14s %s" % (where, used.get(where, "free")))
        return
    scene = sys.argv[1] if len(sys.argv) > 1 else "last_pancake"
    scenes = sorted(p.stem for p in (SRC / "scenes").glob("*.lua"))
    if scene not in scenes:
        sys.exit("There is no scene called %s. You have: %s" % (scene, ", ".join(scenes)))
    folders = "".join(
        item("Folder", kind, pack(SRC / kind))
        for kind in KINDS)
    core = "".join(script("ModuleScript", SRC / (n + ".lua"), n) for n in ("Kit", "Actor", "Valley", "Town", "Worlds", "Stage"))
    root = item("Folder", "BlockBacklot", core + folders, attribute("Scene", scene))
    place = "".join([
        item("Workspace", "Workspace", props='<float name="FallenPartsDestroyHeight">-50000</float>'),  # so worlds can go deep
        item("Players", "Players", props='<bool name="CharacterAutoLoads">false</bool>'),
        item("Lighting", "Lighting", props=LIGHTING),
        item("TextChatService", "TextChatService", props='<token name="ChatVersion">1</token>'),
        item("ReplicatedStorage", "ReplicatedStorage", root),
        item("StarterPlayer", "StarterPlayer",
             item("StarterPlayerScripts", "StarterPlayerScripts", script("LocalScript", SRC / "Play.client.lua", "Play"))),
    ])
    OUT.parent.mkdir(exist_ok=True)
    OUT.write_text('<roblox version="4">%s</roblox>' % place, encoding="utf-8")
    print("Built %s with the scene %s. Open it in Roblox Studio and press Play." % (OUT.relative_to(HERE), scene))


if __name__ == "__main__":
    main()
