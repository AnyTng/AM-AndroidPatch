#!/usr/bin/env python3
"""Makes a copy of the app in which every scrambled name has become another one, and patches it.

Apple's build gives its classes and members new names in every version. The copy is only for the
patcher to read: it doesn't run. usage: scramble.py APP SEED
"""
import os
import random
import re
import shutil
import sys
import tempfile
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)

from patcher import apk, tools  # noqa: E402
from patcher.code import Code  # noqa: E402
from patcher.dex import App  # noqa: E402
from patcher.names import Names  # noqa: E402

CLASS = re.compile(r"L((?:[\w-]+/)*)([\w-]+(?:\$[\w$-]*)?);")
SHORT = re.compile(r"[a-zA-Z][a-zA-Z0-9]?")
MEMBER = re.compile(r"(L[\w/$-]+;->)([a-zA-Z][a-zA-Z0-9]?)(?=[(:])")
OWN = re.compile(r"^(\.(?:method|field) (?:[^\n(:=]* )?)([a-zA-Z][a-zA-Z0-9]?)(?=[(:])", re.M)


class Scramble:
    def __init__(self, app, seed):
        r, self.own = random.Random(seed), set(app.classes)
        plain = sorted({c.name[1:-1].split("$")[0] for c in app.classes.values()
                        if "/" not in c.name and len(c.name) < 8})
        self.bases = dict(zip(plain, r.sample(plain, len(plain))))
        # Kept packages hold scrambled classes too, such as androidx/fragment/app/g.
        inner = sorted({p for c in app.classes.values() for p in c.name[1:-1].split("$")[1:] if SHORT.fullmatch(p)})
        self.inner = dict(zip(inner, r.sample(inner, len(inner))))
        self.near = {}
        for c in app.classes.values():
            folder, _, name = c.name[1:-1].rpartition("/")
            if folder and SHORT.fullmatch(name.split("$")[0]):
                self.near.setdefault(folder + "/", set()).add(name.split("$")[0])
        self.near = {f: dict(zip(sorted(n), r.sample(sorted(n), len(n)))) for f, n in self.near.items()}
        members = sorted({m.name for c in app.classes.values() for m in c.fields + c.methods if SHORT.fullmatch(m.name)})
        self.members = dict(zip(members, r.sample(members, len(members))))

    def cls(self, m):
        folder, name = m[1], m[2]
        base, *inner = name.split("$")
        base = self.near.get(folder, {}).get(base, base) if folder else self.bases.get(base, base)
        return "L%s%s;" % (folder, "$".join([base] + [self.inner.get(i, i) for i in inner]))

    def member(self, m):
        if m[1][:-2] not in self.own:
            return m[0]
        return m[1] + self.members.get(m[2], m[2])

    def text(self, s):
        s = MEMBER.sub(self.member, s)
        s = OWN.sub(lambda m: m[1] + self.members.get(m[2], m[2]), s)
        return CLASS.sub(self.cls, s)


def main():
    source, seed = sys.argv[1], int(sys.argv[2])
    t = tools.Tools()
    with tempfile.TemporaryDirectory(prefix="am-scramble-") as w:
        parts = apk.unpack(source, os.path.join(w, "in"))
        base, app = parts["base"], App(parts["base"])
        first = Names(app, Code(app, base, t, os.path.join(w, "one")))
        first.glass()
        first.menus()
        first.buttons()
        first.lyrics()

        change, new = Scramble(app, seed), {}
        with zipfile.ZipFile(base) as z:
            for d in app.dexes:
                z.extract(d, w)
        for d in app.dexes:
            folder = os.path.join(w, d[:-4])
            apk.run(t.baksmali + ["disassemble", "--debug-info", "false", "--output", folder, os.path.join(w, d)])
            flat = folder + "-new"
            os.mkdir(flat)
            i = 0
            for b, _, files in os.walk(folder):
                for f in files:
                    with open(os.path.join(b, f), encoding="utf-8") as h:
                        s = h.read()
                    with open(os.path.join(flat, "%d.smali" % i), "w", encoding="utf-8") as h:
                        h.write(change.text(s))
                    i += 1
            shutil.rmtree(folder)
            apk.run([t.java, "-Xmx3g"] + t.smali[1:] + ["assemble", "--api", "28", "--output", os.path.join(w, "new.dex"), flat])
            shutil.rmtree(flat)
            with open(os.path.join(w, "new.dex"), "rb") as h:
                new[d] = h.read()
        out = os.path.join(w, "scrambled")
        os.mkdir(out)
        apk.rewrite(base, os.path.join(out, "base.apk"), new)
        for n, p in parts.items():
            if n != "base":
                shutil.copy(p, os.path.join(out, "split_config.%s.apk" % n))
        if len(sys.argv) > 3:
            shutil.copytree(out, sys.argv[3])

        app = App(os.path.join(out, "base.apk"))
        second = Names(app, Code(app, os.path.join(out, "base.apk"), t, os.path.join(w, "two")))
        second.glass()
        second.menus()
        second.buttons()
        second.lyrics()
        moved = bad = 0
        pairs = [(k, first.classes[k], second.classes[k]) for k in first.classes]
        pairs += [("%s.%s" % k, first.members[k].ref, second.members[k].ref) for k in first.members]
        for what, a, b in pairs:
            want = change.text(a)
            moved += want != a
            if want != b:
                bad += 1
                print("WRONG %s: %s should be %s, found %s" % (what, a, want, b))
        print("seed %d: %d of %d names changed, %d found wrongly" % (seed, moved, len(pairs), bad))
        code = os.system('"%s" "%s" "%s" -o "%s"' % (sys.executable, os.path.join(ROOT, "patch.py"), out, os.path.join(w, "out.apk")))
        return 1 if bad or code else 0


if __name__ == "__main__":
    sys.exit(main())
