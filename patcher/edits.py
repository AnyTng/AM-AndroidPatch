"""The changes to the app's own classes. Each takes the smali text of a class and returns it changed."""
import re

from . import names as n
from .code import op, registers, span, target
from .names import NotFound, one


def atmos(names):
    """The phone decodes E-AC-3 but not its Atmos form, so the app is told that E-AC-3 will do."""
    out = {}
    text = names.code.text(names.need(n.CAPABILITIES).name)
    m = one("the Atmos check", [m for m in names.need(n.CAPABILITIES).methods
                                if m.name == "isDolbyAtmosAvailable" and len(m.args) == 1])
    a, b = span(text, m.sign)
    if text[a:b].count('"audio/eac3-joc"') != 1:
        raise NotFound("the Atmos check: it no longer asks for audio/eac3-joc")
    out[n.CAPABILITIES] = text[:a] + text[a:b].replace('"audio/eac3-joc"', '"audio/eac3"') + text[b:]

    codec = names.need(n.CODEC)
    one("the codec's format", [f for f in codec.fields if f.name == "mimeType"])
    m = one("the channel check", codec.named("isAudioChannelCountSupportedV21"))
    # The phone's decoder claims two channels and puts out six.
    out[n.CODEC] = at_start(names.code.text(codec.name), m.sign, 2, """
    iget-object v0, p0, %s->mimeType:Ljava/lang/String;
    const-string v1, "audio/eac3"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :any_other
    const/4 v0, 0x1
    return v0
    :any_other
""" % codec.name)
    return out


def glass(names):
    c = names.need(n.CONTENT)
    text = names.code.text(c.name)
    text = after(text, c.name, "onViewCreated(%sLandroid/os/Bundle;)V" % n.VIEW,
                 "invoke-static {p0, p1}, LAnyGlass;->attach(Ljava/lang/Object;%s)V" % n.VIEW)

    remove = names.members["Lapple/Player;", "removeListener"]
    text = swap(text, "onDestroy()V", "where the main screen closes",
                lambda l: op(l).startswith("invoke") and target(l).endswith("->" + remove.sign),
                lambda l: "invoke-static {%s}, LAnyFollow;->leave(%s%s)V" % (
                    ", ".join(registers(l)), names.classes["Lapple/Player;"],
                    names.classes["Lapple/Player$Listener;"]))
    return {c.name: text}


def menus(names):
    """The … menus open in our dialog. When it says no, the app goes on with its own."""
    out = {}
    c = names.need(n.ACTIONS)
    out[c.name] = at_start(names.code.text(c.name), "onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;", 1, """
    invoke-static {p0}, LAnyMenu;->sheet(%s)Landroid/app/Dialog;
    move-result-object v0
    if-eqz v0, :any_sheet
    return-object v0
    :any_sheet
""" % c.name)
    c = names.overflow
    out[c.name] = at_start(names.code.text(c.name), "performClick()Z", 1, """
    invoke-static {p0}, LAnyMenu;->overflow(%s)Z
    move-result v0
    if-eqz v0, :any_menu
    return v0
    :any_menu
""" % n.VIEW)
    return out


def lyrics(names):
    out = {names.mover: _spring(names)}
    name, text = _wait(names)
    out[name] = text
    for ours in ("Lapple/LineLyrics;", "Lapple/WordLyrics;"):
        c = names.classes[ours]
        out[c] = _dim(names.code.text(c))
    return out


def _spring(names):
    """Hands every line to our spring just before the app starts to move it."""
    text = names.code.text(names.mover)
    holder = names.classes["Lapple/ViewHolder;"]
    body = names.code.body(next(m for m in names.need(names.mover).methods if m.sign == "run()V"))
    start = "Landroid/view/ViewPropertyAnimator;->start()V"
    at = one("where a line starts to move", [i for i, l in enumerate(body) if l.endswith(start)])
    made = [l for l in body[:at] if op(l).startswith("invoke-direct") and "-><init>(" in l
            and holder in target(l) and names.animator in target(l)][-1:]
    ends = one("what ends a line's move", made)
    line = registers(ends)[1 + position(target(ends), holder)]
    moves = one("the moves", {registers(l)[0] for l in body if "Ljava/util/ArrayList;->clear()V" in l})
    animator = registers(body[at])[0]
    low = all(r[0] == "p" or int(r[1:]) < 16 for r in (animator, line, moves))
    if not low or "p" in animator + line + moves:
        raise NotFound("where a line starts to move: its registers are out of reach")
    hook = "invoke-static {%s, %s, %s}, LAnyLyrics;->spring(Landroid/view/ViewPropertyAnimator;%sLjava/util/ArrayList;)V" % (
        animator, line, moves, holder)
    return swap(text, "run()V", "where a line starts to move", lambda l: l.endswith(start),
                lambda l: hook + "\n\n    " + l)


