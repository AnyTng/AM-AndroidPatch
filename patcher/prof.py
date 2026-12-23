"""The app's list of code that Android compiles ahead of time. It goes by the names of the DEX files, which our DEX shifts."""
import struct
import zlib

from .dex import dex_name

PROFILE, SUMMARY = "assets/dexopt/baseline.prof", "assets/dexopt/baseline.profm"
# Newer Androids read it from here when the app is installed, without waiting for its first start.
EARLY = "assets/art-profile/baseline.prof"


def shift(profile, summary, ours):
    """(profile, summary) for the app's DEX files one place further and [ours] in front. None if the format is another one."""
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
    new = b"".join(out)
    packed = zlib.compress(new, 9)
    profile = profile[:8] + struct.pack("<BII", count + 1, len(new), len(packed)) + packed

    count, = struct.unpack_from("<H", summary, 8)
    body = zlib.decompress(summary[18:])
    out, at = [struct.pack("<HH", 0, len(dex_name(1))) + dex_name(1).encode()
               + struct.pack("<IH", types, len(classes)) + _steps(classes)], 0
    for _ in range(count):
        index, key = struct.unpack_from("<HH", body, at)
        name = _next(body[at + 4:at + 4 + key])
        at += 4 + key
        total, some = struct.unpack_from("<IH", body, at)
        out.append(struct.pack("<HH", index + 1 if index else len(out), len(name)) + name + body[at:at + 6 + 2 * some])
        at += 6 + 2 * some
    if at != len(body):
        return None
    new = b"".join(out)
    packed = zlib.compress(new, 9)
    return profile, summary[:8] + struct.pack("<HII", count + 1, len(new), len(packed)) + packed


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
