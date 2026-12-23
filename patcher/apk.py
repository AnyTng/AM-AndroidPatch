"""Reads, rewrites, merges, aligns and signs APK files."""
import os
import re
import struct
import subprocess
import zipfile

from . import arsc, axml, prof
from .dex import dex_name

ABIS = {"arm64_v8a": "arm64-v8a", "armeabi_v7a": "armeabi-v7a", "x86": "x86", "x86_64": "x86_64"}
DENSITIES = ("ldpi", "mdpi", "tvdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi")


def signature(name):
    return name == "stamp-cert-sha256" or bool(
        re.fullmatch(r"META-INF/[^/]+\.(SF|RSA|DSA|EC|MF)", name))


def unpack(source, out):
    """Copies the APKs of a bundle, a folder or a lone APK to out: {split name: path}."""
    os.makedirs(out, exist_ok=True)
    found = {}
    if os.path.isdir(source):
        for n in sorted(os.listdir(source)):
            if n.endswith(".apk"):
                found[n] = os.path.join(source, n)
    elif not zipfile.is_zipfile(source):
        raise SystemExit("%s isn't an app. If you just downloaded it, try again." % source)
    else:
        with zipfile.ZipFile(source) as z:
            names = z.namelist()
            if "AndroidManifest.xml" in names:
                found["base.apk"] = source
            else:
                for n in names:
                    if n.endswith(".apk"):
                        short = os.path.basename(n)
                        found[short] = os.path.join(out, short)
                        with z.open(n) as i, open(found[short], "wb") as o:
                            while True:
                                part = i.read(1 << 20)
                                if not part:
                                    break
                                o.write(part)
    if not found:
        raise SystemExit("No APK in %s" % source)
    parts = {}
    for n, p in found.items():
        # split_config.xxhdpi.apk from most sources, base-xxhdpi.apk from bundletool.
        m = re.search(r"(?:config\.|^base-)([a-z0-9_]+)\.apk$", n)
        parts[m[1] if m and m[1] != "master" else "base"] = p
    if "base" not in parts:
        raise SystemExit("No base APK in %s" % source)
    return parts


def put_dex_first(source, target, dex):
    """Android takes a class from the first DEX that has it, so ours goes in front and the app's stay as they are."""
    with zipfile.ZipFile(source) as z:
        names, i = set(z.namelist()), 1
        while dex_name(i) in names:
            i += 1
        kind = z.getinfo(dex_name(1)).compress_type
        old = [z.read(dex_name(k)) for k in range(1, i)]
        listed = {prof.PROFILE, prof.SUMMARY} <= names and prof.shift(z.read(prof.PROFILE), z.read(prof.SUMMARY), dex)
    new = {dex_name(k + 2): d for k, d in enumerate(old)}
    last = {dex_name(i): (new.pop(dex_name(i)), kind)}
    if listed:
        # Without it, Android runs the app through its interpreter for days.
        new.update({prof.PROFILE: listed[0], prof.SUMMARY: listed[1]})
        last[prof.EARLY] = (listed[0], zipfile.ZIP_STORED)
    rewrite(source, target, dict(new, **{dex_name(1): dex}), last)


def rewrite(source, target, replace=None, add=None):
    """Copies an APK without its signature. Entries keep their order and compression."""
    replace, add = dict(replace or {}), dict(add or {})
    with zipfile.ZipFile(source) as z, zipfile.ZipFile(target, "w") as w:
        for i in z.infolist():
            if signature(i.filename):
                continue
            _put(w, i, replace.pop(i.filename) if i.filename in replace else z.read(i.filename))
        for n, (data, kind) in add.items():
            i = zipfile.ZipInfo(n, (1981, 1, 1, 1, 1, 2))
            i.compress_type = kind
            _put(w, i, data)
    if replace:
        raise ValueError("not in the APK: %s" % ", ".join(replace))


def _put(w, i, data):
    n = zipfile.ZipInfo(i.filename, i.date_time)
    n.compress_type, n.external_attr = i.compress_type, i.external_attr
    if n.compress_type == zipfile.ZIP_STORED:
        # What isn't compressed is read straight from the file, so it has to start at a round place.
        step = _step(n.filename)
        start = w.fp.tell() + 30 + len(n.filename.encode("utf-8")) + 6
        n.extra = struct.pack("<HHH", 0xD935, 2 + -start % step, step) + b"\0" * (-start % step)
    w.writestr(n, data)


