"""Reads the class, field and method tables of DEX files. Code is left to baksmali."""
import struct
import zipfile


class Class:
    __slots__ = ("name", "parent", "interfaces", "flags", "fields", "methods", "dex", "_raw")

    abstract = property(lambda s: bool(s.flags & 0x400))
    interface = property(lambda s: bool(s.flags & 0x200))

    def of(self, kind=None, static=None):
        """Fields of one type."""
        return [f for f in self.fields if (kind is None or f.type == kind)
                and (static is None or f.static == static)]

    def named(self, name):
        return [m for m in self.methods if m.name == name]

    def taking(self, *args, **kw):
        """Methods with exactly these parameter types."""
        returns, static = kw.get("returns"), kw.get("static")
        return [m for m in self.methods if m.args == args and m.name[0] != "<"
                and (returns is None or m.returns == returns)
                and (static is None or m.static == static)]


class Field:
    __slots__ = ("owner", "name", "type", "flags")

    static = property(lambda s: bool(s.flags & 8))
    ref = property(lambda s: "%s->%s:%s" % (s.owner, s.name, s.type))


class Method:
    __slots__ = ("owner", "name", "args", "returns", "flags")

    static = property(lambda s: bool(s.flags & 8))
    abstract = property(lambda s: bool(s.flags & 0x400))
    sign = property(lambda s: "%s(%s)%s" % (s.name, "".join(s.args), s.returns))
    ref = property(lambda s: "%s->%s" % (s.owner, s.sign))


class App:
    """All classes of an APK. Where a name appears twice, the first DEX wins, as on the phone."""

    def __init__(self, apk):
        self.classes, self.dexes = {}, []
        with zipfile.ZipFile(apk) as z:
            names, i = set(z.namelist()), 1
            while dex_name(i) in names:
                self.dexes.append(dex_name(i))
                for c in _read(z.read(dex_name(i)), dex_name(i)):
                    self.classes.setdefault(c.name, c)
                i += 1

    def get(self, name):
        return self.classes.get(name)

    def chain(self, name):
        """The class and those above it, as far as the app defines them."""
        c = self.get(name)
        while c:
            yield c
            c = self.get(c.parent)

    def extends(self, name, parent):
        return any(parent in (c.name, c.parent) for c in self.chain(name))

    def implements(self, name, interface):
        todo, seen = [name], set()
        while todo:
            n = todo.pop()
            c = self.get(n)
            if n == interface:
                return True
            if c and n not in seen:
                seen.add(n)
                todo += list(c.interfaces) + [c.parent]
        return False


def dex_name(i):
    return "classes%s.dex" % ("" if i == 1 else i)


def _read(b, dex):
    if b[:4] != b"dex\n":
        raise ValueError("%s is not a DEX file" % dex)
    u32 = lambda o: struct.unpack_from("<I", b, o)[0]
    ns, os_, nt, ot, np, op, nf, of, nm, om, nc, oc = struct.unpack_from("<12I", b, 0x38)

    def uleb(o):
        v = s = 0
        while True:
            x = b[o]
            o += 1
            v |= (x & 0x7F) << s
            if x < 0x80:
                return v, o
            s += 7

    strings = {}
    offsets = struct.unpack_from("<%dI" % ns, b, os_)

    def text(i):
        if i not in strings:
            _, o = uleb(offsets[i])
            strings[i] = b[o:b.index(b"\0", o)].decode("utf-8", "replace")
        return strings[i]

    types = [text(i) for i in struct.unpack_from("<%dI" % nt, b, ot)]

    def type_list(o):
        return tuple(types[i] for i in struct.unpack_from("<%dH" % u32(o), b, o + 4)) if o else ()

    protos = [(type_list(p), types[r]) for _, r, p in struct.iter_unpack("<III", b[op:op + 12 * np])]
    fields = list(struct.iter_unpack("<HHI", b[of:of + 8 * nf]))
    methods = list(struct.iter_unpack("<HHI", b[om:om + 8 * nm]))

    for n in range(nc):
        kind, flags, parent, interfaces, _, _, data, _ = struct.unpack_from("<8I", b, oc + 32 * n)
        c = Class()
        c.name, c.flags, c.dex = types[kind], flags, dex
        c.parent = types[parent] if parent != 0xFFFFFFFF else None
        c.interfaces = type_list(interfaces)
        c.fields, c.methods = [], []
        if data:
            counts = []
            for _ in range(4):
                v, data = uleb(data)
                counts.append(v)
            for group in counts[:2]:
                at = 0
                for _ in range(group):
                    d, data = uleb(data)
                    a, data = uleb(data)
                    at += d
                    _, t, s = fields[at]
                    f = Field()
                    f.owner, f.name, f.type, f.flags = c.name, text(s), types[t], a
                    c.fields.append(f)
            for group in counts[2:]:
                at = 0
                for _ in range(group):
                    d, data = uleb(data)
                    a, data = uleb(data)
                    _, data = uleb(data)
                    at += d
                    _, p, s = methods[at]
                    m = Method()
                    m.owner, m.name, m.flags = c.name, text(s), a
                    m.args, m.returns = protos[p]
                    c.methods.append(m)
        yield c
