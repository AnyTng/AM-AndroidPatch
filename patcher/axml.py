"""Edits the binary AndroidManifest.xml in place."""
import struct

from .arsc import Pool, _chunks

START = 0x0102
REQUIRED = "com.android.vending.splits.required"


def info(b):
    """The package, version and whether the APK needs its splits."""
    pool, out = None, {"splits": False}
    for kind, head, o, n in _chunks(b, 8, len(b)):
        if kind == 0x0001:
            pool = Pool(b, o)
        elif kind == START:
            for a in _attributes(b[o:o + n], head)[2]:
                name = pool.get(struct.unpack_from("<I", a, 4)[0])
                if name == "versionCode":
                    out["code"], = struct.unpack_from("<I", a, 16)
                elif name in ("package", "versionName"):
                    out["package" if name == "package" else "name"] = _text(a, pool)
                elif name == "requiredSplitTypes":
                    out["splits"] = True
            return out
    raise ValueError("no manifest element")


def standalone(b):
    """Removes what makes Android refuse the base APK without its splits."""
    pool, out, done = None, bytearray(b[:8]), []
    for kind, head, o, n in _chunks(b, 8, len(b)):
        c = bytearray(b[o:o + n])
        if kind == 0x0001:
            pool = Pool(b, o)
        elif kind == START:
            c = _element(c, head, pool, done)
        out += c
    struct.pack_into("<I", out, 4, len(out))
    return bytes(out), done


def _attributes(c, head):
    first, size, count = struct.unpack_from("<HHH", c, head + 8)
    at = head + first
    return at, size, [bytes(c[at + i * size:at + (i + 1) * size]) for i in range(count)]


def _element(c, head, pool, done):
    tag = pool.get(struct.unpack_from("<I", c, head + 4)[0])
    at, size, attrs = _attributes(c, head)
    names = [pool.get(struct.unpack_from("<I", a, 4)[0]) for a in attrs]
    if tag == "manifest":
        keep = [a for a, n in zip(attrs, names) if n not in ("requiredSplitTypes", "splitTypes")]
        done += [n for n in names if n in ("requiredSplitTypes", "splitTypes")]
    elif tag == "application":
        keep = [a for a, n in zip(attrs, names) if n != "isSplitRequired"]
        done += [n for n in names if n == "isSplitRequired"]
    elif tag == "meta-data" and any(_text(a, pool) == REQUIRED for a in attrs):
        keep = [a[:16] + struct.pack("<I", 0) if n == "value" else a for a, n in zip(attrs, names)]
        done.append(REQUIRED)
    else:
        return c
    c = c[:at] + b"".join(keep) + c[at + len(attrs) * size:]
    struct.pack_into("<I", c, 4, len(c))
    struct.pack_into("<H", c, head + 12, len(keep))
    return c


def _text(a, pool):
    raw, = struct.unpack_from("<I", a, 8)
    return None if raw == 0xFFFFFFFF else pool.get(raw)
