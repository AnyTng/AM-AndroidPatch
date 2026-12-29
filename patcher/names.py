"""Finds the app's classes and members whose names Apple's build scrambles anew in every version.

Each rule describes a thing by what stays the same: the names Apple keeps, types, and what the code
does with them. A rule that fits nothing, or more than one thing, turns its feature off.
"""
from .code import op, registers, target

VIEW = "Landroid/view/View;"
CONTENT = "Lcom/apple/android/music/common/fragment/MusicContentFragment;"
PLAYER = "Lcom/apple/android/music/player/fragment/PlayerMainFragment;"
SONG = "Lcom/apple/android/music/player/fragment/PlayerSongViewFragment;"
LYRICS = "Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;"
SONG_INFO = "Lcom/apple/android/music/ttml/javanative/model/SongInfo$SongInfoPtr;"
FLEXBOX = "Lcom/google/android/flexbox/FlexboxLayout;"
SHEET = "Lcom/google/android/material/bottomsheet/BottomSheetBehavior;"
BOTTOM_NAV = "Lcom/google/android/material/bottomnavigation/BottomNavigationView;"
BINDING = "Landroidx/databinding/ViewDataBinding;"
LIST = "Landroidx/recyclerview/widget/RecyclerView;"
BLUR = "Leightbitlab/com/blurview/BlurTarget;"
CAPABILITIES = "Lcom/apple/android/music/util/AudioDeviceCapabilities;"
ACTIONS = "Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;"
ACTION_BAR = "Landroidx/appcompat/widget/"
ACTIVITY = "Landroid/app/Activity;"
CANVAS = "Landroid/graphics/Canvas;"
STRING = "Ljava/lang/String;"
CODEC = "Lcom/google/android/exoplayer2/mediacodec/MediaCodecInfo;"
SINK = "Lcom/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;"
SOUND = "Lcom/google/android/exoplayer2/audio/AudioAttributes;"

ITEM = "Lcom/apple/android/music/model/CollectionItemView;"
COVER = "Lcom/apple/android/music/model/ArtworkVariantType;"
PLAYING = "Lcom/apple/android/music/playback/model/LibraryMediaItem;"
PAGE = "Lcom/apple/android/music/mediaapi/models/Album;"
PICTURES = "Lcom/apple/android/music/provider/ArtworkContentProvider;"

ARRAY_LIST = "Ljava/util/ArrayList;"
LISTENERS = "Ljava/util/concurrent/CopyOnWriteArraySet;"

# Views and texts our code looks up by name while the app runs.
RESOURCES = {
    "glass": {"id": ("blur_target", "bottom_nav_view", "bottom_nav_blur", "mini_player_blur",
                     "top_and_bottom_gradients", "player_coordinator", "player_sheet_container",
                     "mini_player", "background_layers", "mini_player_play_btn", "mini_player_title"),
              "string": ("play_button",)},
    "lyrics": {"id": ("lyrics_main_content", "fragment_container_view_tag")},
    "menus": {"id": ("action_sheet_list", "action_sheet_bottom_items", "action_sheet_bottom", "list_left_icon",
                     "list_title", "artwork_area")},
    "buttons": {"id": ("action_settings", "action_account_settings"),
                "string": ("more_options", "navigate_up", "settings", "account_settings")},
}


class NotFound(Exception):
    pass


def one(what, found):
    found = list(found)
    if len(found) != 1:
        raise NotFound("%s: %s" % (what, "nothing fits" if not found else "%d things fit" % len(found)))
    return found[0]


