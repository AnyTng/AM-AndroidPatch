#!/usr/bin/env python3
"""Patches Apple Music for Android. Run it with -h for the options."""
import argparse
import os
import secrets
import shutil
import sys
import tempfile
import time
import zipfile

if sys.version_info < (3, 8):
    sys.exit("Python 3.8 or later is needed.")

from patcher import apk, axml, edits, names, payload, tools
from patcher.code import Code
from patcher.dex import App
from patcher.names import NotFound

ROOT = os.path.dirname(os.path.abspath(__file__))
INPUT, OUTPUT, KEY = (os.path.join(ROOT, d) for d in ("input", "output", "key"))
KINDS = (".apkm", ".apks", ".xapk", ".apk")
APP = "com.apple.android.music"
APPLE = "88ba590ec2e1ea33c4458daf59489faee2cef297a9b4071e18cf82ef531100aa"
TRIED = ("7.1.0",)
FEATURES = {
    "atmos": "Dolby Atmos",
    "glass": "Liquid glass tab bar and mini player",
    "menus": "Liquid glass menus",
    "buttons": "Liquid glass buttons at the top",
    "lyrics": "Lyrics blur and springs",
    "covers": "Covers of albums with the same name",
}

# What a feature can't do without: the glass is the bar's, and the buttons open the menus.
NEEDS = {"menus": ("glass",), "buttons": ("glass", "menus"), "lyrics": ("glass",)}


def main():
    a = arguments()
    source = a.app or waiting()
    started = time.time()
    t = tools.Tools()
    with tempfile.TemporaryDirectory(prefix="am-patch-") as work:
        parts = apk.unpack(source, os.path.join(work, "in"))
        base = parts["base"]
        about = manifest(base)
        if about["package"] != APP:
            sys.exit("This is %s, not Apple Music." % about["package"])
        splits = pick(parts, about, a)
        print("Apple Music %s (%s)" % (about["name"], about["code"]))
        if about["name"] not in TRIED:
            print("  Not tried on a phone yet. Tried: %s" % ", ".join(TRIED))
        if APPLE not in apk.signers(t, base):
            print("  This file isn't signed by Apple, so someone changed it before you got it.")

        wanted = [f for f in FEATURES if f not in a.without]
        done, left = patch(base, os.path.join(work, "code"), t, wanted)
        for f in FEATURES:
            state = "on" if f in done else "off" if f in a.without else "LEFT OUT (%s)" % left[f]
            print("  %-38s %s" % (FEATURES[f], state))
        if not done:
            sys.exit("Nothing could be patched.")

        patched, whole = os.path.join(work, "base.apk"), os.path.join(work, "whole.apk")
        with open(os.path.join(work, "code", "ours.dex"), "rb") as f:
            apk.put_dex_first(base, patched, f.read())
        apk.merge(patched, splits, whole)
        out = a.output or os.path.join(OUTPUT, "AppleMusic-%s-patched.apk" % about["name"])
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        key, password = signing_key(a, t)
        final = os.path.join(work, "final.apk")
        apk.sign(t, whole, final, key, a.key_alias, password)
        crooked = apk.crooked(final)
        if crooked:
            sys.exit("The APK came out wrong: %s" % ", ".join(crooked[:3]))
        shutil.move(final, out)
    print("%s\n%.0f MB in %.0f s" % (out, os.path.getsize(out) / 1e6, time.time() - started))
    return 2 if left else 0


def arguments():
    p = argparse.ArgumentParser(description="Patches Apple Music for Android.",
                                epilog="Exit codes: 0 done, 1 failed, 2 done but a feature was left out.")
    p.add_argument("app", nargs="?", help="Apple Music as .apkm, .apks, .xapk or .apk, or a folder with its "
                                          "APKs (default: the file in input/)")
    p.add_argument("-o", "--output", help="where to write the APK (default: output/)")
    p.add_argument("--without", action="append", default=[], choices=list(FEATURES), metavar="FEATURE",
                   help="leave a feature out: %s. Can be repeated" % ", ".join(FEATURES))
    p.add_argument("--abi", default="arm64-v8a", choices=sorted(apk.ABIS.values()), help="default: arm64-v8a")
    p.add_argument("--density", choices=apk.DENSITIES, help="default: the sharpest in the file")
    p.add_argument("--key", help="keystore to sign with (default: key/signing.jks, made if missing)")
    p.add_argument("--key-alias", default="am", help="default: am")
    p.add_argument("--key-password", metavar="FILE", help="file with the keystore's password "
                                                          "(default: password.txt next to the keystore)")
    a = p.parse_args()
    left = [f for f in FEATURES if f not in a.without and set(NEEDS.get(f, ())) & set(a.without)]
    if left:
        p.error("some features need what you leave out: add %s" % " ".join("--without " + f for f in left))
    if a.app and not os.path.exists(a.app):
        p.error("no such file: %s" % a.app)
    return a