def _step(name):
    return 16384 if name.endswith(".so") else 4


def crooked(path):
    """Uncompressed files that don't start where Android wants them."""
    out = []
    with zipfile.ZipFile(path) as z, open(path, "rb") as f:
        for i in z.infolist():
            if i.compress_type == zipfile.ZIP_STORED and i.file_size:
                f.seek(i.header_offset + 26)
                name, extra = struct.unpack("<HH", f.read(4))
                if (i.header_offset + 30 + name + extra) % (4096 if i.filename.endswith(".so") else 4):
                    out.append(i.filename)
    return out


def merge(base, splits, target):
    """One APK out of the base and its splits. Returns what the base gained."""
    with zipfile.ZipFile(base) as z:
        table, manifest = z.read("resources.arsc"), z.read("AndroidManifest.xml")
        have = set(z.namelist())
    add, before = {}, arsc.Table(table).values()
    wanted = {i: dict(v) for i, v in before.items()}
    for s in splits:
        with zipfile.ZipFile(s) as z:
            for i in z.infolist():
                n = i.filename
                if n == "resources.arsc":
                    data = z.read(n)
                    for rid, v in arsc.Table(data).values().items():
                        wanted.setdefault(rid, {}).update(v)
                    table = arsc.add_split(table, data)
                elif n == "AndroidManifest.xml" or signature(n) or n in have:
                    continue
                else:
                    add[n] = (z.read(n), i.compress_type)
    if arsc.Table(table).values() != wanted:
        raise ValueError("the merge lost a resource")
    manifest, removed = axml.standalone(manifest)
    rewrite(base, target, {"resources.arsc": table, "AndroidManifest.xml": manifest}, add)
    missing = _missing_files(target)
    if missing:
        raise ValueError("the table names files the APK lacks: %s" % ", ".join(sorted(missing)[:5]))
    return {"files": len(add), "resources": len(wanted) - len(before), "manifest": removed}


def resource_names(path):
    """{type: names} of the app's resources."""
    out = {}
    with zipfile.ZipFile(path) as z:
        for p in arsc.Table(z.read("resources.arsc")).packages:
            kinds = [p.type_pool.get(i) for i in range(len(p.type_pool.offsets))]
            for kind, c in p.parts:
                if kind == arsc.TYPE:
                    for _, at in arsc._entries(c):
                        (k, f), _ = arsc._slots(c, at)
                        out.setdefault(kinds[c[8] - 1], set()).add(p.key_pool.get(struct.unpack_from(f, c, k)[0]))
    return out


def _missing_files(path):
    with zipfile.ZipFile(path) as z:
        names, table = set(z.namelist()), arsc.Table(z.read("resources.arsc"))
        out = set()
        for v in table.values().values():
            for _, value in v.values():
                if isinstance(value[1], str) and value[1].startswith("res/") and value[1] not in names:
                    out.add(value[1])
        return out


def sign(tools, source, target, key, alias, password_file):
    run(tools.apksigner + ["sign", "--ks", key, "--ks-key-alias", alias,
                           "--ks-pass", "file:" + password_file, "--min-sdk-version", "28",
                           "--v1-signing-enabled", "false", "--v2-signing-enabled", "true",
                           "--v3-signing-enabled", "true", "--v4-signing-enabled", "false",
                           "--out", target, source])
    if not signers(tools, target):
        raise SystemExit("The signature of the new APK doesn't hold.")


def signers(tools, path):
    """The SHA-256 of every certificate that signed an APK. Google adds its own for newer Androids."""
    try:
        out = run(tools.apksigner + ["verify", "--min-sdk-version", "28", "--print-certs", path])
    except SystemExit:
        return []
    return re.findall(r"SHA-256 digest: (\w+)", out)


def run(cmd, **kw):
    p = subprocess.run(cmd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT, universal_newlines=True, **kw)
    if p.returncode:
        raise SystemExit("%s failed:\n%s" % (os.path.basename(cmd[0]), p.stdout[-3000:]))
    return p.stdout
