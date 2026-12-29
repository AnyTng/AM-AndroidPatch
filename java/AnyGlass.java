
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Outline;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.Log;
import android.view.Choreographer;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.TouchDelegate;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import apple.DragHelper;
import apple.MediaBrowserOwner;
import apple.MediaMetadata;
import apple.NavigationBar;
import apple.Player;
import apple.PlayerScreen;
import apple.Timeline;
import com.apple.android.music.common.fragment.MusicContentFragment;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import eightbitlab.com.blurview.BlurTarget;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.List;

/**
 * Draws the tab bar and the mini player as iOS 26 does. The app's own tab bar stays in the layout, unseen, and
 * still does the navigation. Sizes are in dp until they meet [dp].
 */
public final class AnyGlass implements AnyGround, Choreographer.FrameCallback, ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener {
    private static final String TAG = "AnyGlass";

    private static final int ACCENT_LIGHT = 0xFF0A7FF8;
    private static final int ACCENT_DARK = 0xFF35A9FF;

    private static final float SMALL = 48f;
    private static final float GAP = 13f;
    private static final float PILL_INSET = 3.5f;
    private static final float LENS_WIDTH = 100f;
    private static final float LENS_HEIGHT = 80f;

    final Object fragment;
    final ViewGroup root;
    final float dp;
    final AnyMaterial material;
    private final NavigationBar nav;
    private final AnyLyrics lyrics;
    private final AnyStar star = new AnyStar();
    private final AnyFollow follow;
    private final View navBlur;
    private final View miniBlur;
    private final View gradients;
    private final ViewGroup coordinator;
    private final ViewGroup sheet;
    final BlurTarget page;
    private final Bar bar;
    private final Mini mini;
    private final Fingers fingers;
    private final Choreographer choreographer = Choreographer.getInstance();
    private AnyMiniTouch touch;
    /** The buttons at the top of a page, if that feature is on. */
    private Object top;
    private static WeakReference<AnyGlass> alive = new WeakReference<>(null);

    // Tabs
    private int[] ids = new int[0];
    private Drawable[] icons = new Drawable[0];
    /** A vector keeps one transparency for a whole frame, so what fades on its own needs its own copy. */
    private Drawable[] lone = new Drawable[0];
    private String[] labels = new String[0];
    private int menuStamp;
    private int selected = -1;
    private int before = -1;
    private int search = -1;

    // Layout, in pixels of the page
    private int width;
    private int height;
    private float side;
    private float bottom;
    private float full;
    /** How far the player is open, from 0 to 1. */
    private float open;
    private int sheetTop = -1;
    private int restTop;
    private boolean wasOpen;
    private final AnySpring solid = new AnySpring(0f);
    private final AnySpring body = new AnySpring(0f);
    private final AnySpring label = new AnySpring(1f);
    private View backdrop;
    private View panel;

    // The sheet's own flight, once a finger lets go
    private final AnySpring fly = new AnySpring(0f);
    private boolean flying;
    private int flyTo;
    private boolean fingerDown;
    private float letGoSpeed;
    private VelocityTracker speed;
    private boolean miniHeld;
    final AnySpring sag = new AnySpring(0f);

    // Motion
    private boolean small;
    private final AnySpring split = new AnySpring(0f);
    private final AnySpring tall = new AnySpring(0f);
    private final AnySpring miniX = new AnySpring(0f);
    private final AnySpring miniY = new AnySpring(0f);
    private final AnySpring pre = new AnySpring(0f);
    private final AnySpring lens = new AnySpring(0f);
    private final AnySpring lensX = new AnySpring(0f);
    private final AnySpring lensStretch = new AnySpring(0f);
    private final AnySpring swell = new AnySpring(0f);
    private final AnySpring[] dots = {new AnySpring(0f), new AnySpring(0f)};
    final AnySpring press = new AnySpring(0f);
    /** Only says how far the light of [press] has run. */
    final AnyGlow lamp = new AnyGlow();
    /** How lit the tab bar is while a finger is on it, how long the light has had to settle, and where it is. */
    private final AnyGlow beam = new AnyGlow();
    private final AnySpring shine = beam.on;
    private final AnySpring settled = new AnySpring(1f);
    private final AnySpring shineX = new AnySpring(0f);
    final AnySpring pull = new AnySpring(0f);
    final AnySpring text = new AnySpring(0f);
    private final AnySpring dark = new AnySpring(0f);
    float pressX;
    private boolean lensHeld;
    private int landing = -1;
    private boolean running;
    private boolean paused;
    private long last;

    // Mini player
    private View content;
    private View art;
    private View words;
    private View buttons;
    private View play;
    private View next;
    /** Where a touch counts as one on the play button, in pixels of the mini player. Empty while its own area does. */
    private final Rect playZone = new Rect();
    TextView title;
    TextView artist;
    private int appPeek = -1;
    private int ownPeek = -1;
    private boolean low;
    private boolean placing;
    /** How far the sheet still lies from where it is about to rest. */
    private int late;

    // Page dragging
    private boolean dragging;
    private boolean judged;
    private float downX;
    private float downY;
    private float lastY;
    private float travelled;
    private boolean pullingDown;
    private WeakReference<View> scroller = new WeakReference<>(null);

    /** Called once the app's own views are ready. Without the shaders, the app keeps its own bar. */
    public static void attach(Object fragment, View view) {
        if (Build.VERSION.SDK_INT < 33) return;
        try {
            AnyGlass g = new AnyGlass(fragment, (ViewGroup) view);
            g.install();
        } catch (Throwable t) {
            Log.e(TAG, "the app keeps its own tab bar", t);
        }
    }

    private AnyGlass(Object fragment, ViewGroup view) {
        this.fragment = fragment;
        dp = view.getResources().getDisplayMetrics().density;
        page = find(view, "blur_target");
        root = (ViewGroup) page.getParent();
        nav = find(view, "bottom_nav_view");
        navBlur = find(view, "bottom_nav_blur");
        miniBlur = find(view, "mini_player_blur");
        gradients = find(view, "top_and_bottom_gradients");
        coordinator = find(view, "player_coordinator");
        sheet = find(view, "player_sheet_container");
        material = new AnyMaterial(page.node, dp);
        lyrics = new AnyLyrics(sheet, dp);
        follow = new AnyFollow(fragment, root);
        bar = new Bar(view.getContext());
        mini = new Mini(view.getContext());
        fingers = new Fingers(view.getContext());
    }

    private void install() {
        int at = root.indexOfChild(miniBlur);
        // The player lies over the tab bar, so what takes the bar's touches lies over both.
        root.addView(bar, at, new ViewGroup.LayoutParams(-1, -1));
        root.addView(mini, at + 1, new ViewGroup.LayoutParams(-1, -1));
        top = AnyBar.make(this, root, at);
        root.addView(fingers, new ViewGroup.LayoutParams(-1, -1));
        root.removeView(miniBlur);
        root.removeView(navBlur);
        nav.setVisibility(View.INVISIBLE);
        touch = new AnyMiniTouch(this);
        sheet.setOutlineProvider(new ViewOutlineProvider() {
            private final RectF r = new RectF();

            @Override public void getOutline(View v, Outline o) {
                if (open >= 1f || open <= 0f && sheetTop <= restTop) {
                    o.setRect(0, 0, v.getWidth(), v.getHeight());
                    return;
                }
                openingRect(r);
                o.setRoundRect((int) r.left, (int) r.top - sheetTop, (int) r.right, (int) r.bottom - sheetTop, openingRadius());
            }
        });
        root.addOnAttachStateChangeListener(this);
        if (root.isAttachedToWindow()) onViewAttachedToWindow(root);
    }