def waiting():
    os.makedirs(INPUT, exist_ok=True)
    found = [f for f in sorted(os.listdir(INPUT)) if f.lower().endswith(KINDS)]
    if len(found) == 1:
        return os.path.join(INPUT, found[0])
    if found:
        sys.exit("There are %d apps in %s. Leave one, or name the file: python patch.py FILE" % (len(found), INPUT))
    sys.exit("Put Apple Music (%s) in %s and run this again." % (", ".join(KINDS), INPUT))


def manifest(path):
    with zipfile.ZipFile(path) as z:
        return axml.info(z.read("AndroidManifest.xml"))


def pick(parts, about, a):
    """The splits for one kind of phone."""
    if len(parts) == 1:
        if about["splits"]:
            sys.exit("This is only a part of Apple Music. Get the bundle (.apkm, .apks or .xapk).")
        return []
    abis = {apk.ABIS[p]: p for p in parts if p in apk.ABIS}
    if a.abi not in abis:
        sys.exit("The file has no %s. It has: %s" % (a.abi, ", ".join(sorted(abis))))
    sizes = [d for d in apk.DENSITIES if d in parts]
    if a.density and a.density not in sizes or not sizes:
        sys.exit("The file has no %s images. It has: %s" % (a.density or "", ", ".join(sizes)))
    return [parts[abis[a.abi]], parts[a.density or sizes[-1]]]


def patch(base, work, t, wanted):
    """Writes ours.dex. Returns the features that made it and why the others didn't."""
    app = App(base)
    if app.get("LAnyGlass;"):
        sys.exit("This Apple Music is already patched. Start from the original.")
    known = names.Names(app, Code(app, base, t, work))
    texts, done, left = {}, [], {}
    resources = apk.resource_names(base)
    for f in wanted:
        try:
            for need in NEEDS.get(f, ()):
                if need not in done:
                    raise NotFound("it needs %s" % need)
            if hasattr(known, f):
                getattr(known, f)()
            for kind, need in names.RESOURCES.get(f, {}).items():
                for r in need:
                    if r not in resources.get(kind, ()):
                        raise NotFound("the app has no %s %s" % (kind, r))
            changed = getattr(edits, f)(known)
            own = {}
            if f != "atmos":
                own = payload.build(known, done + [f])
                payload.check(own, app, {"L%s;" % n for n in own}, known)
            texts.update(own)
            texts.update(changed)
            done.append(f)
        except (NotFound, KeyError, IndexError, StopIteration) as e:
            left[f] = str(e) or type(e).__name__
    if done:
        smali = os.path.join(work, "ours")
        os.makedirs(smali)
        for i, text in enumerate(texts.values()):
            with open(os.path.join(smali, "%d.smali" % i), "w", encoding="utf-8", newline="\n") as h:
                h.write(text)
        apk.run(t.smali + ["assemble", "--api", "28", "--output", os.path.join(work, "ours.dex"), smali])
    return done, left


def signing_key(a, t):
    key = a.key or os.path.join(KEY, "signing.jks")
    password = a.key_password or os.path.join(os.path.dirname(os.path.abspath(key)), "password.txt")
    if not os.path.exists(key):
        if a.key:
            sys.exit("No such keystore: %s" % key)
        os.makedirs(KEY, exist_ok=True)
        if not os.path.exists(password):
            with open(os.open(password, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600), "w") as f:
                f.write(secrets.token_urlsafe(24))
        apk.run([t.sibling("keytool"), "-genkeypair", "-keystore", key, "-storepass:file", password,
                 "-keypass:file", password, "-alias", a.key_alias, "-keyalg", "RSA", "-keysize", "3072",
                 "-validity", "10000", "-dname", "CN=AM-AndroidPatch"])
        print("New signing key in %s. Keep it: Android only updates an app signed with the same key." % KEY)
    if not os.path.exists(password):
        sys.exit("No password file: %s" % password)
    return key, password


if __name__ == "__main__":
    sys.exit(main())
