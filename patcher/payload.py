"""Our own classes, as smali with readable names for the app's things."""
import os
import re

from .names import NotFound

FOLDER = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "payload")
REF = re.compile(r"(L[\w/$]+;)->([\w$<>]+)(\([^)]*\)[\[\w/$;]+|:[\[\w/$;]+)")
CLASS = re.compile(r"L[\w/$]+;")
SYSTEM = ("Landroid/", "Ljava/", "Ldalvik/")
# Which feature a class belongs to. The rest are shared.
FEATURES = {"AnyLyrics": "lyrics", "AnyMenu": "menus", "AnyDrop": "menus", "AnyLift": "menus", "AnyHold": "menus", "AnyNest": "menus", "AnyBar": "buttons", "AnyPlace": "buttons", "AnyButton": "buttons",
            "AnyChoices": "buttons", "AnyGlyph": "buttons", "AnyCover": "covers"}
# These need none of the shared classes, so they work without the glass.
ALONE = ("covers",)


def read():
    out = {}
    for f in sorted(os.listdir(FOLDER)):
        if f.endswith(".smali"):
            with open(os.path.join(FOLDER, f), encoding="utf-8") as h:
                out[f[:-6]] = h.read()
    return out


def build(names, features):
    """{file name: smali} with the names of this version."""
    out, alone = {}, features[-1] in ALONE
    for name, text in read().items():
        feature = FEATURES.get(name.split("$")[0])
        if alone and feature != features[-1]:
            continue
        if feature and feature not in features:
            if "$" not in name:
                out[name] = hollow(text)
            continue
        out[name] = _rename(text, names)
    return out


def _rename(text, names):
    # A subclass finds what the class or interface above it declares.
    above = {"Lapple/MediaBrowser;": "Lapple/Player;", "Lapple/PlayerHub;": "Lapple/Player$Listener;"}

    def kind(m):
        name = m[0]
        if name.startswith("Lapple/"):
            if name not in names.classes:
                raise NotFound("a name for %s" % name)
            return names.classes[name]
        return name

    def ref(m):
        owner, name, rest = m.groups()
        look = owner
        while look:
            found = names.members.get((look, name))
            if found:
                tail = found.ref.split("->")[1]
                return "%s->%s" % (CLASS.sub(kind, owner), tail)
            look = above.get(look)
        return "%s->%s%s" % (CLASS.sub(kind, owner), name, CLASS.sub(kind, rest))

    out = []
    for line in text.split("\n"):
        # References first, whole, since their types come from the app and not from our stand-ins.
        parts, at = [], 0
        for m in REF.finditer(line):
            parts += [CLASS.sub(kind, line[at:m.start()]), ref(m)]
            at = m.end()
        out.append("".join(parts) + CLASS.sub(kind, line[at:]))
    return "\n".join(out)


def hollow(text):
    """The class with nothing in it, for a feature that is off."""
    out = [re.match(r"\.class[^\n]*\n", text)[0] + ".super Ljava/lang/Object;\n"]
    for m in re.finditer(r"^(\.method ([^\n]*?)([\w<>$]+)\(([^)]*)\)(\S+))\n.*?^\.end method", text, re.M | re.S):
        static = "static" in m[2]
        if "Lapple/" in m[1] or m[3] == "<clinit>" or m[5] in ("F", "J", "D") or m[2].startswith("private"):
            continue
        size = (0 if static else 1) + sum(2 if t in "JD" else 1 for t in re.findall(r"\[*(?:L[^;]+;|[A-Z])", m[4]))
        first = "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n" if m[3] == "<init>" else ""
        last = "    return-void" if m[5] == "V" else "    const/4 v0, 0x0\n\n    return%s v0" % (
            "-object" if m[5][0] in "L[" else "")
        out.append("%s\n    .registers %d\n\n%s%s\n.end method\n" % (m[1], size + (m[5] != "V"), first, last))
    return "\n".join(out)


def check(texts, app, own, names):
    """Every class, field and method we name in the app has to be there, of the right sort."""
    ours = {name for (_, name), found in names.members.items() if found.name != name}
    bad = set()
    for text in texts.values():
        for line in text.split("\n"):
            word = line.strip().split(" ", 1)[0]
            for m in REF.finditer(line):
                owner, member, rest = m.groups()
                if owner in own or owner.startswith(SYSTEM):
                    continue
                found = _has(app, owner, member, rest, word)
                # What the app inherits from Android can't be looked up here, but it never has a name of ours.
                if found is False or found is None and (rest[0] == ":" or member in ours):
                    bad.add(m[0])
    if bad:
        raise NotFound("in the app: %s" % ", ".join(sorted(bad)))


def _has(app, owner, member, rest, word):
    """True or False, or None when the answer is up to Android."""
    first = app.get(owner)
    if not first:
        return False
    static = word.startswith(("sget", "sput", "invoke-static"))
    todo, seen, android = [owner], set(), False
    while todo:
        name = todo.pop()
        c = app.get(name)
        if not c:
            android |= name not in (None, "Ljava/lang/Object;")
            continue
        if name in seen:
            continue
        seen.add(name)
        for m in c.fields if rest[0] == ":" else c.methods:
            if m.ref.split("->")[1] == member + rest:
                if word.startswith("invoke-interface") and not first.interface:
                    return False
                if word.startswith("invoke-virtual") and first.interface:
                    return False
                return m.static == static
        todo += [c.parent] + list(c.interfaces)
    return None if android else False
