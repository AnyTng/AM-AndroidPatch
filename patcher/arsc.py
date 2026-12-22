"""Adds the values of a density split to the base APK's resource table.

APKEditor 1.4.5 loses every resource that only exists for some configurations when the table is
sparse (750 of them in Apple Music 7.1.0), and the app then crashes on its first screen. Here the
base table keeps all its bytes and only gains the split's type chunks.
"""
import struct

POOL, TABLE, PACKAGE, TYPE, SPEC = 0x0001, 0x0002, 0x0200, 0x0201, 0x0202
SPARSE, OFFSET16 = 0x01, 0x02
COMPLEX, COMPACT = 0x0001, 0x0008
STRING = 0x03


def _chunks(b, start, end):
    while start < end:
        kind, head, size = struct.unpack_from("<HHI", b, start)
        yield kind, head, start, size
        start += size


def _len8(b, o):
    n = b[o]
    return (((n & 0x7F) << 8) | b[o + 1], o + 2) if n & 0x80 else (n, o + 1)


def _len16(b, o):
    n, = struct.unpack_from("<H", b, o)
    if n & 0x8000:
        return ((n & 0x7FFF) << 16) | struct.unpack_from("<H", b, o + 2)[0], o + 4
    return n, o + 2


class Pool:
    def __init__(self, b, at):
        _, self.head, self.size, n, self.styles, self.flags, self.start, self.style_start = \
            struct.unpack_from("<HHIIIIII", b, at)
        self.raw = bytes(b[at:at + self.size])
        self.utf8 = bool(self.flags & 0x100)
        self.offsets = list(struct.unpack_from("<%dI" % n, self.raw, self.head))
        self.style_offsets = list(struct.unpack_from("<%dI" % self.styles, self.raw,
                                                     self.head + 4 * n))
        end = self.style_start or self.size
        self.data = bytearray(self.raw[self.start:end])
        self.style_data = self.raw[self.style_start:] if self.style_start else b""
        self.added = {}

    def get(self, i):
        o = self.offsets[i]
        if self.utf8:
            _, o = _len8(self.data, o)
            n, o = _len8(self.data, o)
            return self.data[o:o + n].decode("utf-8", "surrogatepass")
        n, o = _len16(self.data, o)
        return self.data[o:o + 2 * n].decode("utf-16-le", "surrogatepass")

    def add(self, text):
        if text in self.added:
            return self.added[text]
        self.added[text] = len(self.offsets)
        self.offsets.append(len(self.data))
        if self.utf8:
            raw = text.encode("utf-8", "surrogatepass")
            for n in (len(text.encode("utf-16-le", "surrogatepass")) // 2, len(raw)):
                self.data += bytes([n]) if n < 0x80 else bytes([0x80 | n >> 8, n & 0xFF])
            self.data += raw + b"\0"
        else:
            raw = text.encode("utf-16-le", "surrogatepass")
            n = len(raw) // 2
            self.data += struct.pack("<H", n) if n < 0x8000 else \
                struct.pack("<HH", 0x8000 | n >> 16, n & 0xFFFF)
            self.data += raw + b"\0\0"
        return self.added[text]

    def bytes(self):
        if not self.added:
            return self.raw
        data = bytes(self.data) + b"\0" * (-len(self.data) % 4)
        start = self.head + 4 * (len(self.offsets) + len(self.style_offsets))
        styles = start + len(data) if self.styles else 0
        size = start + len(data) + len(self.style_data)
        # A pool with strings at its end is no longer sorted.
        out = struct.pack("<HHIIIIII", POOL, self.head, size, len(self.offsets), self.styles,
                          self.flags & ~1, start, styles)
        out += struct.pack("<%dI" % len(self.offsets), *self.offsets)
        out += struct.pack("<%dI" % len(self.style_offsets), *self.style_offsets)
        return out + data + self.style_data


class Package:
    def __init__(self, b, at, size):
        self.head = bytes(b[at:at + struct.unpack_from("<H", b, at + 2)[0]])
        self.id, = struct.unpack_from("<I", self.head, 8)
        type_at, _, key_at, _ = struct.unpack_from("<IIII", self.head, 268)
        self.type_pool, self.key_pool = Pool(b, at + type_at), Pool(b, at + key_at)
        self.parts = [(kind, bytes(b[o:o + n])) for kind, _, o, n in
                      _chunks(b, at + len(self.head), at + size)
                      if o - at not in (type_at, key_at)]

    def bytes(self):
        types, keys = self.type_pool.bytes(), self.key_pool.bytes()
        head = bytearray(self.head)
        struct.pack_into("<I", head, 268, len(head))
        struct.pack_into("<I", head, 276, len(head) + len(types))
        body = types + keys + b"".join(p for _, p in self.parts)
        struct.pack_into("<I", head, 4, len(head) + len(body))
        return bytes(head) + body


class Table:
    def __init__(self, b):
        kind, head, size, count = struct.unpack_from("<HHII", b, 0)
        if kind != TABLE:
            raise ValueError("not a resource table")
        self.pool, self.packages = None, []
        for kind, _, o, n in _chunks(b, head, size):
            if kind == POOL:
                self.pool = Pool(b, o)
            elif kind == PACKAGE:
                self.packages.append(Package(b, o, n))
            else:
                raise ValueError("unknown table chunk 0x%04x" % kind)

    def bytes(self):
        body = self.pool.bytes() + b"".join(p.bytes() for p in self.packages)
        return struct.pack("<HHII", TABLE, 12, 12 + len(body), len(self.packages)) + body

    def values(self):
        """{resource id: {configuration bytes: (key name, value)}}, strings resolved."""
        out = {}
        for p in self.packages:
            for kind, c in p.parts:
                if kind == TYPE:
                    for i, at in _entries(c):
                        key, value = _read(c, at, self.pool, p.key_pool)
                        out.setdefault(p.id << 24 | c[8] << 16 | i, {})[_config(c)] = (key, value)
        return out


def _config(c):
    n, = struct.unpack_from("<I", c, 20)
    return bytes(c[20:20 + n])


def _entries(c):
    head, = struct.unpack_from("<H", c, 2)
    flags = c[9]
    n, start = struct.unpack_from("<II", c, 12)
    for i in range(n):
        if flags & SPARSE:
            i, off = struct.unpack_from("<HH", c, head + 4 * i)
            off *= 4
        elif flags & OFFSET16:
            off, = struct.unpack_from("<H", c, head + 2 * i)
            if off == 0xFFFF:
                continue
            off *= 4
        else:
            off, = struct.unpack_from("<I", c, head + 4 * i)
            if off == 0xFFFFFFFF:
                continue
        yield i, start + off


def _slots(c, at):
    """Where the entry keeps its key index and its string values: (offset, format)."""
    size, flags = struct.unpack_from("<HH", c, at)
    if flags & COMPACT:
        return (at, "<H"), [(at + 4, "<I")] if flags >> 8 == STRING else []
    key = (at + 4, "<I")
    if not flags & COMPLEX:
        return key, [(at + size + 4, "<I")] if c[at + size + 3] == STRING else []
    n, = struct.unpack_from("<I", c, at + 12)
    rows = [at + size + 12 * i for i in range(n)]
    return key, [(r + 8, "<I") for r in rows if c[r + 7] == STRING]


def _read(c, at, pool, keys):
    size, flags = struct.unpack_from("<HH", c, at)
    (k, kf), _ = _slots(c, at)
    name = keys.get(struct.unpack_from(kf, c, k)[0])
    one = lambda t, d: (t, pool.get(d) if t == STRING else d)
    if flags & COMPACT:
        return name, one(flags >> 8, struct.unpack_from("<I", c, at + 4)[0])
    if not flags & COMPLEX:
        return name, one(c[at + size + 3], struct.unpack_from("<I", c, at + size + 4)[0])
    parent, n = struct.unpack_from("<II", c, at + 8)
    rows = []
    for r in range(at + size, at + size + 12 * n, 12):
        rows.append((struct.unpack_from("<I", c, r)[0],
                     one(c[r + 7], struct.unpack_from("<I", c, r + 8)[0])))
    return name, (parent, tuple(rows))


def add_split(base, split):
    """Returns the base table with the split's values in it."""
    a, b = Table(base), Table(split)
    for q in b.packages:
        p = next((x for x in a.packages if x.id == q.id), None)
        if p is None:
            raise ValueError("the split has a package the base lacks")
        for kind, c in q.parts:
            if kind != TYPE:
                continue
            c = bytearray(c)
            done = set()
            for _, at in _entries(c):
                if at in done:
                    continue
                done.add(at)
                (k, kf), strings = _slots(c, at)
                name = q.key_pool.get(struct.unpack_from(kf, c, k)[0])
                struct.pack_into(kf, c, k, _key(p.key_pool, name))
                for o, f in strings:
                    struct.pack_into(f, c, o, a.pool.add(b.pool.get(struct.unpack_from(f, c, o)[0])))
            p.parts.insert(_place(p, c[8]), (TYPE, bytes(c)))
    return a.bytes()


def _key(pool, name):
    if not hasattr(pool, "index"):
        pool.index = {}
        for i in range(len(pool.offsets)):
            pool.index.setdefault(pool.get(i), i)
    return pool.index[name] if name in pool.index else pool.add(name)


def _place(p, type_id):
    """After the last chunk of the same type, since Android reads a type right after its spec."""
    at = [i for i, (kind, c) in enumerate(p.parts) if kind in (TYPE, SPEC) and c[8] == type_id]
    if not at:
        raise ValueError("the split has a resource type the base lacks")
    return at[-1] + 1
