"""Finds Java and downloads the tools the patcher needs, checked against known hashes."""
import glob
import hashlib
import os
import re
import shutil
import subprocess
import sys
import urllib.request
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, ".tools")

SMALI = "https://github.com/baksmali/smali/releases/download/3.0.9/"
FILES = {
    "baksmali.jar": (SMALI + "baksmali-3.0.9-fat.jar",
                     "af4a818f6e9bfcaa31b2de2ddd99117d99725d76d666e9257e633d305d2bd4d4"),
    "smali.jar": (SMALI + "smali-3.0.9-fat.jar",
                  "cf62fc25646a7ecdbb09f1c6b763ebc7e9df609292d96b3bbe03fba3a42cd9e4"),
    # Carries Google's own apksigner, which has no download of its own outside the Android SDK.
    "uber-apk-signer.jar": ("https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/"
                            "uber-apk-signer-1.3.0.jar",
                            "e1299fd6fcf4da527dd53735b56127e8ea922a321128123b9c32d619bba1d835"),
}
APKSIGNER = "lib/apksigner_33_0_2.jar"


class Tools:
    def __init__(self):
        self.java = _java()
        self.baksmali = self._jar(_get("baksmali.jar"))
        self.smali = self._jar(_get("smali.jar"))
        signer = os.path.join(CACHE, "apksigner.jar")
        with zipfile.ZipFile(_get("uber-apk-signer.jar")) as z:
            data = z.read(APKSIGNER)
        if not os.path.exists(signer) or os.path.getsize(signer) != len(data):
            with open(signer, "wb") as f:
                f.write(data)
        self.apksigner = self._jar(signer)

    def _jar(self, path):
        return [self.java, "-jar", path]

    def sibling(self, name):
        """Another program of the same Java."""
        exe = ".exe" if os.name == "nt" else ""
        path = os.path.join(os.path.dirname(os.path.realpath(self.java)), name + exe)
        found = path if os.path.exists(path) else shutil.which(name)
        if not found:
            sys.exit("This Java has no %s: %s" % (name, self.java))
        return found


def _java():
    exe = "java.exe" if os.name == "nt" else "java"
    places = [os.path.join(os.environ["JAVA_HOME"], "bin", exe)] if os.environ.get("JAVA_HOME") else []
    places += [shutil.which("java"),
               "/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin/java",
               "/opt/homebrew/opt/openjdk/bin/java", "/usr/local/opt/openjdk/bin/java",
               os.path.expanduser("~/android-studio/jbr/bin/java"), "/opt/android-studio/jbr/bin/java"]
    places += sorted(glob.glob("/Library/Java/JavaVirtualMachines/*/Contents/Home/bin/java"), reverse=True)
    for base in filter(None, (os.environ.get("ProgramFiles"), os.environ.get("LOCALAPPDATA"))):
        places += [os.path.join(base, "Android", "Android Studio", "jbr", "bin", exe)]
        for maker in ("Java", "Eclipse Adoptium", "Microsoft", "Zulu"):
            places += sorted(glob.glob(os.path.join(base, maker, "*", "bin", exe)), reverse=True)
    for p in filter(None, places):
        try:
            # On a Mac without Java, /usr/bin/java exists and only says that there is none.
            out = subprocess.run([p, "-version"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                 stdin=subprocess.DEVNULL, universal_newlines=True)
        except OSError:
            continue
        m = re.search(r'version "(?:1\.)?(\d+)', out.stdout)
        if out.returncode == 0 and m and int(m[1]) >= 11:
            return p
    sys.exit("Java 11 or later not found. Install one, for example from https://adoptium.net, "
             "or set JAVA_HOME.")


def _get(name):
    url, want = FILES[name]
    path = os.path.join(CACHE, name)
    if os.path.exists(path) and _hash(path) == want:
        return path
    os.makedirs(CACHE, exist_ok=True)
    print("Downloading %s" % name)
    part = path + ".part"
    try:
        with urllib.request.urlopen(url) as r, open(part, "wb") as f:
            shutil.copyfileobj(r, f)
    except OSError as e:
        sys.exit("Could not download %s: %s\nYou can save %s as %s yourself." % (name, e, url, path))
    if _hash(part) != want:
        os.remove(part)
        sys.exit("%s is not the file it should be. Nothing was used." % url)
    os.replace(part, path)
    return path


def _hash(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for part in iter(lambda: f.read(1 << 20), b""):
            h.update(part)
    return h.hexdigest()
