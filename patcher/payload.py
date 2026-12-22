"""Our own classes, as smali with readable names for the app's things."""
import os
import re

from .names import NotFound

FOLDER = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "payload")
REF = re.compile(r"(L[\w/$]+;)->([\w$<>]+)(\([^)]*\)[\[\w/$;]+|:[\[\w/$;]+)")
CLASS = re.compile(r"L[\w/$]+;")
# Which feature a class belongs to. The rest are shared.
FEATURES = {"AnyLyrics": "lyrics"}


def read():
    out = {}
    for f in sorted(os.listdir(FOLDER)):
        if f.endswith(".smali"):
            with open(os.path.join(FOLDER, f), encoding="utf-8") as h:
                out[f[:-6]] = h.read()
    return out


def build(names, features):
    """{file name: smali} with the names of this version."""
    out = {}
    for name, text in read().items():
        feature = FEATURES.get(name.split("$")[0])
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
    head = re.match(r"(\.class[^\n]*\n\.super[^\n]*\n)", text)[1]
    out = [head]
    for m in re.finditer(r"^(\.method ([^\n]*?)([\w<>$]+)\(([^)]*)\)(\S+))\n.*?^\.end method", text, re.M | re.S):
        if "Lapple/" in m[1] or "static" in m[2] or m[5] != "V":
            continue
        size = 1 + sum(2 if t in "JD" else 1 for t in re.findall(r"\[*(?:L[^;]+;|[A-Z])", m[4]))
        first = "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n" if m[3] == "<init>" else ""
        out.append("%s\n    .registers %d\n\n%s    return-void\n.end method\n" % (m[1], size, first))
    return "\n".join(out)


def check(texts, app, own):
    """Every class, field and method we name in the app has to be there, of the right sort."""
    bad = set()
    for name, text in texts.items():
        for line in text.split("\n"):
            word = line.strip().split(" ", 1)[0]
            for m in REF.finditer(line):
                owner, member, rest = m.groups()
                if owner in own or not app.get(owner):
                    if owner not in own and not owner.startswith(("Landroid/", "Ljava/", "Ldalvik/", "[")):
                        bad.add(owner)
                    continue
                if not _has(app, owner, member + rest, word):
                    bad.add(m[0])
    if bad:
        raise NotFound("in the app: %s" % ", ".join(sorted(bad)))


def _has(app, owner, tail, word):
    field = ":" in tail.split("(")[0]
    static = word.startswith(("sget", "sput", "invoke-static"))
    todo, seen = [owner], set()
    while todo:
        c = app.get(todo.pop())
        if not c:
            # The rest of the line is Android's own, which the app's code already relies on.
            return True
        if c.name in seen:
            continue
        seen.add(c.name)
        for m in c.fields if field else c.methods:
            if m.ref.split("->")[1] == tail:
                if word.startswith("invoke-interface") and not app.get(owner).interface:
                    return False
                if word.startswith("invoke-virtual") and app.get(owner).interface:
                    return False
                return m.static == static
        todo += [c.parent] + list(c.interfaces)
    return False