class Names:
    """What our code calls things, and what this version of the app calls them.

    classes: {our class: the app's}. members: {(our class, our name): the app's Field or Method}.
    """

    def __init__(self, app, code):
        self.app, self.code = app, code
        self.classes, self.members = {}, {}

    def cls(self, ours, name):
        self.classes["Lapple/%s;" % ours] = name
        return self.need(name)

    def need(self, name):
        c = self.app.get(name)
        if not c:
            raise NotFound("the app has no %s" % name)
        return c

    def member(self, ours, name, found):
        owner = ours if "/" in ours else "Lapple/%s;" % ours
        self.members[owner, name] = found
        return found

    def body(self, method):
        return self.code.body(method)

    def where(self, what, methods, test):
        return one(what, [m for m in methods if not m.abstract and test(self.body(m))])

    # ---- Rules by area

    def covers(self):
        """The one that finds covers, and what it is asked with and answers to."""
        finder = one("what finds covers", [c for c in self.app.classes.values()
                                           if any(f.name == "artistPidsWithoutArtwork" for f in c.fields)])
        wanted = lambda c: c and len(c.of(ITEM, False)) == 1 and len(c.of(COVER, False)) == 1
        self.find_cover = one("finding a cover", [
            m for m in finder.methods if not m.static and m.returns == "V" and len(m.args) == 2
            and wanted(self.app.get(m.args[0])) and self.app.get(m.args[1])])
        ask, answer = map(self.need, self.find_cover.args)
        self.cover_item, self.cover_kind = ask.of(ITEM, False)[0], ask.of(COVER, False)[0]
        self.cover_found = one("the answer about a cover", answer.taking(STRING, COVER, returns="V")
                               and [m for m in answer.named("setImageUrl")])
        kept = one("the covers of downloads", {target(l) for l in self.body(self.find_cover)
                                               if op(l) == "invoke-static" and target(l).endswith("(J)Z")})
        self.member("Saved", "has", self._method(self.cls("Saved", kept.split("->")[0]), kept))

    def glass(self):
        self._player()
        self._screens()
        self._sheet()
        self._binding()

    def lyrics(self):
        self._list()
        self._lyric_lists()
        self._current_lines()
        self._line_animator()

    def menus(self):
        self.overflow = one("the button of the menu at the top", (
            c for c in self.app.classes.values() if c.name.startswith(ACTION_BAR)
            and any(self._opens(c, m) for m in c.methods if m.sign == "performClick()Z" and not m.abstract)))
        self.member(LIST, "setItemAnimator", one("the list's animations", self.need(LIST).named("setItemAnimator")))

    def buttons(self):
        """The round buttons at the top of a page. One object builds them all, and the drop-downs below them."""
        app = self.app
        # An option of the bar: its name, its icon, its colour, and what a tap does.
        options = [(c, m) for c in app.classes.values() if "$" in c.name for m in c.methods
                   if m.name == "<init>" and len(m.args) == 5 and m.args[:2] == (STRING, "I")
                   and all(app.get(a) for a in m.args[2:]) and app.get(c.name.split("$")[0] + ";")]
        bars = {c.name.split("$")[0] + ";": m for c, m in options}
        self.code.load(bars)
        test = lambda b: any(op(l) == "check-cast" and target(l) == BLUR for l in b)
        found = [(m, o) for n, o in bars.items() for m in self.need(n).methods
                 if not m.abstract and len(m.args) == 8 and test(self.body(m))]
        self.button, option = one("the round button", found)
        bar = self.need(self.button.owner)
        modifier, _, tap, _, content = self.button.args[:5]
        self.cls("Function0", tap)
        self.cls("Modifier", modifier)
        if option.args[4] != tap:
            raise NotFound("what a tap on an option does")
        change = self.cls("Function1", option.args[3])

        self.dropdown = one("the drop-down below a button", (
            m for m in bar.methods if len(m.args) == 7 and m.args[0] == modifier and m.args[3] == content
            and app.get(m.args[1]).named("setValue")))
        self.cls("State", self.dropdown.args[1])

        body = self.body(self.button)
        behind = one("drawing behind a button", {
            target(l) for l in body if op(l) == "invoke-static"
            and target(l).endswith("(%s%s)%s" % (modifier, change.name, modifier))})
        self._drawing(self.need(behind.split("->")[0]), behind, change)
        to = self.member("Navigation", "to", one("the way to a page", (
            m for c in app.classes.values() for m in c.methods
            if m.static and m.args == ("Landroid/content/Context;", "I", "Landroid/os/Bundle;", "I") and m.returns == "V")))
        self.cls("Navigation", to.owner)
        self._options(tap)

    def _options(self, tap):
        """The sheet of options that pages built with Compose show, and what each option holds."""
        classes, whole = self.app.classes.values(), "Ljava/lang/Integer;"
        self.show = one("showing a sheet of options", (
            m for c in classes for m in c.named("showModalBottomSheet") if len(m.args) == 1 and self.app.get(m.args[0])))
        sheet = self.cls("Options", self.show.args[0])
        self.member("Options", "all", one("the options of a sheet", sheet.of("Ljava/util/List;", False)))

        def fits(m):
            if m.name != "<init>" or len(m.args) != 5 or m.args[0] != STRING or m.args[3:] != (tap, "I"):
                return False
            icon, words = map(self.app.get, m.args[1:3])
            return icon and words and len(icon.of(whole, False)) == 1 and len(words.of(STRING, False)) == 1
        made = one("an option of a sheet", (m for c in classes for m in c.methods if fits(m)))
        option = self.cls("Option", made.owner)
        for ours, kind in zip(("icon", "words", "go"), made.args[1:4]):
            self.member("Option", ours, one("the %s of an option" % ours, option.of(kind, False)))
        self.member("OptionIcon", "id", self.cls("OptionIcon", made.args[1]).of(whole, False)[0])
        self.member("OptionWords", "text", self.cls("OptionWords", made.args[2]).of(STRING, False)[0])

    def _drawing(self, ways, behind, change):
        """Compose's drawBehind and drawWithContent look alike. What tells them apart is what their nodes do."""
        self.cls("Modifiers", ways.name)
        kinds = {}
        for m in ways.methods:
            if not m.static or not behind.endswith(m.sign[m.sign.index("("):]):
                continue
            made = [target(l) for l in self.body(m) if op(l) == "new-instance"]
            for n in made:
                for k in self.need(n).methods:
                    if k.abstract or k.args or k.returns in "VZI":
                        continue
                    for node in [target(l) for l in self.body(k) if op(l) == "new-instance"]:
                        for d in self.need(node).methods:
                            if len(d.args) == 1 and d.returns == "V" and self.app.get(d.args[0]) and not d.abstract:
                                calls = [target(l) for l in self.body(d) if op(l).startswith("invoke")]
                                if calls[:1] == ["%s->invoke(Ljava/lang/Object;)Ljava/lang/Object;" % change.name] and len(calls) < 3:
                                    kinds.setdefault(len(calls), []).append((m, d, calls))
        first, scope, calls = one("drawing behind", kinds.get(2, ()))
        self.member("Modifiers", "drawBehind", first)
        self.member("Modifiers", "drawWithContent", one("drawing over", kinds.get(1, ()))[0])
        scope = self.cls("DrawScope", scope.args[0])
        self.member("DrawScope", "drawContent", self._method(scope, calls[1]))

        native = one("the canvas of Compose", (
            c for c in self.app.classes.values() if len(c.interfaces) == 1 and len(c.of(CANVAS, False)) == 1
            and len(c.of("Landroid/graphics/Rect;", False)) == 2 and self.app.get(c.interfaces[0])))
        self.cls("AndroidCanvas", native.name)
        self.member("AndroidCanvas", "canvas", native.of(CANVAS, False)[0])
        canvas = self.cls("ComposeCanvas", native.interfaces[0])
        context = one("where Compose draws", (
            (m, k) for m in scope.methods if not m.args and self.app.get(m.returns)
            for k in self.need(m.returns).taking(returns=canvas.name, static=False)))
        self.member("DrawScope", "getDrawContext", context[0])
        self.cls("DrawContext", context[0].returns)
        self.member("DrawContext", "getCanvas", context[1])

    def _opens(self, button, click):
        """The button's click asks the one who made it to show the menu."""
        for l in self.body(click):
            if op(l) == "invoke-virtual" and target(l).endswith("()Z"):
                maker = self.app.get(target(l).split("->")[0])
                if maker and maker is not button and maker.of(button.name, False):
                    return True
        return False

    def _player(self):
        app = self.app
        owner = self.cls("MediaBrowserOwner", one("the owner of the media browser", (
            c for c in app.classes.values() if c.interface and c.named("getMediaBrowser")
            and app.implements(CONTENT, c.name))).name)
        browser = self.cls("MediaBrowser", owner.named("getMediaBrowser")[0].returns)
        controller = self.need(browser.parent)
        player = self.cls("Player", one("the player", (
            i for i in controller.interfaces
            if self.need(i).named("getCurrentTimeline") and self.need(i).named("getPlayWhenReady"))))
        listener = one("the player's listener", (
            c for c in app.classes.values() if c.interface
            and any(m.args[:1] == (player.name,) and len(m.args) == 2 for m in c.named("onEvents"))
            and c.named("onMediaMetadataChanged")))
        self.cls("Player$Listener", listener.name)
        self.cls("Player$Events", listener.named("onEvents")[0].args[1])
        data = self.cls("MediaMetadata", listener.named("onMediaMetadataChanged")[0].args[0])
        timeline = self.cls("Timeline", player.named("getCurrentTimeline")[0].returns)
        self.code.load([controller.name, timeline.name, data.name])

        # MediaController.getCurrentMediaItem is getWindow(getCurrentMediaItemIndex(), window).mediaItem.
        def current(m):
            calls = [target(l) for l in self.body(m) if op(l).startswith("invoke")]
            return any(c.startswith(timeline.name) and ")" in c and "(I" in c for c in calls)
        now = one("the current item of the player", (
            m for m in controller.taking() if m.returns[0] == "L" and not m.abstract
            and app.get(m.returns) and current(m)))
        self.cls("MediaItem", now.returns)
        body = self.body(now)
        calls = [target(l) for l in body if op(l).startswith("invoke")]
        index = one("the index of the current item", {
            c for c in calls if c.startswith(controller.name) and c.endswith("()I")})
        self.member("Player", "getCurrentMediaItemIndex", self._method(controller, index))
        self.member("Timeline", "isEmpty", self._method(timeline, one("an empty timeline", {
            c for c in calls if c.startswith(timeline.name) and c.endswith("()Z")})))
        window = one("the window of a timeline", {
            self._method(timeline, c).args[1] for c in calls if c.startswith(timeline.name) and "(IL" in c})
        self.member("Timeline", "getWindow", one("the window of a timeline", timeline.taking("I", window)))
        window = self.cls("Timeline$Window", window)
        self.member("Timeline$Window", "mediaItem", one("the item of a window", window.of(now.returns, False)))
        self.member("MediaItem", "mediaMetadata", one("the metadata of an item", (
            self.need(now.returns).of(data.name, False))))

        def forward(m):
            code = [op(l) for l in self.body(m)]
            return any(o.startswith("add-int") for o in code) and not any(
                o.startswith(("sub-int", "rsub-int")) for o in code) and not any(
                op(l).startswith("add-int/lit") and l.endswith("-0x1") for l in self.body(m))
        self.member("Timeline", "getNextWindowIndex", one("the next index of a timeline", (
            m for m in timeline.taking("I", "I", "Z", returns="I", static=False)
            if not m.abstract and forward(m))))

        def says(text):
            return self.where("the player's %s" % text, controller.taking(returns="V"),
                              lambda b: any("Ignoring %s()" % text in l for l in b))
        for n in ("seekToNextMediaItem", "seekToPreviousMediaItem"):
            self.member("Player", n, says(n))

        # Media3 checks the calling thread in removeListener and not in addListener.
        both = controller.taking(listener.name, returns="V")
        checked = lambda b: next(op(l) for l in b if op(l).startswith("invoke")) != "invoke-static"
        self.member("Player", "removeListener", self.where("removeListener", both, checked))
        self.member("Player", "addListener", self.where("addListener", both, lambda b: not checked(b)))

        # One kind of controller takes the metadata from the current item, never the playlist's.
        own = one("the player's connection", {f.type for f in controller.fields
                                             if app.get(f.type) and self.need(f.type).interface
                                             and self.need(f.type).named("isConnected")})
        kinds = [c for c in app.classes.values() if own in c.interfaces]
        self.code.load([c.name for c in kinds])
        field = self.members["Lapple/MediaItem;", "mediaMetadata"].ref

        def from_item(m):
            return any(any(field in l for l in self.body(k)) for c in kinds for k in c.methods
                       if k.sign == m.sign and not k.abstract)
        self.member("Player", "getMediaMetadata", one("the player's metadata", (
            m for m in controller.taking(returns=data.name) if from_item(m))))

        self._titles(data)
        self._hub(listener)

    def _titles(self, data):
        """Media3 always goes through title, artist, album in that order."""
        text = "Ljava/lang/CharSequence;"
        orders = []
        for m in data.methods:
            if m.name == "equals" or m.name == "<init>" and m.args and m.args[0][0] == "L":
                refs = [target(l) for l in self.body(m) if op(l) in ("iget-object", "iput-object")]
                seen = []
                for r in refs:
                    if r.startswith(data.name + "->") and r.endswith(text) and r not in seen:
                        seen.append(r)
                if len(seen) > 5:
                    orders.append(tuple(seen[:2]))
        first = one("the title and artist", set(orders))
        for n, r in zip(("title", "artist"), first):
            self.member("MediaMetadata", n, self._field(data, r))

    def _hub(self, listener):
        hub = self.cls("PlayerHub", one("the hub of player events", (
            c for c in self.app.classes.values() if listener.name in c.interfaces
            and c.of(c.name, True) and c.of(LISTENERS, True)
            and len(c.taking(listener.name, returns="V", static=True)) == 2)).name)
        both = hub.taking(listener.name, returns="V", static=True)
        call = lambda n: lambda b: any(LISTENERS + "->%s(Ljava/lang/Object;)Z" % n in l for l in b)
        self.member("PlayerHub", "hub", one("the hub itself", hub.of(hub.name, True)))
        add = self.member("PlayerHub", "add", self.where("adding to the hub", both, call("add")))
        self.member("PlayerHub", "remove", self.where("removing from the hub", both, call("remove")))
        self.member("PlayerHub", "listeners", self._field(hub, one("the hub's listeners", {
            target(l) for l in self.body(add) if op(l) == "sget-object" and l.endswith(LISTENERS)})))
        events = self.classes["Lapple/Player$Events;"]
        made = one("a set of player events", (
            m for c in self.app.classes.values() for m in c.taking("[I", returns=events, static=True)))
        self.cls("PlayerEvents", made.owner)
        self.member("PlayerEvents", "of", made)

    def _screens(self):
        app, player = self.app, self.need(PLAYER)
        content = self.need(CONTENT)
        self.member(CONTENT, "getPlayer", one("the player of the main screen",
                                              content.taking(returns=PLAYER, static=False)))
        base = one("the base class of screens", (
            c.name for c in app.chain(PLAYER) if c.named("getChildFragmentManager")))
        self.member(PLAYER, "getScreen", one("the screen inside the player",
                                             player.taking(returns=base, static=False)))
        self.member(PLAYER, "binding", one("the player's layout", (
            f for f in player.of(static=False) if app.extends(f.type, BINDING))))
        listener = self.classes["Lapple/Player$Listener;"]
        self.member(PLAYER, "listener", one("the player's own listener", (
            f for f in player.of(static=False) if app.implements(f.type, listener))))

        found = {i for s in (SONG, LYRICS) for c in app.chain(s) for i in c.interfaces if app.get(i)}
        screen = self.cls("PlayerScreen", one("the views of a player screen", (
            i for i in found if self.need(i).taking(returns="Ljava/util/List;"))))
        self.member("PlayerScreen", "getViews", one("the views of a player screen",
                                                    screen.taking(returns="Ljava/util/List;")))
        self._cover_sizes()
        self.cls("NavigationBar", self.need(BOTTOM_NAV).parent)
        self.member(BLUR, "node", one("the picture of the page",
                                      self.need(BLUR).of("Landroid/graphics/RenderNode;", False)))

    def _cover_sizes(self):
        """What makes the open player's cover smaller while paused, and what reads its size when the player moves."""
        classes = self.app.classes.values()
        made = [m for c in classes for m in c.taking(VIEW, "I", "Z", returns="V", static=False) if not m.abstract]
        self.code.load({m.owner for m in made})
        self.cover_size = self.where("the size of the open player's cover", made,
                                     lambda b: any('"cardElevation"' in l for l in b))
        self.cls("CoverSize", self.cover_size.owner)
        self.member("CoverSize", "set", self.cover_size)
        read = [m for c in classes if c.name.startswith(PLAYER[:-1] + "$") for m in c.taking(VIEW, returns="V", static=False)]
        self.code.load({m.owner for m in read})
        self.cover_read = self.where("reading the size of the cover", read,
                                     lambda b: any("->getScaleX()F" in l for l in b))
        watcher = self.need(self.cover_read.owner)
        self.cover_move = self.where("moving the cover", watcher.taking("F", returns="V", static=False),
                                     lambda b: any("->setTranslationX(F)V" in l for l in b))
        self.cover_view = one("the cover that moves", watcher.of(VIEW, False))
    def _sheet(self):
        sheet = self.need(SHEET)
        fields = lambda b, kind: [target(l) for l in b if op(l) == kind and target(l).startswith(SHEET)]
        self.member(SHEET, "from", one("the sheet of a view", sheet.taking(VIEW, returns=SHEET, static=True)))
        peek = self.where("the closed height", sheet.taking("I", "Z", returns="V"),
                          lambda b: any("Ljava/lang/Math;->max(II)I" in l for l in b))
        self.member(SHEET, "setPeekHeight", peek)
        self.member(SHEET, "peekHeight", self._field(sheet, one("the closed height",
                                                                set(fields(self.body(peek), "iput")))))
        turns = sheet.taking("I", returns="V")
        slide = self.where("sliding the sheet", turns, lambda b: any(op(l).startswith("div-float") for l in b))
        self.member(SHEET, "dispatchOnSlide", slide)
        self.member(SHEET, "collapsedOffset", self._field(sheet, fields(self.body(slide), "iget")[0]))

        def sets(b):
            r, w = fields(b, "iget")[:1], [l for l in b if op(l) == "iput"][:1]
            return bool(r and w and target(w[0]) == r[0] and registers(w[0]) == ["p1", "p0"]
                        and any("->size()I" in l for l in b))
        state = self.where("the state of the sheet", turns, sets)
        self.member(SHEET, "setStateInternal", state)
        self.member(SHEET, "state", self._field(sheet, fields(self.body(state), "iget")[0]))

        inner = [f for f in sheet.of(static=False) if self.app.get(f.type)]
        self.code.load([f.type for f in inner])
        posts = lambda b: any("->postOnAnimation(" in l for l in b)
        settle, run = one("the landing of the sheet", (
            (f, m) for f in inner for m in self.need(f.type).taking("I", returns="V")
            if not m.abstract and posts(self.body(m))))
        self.member(SHEET, "settling", settle)
        kind = self.cls("SettleRunnable", settle.type)
        self.member("SettleRunnable", "target", self._field(kind, one("where the sheet lands", {
            target(l) for l in self.body(run) if op(l) == "iput" and registers(l)[0] == "p1"})))

        drag = one("the drag helper", (
            f for f in inner if self.need(f.type).of("Landroid/view/VelocityTracker;", False)
            and self.need(f.type).of("Landroid/widget/OverScroller;", False)))
        self.member(SHEET, "dragHelper", drag)
        helper = self.cls("DragHelper", drag.type)
        self.member("DragHelper", "cancel", self.where(
            "letting go of the sheet", helper.taking(returns="V"),
            lambda b: any("VelocityTracker;->recycle()V" in l for l in b)
            and any("Ljava/util/Arrays;->fill(" in l for l in b)))
        self.member("DragHelper", "setDragState", self.where(
            "the drag state", helper.taking("I", returns="V"),
            lambda b: any("->removeCallbacks(" in l for l in b)))

    def _binding(self):
        c = self.need(BINDING)
        self.member(BINDING, "root", one("the view of a layout", c.of(VIEW, False)))
        abstract = {m.ref for m in c.methods if m.abstract and not m.args}
        plain = [m for m in c.taking(returns="V", static=False) if not m.abstract]
        calls = lambda b: {target(l) for l in b if op(l).startswith("invoke")}
        flag = lambda m, what: self._field(c, one(what, list(dict.fromkeys(
            target(l) for l in self.body(m) if op(l) == "iget-boolean"))[:1]))
        inner = self.where("refreshing a layout", plain, lambda b: len(calls(b) & abstract) == 2)
        self.member(BINDING, "executing", flag(inner, "a running refresh"))
        self.member(BINDING, "executePendingBindings", one("asking for a refresh now", (
            m for m in plain if m is not inner and {m.ref, inner.ref} <= calls(self.body(m)))))
        later = self.where("asking for a refresh", plain,
                           lambda b: any("Choreographer;->postFrameCallback(" in l for l in b))
        self.member(BINDING, "pending", flag(later, "a waiting refresh"))

    def _list(self):
        c = self.need(LIST)
        self.cls("Adapter", one("the list's adapter", c.named("getAdapter")).returns)
        holder = one("the holder of a line", (
            m.returns for m in c.taking(VIEW, static=True)
            if m.returns.startswith(LIST[:-1] + "$") and self.need(m.returns).of(VIEW, False)))
        self.member("ViewHolder", "itemView", one("the view of a line", self.cls("ViewHolder", holder).of(VIEW, False)))
        places = c.taking(VIEW, returns="I", static=True)
        if not places:
            raise NotFound("the place of a line: nothing fits")
        # With several, they differ only while the list is changing.
        self.member(LIST, "getChildPosition", places[0])

    def _lyric_lists(self):
        app, screen = self.app, self.need(LYRICS)
        adapter = self.classes["Lapple/Adapter;"]
        base = one("the lyric lists", {
            f.type for f in screen.of(static=False) if app.get(f.type)
            and self.need(f.type).abstract and self.need(f.type).parent == adapter})
        kinds = [c for c in app.classes.values() if c.parent == base]
        words = [c for c in kinds if any(FLEXBOX in m.args for m in c.methods)]
        lines = [c for c in kinds if c not in words]
        self.cls("WordLyrics", one("word by word lyrics", words).name)
        self.cls("LineLyrics", one("line by line lyrics", lines).name)
        self.code.load([c.name for c in kinds])

        # A list has two switches. The one that only stores its value says whether it follows the song.
        def stores(c, sign):
            b = self.body(one("a switch", (m for m in c.methods if m.sign == sign)))
            return [op(l) for l in b] == ["iput-boolean", "return-void"]
        switch = one("whether the lyrics follow", (
            m.sign for m in self.need(base).taking("Z", returns="V") if m.abstract
            and all(stores(c, m.sign) for c in kinds)))
        for ours, c in (("WordLyrics", words[0]), ("LineLyrics", lines[0])):
            m = next(m for m in c.methods if m.sign == switch)
            self.member(ours, "following", self._field(c, target(self.body(m)[0])))
        self.member(LYRICS, "song", one("the song of the lyrics", screen.of(SONG_INFO, False)))

    def _current_lines(self):
        """The lyrics screen has an inner class that is told the first and last line being sung."""
        app, screen = self.app, self.need(LYRICS)
        near = {f.type for f in screen.of(static=False) if app.get(f.type)}
        told = [m for n in near for m in self.need(n).taking("I", "I", returns="V")
                if not m.abstract and self.need(n).of(LYRICS, False)]
        self.code.load([m.owner for m in told])

        def sets(m):
            out = {}
            for l in self.body(m):
                if op(l) == "iput" and target(l).startswith(LYRICS + "->"):
                    out.setdefault(registers(l)[0], target(l))
            return (out.get("p1"), out.get("p2")) if {"p1", "p2"} <= set(out) else None
        first, last = one("the lines being sung", {s for s in map(sets, told) if s})
        self.member(LYRICS, "firstLine", self._field(screen, first))
        self.member(LYRICS, "lastLine", self._field(screen, last))

    def _line_animator(self):
        app, screen = self.app, self.need(LYRICS)
        holder = self.classes["Lapple/ViewHolder;"]
        animator = one("the animator of the lines", {
            c.name for f in screen.of(static=False) for c in app.chain(f.type)
            if len(c.of(ARRAY_LIST, False)) >= 8 and c.taking(holder, "I", "I", "I", "I", returns="Z")})
        runs = [c for c in app.classes.values() if "Ljava/lang/Runnable;" in c.interfaces
                and c.of(animator, False) and c.of(ARRAY_LIST, False)]
        self.code.load([c.name for c in runs] + [animator])
        self.animator = animator

        def moved(c):
            b = self.body(one("a step", (m for m in c.methods if m.sign == "run()V")))
            if not any("ViewPropertyAnimator;->translationY(F)" in l for l in b):
                return None
            kinds = {target(l) for l in b if op(l) == "check-cast" and app.get(target(l))
                     and len(self.need(target(l)).of("I", False)) == 4
                     and len(self.need(target(l)).of(holder, False)) == 1}
            return (c.name, kinds.pop()) if len(kinds) == 1 else None
        self.mover, move = one("the step that moves lines", filter(None, map(moved, runs)))
        kind = self.cls("LineMove", move)
        self.member("LineMove", "holder", one("the line that moves", kind.of(holder, False)))

        # animateMove(holder, fromX, fromY, toX, toY) fills a move in that order.
        make = one("a new move", self.need(animator).taking(holder, "I", "I", "I", "I", returns="Z"))
        filled = self._filled(self.body(make), move) or self._filled(
            self.body(one("a new move", (m for m in kind.methods if m.name == "<init>" and len(m.args) == 5))), move)
        self.member("LineMove", "fromY", self._field(kind, filled[1]))
        self._check_from(self.body(next(m for m in self.need(self.mover).methods if m.sign == "run()V")), filled)

    @staticmethod
    def _filled(b, owner):
        seen = list(dict.fromkeys(target(l) for l in b if op(l) == "iput" and target(l).startswith(owner + "->")))
        return seen if len(seen) == 4 else None

    @staticmethod
    def _check_from(b, filled):
        """The step takes toX - fromX and then toY - fromY, so both readings have to agree."""
        held, pairs = {}, []
        for l in b:
            r = registers(l)
            if op(l) == "iget" and target(l) in filled:
                held[r[0]] = target(l)
            elif op(l).startswith("move") and len(r) == 2:
                held[r[0]] = held.get(r[1])
            elif op(l) in ("sub-int", "sub-int/2addr"):
                a, c = (r[0], r[1]) if op(l).endswith("2addr") else (r[1], r[2])
                pair = (held.get(a), held.get(c))
                held[r[0]] = None
                if all(pair):
                    pairs.append(pair)
        if (filled[3], filled[1]) not in pairs or (filled[2], filled[0]) not in pairs:
            raise NotFound("where a line comes from: the two readings differ")

    # ---- Help

    def _method(self, c, ref):
        sign = ref.split("->")[1]
        return one("the method %s" % ref, [m for k in self.app.chain(c.name) for m in k.methods if m.sign == sign][:1])

    def _field(self, c, ref):
        return one("the field %s" % ref, [f for k in self.app.chain(c.name) for f in k.fields
                                         if f.ref.split("->")[1] == ref.split("->")[1]][:1])
