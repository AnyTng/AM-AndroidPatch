#!/usr/bin/env python3
"""Compiles java/ into payload/. Only needed after a change in java/ or stubs/.

Needs a JDK and the Android SDK (platform 33 or later and any build-tools).
"""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

from patcher import tools

ROOT = os.path.dirname(os.path.abspath(__file__))


def newest(*pattern):
    """The match with the highest version number in the * of the pattern."""
    number = lambda p: [int(n) for n in re.findall(r"\d+", p[len(pattern[0]):])]
    return max(glob.glob(os.path.join(*pattern)), default=None, key=number)


def main():
    sdk = next((p for p in (os.environ.get("ANDROID_HOME"), os.environ.get("ANDROID_SDK_ROOT"),
                            os.path.expanduser("~/Library/Android/sdk"), os.path.expanduser("~/Android/Sdk"),
                            os.path.join(os.environ.get("LOCALAPPDATA", ""), "Android", "Sdk"))
                if p and os.path.isdir(p)), None)
    android = os.environ.get("ANDROID_JAR") or sdk and newest(sdk, "platforms", "android-*", "android.jar")
    d8 = os.environ.get("D8_JAR") or sdk and newest(sdk, "build-tools", "*", "lib", "d8.jar")
    if not android or not d8:
        sys.exit("Android SDK not found. Set ANDROID_HOME, or ANDROID_JAR and D8_JAR.")
    t = tools.Tools()
    javac = t.sibling("javac")
    with tempfile.TemporaryDirectory() as w:
        for d in ("stubs", "classes", "dex"):
            os.mkdir(os.path.join(w, d))
        find = lambda d: [os.path.join(b, f) for b, _, fs in os.walk(os.path.join(ROOT, d)) for f in fs if f.endswith(".java")]
        base = [javac, "-nowarn", "-Xlint:-options", "--release", "8"]
        subprocess.check_call(base + ["-cp", android, "-d", os.path.join(w, "stubs")] + find("stubs"))
        subprocess.check_call(base + ["-cp", android + os.pathsep + os.path.join(w, "stubs"),
                                      "-d", os.path.join(w, "classes")] + find("java"))
        subprocess.check_call([t.java, "-cp", d8, "com.android.tools.r8.D8", "--release", "--min-api", "28",
                               "--lib", android, "--classpath", os.path.join(w, "stubs"),
                               "--output", os.path.join(w, "dex")]
                              + glob.glob(os.path.join(w, "classes", "*.class")))
        out = os.path.join(ROOT, "payload")
        shutil.rmtree(out, ignore_errors=True)
        subprocess.check_call(t.baksmali + ["disassemble", "--debug-info", "false", "--output", out,
                                            os.path.join(w, "dex", "classes.dex")])
    print("payload/: %d classes" % len(os.listdir(out)))


if __name__ == "__main__":
    main()
