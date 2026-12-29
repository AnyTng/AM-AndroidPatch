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

    sink = names.need(n.SINK)
    one("the track's channels", [f for f in sink.fields if f.name == "outputChannelConfig"])
    decodes = one("the decoder check", names.need(n.CAPABILITIES).taking(
        n.STRING, "Lcom/google/android/exoplayer2/audio/AudioCapabilities;", returns="Z", static=True))
    read = n.SOUND + "->getAudioAttributesV21()Landroid/media/AudioAttributes;"
    text = swap(names.code.text(sink.name), "createAudioTrackV21(Z%sI)Landroid/media/AudioTrack;" % n.SOUND,
                "where the track's sound is described",
                lambda l: op(l).startswith("invoke") and target(l) == read,
                lambda l: "invoke-static {p0, %s}, %s->any_sound(%s%s)Landroid/media/AudioAttributes;" % (
                    registers(l)[0], sink.name, sink.name, n.SOUND))
    out[sink.name] = text + PLAIN % {"sink": sink.name, "sound": n.SOUND, "read": read, "decodes": decodes.ref}
    return out


# Without the Atmos part, 5.1 sounds worse through Android's own Spatial Audio than folded down to
# stereo, so those tracks ask Android to leave them alone. That exists from Android 12L on.
PLAIN = """

.method public static any_sound(%(sink)s%(sound)s)Landroid/media/AudioAttributes;
    .locals 3

    invoke-virtual {p1}, %(read)s
    move-result-object v0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x20
    if-lt v1, v2, :any_done
    iget v1, p0, %(sink)s->outputChannelConfig:I
    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I
    move-result v1
    const/4 v2, 0x2
    if-le v1, v2, :any_done
    const-string v1, "audio/eac3-joc"
    const/4 v2, 0x0
    invoke-static {v1, v2}, %(decodes)s
    move-result v1
    if-nez v1, :any_done
    new-instance v1, Landroid/media/AudioAttributes$Builder;
    invoke-direct {v1, v0}, Landroid/media/AudioAttributes$Builder;-><init>(Landroid/media/AudioAttributes;)V
    const/4 v0, 0x1
    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setSpatializationBehavior(I)Landroid/media/AudioAttributes$Builder;
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v0
    :any_done
    return-object v0
.end method
"""