def position(ref, kind):
    """The register offset of the first argument of a type. Long and double take two."""
    i = 0
    for t in re.findall(r"\[*(?:L[^;]+;|[A-Z])", ref[ref.index("(") + 1:ref.index(")")]):
        if t == kind:
            return i
        i += 2 if t in "JD" else 1
    raise NotFound("an argument of the type %s" % kind)


def _wait(names):
    """The next line starts at once. The app waits for the previous line to come to rest."""
    app = names.app
    base = [c for c in app.chain(names.animator)][-1]
    asks = one("asking whether lines move", [
        m for m in base.methods if len(m.args) == 1 and m.returns == "Z" and app.get(m.args[0])
        and app.get(m.args[0]).interface and len(app.get(m.args[0]).methods) == 1])
    done = app.get(asks.args[0]).methods[0]
    near = [c.name for c in app.classes.values() if c.of(n.LYRICS, False)]
    names.code.load(near)
    test = lambda l: op(l) == "invoke-virtual" and target(l).endswith("->" + asks.sign)
    found = one("where the next line waits", [
        (c, m) for c in near for m in app.get(c).methods
        if not m.abstract and any(test(l) for l in names.code.body(m))])
    body = names.code.body(found[1])
    i = next(i for i, l in enumerate(body) if test(l))
    if op(body[i + 1]).startswith("move-result"):
        raise NotFound("where the next line waits: the answer is used")
    text = swap(names.code.text(found[0]), found[1].sign, "where the next line waits", test,
                lambda l: "invoke-interface {%s}, %s" % (registers(l)[1], done.ref))
    return found[0], text


def _dim(text):
    """The line just sung fades at once and in 200 ms, not after 250 ms and in 350 ms."""
    lines, last, found = text.split("\n"), None, 0
    for i, l in enumerate(lines):
        s = l.strip()
        if not s or s.startswith((".", "#", ":")):
            continue
        if s.startswith("const-wide/16") and s.endswith(" 0xfa"):
            last = (i, 0)
        elif last and s.startswith("const-wide/16") and s.endswith(" 0x15e"):
            lines[last[0]] = lines[last[0]].replace("0xfa", "0x0")
            lines[i] = l.replace("0x15e", "0xc8")
            last, found = None, found + 1
        elif last:
            last = (last[0], last[1] + 1) if last[1] < 1 else None
    if not found:
        raise NotFound("how a sung line fades")
    return "\n".join(lines)


# ---- Smali

def swap(text, sign, what, test, new):
    """Replaces the one instruction of a method that passes the test."""
    a, b = span(text, sign)
    lines = text[a:b].split("\n")
    at = one(what, [i for i, l in enumerate(lines) if l.strip() and l.strip()[0] not in ".:#" and test(l.strip())])
    lines[at] = "    " + new(lines[at].strip())
    return text[:a] + "\n".join(lines) + text[b:]


def at_start(text, sign, needs, code):
    """Puts code before a method's first instruction."""
    a, b = span(text, sign)
    lines = text[a:b].split("\n")
    head = next(i for i, l in enumerate(lines) if l.strip().startswith(".locals"))
    if int(lines[head].split()[1]) < needs:
        lines[head] = "    .locals %d" % needs
    i, depth = head + 1, 0
    while depth or not lines[i].strip() or lines[i].strip().startswith((".annotation", ".param", ".end")):
        s = lines[i].strip()
        depth += s.startswith(".annotation") - s.startswith(".end annotation")
        i += 1
    return text[:a] + "\n".join(lines[:i] + code.strip("\n").split("\n") + [""] + lines[i:]) + text[b:]


def after(text, owner, sign, code):
    """Runs code once a method is done. The method moves to another name, so its registers don't matter."""
    a, b = span(text, sign)
    head, rest = text[a:b].split("\n", 1)
    name, args = sign.split("(", 1)
    head = head.replace(" %s(" % name, " any_%s(" % name)
    # Both run on the same object, and nothing below it may take the method over.
    head = re.sub(r"\b(public|protected) (?!.*\bfinal\b)", r"\1 final ", head, count=1)
    count = len(re.findall(r"\[*(?:L[^;]+;|[A-Z])", args[:args.index(")")])) + 1
    new = """

.method public %s
    .locals 0

    invoke-virtual {%s}, %s->any_%s

    %s

    return-void
.end method""" % (sign, ", ".join("p%d" % i for i in range(count)), owner, sign, code)
    return text[:a] + head + "\n" + rest + new + text[b:]
