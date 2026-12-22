"""Smali text of single classes, taken from the app by baksmali when a rule asks for it."""
import os
import re
import zipfile

from .apk import run

_BLOCK = re.compile(r"\.(annotation|param|subannotation).*?\.end \1", re.S)
OPERANDS = re.compile(r"\{([^}]*)\}")


class Code:
    def __init__(self, app, apk, tools, folder):
        self.app, self.tools, self.folder = app, tools, folder
        self.paths, self.texts = {}, {}
        os.makedirs(folder, exist_ok=True)
        with zipfile.ZipFile(apk) as z:
            for d in app.dexes:
                z.extract(d, folder)

    def load(self, names):
        """Disassembles classes. One call for many is far quicker than many calls."""
        want = {}
        for n in names:
            c = self.app.get(n)
            if c and n not in self.paths:
                want.setdefault(c.dex, []).append(n)
        for dex, group in want.items():
            out = os.path.join(self.folder, "smali-%s-%d" % (dex[:-4], len(self.paths)))
            for i in range(0, len(group), 200):
                run(self.tools.baksmali + ["disassemble", "--use-locals", "--classes", ",".join(group[i:i + 200]),
                                           "--output", out, os.path.join(self.folder, dex)])
            for base, _, files in os.walk(out):
                for f in files:
                    p = os.path.join(base, f)
                    with open(p, encoding="utf-8") as h:
                        first = h.readline()
                    self.paths[first.split()[-1]] = p

    def text(self, name):
        if name not in self.texts:
            self.load([name])
            with open(self.paths[name], encoding="utf-8") as h:
                self.texts[name] = h.read()
        return self.texts[name]

    def body(self, method):
        """The instructions and labels of a method, without debug lines and annotations."""
        return body(self.text(method.owner), method.sign)


def span(text, sign):
    """Where a method starts and ends in the text of its class."""
    m = re.search(r"^\.method [^\n]*?(?<=[ ])%s\n" % re.escape(sign), text, re.M)
    if not m:
        raise KeyError(sign)
    return m.start(), text.index(".end method", m.end()) + len(".end method")


def body(text, sign):
    a, b = span(text, sign)
    lines = _BLOCK.sub("", text[a:b]).split("\n")[1:-1]
    lines = [l.strip() for l in lines]
    return [l for l in lines if l and not l.startswith((".line", ".locals", ".registers", ".prologue",
                                                        ".local ", ".end local", ".restart", "#"))]


def op(line):
    return line.split(None, 1)[0]


def registers(line):
    """The registers an instruction names, in order, with ranges written out."""
    m = OPERANDS.search(line)
    if m:
        if ".." in m[1]:
            a, b = [r.strip() for r in m[1].split("..")]
            return [a[0] + str(i) for i in range(int(a[1:]), int(b[1:]) + 1)]
        return [r.strip() for r in m[1].split(",") if r.strip()]
    return [r for r in re.split(r"[ ,]+", line)[1:] if re.fullmatch(r"[vp]\d+", r)]


def target(line):
    """The method, field or type at the end of an instruction."""
    return line.rsplit(" ", 1)[1]