def covers(names):
    """Two albums with the same name share one cover in the app's library. A song's own data has the right one."""
    out, find, found = {}, names.find_cover, names.cover_found
    out[find.owner] = at_start(names.code.text(find.owner), find.sign, 4, """
    move-object/from16 v0, p1
    iget-object v1, v0, %s
    iget-object v2, v0, %s
    invoke-static {v1, v2}, LAnyCover;->of(%s%s)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :any_ask
    move-object/from16 v3, p2
    invoke-%s {v3, v1, v2}, %s
    return-void
    :any_ask
""" % (names.cover_item.ref, names.cover_kind.ref, n.ITEM, n.COVER,
       "interface" if names.need(found.owner).interface else "virtual", found.ref))

    playing = names.need(n.PLAYING)
    where = one("where the playing song's picture is", playing.taking("I", "I", returns=n.STRING))
    text = names.code.text(playing.name)
    body = names.code.body(where)
    at = one("the album's number", [i for i, l in enumerate(body) if op(l) == "invoke-interface"
                                    and target(l).endswith("->getCollectionPersistentId()J")])
    item, number, kind = registers(body[at])[0], registers(body[at + 1])[0], body[at + 2]
    if op(body[at + 1]) != "move-result-wide" or not re.fullmatch(r"const/4 v\d+, 0x3", kind):
        raise NotFound("the picture of the playing song: it no longer goes by its album")
    field = one("the playing song", [f for c in names.app.chain(playing.name) for f in c.fields
                                     if f.name == "playbackItem"])
    a, b = span(text, where.sign)
    m = text[a:b]
    if m.count(kind) != 1:
        raise NotFound("the kind of the playing song's picture")
    m = m.replace(body[at], "invoke-static {%s}, LAnyCover;->id(%s)J" % (item, n.ITEM))
    m = m.replace(kind, """iget-object %(k)s, p0, %(f)s
    invoke-static {%(n)s, %(w)s, %(k)s}, LAnyCover;->kind(J%(i)s)I
    move-result %(k)s""" % {"k": registers(kind)[0], "f": field.ref, "n": number, "i": n.ITEM,
                            "w": number[0] + str(int(number[1:]) + 1)})
    out[playing.name] = text[:a] + m + text[b:]

    pictures = names.need(n.PICTURES)
    source = one("where a picture comes from", pictures.taking("I", "J", "J", n.STRING, returns=n.STRING, static=True))
    out[pictures.name] = at_start(names.code.text(pictures.name), source.sign, 1, """
    invoke-static {p0, p5}, LAnyCover;->file(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :any_ask
    return-object v0
    :any_ask
""")

    page = names.need(n.PAGE)
    shown = one("an album's page", page.taking("Landroid/os/Bundle;", "Z", returns=n.ITEM, static=False))
    text = names.code.text(page.name)
    a, _ = span(text, shown.sign)
    head = text[a:text.index("\n", a)]
    inner = head.replace(" %s(" % shown.name, " any_%s(" % shown.name).replace("public ", "public final ", 1)
    out[page.name] = text[:a] + inner + text[a + len(head):] + """

.method public %(sign)s
    .locals 1

    invoke-virtual {p0, p1, p2}, %(page)s->any_%(sign)s
    move-result-object v0
    invoke-static {p0, v0}, LAnyCover;->colours(%(page)s%(item)s)V
    return-object v0
.end method
""" % {"sign": shown.sign, "page": page.name, "item": n.ITEM}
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

    size, read = names.cover_size, names.cover_read
    sizes = at_start(names.code.text(size.owner), size.sign, 1, """
    invoke-static/range {p0 .. p3}, LAnyArt;->waits(%s%sIZ)Z
    move-result v0
    if-eqz v0, :any_now
    return-void
    :any_now
""" % (size.owner, n.VIEW))
    sizes = swap(sizes, size.sign, "where the cover's size starts to change",
                 lambda l: op(l).startswith("invoke") and target(l) == "Landroid/animation/AnimatorSet;->start()V",
                 lambda l: "invoke-static {%s}, LAnyArt;->start(Landroid/animation/AnimatorSet;)V" % registers(l)[0])
    watcher = at_start(names.code.text(read.owner), read.sign, 0, """
    invoke-static/range {p1 .. p1}, LAnyArt;->settle(%s)V
""" % n.VIEW)
    move, cover = names.cover_move, names.cover_view.ref
    a, _ = span(watcher, move.sign)
    head = watcher[a:watcher.index("\n", a)]
    watcher = watcher[:a] + head.replace(" %s(" % move.name, " any_%s(" % move.name) + watcher[a + len(head):] + """

%(head)s
    .locals 1

    iget-object v0, p0, %(cover)s
    invoke-static {v0}, LAnyArt;->moving(%(view)s)V
    invoke-virtual {p0, p1}, %(own)s->any_%(sign)s
    iget-object v0, p0, %(cover)s
    invoke-static {v0, p1}, LAnyArt;->moved(%(view)sF)V
    return-void
.end method
""" % {"head": head, "cover": cover, "view": n.VIEW, "own": move.owner, "sign": move.sign}
    return {c.name: text, size.owner: sizes, read.owner: watcher}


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
    out[c.name] = at_start(out[c.name], "dismiss()V", 1, """
    invoke-static {p0}, LAnyMenu;->stays(%s)Z
    move-result v0
    if-eqz v0, :any_stays
    return-void
    :any_stays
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


def buttons(names):
    """The app goes on building its round buttons, but leaves their colours and their drawing to us."""
    m = names.button
    bar, modifier = m.owner, names.classes["Lapple/Modifier;"]
    f0, f1 = names.classes["Lapple/Function0;"], names.classes["Lapple/Function1;"]
    ours = lambda call, *regs: "invoke-static%s {%s}, LAnyButton;->%s" % (
        "" if all(r[0] == "v" and int(r[1:]) < 16 for r in regs) else "/range",
        ", ".join(regs) if all(r[0] == "v" and int(r[1:]) < 16 for r in regs) else "%s .. %s" % (regs[0], regs[-1]), call)
    same = lambda call, kind, r: [ours("%s(%s)%s" % (call, kind, kind), r), "move-result-object %s" % r]
    text = names.code.text(bar)
    a, b = span(text, m.sign)
    lines = text[a:b].split("\n")
    code = [(i, l.strip()) for i, l in enumerate(lines) if l.strip() and l.strip()[0] not in ".:#"]
    before, after = {}, {}

    def at(what, test):
        return one(what, [(i, l) for i, l in code if test(l)])

    def call(what, *args, returns=modifier, count=1):
        """The static calls with these arguments. An empty string stands for any type."""
        sort = r"\[*(?:L[^;]+;|[A-Z])"
        found = []
        for i, l in code:
            if not op(l).startswith("invoke-static") or not target(l).endswith(")" + returns):
                continue
            t = target(l)
            kinds = re.findall(sort, t[t.index("(") + 1:t.index(")")])
            if len(kinds) == len(args) and all(x in ("", y) for x, y in zip(args, kinds)):
                found.append((i, l))
        if len(found) != count:
            raise NotFound("%s: %d calls fit" % (what, len(found)))
        return found if count > 1 else found[0]

    for kind, hook in ((n.ACTIVITY, "activity"), (n.BLUR, "target")):
        i, l = at("the button's %s" % hook, lambda l: op(l) == "check-cast" and target(l) == kind)
        after[i] = same(hook, kind, registers(l)[0])

    # The view behind the button is made once and kept, which makes it the button's own.
    i, l = at("the view behind a button", lambda l: op(l) == "invoke-direct" and target(l).endswith(")V")
              and sorted(re.findall(r"L[^;]+;", target(l).split("(")[1])) == sorted([n.ACTIVITY, n.BLUR]))
    view = registers(l)[0]
    after[i] = same("view", f1, view)
    j, _ = next((k, c) for k, c in code if k > i and op(c) == "check-cast" and target(c) == f1 and registers(c)[0] == view)
    spare = _spare(code, j, view, 3)
    after[j] = ["move-object %s, %s" % (spare[0], view), "move-object/from16 %s, p3" % spare[1], "move-object/from16 %s, p5" % spare[2],
                "invoke-static {%s}, LAnyButton;->build(%s%sLjava/lang/Object;)V" % (", ".join(spare), f1, f0)] + same("tap", f0, "p3")

    behind = names.members["Lapple/Modifiers;", "drawBehind"].ref
    for i, l in [(i, l) for i, l in code if op(l) == "invoke-static" and target(l) == behind]:
        lines[i] = lines[i].replace(behind, "LAnyButton;->draw(%s%s)%s" % (modifier, f1, modifier))

    i, l = call("the shadow of a button", modifier, "F", "")
    r = registers(l)[1]
    before[i] = [ours("shadow(F)F", r), "move-result %s" % r]
    wide = lambda hook, r: [ours("%s(J)J" % hook, *r), "move-result-wide %s" % r[0]]
    i, l = call("the colour of a button", modifier, "J", "")
    before[i] = wide("fill", registers(l)[1:3])
    i, l = call("the ring of a button", "F", "J", modifier, "")
    before[i] = wide("ring", registers(l)[1:3])
    i, l = call("the taps of a button", modifier, "", "", "Z", "", f0, "I")
    r = registers(l)[2]
    t = re.findall(r"L[^;]+;|[A-Z]", target(l).split("(")[1])[2]
    before[i] = [ours("ripple(Ljava/lang/Object;)Ljava/lang/Object;", r), "move-result-object %s" % r, "check-cast %s, %s" % (r, t)]
    i, l = one("the colour of an icon", [(i, l) for i, l in code if op(l) == "invoke-static" and re.search(r"\(J(L[^;]+;)\)L", target(l))])
    before[i] = [ours("tint(J)V", *registers(l)[:2])]

    out = []
    for i, l in enumerate(lines):
        out += ["    " + x for x in before.get(i, ())] + [l] + ["    " + x for x in after.get(i, ())]
    text = text[:a] + "\n".join(out) + text[b:]

    d = names.dropdown
    text = at_start(text, d.sign, 2, """
    move-object/from16 v0, p2
    move-object/from16 v1, p4
    invoke-static {v0, v1}, LAnyChoices;->take(%sLjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :any_drop
    return-void
    :any_drop
""" % d.args[1])
    out = {bar: text}
    m = names.show
    out[m.owner] = at_start(out.get(m.owner) or names.code.text(m.owner), m.sign, 1, """
    invoke-static {p1}, LAnyChoices;->sheet(%s)Z
    move-result v0
    if-eqz v0, :any_options
    return-void
    :any_options
""" % m.args[0])
    return out


def _spare(code, i, but, count):
    """Registers that the code after line i writes before it reads, on its way to the next jump."""
    seen, free = set(), []
    for k, l in code:
        if k <= i:
            continue
        o, r = op(l), registers(l)
        if o.startswith(("if-", "goto", "packed", "sparse", "return", "throw")):
            break
        writes = o.startswith(("move", "const", "new-instance", "sget", "iget"))
        reads = r[1:] if writes else r
        seen |= set(reads)
        if writes and r[0] not in seen and r[0] != but and r[0][0] == "v" and int(r[0][1:]) < 16 and r[0] not in free:
            if not o.endswith("wide") and "wide" not in o:
                free.append(r[0])
        seen |= set(r[:1])
    if len(free) < count:
        raise NotFound("room for a call: %d registers are free" % len(free))
    return free[:count]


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