    @SuppressWarnings("unchecked")
    private static <T extends View> T find(View in, String name) {
        Resources r = in.getResources();
        int id = r.getIdentifier(name, "id", in.getContext().getPackageName());
        View v = id == 0 ? null : in.findViewById(id);
        if (v == null) throw new IllegalStateException("no " + name);
        return (T) v;
    }

    private static View look(View in, String name) {
        int id = in.getResources().getIdentifier(name, "id", in.getContext().getPackageName());
        return id == 0 ? null : in.findViewById(id);
    }

    @Override public void onViewAttachedToWindow(View v) {
        root.getViewTreeObserver().addOnPreDrawListener(this);
        alive = new WeakReference<>(this);
        follow.start();
        Activity a = activity(root.getContext());
        if (a == null) return;
        Drawable d = a.getWindow().getDecorView().getBackground();
        material.backdrop = d instanceof ColorDrawable ? ((ColorDrawable) d).getColor() | 0xFF000000 : Color.BLACK;
        Window w = a.getWindow();
        Window.Callback c = w.getCallback();
        if (c instanceof AnyTouchSpy) ((AnyTouchSpy) c).glass = this;
        else if (c != null) w.setCallback(new AnyTouchSpy(c, this));
    }

    @Override public void onViewDetachedFromWindow(View v) {
        root.getViewTreeObserver().removeOnPreDrawListener(this);
        follow.stop();
        choreographer.removeFrameCallback(this);
        running = false;
        Activity a = activity(root.getContext());
        Window.Callback c = a == null ? null : a.getWindow().getCallback();
        if (c instanceof AnyTouchSpy && ((AnyTouchSpy) c).glass == this) ((AnyTouchSpy) c).glass = null;
    }

    /** The glass of the app's main screen, while it is there. */
    static AnyGlass live() {
        AnyGlass g = alive.get();
        return g != null && g.root.isAttachedToWindow() ? g : null;
    }

    /** True if [v] lies on the page, under the bars. */
    @Override public boolean holds(View v) {
        for (Object p = v.getParent(); p instanceof View; p = ((View) p).getParent()) if (p == page) return true;
        return false;
    }

    /** Adds the outlines of all glass that floats over the page to [p], each [more] pixels wider. In pixels of [root]. */
    void floating(Path p, float more) {
        if (open >= 1f || width == 0) return;
        RectF r = new RectF();
        barRect(r);
        outline(p, r, r.height() / 2f, more);
        if (split.x > 0f) {
            searchRect(r);
            outline(p, r, r.height() / 2f, more);
        }
        if (mini.getVisibility() == View.VISIBLE) {
            openingRect(r);
            outline(p, r, open > 0f ? openingRadius() : r.height() / 2f, more);
        }
        AnyBar.floating(top, p, more);
    }

    static void outline(Path p, RectF r, float round, float more) {
        r.inset(-more, -more);
        p.addRoundRect(r, round + more, round + more, Path.Direction.CW);
    }

    /** Whether what is on screen is dark, whatever the phone's theme. The player always is, and some albums' pages. */
    boolean night() {
        return open > 0.5f || dark.to > 0.5f;
    }

    /** The player lies over the whole page. */
    @Override public boolean covered() {
        return open >= 1f;
    }

    @Override public RenderNode picture() {
        return page.node;
    }

    @Override public int backdrop() {
        return material.backdrop;
    }

    @Override public float top() {
        WindowInsets i = root.getRootWindowInsets();
        return i == null ? 0f : i.getInsets(WindowInsets.Type.statusBars() | WindowInsets.Type.displayCutout()).top;
    }

    /** The app's activity, also while another page hides the main screen. */
    static Activity activity() {
        AnyGlass g = alive.get();
        Activity a = g == null ? null : activity(g.root.getContext());
        return a == null || a.isDestroyed() ? null : a;
    }

