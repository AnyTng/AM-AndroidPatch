"""The app's list of code that Android compiles ahead of time. It goes by the names of the DEX files, which our DEX shifts."""
import struct
import zlib

from .dex import dex_name

PROFILE, SUMMARY = "assets/dexopt/baseline.prof", "assets/dexopt/baseline.profm"
# Newer Androids read it from here when the app is installed, without waiting for its first start.
EARLY = "assets/art-profile/baseline.prof"


def shift(profile, summary, ours):
    """(profile, summary, early) for the app's DEX files one place further and [ours] in front. None if the format is another one."""
    if profile[:8] != b"pro\0" + b"010\0" or summary[:8] != b"prm\0" + b"002\0":
        return None
    count = profile[8]
    body = zlib.decompress(profile[17:])
    heads, at = [], 0
    for _ in range(count):
        key, types, hot, crc, methods = struct.unpack_from("<HHIII", body, at)
        heads.append((body[at + 16:at + 16 + key], types, hot, crc, methods))
        at += 16 + key
    types, methods = struct.unpack_from("<I", ours, 0x40)[0], struct.unpack_from("<I", ours, 0x58)[0]
    classes = _classes(ours)
    # Every method of ours: one step from the last, and nothing known about what it calls.
    hot = b"".join(struct.pack("<HH", 1 if i else 0, 0) for i in range(methods))
    flags = bytes((2 * methods + 7) // 8)
    out = [_head(dex_name(1).encode(), len(classes), len(hot), zlib.crc32(ours), methods)]
    out += [_head(_next(k), t, h, c, m) for k, t, h, c, m in heads]
    out += [hot, _steps(classes), flags, body[at:]]
    # What the early one says about each file: CRC, methods, hot methods, classes and flags.
    parts = [(zlib.crc32(ours), methods, hot, _steps(classes), flags)]
    for _, t, h, c, m in heads:
        cut = [body[at:at + h], body[at + h:at + h + 2 * t], body[at + h + 2 * t:at + h + 2 * t + (2 * m + 7) // 8]]
        at += sum(map(len, cut))
        parts.append((c, m) + tuple(cut))
    if at != len(body):
        return None
    new = b"".join(out)
    packed = zlib.compress(new, 9)
    profile = profile[:8] + struct.pack("<BII", count + 1, len(new), len(packed)) + packed

    count, = struct.unpack_from("<H", summary, 8)
    body = zlib.decompress(summary[18:])
    out, at = [struct.pack("<HH", 0, len(dex_name(1))) + dex_name(1).encode()
               + struct.pack("<IH", types, len(classes)) + _steps(classes)], 0
    totals = [types]
    for _ in range(count):
        index, key = struct.unpack_from("<HH", body, at)
        name = _next(body[at + 4:at + 4 + key])
        at += 4 + key
        total, some = struct.unpack_from("<IH", body, at)
        totals.append(total)
        out.append(struct.pack("<HH", index + 1 if index else len(out), len(name)) + name + body[at:at + 6 + 2 * some])
        at += 6 + 2 * some
    if at != len(body):
        return None
    new = b"".join(out)
    packed = zlib.compress(new, 9)
    return profile, summary[:8] + struct.pack("<HII", count + 1, len(new), len(packed)) + packed, _early(parts, totals)


def _early(parts, totals):
    """The same in the format that Android itself has used since version 12."""
    files, classes, methods = [struct.pack("<H", len(parts))], [], []
    for i, ((crc, count, hot, steps, flags), types) in enumerate(zip(parts, totals)):
        name = b"base.apk" + (b"!" + dex_name(i + 1).encode() if i else b"")
        files.append(struct.pack("<IIIH", crc, types, count, len(name)) + name)
        classes.append(struct.pack("<HH", i, len(steps) // 2) + steps)
        # 7 stands for hot, used at the start, and used after it. The last two have a bit for every method.
        methods.append(struct.pack("<HIH", i, 2 + len(flags) + len(hot), 7) + flags + hot)
    sections = [(0, b"".join(files), False), (2, b"".join(classes), True), (3, b"".join(methods), True)]
    at, heads, data = 12 + 16 * len(sections), [], []
    for kind, plain, pack in sections:
        body = zlib.compress(plain, 9) if pack else plain
        heads.append(struct.pack("<IIII", kind, at, len(body), len(plain) if pack else 0))
        data.append(body)
        at += len(body)
    return b"pro\0" + b"015\0" + struct.pack("<I", len(sections)) + b"".join(heads + data)


def _head(key, types, hot, crc, methods):
    return struct.pack("<HHIII", len(key), types, hot, crc, methods) + key


def _next(key):
    name = key.decode()
    i = 1
    while dex_name(i) != name:
        i += 1
    return dex_name(i + 1).encode()


def _classes(dex):
    count, at = struct.unpack_from("<II", dex, 0x60)
    return sorted(struct.unpack_from("<I", dex, at + 32 * i)[0] for i in range(count))


def _steps(ids):
    return b"".join(struct.pack("<H", a - b) for a, b in zip(ids, [0] + ids))