    static Activity activity(Context c) {
        while (c instanceof ContextWrapper) {
            if (c instanceof Activity) return (Activity) c;
            c = ((ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    // ---- Keeping up with the app

    @Override public boolean onPreDraw() {
        if (paused) {
            paused = false;
            kick();
        }
        try {
            sync();
            AnyBar.sync(top);
        } catch (Throwable t) {
            Log.e(TAG, "sync", t);
        }
        return true;
    }

    private void sync() {
        if (nav.getHeight() == 0 || root.getWidth() == 0) return;
        ViewGroup.MarginLayoutParams p = (ViewGroup.MarginLayoutParams) nav.getLayoutParams();
        if (width != root.getWidth() || height != root.getHeight() || bottom != nav.getBottom() || full != nav.getHeight()) {
            width = root.getWidth();
            height = root.getHeight();
            bottom = nav.getBottom();
            full = nav.getHeight();
            side = Math.max(p.getMarginStart(), nav.getLeft());
            material.stale();
            gradients.setClipBounds(new Rect(0, 0, width, height / 2));
            redraw();
        }
        readMenu();
        if (open > 0f) keepPeek();
        followSheet();
        if (mini.getVisibility() != miniBlur.getVisibility()) {
            mini.setVisibility(miniBlur.getVisibility());
            redraw();
        }
        findMini();
        readLook();
        keepPeek();
        holdMini();
        if (open > 0f) {
            lyrics.sync(sheet);
            star.sync(sheet);
        }
        if (small && pullingDown) {
            View v = scroller.get();
            if (v == null || !v.isAttachedToWindow() || !v.canScrollVertically(-1)) shrink(false);
        }
    }

    private boolean moves(BottomSheetBehavior<View> b) {
        return flying || b.state == 1 || b.state == 2;
    }

    /** Whether the player is on its way between open and closed. */
    static boolean travels() {
        AnyGlass g = live();
        BottomSheetBehavior<View> b = g == null ? null : g.behavior();
        return b != null && g.moves(b);
    }

    /** The mini player's glass grows into the player as the sheet rises, and the sheet stays inside it. */
    private void followSheet() {
        BottomSheetBehavior<View> b = behavior();
        if (b == null) return;
        if (b.state == 2 && !flying && !fingerDown) launch(b, false);
        Drawable scrim = coordinator.getBackground();
        if (scrim instanceof ColorDrawable && ((ColorDrawable) scrim).getColor() != 0) coordinator.setBackgroundColor(0);
        restTop = b.collapsedOffset;
        int top = sheet.getTop();
        boolean shown = miniBlur.getVisibility() == View.VISIBLE && b.state != 5 && restTop > 0;
        float o = shown ? Math.max(0f, Math.min(1f, 1f - top / (float) restTop)) : 0f;
        if (o < 0.0015f) o = 0f;
        if (o > 0.9985f) o = 1f;
        if (o >= 1f) wasOpen = true;
        if (b.state == 4) wasOpen = false;
        boolean moved = o != open || top != sheetTop;
        // What Android draws under the open player is empty, and nothing else says that the buttons show again.
        if (o >= 1f != open >= 1f) AnyBar.stale();
        if (o < 1f && open >= 1f) AnyArt.settle();
        if (!moves(b)) AnyArt.rest();
        open = o;
        sheetTop = top;
        fade(b);
        if (!moved) return;
        fingers.setImportantForAccessibility(o > 0f ? View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS : View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        boolean between = o > 0f && o < 1f || flying && top > restTop;
        if (sheet.getClipToOutline() != between) sheet.setClipToOutline(between);
        if (between) sheet.invalidateOutline();
        redraw();
    }

    /** Going up, the glass turns solid with the height. Going down it stays solid until the finger lets go. */
    private void fade(BottomSheetBehavior<View> b) {
        if (open >= 1f) {
            solid.snap(1f);
            body.snap(1f);
            label.snap(0f);
        } else if (open <= 0f && b.state == 4) {
            solid.snap(0f);
            body.snap(0f);
            label.snap(1f);
        } else if (!wasOpen) {
            solid.go((float) Math.pow(clamp((open - 0.35f) / 0.65f), 1.6), 70f, 1f, 0f);
            body.go(clamp((open - 0.25f) * 3f), 70f, 1f, 0f);
            label.go(1f - clamp((open - 0.1f) * 1.6f), 70f, 1f, 0f);
        } else if (flying && flyTo == 4) {
            solid.go(0f, 24f, 1f, 0.05f);
            body.go(0f, 26f, 1f, 0.03f);
            label.go(1f, 24f, 1f, 0.04f);
        } else {
            solid.go(1f, 30f, 1f, 0f);
            body.go(1f, 30f, 1f, 0f);
            label.go(0f, 30f, 1f, 0f);
        }
        if (!solid.idle() || !body.idle() || !label.idle()) kick();
        blendPlayer();
    }

    private void blendPlayer() {
        if (panel == null) panel = look(sheet, "mini_player");
        if (backdrop == null) backdrop = look(sheet, "background_layers");
        boolean between = open > 0f && open < 1f;
        if (backdrop != null) backdrop.setAlpha(solid.x);
        if (panel != null) panel.setAlpha(label.x);
        // The cover flies between the two players by itself.
        if (art != null) art.setAlpha(between ? 0f : 1f);
        if (between) for (View v : playerViews()) v.setAlpha(body.x);
    }

    private List<View> playerViews() {
        try {
            Object f = ((MusicContentFragment) fragment).getPlayer().getScreen();
            if (f instanceof PlayerScreen) return ((PlayerScreen) f).getViews();
        } catch (Throwable t) {
            Log.w(TAG, "player", t);
        }
        return Collections.emptyList();
    }

    private static float ease(float t) {
        t = clamp(t);
        return t * t * (3f - 2f * t);
    }

    private static float clamp(float v) {
        return Math.max(0f, Math.min(1f, v));
    }

    /** The app moves its sheet at a fixed pace. This takes over with a spring that keeps the finger's speed. */
    private void launch(BottomSheetBehavior<View> b, boolean thrown) {
        float v = thrown ? Math.max(-9000 * dp, Math.min(9000 * dp, letGoSpeed)) : 0f;
        int top = sheet.getTop();
        int to = b.settling.target == 3 || b.settling.target == 4 ? b.settling.target : 4;
        if (thrown) {
            if (Math.abs(v) > 280 * dp) to = v < 0f ? 3 : 4;
            else to = top + v * 0.12f > b.collapsedOffset * 0.5f ? 4 : 3;
        }
        DragHelper drag = b.dragHelper;
        if (drag != null) {
            drag.cancel();
            drag.setDragState(0);
        }
        b.state = 1;
        flying = true;
        flyTo = to;
        fly.snap(top);
        fly.go(to == 3 ? 0f : b.collapsedOffset, to == 3 ? 18.5f : 15.5f, 1f, 0f);
        fly.v = v;
        kick();
    }

    private void flight() {
        BottomSheetBehavior<View> b = behavior();
        if (!flying || b == null) return;
        if (flyTo == 4) fly.to = b.collapsedOffset;
        float y = flyTo == 3 ? Math.max(0f, fly.x) : fly.x;
        int top = Math.round(y);
        sheet.offsetTopAndBottom(top - sheet.getTop());
        b.dispatchOnSlide(Math.min(top, b.collapsedOffset));
        if (fly.idle()) {
            flying = false;
            b.setStateInternal(flyTo);
        }
    }

    /** A finger on the moving sheet takes it back. One beside it leaves it to land. */
    private void catchSheet(float y) {
        BottomSheetBehavior<View> b = behavior();
        if (!flying || b == null) return;
        int end = flyTo == 3 ? 0 : b.collapsedOffset;
        int top = sheet.getTop();
        if (Math.abs(top - end) < 24 * dp && Math.abs(fly.v) < 700 * dp) {
            flying = false;
            fly.snap(end);
            sheet.offsetTopAndBottom(end - top);
            b.dispatchOnSlide(end);
            b.setStateInternal(flyTo);
        } else if (y >= top) {
            flying = false;
            b.state = 2;
            if (top > b.collapsedOffset) sheet.offsetTopAndBottom(b.collapsedOffset - top);
        }
    }

    /** The glass between the mini player and the open player, in pixels of the page. */
    private void openingRect(RectF r) {
        miniRect(r);
        if (sheetTop > restTop && restTop > 0) r.offset(0f, sheetTop - restTop);
        if (open <= 0f) return;
        float w = clamp(open * (wasOpen ? 5f : 1.15f));
        r.left = AnyMaterial.mix(r.left, 0f, w);
        r.right = AnyMaterial.mix(r.right, width, w);
        r.bottom = AnyMaterial.mix(r.bottom, height + 50 * dp, clamp(open * (wasOpen ? 5f : 1.2f)));
        r.top = sheetTop + inset() * (1f - w);
    }

    /** How far below the top of the sheet the mini player lies, while one of them still moves to where the other is. */
    private float inset() {
        BottomSheetBehavior<View> b = behavior();
        return b == null || appPeek <= 0 ? 0f : Math.max(0f, drop() * miniY.x - (appPeek - b.peekHeight));
    }

    private float openingRadius() {
        return AnyMaterial.mix(SMALL / 2, 42f, clamp(open * 2f)) * dp;
    }

    private void readMenu() {
        Menu m = nav.getMenu();
        int n = m.size();
        int stamp = n;
        for (int i = 0; i < n; i++) {
            MenuItem t = m.getItem(i);
            stamp = stamp * 31 + t.getItemId() + String.valueOf(t.getTitle()).hashCode() + (t.isVisible() ? 1 : 0);
        }
        if (stamp != menuStamp) {
            menuStamp = stamp;
            int c = 0;
            for (int i = 0; i < n; i++) if (m.getItem(i).isVisible()) c++;
            ids = new int[c];
            icons = new Drawable[c];
            lone = new Drawable[c];
            labels = new String[c];
            search = c - 1;
            for (int i = 0, k = 0; i < n; i++) {
                MenuItem t = m.getItem(i);
                if (!t.isVisible()) continue;
                ids[k] = t.getItemId();
                labels[k] = String.valueOf(t.getTitle());
                Drawable d = t.getIcon();
                icons[k] = d == null || d.getConstantState() == null ? null : d.getConstantState().newDrawable(root.getResources()).mutate();
                lone[k] = icons[k] == null ? null : d.getConstantState().newDrawable(root.getResources()).mutate();
                k++;
            }
            selected = -1;
            fingers.tabs();
            redraw();
        }
        int s = at(nav.getSelectedItemId());
        if (s >= 0 && s != selected) {
            boolean first = selected < 0;
            if (selected >= 0) before = selected;
            selected = s;
            fingers.tabs();
            if (first || lens.x == 0f && small) lensX.snap(center(s));
            else if (!lensHeld) travel(s);
            redraw();
        } else if (s >= 0 && !lensHeld && lens.idle() && lensX.idle() && lensX.x != center(s)) {
            lensX.snap(center(s));
            redraw();
        }
    }

    private int at(int id) {
        for (int i = 0; i < ids.length; i++) if (ids[i] == id) return i;
        return -1;
    }

    /** The app turns its bar's labels white over a dark page, whatever the phone's theme. */
    private void readLook() {
        ColorStateList c = nav.getItemTextColor();
        if (c == null) return;
        int v = c.getColorForState(new int[]{android.R.attr.state_enabled}, c.getDefaultColor());
        float to = Color.luminance(v | 0xFF000000) > 0.4f ? 1f : 0f;
        if (dark.to == to) return;
        if (width == 0 || !bar.drawn) dark.snap(to);
        else dark.go(to, 18f, 1f, 0f);
        kick();
    }

    private void findMini() {
        if (content != null && content.isAttachedToWindow()) return;
        View c = look(sheet, "mini_player_content");
        if (c == null) return;
        content = c;
        playZone.setEmpty();
        art = look(c, "video_surface_container");
        words = look(c, "miniplayer_text_container");
        buttons = look(c, "buttons_container");
        play = look(c, "mini_player_play_btn");
        next = look(c, "mini_player_next_btn");
        title = (TextView) look(c, "mini_player_title");
        artist = (TextView) look(c, "mini_player_artist");
        c.setBackground(null);
        // Android's dark ripple looks like a stain on the glass.
        if (play != null) play.setBackground(null);
        if (next != null) next.setBackground(null);
        soften(title);
        soften(artist);
        touch.on(c);
        c.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
                place();
            }
        });
        place();
    }

    /** A long title fades out at the end, where Android would write an ellipsis. */
    private void soften(TextView t) {
        if (t == null) return;
        t.setSingleLine(true);
        t.setEllipsize(null);
        t.setHorizontalFadingEdgeEnabled(true);
        t.setFadingEdgeLength((int) (18 * dp));
    }

    private BottomSheetBehavior<View> behavior() {
        return BottomSheetBehavior.from((View) sheet);
    }

    /**
     * The sheet rests lower while the mini player sits between the circles, so the page above it can be touched.
     * The app sets its own height again whenever the music plays, stops or changes, also under the open player, and
     * the player must find the right one when it closes.
     */
    private void keepPeek() {
        BottomSheetBehavior<View> b = behavior();
        if (b == null) return;
        if (b.peekHeight != ownPeek) appPeek = b.peekHeight;
        if (appPeek <= 0 || b.state == 5) return;
        if (b.state == 4 && !flying) low = small && miniY.idle() && miniBlur.getVisibility() == View.VISIBLE;
        else if (open >= 1f) low = small;
        else low &= small;
        int want = low ? appPeek - (int) drop() : appPeek;
        if (want != b.peekHeight) {
            ownPeek = want;
            b.setPeekHeight(want, false);
        }
    }

    /**
     * The app sets its own resting height again with every play and pause, and the sheet follows a frame late both
     * ways. What the mini player shows makes up for it before the frame is drawn, so it stays in its glass.
     */
    private void holdMini() {
        BottomSheetBehavior<View> b = behavior();
        if (b == null || content == null) return;
        int l = b.state == 4 && !flying ? sheet.getTop() - b.collapsedOffset : 0;
        if (l == late) return;
        late = l;
        place();
    }

    /** How far down the mini player goes when the bar shrinks. */
    private float drop() {
        return full + 8 * dp;
    }

    // ---- Shapes

    private float center(int i) {
        int n = Math.max(1, ids.length);
        float w = width - 2 * side;
        float pill = pillWidth();
        if (n == 1) return width / 2f;
        return side + PILL_INSET * dp + pill / 2 + i * (w - 2 * PILL_INSET * dp - pill) / (n - 1);
    }

    private float pillWidth() {
        return (width - 2 * side) * (ids.length == 5 ? 0.24f : 1.18f / Math.max(1, ids.length));
    }

    private float scale() {
        return 1f - 0.045f * pre.x + 0.04f * swell.x;
    }

    /** The tab bar, or the circle it becomes. */
    private void barRect(RectF r) {
        float h = AnyMaterial.mix(full, SMALL * dp, tall.x);
        r.set(side, bottom - h, AnyMaterial.mix(width - side, side + SMALL * dp, split.x), bottom);
        if (r.width() < h) r.right = r.left + h;
        grow(r, scale(), width / 2f, bottom - full / 2);
        circle(r, dots[0].x);
    }

    private void searchRect(RectF r) {
        float h = AnyMaterial.mix(full, SMALL * dp, tall.x);
        r.set(width - side - h, bottom - h, width - side, bottom);
        grow(r, scale(), width / 2f, bottom - full / 2);
        circle(r, dots[1].x);
    }

    private void circle(RectF r, float pressed) {
        if (pressed != 0f) r.inset(-4 * dp * pressed * split.x, -4 * dp * pressed * split.x);
    }

    private void miniRect(RectF r) {
        float in = side + (SMALL + GAP) * dp * miniX.x;
        float top = bottom - full - (8 + SMALL) * dp + drop() * miniY.x;
        r.set(in, top, width - in, top + SMALL * dp);
        grow(r, 1f - 0.045f * pre.x, width / 2f, bottom - full / 2);
        float s = press.x;
        r.inset(-7 * dp * s, -1.5f * dp * s);
        r.offset(pull.x, sag.x);
    }

    private static void grow(RectF r, float s, float x, float y) {
        if (s == 1f) return;
        r.set(x + (r.left - x) * s, y + (r.top - y) * s, x + (r.right - x) * s, y + (r.bottom - y) * s);
    }

    /** Lays the app's mini player out inside its glass. */
    void place() {
        View c = content;
        if (c == null || placing || width == 0 || appPeek <= 0) return;
        BottomSheetBehavior<View> b = behavior();
        if (b == null) return;
        placing = true;
        try {
            float in = side + (SMALL + GAP) * dp * miniX.x;
            int l = Math.round(in);
            int w = Math.round(width - 2 * in);
            int h = Math.round(SMALL * dp);
            int t = Math.round(drop() * miniY.x) - (appPeek - b.peekHeight) - late;
            if (c.getWidth() != w || c.getHeight() != h || c.isLayoutRequested()) {
                c.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
            }
            c.layout(l, t, l + w, t + h);
            float s = (1f - 0.045f * pre.x) * (1f + 0.03f * press.x);
            c.setPivotX(w / 2f);
            c.setPivotY(h / 2f + (bottom - full / 2 - (bottom - full - (8 + SMALL / 2) * dp + drop() * miniY.x)) * (pre.x > 0f ? 1f : 0f));
            c.setScaleX(s);
            c.setScaleY(s);
            c.setTranslationX(pull.x);
            c.setTranslationY(sag.x);
            placeButtons();
        } finally {
            placing = false;
        }
    }

    private void placeButtons() {
        if (next == null || play == null || words == null) return;
        if (artist != null && title != null && artist.getCurrentTextColor() != title.getCurrentTextColor()) artist.setTextColor(title.getCurrentTextColor());
        boolean has = next.getVisibility() == View.VISIBLE;
        float gone = has ? miniX.x : 0f;
        float by = has ? next.getRight() - play.getRight() : 0f;
        play.setTranslationX(by * gone);
        // Android gives touches to a button that can't be seen or used, and this one lies over the play button.
        next.setTranslationX(gone < 0.5f ? by * gone * 0.4f : content.getWidth());
        next.setAlpha(Math.max(0f, 1f - 2.2f * gone));
        next.setRenderEffect(gone > 0f && gone < 0.5f ? AnyMaterial.blur(gone * 10 * dp) : null);
        next.setEnabled(gone < 0.5f);
        int r = Math.round(buttons.getLeft() + play.getLeft() + by * gone - 4 * dp);
        if (words.getRight() != r && r > words.getLeft()) {
            words.measure(View.MeasureSpec.makeMeasureSpec(r - words.getLeft(), View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(words.getHeight(), View.MeasureSpec.EXACTLY));
            words.layout(words.getLeft(), words.getTop(), r, words.getBottom());
        }
        widenPlay(Math.round(buttons.getLeft() + play.getLeft() + by * gone - 8 * dp));
        float x = text.x;
        words.setTranslationX(x);
        if (x == 0f) {
            words.setClipBounds(null);
        } else {
            words.setClipBounds(new Rect((int) Math.max(0f, -x), 0, (int) (words.getWidth() - Math.max(0f, x)), words.getHeight()));
        }
    }

    /** Between the circles the play button is all there is at that end, and a near miss would open the player. */
    private void widenPlay(int left) {
        boolean wide = small && miniX.idle();
        int right = wide ? content.getWidth() : 0;
        int low = wide ? content.getHeight() : 0;
        if (!wide) left = 0;
        if (playZone.left == left && playZone.right == right && playZone.bottom == low) return;
        playZone.set(left, 0, right, low);
        content.setTouchDelegate(wide ? new TouchDelegate(playZone, play) : null);
    }

    boolean onPlay(float x, float y) {
        return playZone.contains((int) x, (int) y);
    }

    float wordsLeft() {
        return words == null ? 0f : words.getLeft();
    }

    float wordsWidth() {
        return words == null ? 0f : words.getWidth();
    }

    void hideWords(boolean hide) {
        if (words != null) words.setAlpha(hide ? 0f : 1f);
    }

    // ---- Motion

    void redraw() {
        bar.invalidate();
        mini.invalidate();
    }

    @Override public void kick() {
        if (running) return;
        running = true;
        last = 0;
        choreographer.postFrameCallback(this);
    }

    @Override public void doFrame(long now) {
        running = false;
        if (!root.isAttachedToWindow()) return;
        if (root.getWindowVisibility() != View.VISIBLE) {
            // The app is out of sight. The first drawing when it is back goes on from here.
            paused = true;
            return;
        }
        float dt = last == 0 ? 1f / 120f : Math.min(0.05f, (now - last) / 1e9f);
        last = now;
        if (!ValueAnimator.areAnimatorsEnabled()) dt = 10f;
        float e = 0.002f;
        boolean f = flying && fly.step(dt, 0.4f);
        flight();
        boolean m = split.step(dt, e) | tall.step(dt, e) | miniX.step(dt, e) | miniY.step(dt, e) | pre.step(dt, e);
        m |= f | solid.step(dt, 0.004f) | body.step(dt, 0.004f) | label.step(dt, 0.004f) | sag.step(dt, 0.2f);
        if (!fly.idle() || !solid.idle() || !body.idle() || !label.idle()) blendPlayer();
        m |= press.step(dt, e) | pull.step(dt, 0.2f) | text.step(dt, 0.3f) | dark.step(dt, 0.01f);
        m |= beam.step(dt) | lamp.step(dt) | settled.step(dt, e) | shineX.step(dt, 0.4f);
        m |= dots[0].step(dt, e) | dots[1].step(dt, e) | swell.step(dt, e) | lensX.step(dt, 0.2f);
        lensStretch.go(Math.min(1f, Math.abs(lensX.v) / (900 * dp)), 24f, 1f, 0f);
        m |= lensStretch.step(dt, 0.01f);
        if (landing >= 0 && Math.abs(lensX.x - lensX.to) < 14 * dp) {
            landing = -1;
            lens.go(0f, 21f, 0.72f, 0f);
            swell.go(0f, 18f, 0.8f, 0f);
        }
        m |= lens.step(dt, 0.004f);
        // The app stops for up to a tenth of a second while it builds a page. The buttons wait and move after it.
        m |= AnyBar.step(top, Math.min(dt, AnyBar.LONGEST));
        material.dark = dark.x;
        place();
        touch.frame();
        redraw();
        if (m || landing >= 0 || touch.waiting()) {
            running = true;
            choreographer.postFrameCallback(this);
        } else {
            keepPeek();
            place();
        }
    }

    void shrink(boolean to) {
        if (small == to) return;
        small = to;
        pullingDown = false;
        travelled = 0f;
        float t = to ? 1f : 0f;
        if (!to) keepPeek();
        split.go(t, to ? 29f : 34f, 1f, 0f);
        tall.go(t, to ? 21f : 42f, 1f, 0f);
        miniX.go(t, to ? 23f : 25f, 1f, to ? 0.012f : 0f);
        miniY.go(t, to ? 16f : 25f, to ? 0.95f : 0.9f, to ? 0.03f : 0.01f);
        pre.go(0f, 20f, 1f, 0f);
        lensX.snap(center(Math.max(0, selected)));
        kick();
    }

    private void travel(int to) {
        lens.go(1f, 30f, 0.8f, 0f);
        swell.go(1f, 22f, 0.8f, 0f);
        lensX.go(center(to), 20f, 0.85f, 0f);
        landing = to;
        kick();
    }

    // ---- Dragging the page

    void beforeTouch(MotionEvent e) {
        try {
            if (e.getActionMasked() != MotionEvent.ACTION_DOWN) return;
            fingerDown = true;
            if (open > 0f) star.touch(sheet, e.getX(), e.getY());
            catchSheet(e.getY());
            RectF r = new RectF();
            miniRect(r);
            miniHeld = open == 0f && mini.getVisibility() == View.VISIBLE && r.contains(e.getX(), e.getY());
        } catch (Throwable t) {
            Log.e(TAG, "touch", t);
        }
    }

    /** The mini player gives a little when pulled down or sideways, less the further it goes. */
    private void readPull(MotionEvent e) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            if (speed != null) speed.recycle();
            speed = VelocityTracker.obtain();
        }
        if (speed != null) speed.addMovement(e);
        if (a == MotionEvent.ACTION_MOVE && miniHeld) {
            if (open > 0.01f) {
                press.go(0f, 20f, 1f, 0f);
                sag.go(0f, 24f, 1f, 0f);
                pull.go(0f, 24f, 1f, 0f);
                kick();
                return;
            }
            float dy = Math.max(0f, e.getY() - downY);
            sag.snap(16 * dp * (1f - (float) Math.exp(-dy / (90 * dp))));
            float dx = e.getX() - downX;
            pull.snap(Math.signum(dx) * 9 * dp * (1f - (float) Math.exp(-Math.abs(dx) / (90 * dp))));
            kick();
        }
        if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
            fingerDown = false;
            letGoSpeed = 0f;
            if (speed != null) {
                speed.computeCurrentVelocity(1000);
                letGoSpeed = a == MotionEvent.ACTION_UP ? speed.getYVelocity() : 0f;
                speed.recycle();
                speed = null;
            }
            if (miniHeld) {
                press.go(0f, 13f, 1f, 0f);
                lamp.run();
                sag.go(0f, 21f, 0.45f, 0f);
                pull.go(0f, 21f, 0.5f, 0f);
                kick();
            }
            miniHeld = false;
            BottomSheetBehavior<View> b = behavior();
            if (b != null && b.state == 2 && !flying) launch(b, true);
        }
    }

    void pageTouch(MotionEvent e) {
        try {
            readPage(e);
            readPull(e);
        } catch (Throwable t) {
            Log.e(TAG, "page", t);
        }
    }

    private void readPage(MotionEvent e) {
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                downX = e.getX();
                downY = lastY = e.getY();
                judged = false;
                travelled = 0f;
                BottomSheetBehavior<View> b = behavior();
                boolean closed = b == null || b.state == 4 || b.state == 5 || flying && flyTo == 4;
                float top = bottom - (small ? SMALL * dp : full + (mini.getVisibility() == View.VISIBLE ? (8 + SMALL) * dp : 0f));
                dragging = closed && width > 0 && downY < top;
                break;
            }
            case MotionEvent.ACTION_MOVE: {
                if (!dragging) return;
                float y = e.getY();
                float dy = y - lastY;
                lastY = y;
                if (!judged) {
                    float ax = Math.abs(e.getX() - downX);
                    float ay = Math.abs(y - downY);
                    float slop = ViewConfiguration.get(root.getContext()).getScaledTouchSlop();
                    if (ax < slop && ay < slop) return;
                    judged = true;
                    View v = ax > ay ? null : scrollable(page, downX, downY);
                    if (v == null) {
                        dragging = false;
                        return;
                    }
                    scroller = new WeakReference<>(v);
                    return;
                }
                if (dy == 0f) return;
                pullingDown = dy > 0f;
                if (small) {
                    if (pullingDown) root.invalidate();
                    return;
                }
                View v = scroller.get();
                if (dy < 0f && (v == null || !v.canScrollVertically(1))) return;
                travelled = Math.max(0f, travelled - dy);
                float p = Math.min(1f, travelled / (36 * dp));
                pre.go(p, 60f, 1f, 0f);
                kick();
                if (p >= 1f) shrink(true);
                break;
            }
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                if (dragging && !small) {
                    if (travelled > 14 * dp && !pullingDown) shrink(true);
                    else if (pre.to != 0f) {
                        pre.go(0f, 20f, 1f, 0f);
                        kick();
                    }
                }
                dragging = false;
                break;
            default:
        }
    }

    private static View scrollable(View v, float x, float y) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                View c = g.getChildAt(i);
                float cx = x + g.getScrollX() - c.getLeft() - c.getTranslationX();
                float cy = y + g.getScrollY() - c.getTop() - c.getTranslationY();
                if (cx < 0 || cy < 0 || cx >= c.getWidth() || cy >= c.getHeight()) continue;
                View r = scrollable(c, cx, cy);
                if (r != null) return r;
            }
        }
        return v.canScrollVertically(1) || v.canScrollVertically(-1) ? v : null;
    }

    // ---- Skipping tracks

    private Player player() {
        try {
            return ((MediaBrowserOwner) fragment).getMediaBrowser();
        } catch (Throwable t) {
            return null;
        }
    }

    /** The title and artist of the next track. The app's queue starts at the current one, so what came before has no name. */
    CharSequence[] nextNames() {
        Player p = player();
        if (p == null) return null;
        Timeline t = p.getCurrentTimeline();
        if (t == null || t.isEmpty()) return null;
        int i = t.getNextWindowIndex(p.getCurrentMediaItemIndex(), p.getRepeatMode() == 1 ? 0 : p.getRepeatMode(), p.getShuffleModeEnabled());
        if (i < 0 || i == p.getCurrentMediaItemIndex()) return null;
        Timeline.Window w = new Timeline.Window();
        t.getWindow(i, w);
        MediaMetadata m = w.mediaItem == null ? null : w.mediaItem.mediaMetadata;
        return m == null || m.title == null ? null : new CharSequence[]{m.title, m.artist == null ? "" : m.artist};
    }

    /** The same commands as the app's own buttons. Any other way to move in the queue leaves its screen and its sound apart. */
    void skip(int by) {
        Player p = player();
        if (p == null) return;
        if (by > 0) p.seekToNextMediaItem();
        else p.seekToPreviousMediaItem();
    }

    // ---- Views

    private int colour(int light, int darkOne) {
        return blend(light, darkOne, dark.x);
    }

    static int blend(int a, int b, float t) {
        if (t <= 0f) return a;
        if (t >= 1f) return b;
        return Color.argb((int) AnyMaterial.mix(Color.alpha(a), Color.alpha(b), t), (int) AnyMaterial.mix(Color.red(a), Color.red(b), t),
            (int) AnyMaterial.mix(Color.green(a), Color.green(b), t), (int) AnyMaterial.mix(Color.blue(a), Color.blue(b), t));
    }

    private int frostTop() {
        int rest = (int) (bottom - full - (8 + SMALL + 40) * dp);
        if (open <= 0f) return rest;
        int step = Math.max(1, height / 8);
        return Math.max(0, Math.min(rest, (int) (sheetTop - 40 * dp)) / step * step);
    }

    private void soften() {
        int top = (int) (bottom - full - (8 + SMALL + 40) * dp);
        material.soft.record(width, top, height - top, null);
    }

    private final class Mini extends View {
        private final AnyMaterial.Pane pane = material.new Pane();
        private final RectF r = new RectF();
        private final Path clip = new Path();
        private final AnyMaterial.Soft frost = material.new Soft();
        private final AnyMaterial.Light light = new AnyMaterial.Light();
        private final AnyMaterial.Light dim = new AnyMaterial.Light();

        Mini(Context c) {
            super(c);
            setVisibility(GONE);
        }

        @Override protected void onDraw(Canvas c) {
            if (width == 0 || !c.isHardwareAccelerated()) return;
            if (open >= 1f) return;
            boolean hidden = open > 0f && solid.x > 0.985f;
            boolean over = open > 0f || sheetTop > restTop || !miniY.idle() || !sag.idle() || sag.x != 0f;
            if (hidden) {
                c.drawColor(Color.argb((int) (255 * open * AnyMaterial.mix(0.18f, 0.48f, dark.x)), 0, 0, 0));
                return;
            }
            if (over) frost.record(width, frostTop(), height - frostTop(), bar.layer);
            else soften();
            float shadow = open * AnyMaterial.mix(0.18f, 0.48f, dark.x);
            if (shadow > 0f) c.drawColor(Color.argb((int) (255 * shadow), 0, 0, 0));
            openingRect(r);
            int top = open > 0f ? frostTop() : (int) (bottom - full - (8 + SMALL + 16) * dp);
            int h = height - top;
            r.offset(0f, -top);
            pane.record(width, h, 0f, top, over ? frost : material.soft, over ? bar.layer : null, AnyMaterial.mix(material.haze(), 0.97f, clamp(open * 4f)));
            pane.set(r, open > 0f ? openingRadius() : 9999f, null, 0f, null, 0f, light.at(r.left + pressX, r.centerY()).pressed(press.x, lamp), dim, 1f);
            c.save();
            c.translate(0f, top);
            c.drawRenderNode(pane.node);
            clip.reset();
            if (open == 0f && sheetTop <= restTop) {
                clip.addRoundRect(r, r.height() / 2, r.height() / 2, Path.Direction.CW);
                c.clipPath(clip);
                touch.draw(c, r);
            }
            c.restore();
        }
    }

    private final class Bar extends View {
        boolean drawn;
        /** The whole bar, for the mini player's glass to look through. */
        final RenderNode layer = new RenderNode("glass bar");
        private final AnyMaterial.Pane pane = material.new Pane();
        private final AnyMaterial.Lens glass = material.new Lens();
        private final AnyMaterial.Light light = new AnyMaterial.Light();
        private final AnyMaterial.Light searchLight = new AnyMaterial.Light();
        private final RenderNode others = new RenderNode("glass tabs");
        private final RectF a = new RectF();
        private final RectF b = new RectF();
        private final RectF pill = new RectF();
        private final RectF l = new RectF();
        private final RectF t = new RectF();
        private final Path clip = new Path();
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);

        Bar(Context c) {
            super(c);
            paint.setTextAlign(Paint.Align.CENTER);
            int id = c.getResources().getIdentifier("semibold", "font", c.getPackageName());
            Typeface f = null;
            try {
                f = id == 0 ? null : c.getResources().getFont(id);
            } catch (Resources.NotFoundException e) {
                Log.w(TAG, "no font", e);
            }
            paint.setTypeface(f != null ? f : Typeface.create("sans-serif-medium", Typeface.NORMAL));
            paint.setTextSize(10f * dp * Math.min(1.15f, Math.max(1f, c.getResources().getConfiguration().fontScale)));
        }

        @Override protected void onDraw(Canvas canvas) {
            if (width == 0 || ids.length == 0 || !canvas.isHardwareAccelerated()) return;
            drawn = true;
            layer.setPosition(0, 0, width, height);
            RecordingCanvas c = layer.beginRecording();
            if (open < 1f) paint(c);
            layer.endRecording();
            canvas.drawRenderNode(layer);
        }

        /** The light under a finger that moves along the tabs, or on the circle they become. */
        private AnyMaterial.Light barLight(RectF a, float cy) {
            float s = Math.max(0f, shine.x);
            if (s <= 0.002f) return light.at(a.centerX(), cy).pressed(dots[0].x * split.x);
            float t = Math.max(0f, Math.min(1f, settled.x));
            light.at(shineX.x, cy);
            light.all = s * AnyMaterial.mix(0.10f, 0.14f, t);
            light.spot = s * AnyMaterial.mix(0.42f, 0.22f, t);
            light.reach = beam.reach(AnyMaterial.mix(100f, 150f, t));
            return light;
        }

        private void paint(Canvas c) {
            soften();
            float up = 24 * dp;
            int top = (int) (bottom - full - up);
            int h = (int) (full + 2 * up);
            barRect(a);
            searchRect(b);
            a.offset(0f, -top);
            b.offset(0f, -top);
            float s = scale();
            float q = Math.max(0f, Math.min(1.15f, lens.x));
            float rest = Math.max(0f, 1f - q * 1.6f);
            float x = side + (lensX.x - side);
            float px = width / 2f + (x - width / 2f) * s;
            float cy = bottom - full / 2 - top;
            float pw = pillWidth();
            float ph = full - 2 * PILL_INSET * dp;
            // At speed the lens gets longer and lower, and keeps its volume.
            float v = lensStretch.x;
            float lw = AnyMaterial.mix(pw, LENS_WIDTH * dp * (1f + 0.16f * v), q) * s;
            float lh = AnyMaterial.mix(ph, LENS_HEIGHT * dp * (1f - 0.22f * v), q) * s;
            pill.set(px - lw / 2, cy - lh / 2, px + lw / 2, cy + lh / 2);
            l.set(pill);
            if (split.x > 0f) {
                // While the bar shrinks, the pill fills what is left of it.
                pill.right = Math.max(pill.left + 1, Math.min(a.right - PILL_INSET * dp, pill.right));
                pill.left = Math.max(a.left + PILL_INSET * dp, Math.min(pill.right - 1, pill.left));
            }
            pane.record(width, h, 0f, top, material.soft, null, material.haze());
            pane.set(a, 9999f, split.x > 0f ? b : null, 8 * dp * ease(split.x / 0.5f), pill, rest * Math.max(0f, 1f - split.x * (selected == search ? 6f : 2f)), barLight(a, cy), searchLight.at(b.centerX(), cy).pressed(dots[1].x * split.x), 1f);
            c.save();
            c.translate(0f, top);
            c.drawRenderNode(pane.node);

            int normal = colour(Color.BLACK, Color.WHITE);
            int accent = colour(ACCENT_LIGHT, ACCENT_DARK);
            if (split.x > 0f) {
                shrinking(c, normal, accent, s, cy);
            } else {
                c.save();
                boolean on = q > 0.02f;
                if (on) {
                    clip.reset();
                    clip.addRoundRect(l, l.height() / 2, l.height() / 2, Path.Direction.CW);
                    c.clipOutPath(clip);
                }
                for (int i = 0; i < ids.length; i++) tab(c, i, !on && i == selected ? accent : normal, 1f, 1f, s, cy);
                c.restore();
                if (on) lens(c, accent, q, s, cy, top);
            }
            c.restore();
        }

        private void lens(Canvas c, int accent, float q, float s, float cy, int top) {
            float pad = 14 * dp;
            int w = (int) Math.ceil(LENS_WIDTH * dp * 1.35f + 2 * pad);
            int h = (int) Math.ceil(LENS_HEIGHT * dp * 1.25f + 2 * pad);
            float ox = (int) (l.centerX() - w / 2f);
            float oy = (int) (l.centerY() - h / 2f);
            glass.node.setPosition(0, 0, w, h);
            RecordingCanvas g = glass.node.beginRecording();
            material.behind(g, ox, oy + top, null, null, 0f);
            g.translate(-ox, -oy);
            g.drawRenderNode(pane.node);
            float m = 1f + 0.12f * Math.min(1f, q);
            g.scale(m, m, l.centerX(), l.centerY());
            for (int i = 0; i < ids.length; i++) tab(g, i, accent, 1f, 1f, s, cy);
            glass.node.endRecording();
            t.set(l);
            t.offset(-ox, -oy);
            glass.set(t, Math.min(1f, q), 1f);
            c.save();
            c.translate(ox, oy);
            c.drawRenderNode(glass.node);
            c.restore();
        }

        /** The tabs blur away, except the one the circle keeps, and search moves to its own circle. */
        private void shrinking(Canvas c, int normal, int accent, float s, float cy) {
            float p = split.x;
            int keep = selected == search ? (before >= 0 && before != search ? before : 0) : Math.max(0, selected);
            float gone = (float) Math.pow(Math.max(0f, 1f - p), 2.3);
            float iconY = a.top + 24 * dp * AnyMaterial.mix(s, 1f, p);
            c.save();
            clip.reset();
            clip.addRoundRect(a, a.height() / 2, a.height() / 2, Path.Direction.CW);
            c.clipPath(clip);
            if (gone > 0.01f) {
                others.setPosition(0, 0, width, (int) (full + 48 * dp));
                RecordingCanvas g = others.beginRecording();
                for (int i = 0; i < ids.length; i++) {
                    if (i == keep) label(g, i, i == selected ? accent : normal, 1f, s, cy);
                    else tab(g, i, i == selected ? accent : normal, 1f, 1f, s, cy);
                }
                others.endRecording();
                others.setRenderEffect(AnyMaterial.blur(0.5f + 7 * dp * p));
                others.setAlpha(gone);
                c.drawRenderNode(others);
            }
            float from = squeeze(keep, s, p);
            float x = AnyMaterial.mix(from, a.left + a.height() / 2, Math.min(1f, p * 1.04f));
            icon(c, lone[keep], x, AnyMaterial.mix(iconY, a.centerY(), p), keep == selected ? accent : normal, 1f, 1f + 0.08f * dots[0].x);
            c.restore();
            // The circle's magnifier comes out of the tab's and goes back into it.
            float away = ease(p / 0.45f);
            icon(c, lone[search], AnyMaterial.mix(squeeze(search, s, p), b.centerX(), away), AnyMaterial.mix(cy - 7 * dp * s, b.centerY(), away),
                search == selected ? accent : normal, clamp(p * 9f), 1f + 0.08f * dots[1].x);
        }

        /** Where a tab is while the bar narrows: they all lean to the left end. */
        private float squeeze(int i, float s, float p) {
            float x = width / 2f + (center(i) - width / 2f) * s;
            return a.left + (x - a.left) * (1f - 0.18f * p);
        }

        private void tab(Canvas c, int i, int color, float iconAlpha, float labelAlpha, float s, float cy) {
            float x = squeeze(i, s, split.x);
            icon(c, icons[i], x, cy - 7 * dp * s, color, iconAlpha, s);
            label(c, i, color, labelAlpha, s, cy);
        }

        private void label(Canvas c, int i, int color, float alpha, float s, float cy) {
            float x = squeeze(i, s, split.x);
            paint.setColor(color);
            paint.setAlpha((int) (255 * alpha));
            float w = paint.measureText(labels[i]);
            float room = (width - 2 * side) / ids.length + 4 * dp;
            c.save();
            c.scale(s * Math.min(1f, room / w), s * Math.min(1f, room / w), x, cy + 13.5f * dp * s);
            c.drawText(labels[i], x, cy + 13.5f * dp * s + 3.6f * dp, paint);
            c.restore();
        }

        private void icon(Canvas c, Drawable d, float x, float y, int color, float alpha, float s) {
            if (d == null || alpha <= 0f) return;
            d.setBounds((int) (-15 * dp), (int) (-15 * dp), (int) (15 * dp), (int) (15 * dp));
            d.setTint(color);
            d.setAlpha((int) (255 * alpha));
            c.save();
            c.translate(x, y);
            c.scale(s, s);
            d.draw(c);
            c.restore();
        }
    }

    /** Takes the bar's touches from over the player's sheet, which covers it, and stands for the tabs to a screen reader. */
    final class Fingers extends ViewGroup {
        private final RectF t = new RectF();
        private float fingerX;
        private float startX;
        private boolean moved;
        int circle = -1;

        Fingers(Context c) {
            super(c);
        }

        /** One view per tab, for a screen reader. */
        void tabs() {
            while (getChildCount() > ids.length) removeViewAt(getChildCount() - 1);
            while (getChildCount() < ids.length) {
                final int i = getChildCount();
                View v = new View(getContext());
                v.setClickable(true);
                v.setDefaultFocusHighlightEnabled(false);
                v.setOnClickListener(new OnClickListener() {
                    @Override public void onClick(View w) {
                        pick(i);
                    }
                });
                addView(v);
            }
            for (int i = 0; i < ids.length; i++) {
                getChildAt(i).setContentDescription(labels[i]);
                getChildAt(i).setSelected(i == selected);
            }
        }

        @Override protected void onMeasure(int w, int h) {
            setMeasuredDimension(MeasureSpec.getSize(w), MeasureSpec.getSize(h));
        }

        @Override protected void onLayout(boolean changed, int l, int t, int r, int bt) {
            for (int i = 0; i < getChildCount(); i++) {
                float x = center(i);
                float w = pillWidth() * 0.42f;
                getChildAt(i).layout((int) (x - w), (int) (bottom - full), (int) (x + w), (int) bottom);
            }
        }

        @Override public boolean onInterceptTouchEvent(MotionEvent e) {
            return true;
        }

        @Override public boolean onTouchEvent(MotionEvent e) {
            float x = e.getX();
            float y = e.getY();
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    circle = -1;
                    moved = false;
                    if (open > 0f || flying) return false;
                    startX = fingerX = x;
                    if (small) {
                        circle = hit(false, x, y) ? 0 : hit(true, x, y) ? 1 : -1;
                        if (circle < 0) return false;
                        dots[circle].go(1f, 26f, 0.7f, 0f);
                        kick();
                        return true;
                    }
                    if (split.x > 0.3f || y < bottom - full - 2 * dp || y > bottom + 6 * dp || x < side || x > width - side) return false;
                    lensHeld = true;
                    // A quick tap ends before the light comes on, as on iOS.
                    if (shine.x < 0.02f) {
                        shineX.snap(x);
                        settled.snap(0f);
                    } else {
                        shineX.go(x, 40f, 1f, 0f);
                    }
                    shine.go(1f, 26f, 1f, 0.07f);
                    beam.gather(shine.x);
                    settled.go(1f, 7f, 1f, 0.12f);
                    landing = -1;
                    if (lens.x < 0.05f) lensX.snap(center(Math.max(0, selected)));
                    lens.go(1f, 26f, 0.72f, 0f);
                    swell.go(1f, 22f, 0.7f, 0f);
                    lensX.go(reach(x), 24f, 0.9f, 0.03f);
                    getParent().requestDisallowInterceptTouchEvent(true);
                    kick();
                    return true;
                case MotionEvent.ACTION_MOVE:
                    if (circle >= 0) return true;
                    if (!lensHeld) return false;
                    fingerX = x;
                    shineX.go(x, 40f, 1f, 0f);
                    if (Math.abs(x - startX) > 8 * dp) moved = true;
                    if (moved) lensX.go(reach(x), 38f, 0.95f, 0f);
                    kick();
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    boolean up = e.getActionMasked() == MotionEvent.ACTION_UP;
                    if (circle >= 0) {
                        dots[circle].go(0f, 18f, 0.6f, 0f);
                        boolean still = up && hit(circle == 1, x, y);
                        int c = circle;
                        if (still && c == 0) shrink(false);
                        else if (still) {
                            shrink(false);
                            pick(search);
                        }
                        kick();
                        return true;
                    }
                    if (!lensHeld) return false;
                    lensHeld = false;
                    shine.go(0f, 13f, 1f, 0f);
                    beam.run();
                    int to = up ? nearest(reach(fingerX)) : selected;
                    lensX.go(center(Math.max(0, to)), 22f, 0.85f, 0f);
                    landing = Math.max(0, to);
                    if (up && to >= 0 && (to != selected || !moved)) pick(to);
                    kick();
                    return true;
                default:
                    return lensHeld || circle >= 0;
            }
        }

        private boolean hit(boolean right, float x, float y) {
            if (right) searchRect(t);
            else barRect(t);
            t.inset(-6 * dp, -6 * dp);
            return t.contains(x, y);
        }

        private float reach(float x) {
            return Math.max(center(0), Math.min(center(ids.length - 1), x));
        }

        private int nearest(float x) {
            int r = 0;
            for (int i = 1; i < ids.length; i++) if (Math.abs(center(i) - x) < Math.abs(center(r) - x)) r = i;
            return r;
        }

        private void pick(int i) {
            if (i < 0 || i >= ids.length) return;
            if (i != selected) {
                if (selected >= 0) before = selected;
                selected = i;
                tabs();
            }
            nav.setSelectedItemId(ids[i]);
        }
    }
}
