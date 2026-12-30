
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Picture;
import android.graphics.PixelFormat;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Layout;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Choreographer;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.ActionMenuView;
import androidx.recyclerview.widget.RecyclerView;
import com.apple.android.music.common.actionsheet.ActionSheetDialogFragment;
import com.apple.android.music.common.views.TintableImageView;
import com.apple.android.music.model.CollectionItemView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * The menu of a … button. The app's sheet still fills the rows and answers the taps, but the rows lie in glass that
 * grows out of the button. The menu at the top of a tab is Android's own and gets the same glass. Sizes are in dp
 * until they meet [dp].
 */
public final class AnyMenu extends Dialog implements Choreographer.FrameCallback {
    private static final String TAG = "AnyMenu";

    private static final float WIDTH = 254f;
    private static final float ROW = 44f;
    private static final float EDGE = 12f;
    /** A bigger thing than this isn't a button, and the menu grows from the finger instead. */
    private static final float LARGEST_BUTTON = 72f;
    /** After this long, the last touch says nothing about where the menu belongs. */
    private static final long STALE = 5000;
    private static final float SHADOW = 48f;
    /** How often, ten times a second, a card looks for its picture. */
    private static final int LOOKS = 100;
    /** Between the card of a long press and its menu. */
    private static final float CARD_GAP = 18f;
    /** Between a second menu and the edge of the screen, and how far it overlaps the first one. */
    private static final float NEAR = 8f;

    private static final String ALBUM = "ANY_ALBUM";

    private static final String[] BUTTONS = {
        "action_overflow_image", "menu_action_button", "list_menu_icon", "more"};
    private static final String[] BUTTON_WORDS = {
        "more_button", "more_options", "sort_options", "abc_action_menu_overflow_description"};
    /**
     * What iOS puts in the row of icons on top, one of each line at most. The names are the app's own for its options,
     * and * stands for the rest of a name.
     */
    private static final String[][] TOP = {
        {"ADD_TO_LIBRARY", "DOWNLOAD", "REMOVE_DOWNLOAD", "PLAY_MORE_LIKE_THIS"},
        {"FAVORITE_ITEM", "UNDO_FAVORITE_ITEM", "LOVE", "PLAY_LESS_LIKE_THIS"},
        {"SHARE_SONG", "SHARE_ALBUM", "SHARE_PLAYLIST", "SHARE_ARTIST", "SHARE_VIDEO", "SHARE_STATION", "SHARE_CURATOR",
            "SHARE_EDITOR", "SHARE_EPISODE", "SHARE_MOVIE", "SHARE_SHOW", "SHARE_SEASON", "SHARE_PROFILE",
            "SHARE_RECORDL_LABEL", "SHARE_CONCERT"}};
    /**
     * The groups of iOS in its order, with a line between them. What only Android has stands where it fits, and an
     * option that isn't here stays behind the one it follows in the app.
     */
    private static final String[][] GROUPS = {
        {"PIN_*", "UNPIN_*", "ADD_TO_PLAYLIST", "ADD_TO_LIBRARY", "DOWNLOAD", "REMOVE_DOWNLOAD", "FAVORITE_ITEM",
            "UNDO_FAVORITE_ITEM", "LOVE"},
        {"EDIT_*", "START_COLLABORATION", "MANAGE_COLLABORATION", "SORT_PLAYLIST"},
        {"PLAY_NEXT", "ADD_TO_QUEUE"},
        {"CREATE_STATION", "PLAY_ARTIST_STATION_CONCERT"},
        {ALBUM, "SHOW_ARTIST", "GO_TO_ARTIST_CONCERT", "VIEW_SONG_CREDITS", "SHARE_LYRICS", "LOAD_AND_SHARE_LYRICS",
            "OPEN_IN_CLASSICAL_ROOM", "LIVE_STATION_VIEW_SCHEDULE"},
        {"SHOW_TRANSLATION", "HIDE_TRANSLATION", "SHOW_PRONUNCIATION", "HIDE_PRONUNCIATION", "SHOW_ORIGINAL",
            "HIDE_ORIGINAL", "SLEEP_TIMER"},
        {"SUGGEST_LESS", "UNDO_SUGGEST_LESS", "DISLIKE", "PLAY_MORE_LIKE_THIS", "PLAY_LESS_LIKE_THIS", "REPORT_*",
            "QUERY_CONTEXT_REPORT_A_CONCERN"},
        {"UNFOLLOW_PROFILE", "REMOVE*", "BLOCK", "DELETE_FROM_LIBRARY"}};
    /** iOS writes in red what takes something away. */
    private static final String[] RED = {"DELETE_FROM_LIBRARY", "REMOVE", "REMOVE_FROM_PLAYLIST", "REMOVE_USER", "BLOCK"};
    /** Shorter words for the row of icons. */
    private static final String[][] SHORT = {
        {"UNDO_FAVORITE_ITEM", "undo"}, {"ADD_TO_LIBRARY", "headers_add"}, {"REMOVE_DOWNLOAD", "remove_from_this_playlist"},
        {"SHARE_*", "share"}};

    /** Options that lead to a few others. Those open next to them, and the menu stays. */
    private static final List<String> NESTS = Arrays.asList("SLEEP_TIMER", "SORT_PLAYLIST");
    /** How long a menu takes to look like its button again. A page without that button comes only then. */
    private static final long FOLD = 240;
    /** By then a menu's window has shown something, or Android doesn't say so, in seconds. */
    private static final float LATEST = 0.06f;
    /** Enough frames for another window to have shown what it was told to draw. */
    private static final int GIVEN = 4;
    /** After this long, the app isn't going to bring them any more. */
    private static final long PATIENCE = 1200;

    // The last touch of the main window
    private static WeakReference<View> window = new WeakReference<>(null);
    private static float downX;
    private static float downY;
    private static long downAt;
    private static boolean down;
    /** Whether the last finger stayed long enough for a long press, and when it left. */
    private static boolean heldLong;
    private static long upAt;
    private static AnyMenu open;
    /** Until then, another page is on its way. */
    private static long leaving;
    /** The glass button under the last touch, or null. */
    private static Anchor under;

    /** A button at the top of a page, with the glass around it. Everything is in pixels of the main window. */
    abstract static class Anchor {
        float x;
        float y;
        float middle;
        float width;

        /** How much bigger a finger has made it, and how much light it has left there. */
        abstract float swell();
        abstract float glow();

        /** Whether its glass is dark. */
        abstract boolean night();

        /** How strongly the glass has a colour of its own, and which. */
        abstract float dye();
        abstract int colour();

        /** Looks up where the button is now. False if the page has none there any more. */
        abstract boolean find();

        /** Draws the icons with the middle of the glass at [x, y]. */
        abstract void draw(Canvas c, float x, float y, float spread);

        /** The menu has the glass now, or gives it back. */
        abstract void hide(boolean on);
    }

    /** An option of a menu that the app doesn't bring as a sheet. */
    static final class Choice {
        final String words;
        final int icon;
        final Runnable go;
        /** An icon of our own, for what the app has none. */
        Drawable drawn;
        /** A line above it. */
        boolean line;
        /** An icon at the end of it. */
        Drawable end;
        /** It opens another page, which has no button for the menu to go back to. */
        boolean leaves;

        Choice(String words, int icon, Runnable go) {
            this.words = words;
            this.icon = icon;
            this.go = go;
        }
    }

    private final View root;
    private final View button;
    private final Anchor anchor;
    /** A cover or a song under a finger that stays. It turns into a card, and the menu opens below. */
    private final boolean lifts;
    private final AnyHold hold;
    private AnyLift lift;
    /** What the page shows of the cover while it is on its way. */
    private Below below;
    /** The menu whose option brought this one, and the one that an option of this menu has brought. */
    private final AnyMenu above;
    private AnyMenu inner;
    private AnyNest nest;
    /** An option that leads to others was chosen, so the app may not close its sheet. */
    private boolean nests;
    private View chosen;
    /** Only this menu closes, and the one above stays. */
    private boolean back;
    /** The menu before this one, still on its way back. */
    private AnyMenu old;
    private final float flash;
    private ActionSheetDialogFragment sheet;
    private final Picture icon;
    private final float iconAlpha;
    private final float iconX;
    private final float iconY;
    private final float dp;
    private final boolean night;
    private final Stage stage;
    private final AnyDrop drop;
    private final AnyMaterial material;
    private final RenderNode page = new RenderNode("menu page");
    private final Choreographer choreographer = Choreographer.getInstance();
    private final ViewTreeObserver.OnPreDrawListener watch = new ViewTreeObserver.OnPreDrawListener() {
        @Override public boolean onPreDraw() {
            stage.invalidate();
            return true;
        }
    };

    /** Looks whether the card's picture is there by now, in case Android hasn't said so. */
    private final Runnable look = new Runnable() {
        private int times;

        @Override public void run() {
            if (closing || gone) return;
            if (!stage.face.waits()) stage.face.renew();
            else if (++times < LOOKS) stage.postDelayed(this, 100);
        }
    };

    private boolean started;
    /** Its window can show something by now. Until then the button stays where it is, or it would be gone for a moment. */
    private boolean moves;
    private volatile boolean shows;
    private float waited;
    private boolean closing;
    private boolean gone;
    private boolean running;
    private boolean paused;
    private long last;
    /** For how many frames the window below has had back what this menu came from. */
    private int given;
    /** The finger that opened the menu is still down, and the main window keeps getting its touches. */
    private boolean held;

    // ---- Ways in

    /** Every touch of the main window comes by here first. True when it belongs to an open menu. */
    static boolean before(MotionEvent e, View from) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            window = new WeakReference<>(from);
            downX = e.getX();
            downY = e.getY();
            downAt = SystemClock.uptimeMillis();
            down = true;
            under = null;
            calm(from);
            AnyHold.touch(e, from);
        } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
            down = false;
            upAt = SystemClock.uptimeMillis();
            heldLong = upAt - downAt >= ViewConfiguration.getLongPressTimeout() - 40;
        }
        if (a != MotionEvent.ACTION_DOWN) AnyHold.touch(e, from);
        AnyMenu m = open;
        if (m == null || !m.held || !m.started || m.closing) return false;
        m.stage.follow(a, e.getX() - m.stage.offX, e.getY() - m.stage.offY, true);
        if (!down) m.held = false;
        return true;
    }

    /** An option that opens another page was chosen a moment ago. */
    static boolean leaving() {
        return SystemClock.uptimeMillis() < leaving;
    }

    static void anchor(Anchor a) {
        under = a;
    }

    /** The glass button that was tapped just now, or null. */
    static Anchor tapped() {
        return able() ? under : null;
    }

    /** The dialog for the app's sheet, or null to leave the sheet as it is. */
    public static Dialog sheet(ActionSheetDialogFragment f) {
        try {
            AnyMenu o = open;
            if (f.getClass() != ActionSheetDialogFragment.class) {
                if (o == null || !o.nests || !o.moves || o.closing) return null;
                if (o.inner != null) o.inner.finish();
                // That one gave its option back, but it is the one that leads here again.
                o.nests = true;
                o.inner = new AnyMenu(f.getContext(), f.getTheme(), o.root, null, null, o);
                return o.inner;
            }
            if (!able()) return null;
            AnyMenu m = new AnyMenu(f.getContext(), f.getTheme(), window.get(), null, under, null);
            m.sheet = f;
            return m;
        } catch (Throwable e) {
            Log.w(TAG, "the sheet stays", e);
            return null;
        }
    }

    /** The app closes its sheet with every tap. True to keep it, because the next options open next to it. */
    public static boolean stays(ActionSheetDialogFragment f) {
        AnyMenu m = open;
        return m != null && m.sheet == f && m.nests && !m.closing;
    }

    /** Opens the menu at the top of a tab. False to leave it to Android. */
    public static boolean overflow(View button) {
        try {
            ViewParent bar = button.getParent();
            if (!(bar instanceof ActionMenuView) || !able()) return false;
            final Menu menu = ((ActionMenuView) bar).getMenu();
            List<MenuItem> items = new ArrayList<>();
            for (int i = 0; i < menu.size(); i++) {
                MenuItem m = menu.getItem(i);
                if (!m.isVisible()) continue;
                View shown = m.getItemId() == 0 ? null : ((View) bar).findViewById(m.getItemId());
                if (shown != null) continue;
                if (m.hasSubMenu() || m.getActionView() != null) return false;
                items.add(m);
            }
            if (items.isEmpty()) return false;
            List<Choice> all = new ArrayList<>();
            for (final MenuItem m : items) {
                if (!m.isEnabled()) continue;
                all.add(new Choice(m.isCheckable() && m.isChecked() ? "\u2713  " + m.getTitle() : "" + m.getTitle(), 0, new Runnable() {
                    @Override public void run() {
                        menu.performIdentifierAction(m.getItemId(), 0);
                    }
                }));
            }
            AnyMenu d = new AnyMenu(button.getContext(), 0, button.getRootView(), button, null, null);
            d.fill(all);
            d.show();
            return true;
        } catch (Throwable e) {
            Log.w(TAG, "Android's menu stays", e);
            return false;
        }
    }

    /** Opens a menu with these options out of [from], or out of the button under the last touch. */
    static void choose(View in, List<Choice> all, Anchor from) {
        View r = in.getRootView();
        if (window.get() == null) window = new WeakReference<>(r);
        AnyMenu d = new AnyMenu(AnyGlass.activity(in.getContext()), 0, r, null, under != null ? under : from, null);
        d.fill(all);
        d.show();
    }

    private static boolean able() {
        View w = window.get();
        return Build.VERSION.SDK_INT >= 33 && w != null && w.isAttachedToWindow() && w.isHardwareAccelerated()
            && SystemClock.uptimeMillis() - downAt < STALE
            && w.getResources().getConfiguration().smallestScreenWidthDp < 600;
    }

    private AnyMenu(Context c, int theme, View root, View tapped, Anchor from, AnyMenu above) {
        super(c, theme == 0 ? android.R.style.Theme_Translucent_NoTitleBar : theme);
        Resources r = c.getResources();
        this.root = root;
        this.above = above;
        nest = above == null ? null : new AnyNest();
        anchor = from;
        old = above == null && open != null && open.closing && !open.gone ? open : null;
        dp = r.getDisplayMetrics().density;
        AnyGlass g = AnyGlass.live();
        // A page can be dark while the phone is light, and the other way round. A menu looks like what it comes out of.
        night = above != null ? above.night : from != null ? from.night() : g != null && g.root.getRootView() == root.getRootView() ? g.night()
            : (r.getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        drop = new AnyDrop(dp);
        material = new AnyMaterial(page, dp);
        material.dark = night ? 1f : 0f;
        material.backdrop = night ? Color.BLACK : Color.WHITE;

        flash = from == null ? 0f : from.glow();
        View b = from != null || above != null ? null : tapped != null ? tapped : under(root, downX, downY);
        float most = LARGEST_BUTTON * dp;
        if (b != null && (b.getWidth() > most || b.getHeight() > most || b.getWidth() == 0)) b = null;
        button = b;
        if (b == null) {
            iconX = from != null ? from.x : downX;
            iconY = from != null ? from.y : downY;
            icon = null;
            iconAlpha = 1f;
        } else {
            int[] at = new int[2];
            b.getLocationInWindow(at);
            iconX = at[0] + b.getPaddingLeft() + (b.getWidth() - b.getPaddingLeft() - b.getPaddingRight()) / 2f;
            iconY = at[1] + b.getPaddingTop() + (b.getHeight() - b.getPaddingTop() - b.getPaddingBottom()) / 2f;
            iconAlpha = old != null && old.button == b ? old.iconAlpha : b.getAlpha();
            hush(b);
            b.jumpDrawablesToCurrentState();
            icon = new Picture();
            Canvas p = icon.beginRecording(b.getWidth(), b.getHeight());
            p.translate(-at[0], -at[1]);
            p.translate(at[0], at[1]);
            b.draw(p);
            icon.endRecording();
        }
        // iOS has glass buttons at the top of a page and plain ones everywhere else, and each opens in its own way.
        drop.plain = from == null && !(tapped != null || inBar(b));
        drop.glazed = from != null;
        // The app can take a while to bring its sheet, and the finger may have left by then.
        lifts = above == null && from == null && b == null && (down || heldLong && SystemClock.uptimeMillis() - upAt < STALE);
        hold = lifts ? taken() : null;
        stage = new Stage(c);
        held = above == null && down && tapped == null;
        if (above == null) open = this;
    }

    /** The cover under the finger. Not everything with a long press says that it has one. */
    private AnyHold taken() {
        AnyHold h = AnyHold.take();
        if (h != null) return h;
        ImageView p = pictureAt(root, downX, downY);
        return p == null ? null : AnyHold.of(p);
    }

    private ImageView pictureAt(View v, float x, float y) {
        if (v.getVisibility() != View.VISIBLE || x < 0 || y < 0 || x >= v.getWidth() || y >= v.getHeight()) return null;
        if (!(v instanceof ViewGroup)) return picture(v);
        ViewGroup g = (ViewGroup) v;
        for (int i = g.getChildCount() - 1; i >= 0; i--) {
            View c = g.getChildAt(i);
            ImageView p = pictureAt(c, x + g.getScrollX() - c.getX(), y + g.getScrollY() - c.getY());
            if (p != null) return p;
        }
        return null;
    }

    /** The largest square picture in [v] that has been loaded. */
    private ImageView picture(View v) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v instanceof ImageView) {
            int w = v.getWidth(), h = v.getHeight();
            return w >= 40 * dp && Math.abs(w - h) < 0.1f * w && loaded((ImageView) v) ? (ImageView) v : null;
        }
        ImageView best = null;
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
            ImageView p = picture(((ViewGroup) v).getChildAt(i));
            if (p != null && (best == null || p.getWidth() > best.getWidth())) best = p;
        }
        return best;
    }

    /** Until its picture is there, the app shows a shape of Android's in its place. */
    private static boolean loaded(ImageView v) {
        Drawable d = v.getDrawable();
        return d instanceof BitmapDrawable ? ((BitmapDrawable) d).getBitmap() != null : d != null && d.getClass().getClassLoader() != ImageView.class.getClassLoader();
    }

    private static boolean inBar(View v) {
        if (v == null) return false;
        for (ViewParent p = v.getParent(); p instanceof View; p = p.getParent()) if (p instanceof ActionMenuView) return true;
        String name = nameOf(v);
        return "action_overflow_image".equals(name) || "more".equals(name);
    }

    private static String nameOf(View v) {
        try {
            return v.getId() == View.NO_ID || v.getId() >>> 24 == 0 ? "" : v.getResources().getResourceEntryName(v.getId());
        } catch (Resources.NotFoundException e) {
            return "";
        }
    }

    // ---- The window

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        Window w = getWindow();
        w.setBackgroundDrawable(new ColorDrawable(0));
        w.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        w.addFlags(WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
            | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED | WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
        w.setWindowAnimations(0);
        w.setDecorFitsSystemWindows(false);
        w.setStatusBarColor(0);
        w.setNavigationBarColor(0);
        w.setNavigationBarContrastEnforced(false);
        w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING);
        WindowManager.LayoutParams a = w.getAttributes();
        a.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS;
        a.width = WindowManager.LayoutParams.MATCH_PARENT;
        a.height = WindowManager.LayoutParams.MATCH_PARENT;
        a.gravity = Gravity.FILL;
        w.setAttributes(a);
    }

    @Override protected void onStart() {
        super.onStart();
        Window w = getWindow();
        w.setLayout(WindowManager.LayoutParams.MATCH_PARENT, WindowManager.LayoutParams.MATCH_PARENT);
        WindowInsetsController from = root.getWindowInsetsController(), to = w.getInsetsController();
        int bars = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
        if (from != null && to != null) to.setSystemBarsAppearance(from.getSystemBarsAppearance(), bars);
    }

    /** The app hands over its sheet here, filled and with every tap already wired. */
    @Override public void setContentView(View v) {
        ViewGroup list = v.findViewById(id("action_sheet_list"));
        ViewGroup buttons = v.findViewById(id("action_sheet_bottom_items"));
        View both = v.findViewById(id("action_sheet_bottom"));
        if (list == null) {
            super.setContentView(v);
            return;
        }
        if (buttons != null && (buttons.getVisibility() != View.VISIBLE || both != null && both.getVisibility() != View.VISIBLE)) buttons = null;
        if (above != null) {
            // The app's list stays out of sight and gives the options and the taps.
            stage.source(v, list);
            super.setContentView(stage);
            stage.postDelayed(new Runnable() {
                @Override public void run() {
                    if (!started) onBackPressed();
                }
            }, PATIENCE);
            return;
        }
        leave(list);
        leave(buttons);
        stage.rows.fill(list, buttons);
        super.setContentView(stage);
    }

    /** The first line of a second menu: the option that led to it, as a title. A tap on it goes back. */
    private View title() {
        LinearLayout row = new LinearLayout(getContext());
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight((int) (ROW * dp));
        row.setPadding((int) (19 * dp), 0, (int) (38 * dp), 0);
        ImageView i = new ImageView(getContext());
        i.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        View first = above.chosen instanceof ViewGroup ? ((ViewGroup) above.chosen).getChildAt(0) : null;
        if (first instanceof ImageView) i.setImageDrawable(copy(((ImageView) first).getDrawable()));
        i.setColorFilter(ink());
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams((int) (28 * dp), (int) (28 * dp));
        p.setMarginEnd((int) (15 * dp));
        row.addView(i, p);
        TextView from = above.stage.rows.title(above.chosen), t = new TextView(getContext());
        t.setText(from == null ? "" : from.getText());
        t.setTextColor(ink());
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
        t.setIncludeFontPadding(false);
        t.setMaxLines(3);
        t.setPadding(0, (int) (11 * dp), 0, (int) (11 * dp));
        font(t, "semibold");
        row.addView(t, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                onBackPressed();
            }
        });
        return row;
    }

    /** What the app's second sheet offers. Empty until its rows are there. */
    private List<Choice> read(ViewGroup list) {
        List<View> rows = new ArrayList<>();
        for (int i = 0; i < list.getChildCount(); i++) rows.add(list.getChildAt(i));
        Collections.sort(rows, new Comparator<View>() {
            @Override public int compare(View a, View b) {
                return a.getTop() - b.getTop();
            }
        });
        List<Choice> all = new ArrayList<>();
        for (View v : rows) {
            TextView t = v.findViewById(id("list_title"));
            final View hit = t == null ? null : tappable(v);
            if (hit == null) continue;
            Choice o = new Choice(t.getText().toString(), 0, new Runnable() {
                @Override public void run() {
                    hit.performClick();
                }
            });
            View on = v.findViewById(id("checkmark")), way = v.findViewById(id("sort_direction"));
            if (on != null && on.getVisibility() == View.VISIBLE) o.drawn = new Tick();
            if (way instanceof ImageView && way.getVisibility() == View.VISIBLE) o.end = copy(((ImageView) way).getDrawable());
            all.add(o);
        }
        return all;
    }

    private static Drawable copy(Drawable d) {
        return d == null || d.getConstantState() == null ? null : d.getConstantState().newDrawable().mutate();
    }

    private void fill(List<Choice> all) {
        LinearLayout list = new LinearLayout(getContext()) {
            @Override protected boolean drawChild(Canvas c, View v, long at) {
                return v != stage.title && super.drawChild(c, v, at);
            }
        };
        list.setOrientation(LinearLayout.VERTICAL);
        boolean icons = false;
        for (Choice o : all) icons |= o.icon != 0 || o.drawn != null;
        // A column of ticks is narrower than one of icons.
        float side = nest != null ? 14f : 26f, gap = nest != null ? 7f : 13f, pad = nest != null && icons ? 14f : 20f;
        if (nest != null) {
            stage.title = title();
            list.addView(stage.title, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            all.get(0).line = true;
        }
        for (final Choice o : all) {
            LinearLayout row = new LinearLayout(getContext());
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setMinimumHeight((int) (ROW * dp));
            row.setPadding((int) (pad * dp), 0, (int) (20 * dp), 0);
            if (icons) {
                ImageView i = new ImageView(getContext());
                i.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                i.setImageDrawable(o.icon != 0 ? getContext().getDrawable(o.icon) : o.drawn);
                i.setColorFilter(ink());
                LinearLayout.LayoutParams p = new LinearLayout.LayoutParams((int) (side * dp), (int) (side * dp));
                p.setMarginEnd((int) (gap * dp));
                row.addView(i, p);
            }
            TextView t = new TextView(getContext());
            t.setText(o.words);
            t.setTextColor(ink());
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
            t.setIncludeFontPadding(false);
            t.setPadding(0, (int) (11 * dp), 0, (int) (11 * dp));
            font(t);
            row.addView(t, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            if (o.end != null) {
                ImageView i = new ImageView(getContext());
                i.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                i.setImageDrawable(o.end);
                i.setColorFilter(ink());
                LinearLayout.LayoutParams p = new LinearLayout.LayoutParams((int) (18 * dp), (int) (18 * dp));
                p.setMarginStart((int) (10 * dp));
                row.addView(i, p);
            }
            row.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    boolean waits = o.leaves && anchor != null && ValueAnimator.areAnimatorsEnabled();
                    dismiss();
                    if (waits) {
                        leaving = SystemClock.uptimeMillis() + 2 * FOLD;
                        root.postDelayed(o.go, FOLD);
                    } else {
                        o.go.run();
                    }
                }
            });
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (o.line) {
                stage.rows.line(row);
                p.topMargin = (int) (19 * dp);
            }
            list.addView(row, p);
        }
        stage.rows.simple = true;
        stage.rows.fill(list, null);
        super.setContentView(stage);
    }

    private void font(TextView t) {
        font(t, "regular");
    }

    private void font(TextView t, String name) {
        int f = AnyNames.id(getContext(), name, "font");
        try {
            if (f != 0) t.setTypeface(getContext().getResources().getFont(f));
        } catch (Resources.NotFoundException e) {
            Log.w(TAG, "no font", e);
        }
    }

    private int ink() {
        return night ? Color.WHITE : Color.BLACK;
    }

    private int id(String name) {
        return AnyNames.id(getContext(), name, "id");
    }

    private static void leave(View v) {
        if (v != null && v.getParent() instanceof ViewGroup) ((ViewGroup) v.getParent()).removeView(v);
    }

    /** The glass goes back into the button first, and the window closes after it. */
    @Override public void dismiss() {
        if (Looper.myLooper() != Looper.getMainLooper() || !moves || gone) {
            if (Looper.myLooper() == Looper.getMainLooper()) finish();
            else super.dismiss();
            return;
        }
        if (closing) return;
        Activity a = AnyGlass.activity(getContext());
        if (a == null || a.isFinishing() || a.isDestroyed() || a.isChangingConfigurations() || !root.isAttachedToWindow()) {
            finish();
            return;
        }
        closing = true;
        held = false;
        // It may have been hidden just before.
        View all = getWindow().peekDecorView();
        if (all != null) all.setVisibility(View.VISIBLE);
        // The page can be used again while the glass is still on its way.
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE | WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE);
        stage.keepRows();
        stage.letGo();
        if (inner != null && !inner.closing) inner.dismiss();
        if (nest != null) {
            nest.close(!back);
            above.release(back);
        } else if (lift != null) {
            lift.cover = hold != null && hold.view.isAttachedToWindow();
            // It comes back to the cover's own size, without what the finger had added.
            if (lift.cover) stage.whereCover();
            lift.close();
        } else {
            drop.close();
        }
        kick();
    }

    /** The app takes its sheet away as soon as an option is chosen, and Android hides the window with it. */
    @Override public void hide() {
        if (!closing || gone) super.hide();
    }

    /** The second menu is closing. If something was chosen in it, this one goes too. */
    private void release(boolean stay) {
        nests = false;
        if (closing || gone) return;
        stage.recede(false);
        if (!stay) {
            stage.rows.lend(null);
            cancel();
            return;
        }
        kick();
    }

    /** The second menu is gone, and its option is one of this menu's rows again. */
    private void alone() {
        inner = null;
        stage.rows.lend(null);
        stage.light(null, false);
        stage.invalidate();
    }

    @Override public void onBackPressed() {
        back = true;
        super.onBackPressed();
    }

    /** Gives back the option, the cover or the button that this menu came from. False if there is none. */
    private boolean back() {
        if (nest != null) {
            if (nest.both) return false;
            above.stage.rows.lend(null);
            above.stage.invalidate();
            return true;
        }
        if (hold != null) hold.show();
        if (button != null) button.setAlpha(iconAlpha);
        return hold != null || button != null;
    }

    private void finish() {
        if (gone) return;
        gone = true;
        stage.free();
        // Without a start it had nothing to close.
        if (above != null && !closing) above.release(true);
        if (above != null) above.alone();
        closing = true;
        if (open == this) open = null;
        if (button != null) button.setAlpha(iconAlpha);
        if (anchor != null) anchor.hide(false);
        if (below != null) below.go();
        if (hold != null) {
            hold.show();
            hold.end();
        }
        if (root.getViewTreeObserver().isAlive()) root.getViewTreeObserver().removeOnPreDrawListener(watch);
        try {
            super.dismiss();
        } catch (IllegalArgumentException e) {
            Log.w(TAG, "the window went first", e);
        }
    }

    // ---- Motion

    private void start() {
        started = true;
        stage.getViewTreeObserver().registerFrameCommitCallback(new Runnable() {
            @Override public void run() {
                shows = true;
            }
        });
        kick();
    }

    /** Takes the button or the cover off the page, and starts from there in the same frame. */
    private void go() {
        moves = true;
        if (anchor != null) drop.swell = anchor.swell();
        // A quick finger can open the menu again before the last one is back. The glass turns round where it is.
        boolean turns = old != null && !old.gone && (anchor != null ? old.anchor != null : button != null && old.button == button);
        if (old != null) old.finish();
        if (anchor != null) anchor.hide(true);
        if (hold != null) {
            if (lift != null) {
                stage.takeCover();
                ViewGroup on = AnyHold.page(hold.view);
                if (on != null) below = new Below(AnyGlass.live(), on);
                hold.give();
            } else {
                hold.end();
            }
        }
        picturePage();
        root.getViewTreeObserver().addOnPreDrawListener(watch);
        if (button != null) button.setAlpha(0f);
        if (nest != null) {
            nest.open();
            above.stage.rows.lend(above.chosen);
            above.stage.recede(true);
        } else if (lift != null) lift.open();
        else drop.open();
        if (turns) drop.from(old.drop);
        old = null;
    }

    /** One drawing of the main window. Its views redraw themselves inside it. */
    private void picturePage() {
        page.setPosition(0, 0, root.getWidth(), root.getHeight());
        RecordingCanvas c = page.beginRecording();
        root.draw(c);
        page.endRecording();
        // Drawing here can swallow what the main window still had to redraw.
        root.invalidate();
    }

    private void kick() {
        if (running) return;
        running = true;
        last = 0;
        choreographer.postFrameCallback(this);
    }

    @Override public void doFrame(long now) {
        running = false;
        if (gone) return;
        if (moves && root.getWindowVisibility() != View.VISIBLE) {
            // The app is out of sight, and this goes on when it is back.
            if (closing) finish();
            else paused = true;
            return;
        }
        float dt = last == 0 ? 1f / 120f : Math.max(0f, Math.min(1f / 30f, (now - last) / 1e9f));
        last = now;
        if (!moves) {
            waited += dt;
            if (!shows && waited < LATEST) {
                running = true;
                choreographer.postFrameCallback(this);
                return;
            }
            go();
        }
        if (!ValueAnimator.areAnimatorsEnabled()) dt = 10f;
        if (closing && anchor != null) {
            if (!anchor.find()) {
                // By now this looks like the button, and the bar knows how a button leaves.
                if (drop.t > 0.18f && !drop.lost()) {
                    finish();
                    return;
                }
                drop.lose();
            }
            drop.aim(anchor.x - stage.offX, anchor.y - stage.offY, anchor.middle - stage.offX, anchor.width);
        }
        boolean on = nest != null ? nest.step(dt) : lift != null ? lift.step(dt) : drop.step(dt);
        on |= stage.step(dt);
        stage.invalidate();
        if (inner != null) inner.stage.invalidate();
        if (below != null) below.invalidateSelf();
        float most = nest != null ? nest.most() : lift != null ? 0.45f : drop.plain ? 0.42f : drop.glazed ? 0.75f : 0.6f;
        float t = nest != null ? nest.t : lift != null ? lift.t : drop.t;
        if (closing && (!on || t > most - 0.05f) && back()) {
            // This window goes at once, but the one below needs a moment to show what it has got back.
            on = ++given < GIVEN;
            t = 0f;
        }
        if (closing && (!on || t > most || nest == null && lift == null && drop.lost() && drop.glass() <= 0f)) {
            finish();
        } else if (on) {
            running = true;
            choreographer.postFrameCallback(this);
        }
    }

    // ---- Buttons

    /** The … button under the finger shows no ripple. */
    private static void calm(View from) {
        View v = under(from, downX, downY);
        if (v == null) return;
        Resources r = v.getResources();
        String name = nameOf(v);
        for (String s : BUTTONS) if (s.equals(name)) {
            hush(v);
            return;
        }
        CharSequence words = v.getContentDescription();
        if (words == null) return;
        for (String s : BUTTON_WORDS) {
            int id = AnyNames.id(v.getContext(), s, "string");
            if (id != 0 && words.toString().contentEquals(r.getString(id))) {
                hush(v);
                return;
            }
        }
    }

    private static void hush(View v) {
        hush(v.getBackground());
        hush(v.getForeground());
    }

    private static void hush(Drawable d) {
        if (d instanceof RippleDrawable) ((RippleDrawable) d.mutate()).setColor(ColorStateList.valueOf(0));
    }

    /** The innermost thing at [x, y] that can be tapped. */
    static View under(View v, float x, float y) {
        if (v == null || v.getVisibility() != View.VISIBLE || x < 0 || y < 0 || x >= v.getWidth() || y >= v.getHeight()) return null;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                View c = g.getChildAt(i);
                float[] p = {x + g.getScrollX() - c.getLeft(), y + g.getScrollY() - c.getTop()};
                if (!c.getMatrix().isIdentity()) {
                    android.graphics.Matrix m = new android.graphics.Matrix();
                    if (!c.getMatrix().invert(m)) continue;
                    m.mapPoints(p);
                }
                View found = under(c, p[0], p[1]);
                if (found != null) return found;
            }
        }
        return v.isClickable() && v.isEnabled() ? v : null;
    }

    // ---- What it looks like

    /** The whole window: the glass, the lit row, and the rows. */
    private final class Stage extends ViewGroup {
        final Rows rows;
        private final ScrollView scroll;
        private final AnyMaterial.Pane pane = material.new Pane();
        private final RuntimeShader bend = AnyShaders.take(AnyShaders.ROWS);
        private final RenderNode list = new RenderNode("menu rows");
        private final RenderNode bent = new RenderNode("menu rows bent");
        private final RenderNode ghost = new RenderNode("menu icon");
        private final AnyMaterial.Light none = new AnyMaterial.Light();
        private final AnyMaterial.Light flare = new AnyMaterial.Light();
        private final RuntimeShader iconBend = AnyShaders.take(AnyShaders.ROWS);
        private final RenderNode cover = new RenderNode("menu cover");
        private final RenderNode card = new RenderNode("menu card");
        private final RenderNode lifted = new RenderNode("menu cover and card");
        private Card face;
        private final Outline outline = new Outline();
        private final RectF a = new RectF();
        private final RectF b = new RectF();
        private final RectF tmp = new RectF();
        /** Where [a] would be without the pull of the finger. */
        private final RectF calm = new RectF();
        private final int slop;
        private Picture kept;
        /** The menu below as it was when this one opened. */
        private final RectF first = new RectF();
        /** Where this window lies in the main one. */
        float offX;
        float offY;
        private boolean scrolls;
        /** All of this window, for the glass of a second menu to look through. */
        final RenderNode whole = new RenderNode("menu whole");
        private final RenderNode behind = new RenderNode("menu behind");
        private final Path bars = new Path();
        /** The app's second sheet, out of sight, and how wide its options need the menu to be. */
        private View source;
        private ViewGroup options;
        /** The first line of a second menu. Null until the app has brought its options. */
        View title;
        private final Arrow down = new Arrow(ink(), 2.2f);
        private final RenderNode line = new RenderNode("menu title");
        /** How far this menu has stepped back behind a second one, and how faint its options are by then. */
        private final AnySpring far = new AnySpring(0f);
        private final AnySpring faint = new AnySpring(0f);

        // The finger
        private boolean on;
        private boolean outside;
        private boolean moved;
        private boolean scrolled;
        /** The finger has been in the menu. One that still rests on the cover doesn't pull. */
        private boolean entered;
        /** How far the finger has gone on since the options couldn't scroll any further. */
        private float past;
        private float startX;
        private float startY;
        private float x;
        private float y;
        private float lastY;
        private float lastX;
        private long lastAt;
        private View lit;
        private final AnyGlow glow = new AnyGlow();
        private final RectF row = new RectF();
        private final AnySpring pullX = new AnySpring(0f);
        private final AnySpring pullY = new AnySpring(0f);
        private final AnySpring shown = new AnySpring(0f);
        private final AnySpring lx = new AnySpring(0f);
        private final AnySpring ly = new AnySpring(0f);
        private final AnySpring lw = new AnySpring(0f);
        private final AnySpring lh = new AnySpring(0f);

        Stage(Context c) {
            super(c);
            slop = ViewConfiguration.get(c).getScaledTouchSlop();
            setWillNotDraw(false);
            rows = new Rows(c);
            scroll = new ScrollView(c);
            GradientDrawable thumb = new GradientDrawable();
            thumb.setColor(night ? 0xB3FFFFFF : 0x80000000);
            thumb.setCornerRadius(1.5f * dp);
            thumb.setSize((int) (3 * dp), (int) (24 * dp));
            scroll.setVerticalScrollbarThumbDrawable(new InsetDrawable(thumb, 0, (int) (24 * dp), (int) (3 * dp), (int) (24 * dp)));
            scroll.setScrollBarSize((int) (6 * dp));
            scroll.setOverScrollMode(OVER_SCROLL_NEVER);
            scroll.addView(rows, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            addView(scroll);
        }

        /** Nothing is drawn any more. */
        void free() {
            pane.free();
            AnyShaders.give(AnyShaders.ROWS, bend);
            AnyShaders.give(AnyShaders.ROWS, iconBend);
        }

        void source(View v, ViewGroup list) {
            source = v;
            options = list;
            v.setAlpha(0f);
            v.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            addView(v, 0);
        }

        // ---- Place

        private Insets bars() {
            WindowInsets i = root.getRootWindowInsets();
            return i == null ? Insets.NONE : i.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        }

        @Override protected void onMeasure(int ws, int hs) {
            int w = MeasureSpec.getSize(ws), h = MeasureSpec.getSize(hs);
            setMeasuredDimension(w, h);
            Insets in = bars();
            int most = (int) (h - in.top - in.bottom - 2 * EDGE * dp);
            int wide = MeasureSpec.makeMeasureSpec((int) Math.min(WIDTH * dp, w - 2 * EDGE * dp), MeasureSpec.EXACTLY);
            if (nest != null) {
                source.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
                if (title == null) return;
                above.stage.base(tmp);
                wide = MeasureSpec.makeMeasureSpec(Math.round(tmp.width()), MeasureSpec.EXACTLY);
            }
            scroll.measure(wide, MeasureSpec.makeMeasureSpec(most, MeasureSpec.AT_MOST));
            if (lifts && !started && face == null) face = rows.face();
            if (face == null) return;
            if (lift == null) {
                lift = new AnyLift(dp);
                addView(face);
                postDelayed(look, 100);
            }
            face.measure(MeasureSpec.makeMeasureSpec((int) (w - 40 * dp), MeasureSpec.AT_MOST), MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
            scroll.measure(wide, MeasureSpec.makeMeasureSpec((int) (most - face.getMeasuredHeight() - CARD_GAP * dp), MeasureSpec.AT_MOST));
        }

        /** Over the first menu, as wide as that one, with the title a little higher than the option was. */
        private void over(int high) {
            RectF base = new RectF();
            above.stage.base(base);
            above.stage.rows.place(above.chosen, nest.row);
            base.offset(above.stage.offX - offX, above.stage.offY - offY);
            nest.row.offset(above.stage.offX - offX, above.stage.offY - offY);
            Insets in = bars();
            float mh = scroll.getMeasuredHeight(), top = in.top + NEAR * dp, low = high - in.bottom - NEAR * dp;
            float head = 5 * dp + title.getMeasuredHeight() / 2f, options = (mh - head) / (ROW * dp);
            // A long one rises more, so that less of it hangs below the first menu.
            float y = nest.row.centerY() - AnyDrop.mix(14.5f, 29f, AnyDrop.clamp((options - 3.5f) / 4f)) * dp - head;
            y = Math.max(top, Math.min(low - mh, y));
            int ix = Math.round(base.left), iy = Math.round(y), mw = scroll.getMeasuredWidth();
            scroll.layout(ix, iy, ix + mw, iy + (int) mh);
            scrolls = rows.getMeasuredHeight() > mh + 1;
            nest.rest.set(ix, iy, ix + mw, iy + mh);
            nest.head = iy + head;
            above.stage.outline(first);
        }

        /** Where this menu rests while nothing lies over it. */
        void base(RectF r) {
            if (lift != null) r.set(lift.menu);
            else r.set(drop.mx - drop.mw / 2f, drop.my - drop.mh / 2f, drop.mx + drop.mw / 2f, drop.my + drop.mh / 2f);
        }

        void recede(boolean on) {
            far.go(on ? 1f : 0f, 15f, 1f, 0f);
            faint.go(on ? 1f : 0f, on ? 8f : 12f, 1f, 0f);
            if (on) {
                shown.snap(0f);
                lit = null;
            }
            kick();
        }

        /** Makes [r] smaller towards the corner that the menu came from. Gives how much. */
        private float step(RectF r) {
            float s = 1f - 0.028f * far.x;
            if (s == 1f) return s;
            float x = Math.max(r.left, Math.min(r.right, lift != null ? lift.card.left > r.left + 1f ? r.right : r.left : drop.bx));
            float y = lift != null || drop.my > drop.by ? r.top : r.bottom;
            r.set(x + (r.left - x) * s, y + (r.top - y) * s, x + (r.right - x) * s, y + (r.bottom - y) * s);
            return s;
        }

        /** Where the menu is now, in this window. */
        void outline(RectF r) {
            if (nest != null) {
                r.set(nest.rest);
            } else if (lift != null) {
                lift.menuAt(r);
            } else {
                shape();
                r.set(a);
            }
        }

        /** The card stays where the cover was if it can, and the menu goes below it on the same side. */
        private void place(int w, int high) {
            Insets in = bars();
            RectF from = lift.from;
            if (!started) {
                if (hold != null) {
                    whereCover();
                } else {
                    from.set(downX - 40 * dp, downY - 40 * dp, downX + 40 * dp, downY + 40 * dp);
                    from.offset(-offX, -offY);
                }
                lift.cover = hold != null;
            }
            int cw = face.getMeasuredWidth(), ch = face.getMeasuredHeight(), mw = scroll.getMeasuredWidth(), mh = scroll.getMeasuredHeight();
            float edge = 16 * dp, top = in.top + 6 * dp, low = high - in.bottom - 8 * dp;
            boolean left = from.centerX() < w / 2f;
            float x = Math.max(edge, Math.min(w - edge - cw, left ? from.left : from.right - cw));
            float y = Math.max(top, Math.min(low - ch - CARD_GAP * dp - mh, from.centerY() - ch / 2f));
            face.layout(0, 0, cw, ch);
            lift.card.set(Math.round(x), Math.round(y), Math.round(x) + cw, Math.round(y) + ch);
            int mx = Math.round(left ? x : x + cw - mw), my = Math.round(lift.card.bottom + CARD_GAP * dp);
            scroll.layout(mx, my, mx + mw, my + mh);
            scrolls = rows.getMeasuredHeight() > mh + 1;
            lift.menu.set(mx, my, mx + mw, my + mh);
            drop.place(from.centerX(), from.centerY(), mx, my, mx + mw, my + mh);
        }

        void whereCover() {
            hold.where(lift.from);
            lift.from.offset(-offX, -offY);
        }

        void takeCover() {
            View v = hold.view;
            v.setPressed(false);
            v.jumpDrawablesToCurrentState();
            cover.setPosition(0, 0, v.getWidth(), v.getHeight());
            RecordingCanvas c = cover.beginRecording();
            hold.draw(c);
            cover.endRecording();
        }

        @Override protected void onLayout(boolean changed, int l, int t, int r, int bottom) {
            int[] me = new int[2], it = new int[2];
            getLocationOnScreen(me);
            root.getLocationOnScreen(it);
            offX = me[0] - it[0];
            offY = me[1] - it[1];
            if (nest != null) {
                source.layout(0, 0, r - l, bottom - t);
                if (title == null) {
                    List<Choice> all = read(options);
                    if (all.isEmpty()) return;
                    AnyMenu.this.fill(all);
                    post(new Runnable() {
                        @Override public void run() {
                            requestLayout();
                        }
                    });
                } else if (scroll.getMeasuredHeight() > 0 && !closing) {
                    over(bottom - t);
                    if (!started) start();
                }
                return;
            }
            if (lift != null) {
                place(r - l, bottom - t);
                if (scroll.getMeasuredHeight() > 0 && !started) start();
                else kick();
                return;
            }
            int w = scroll.getMeasuredWidth(), h = scroll.getMeasuredHeight();
            float bx = iconX - offX, by = iconY - offY, half = AnyDrop.BUTTON / 2f * dp, edge = EDGE * dp;
            Insets in = bars();
            float x = bx > (r - l) / 2f ? bx + half - w : bx - half;
            if (anchor != null) {
                drop.gx = anchor.middle - offX;
                drop.gw = anchor.width;
                x = bx > (r - l) / 2f ? drop.gx + drop.gw / 2f - w : drop.gx - drop.gw / 2f;
            }
            x = Math.max(edge, Math.min(r - l - edge - w, x));
            float top = in.top + edge / 2f, low = bottom - t - in.bottom - edge;
            // Down from the button if there is room, else up from it, else wherever it fits.
            float y = by - half;
            if (y + h > low) y = by + half - h >= top ? by + half - h : low - h;
            y = Math.max(top, y);
            int ix = Math.round(x), iy = Math.round(y);
            scroll.layout(ix, iy, ix + w, iy + h);
            scrolls = rows.getMeasuredHeight() > h + 1;
            drop.place(bx, by, ix, iy, ix + w, iy + h);
            if (h == 0) return;
            if (!started) start();
            else if (!closing && moves) {
                drop.settle();
                kick();
            }
        }

        // ---- Frames

        boolean step(float dt) {
            float e = 0.05f * dp;
            boolean m = glow.step(dt) | shown.step(dt, 0.004f) | pullX.step(dt, e) | pullY.step(dt, e);
            m |= lx.step(dt, e) | ly.step(dt, e) | lw.step(dt, e) | lh.step(dt, e) | far.step(dt, 0.001f) | faint.step(dt, 0.002f);
            if (on) aim();
            if (scrolled && lit != null) {
                rows.place(lit, tmp);
                lx.snap(tmp.centerX());
                ly.snap(tmp.centerY());
            }
            return m || on;
        }

        /** Where the menu's glass is right now, with the pull of the finger in it. */
        private void shape() {
            float w = drop.width(), h = drop.height(), away = Math.signum(drop.my - drop.by);
            if (!closing) {
                w += -1.05f * away * pullY.x + 0.15f * Math.abs(pullX.x);
                h += 0.75f * away * pullY.x - 0.9f * Math.abs(pullX.x);
            }
            float cx = drop.x.x + pullX.x, cy = drop.y.x + pullY.x;
            a.set(cx - w / 2f, cy - h / 2f, cx + w / 2f, cy + h / 2f);
            // While the glass comes back, the next finger may already be on it.
            float more = closing && anchor != null ? anchor.swell() / 2f : 0f;
            float s = drop.buttonSize() / 2f + more, wide = drop.buttonWidth() / 2f + more;
            b.set(drop.buttonX() - wide, drop.buttonY() - s, drop.buttonX() + wide, drop.buttonY() + s);
        }

        /** Stretches [a] the way the finger pulls, for a menu that hangs from what is above it. */
        private void pull() {
            calm.set(a);
            float px = pullX.x, py = pullY.x;
            float w = Math.max(1f, a.width() - 1.05f * py + 0.15f * Math.abs(px)), h = Math.max(1f, a.height() + 0.75f * py - 0.9f * Math.abs(px));
            float cx = a.centerX() + px, cy = a.centerY() + py;
            a.set(cx - w / 2f, cy - h / 2f, cx + w / 2f, cy + h / 2f);
        }

        /** Whatever is drawn after this for [calm] ends up in [a]. */
        private void along(Canvas c) {
            c.translate(a.left, a.top);
            c.scale(a.width() / Math.max(1f, calm.width()), a.height() / Math.max(1f, calm.height()));
            c.translate(-calm.left, -calm.top);
        }

        private boolean still() {
            return !closing && drop.x.idle() && drop.y.idle() && drop.w.idle() && drop.h.idle() && drop.r.idle()
                && drop.scale.idle() && drop.rowsY.idle();
        }

        @Override protected void dispatchDraw(Canvas screen) {
            if (!moves || gone || !screen.isHardwareAccelerated()) return;
            if (paused) {
                paused = false;
                kick();
            }
            // While the app is out of sight, Android empties every drawing that isn't a view's own.
            if (!page.hasDisplayList()) picturePage();
            if (lift != null && lift.cover && !cover.hasDisplayList() && hold.view.isAttachedToWindow()) takeCover();
            whole.setPosition(0, 0, getWidth(), getHeight());
            RecordingCanvas c = whole.beginRecording();
            paint(c);
            whole.endRecording();
            screen.drawRenderNode(whole);
        }

        private void paint(Canvas c) {
            if (nest != null) {
                drawNest(c);
                return;
            }
            if (lift != null) {
                drawLift(c);
                return;
            }
            shape();
            float small = step(a), fade = 1f - 0.38f * faint.x;
            float melt = drop.melt(), corner = drop.corner(), shows = drop.glass();
            boolean still = still(), two = melt > 0.3f * dp || drop.glazed && (closing ? !drop.lost() : drop.t < 0.035f);
            if (two) melt = Math.max(melt, 0.5f * dp);
            tmp.set(a);
            if (two) tmp.union(b);
            tmp.inset(-SHADOW * dp, -SHADOW * dp);
            int left = (int) Math.floor(Math.max(0f, tmp.left)), top = (int) Math.floor(Math.max(0f, tmp.top));
            int w = (int) Math.ceil(Math.min(getWidth(), tmp.right)) - left, h = (int) Math.ceil(Math.min(getHeight(), tmp.bottom)) - top;
            if (w <= 0 || h <= 0) return;

            a.offset(-left, -top);
            b.offset(-left, -top);
            float bright = closing && anchor != null ? anchor.glow() : flash * drop.flash();
            float dye = anchor == null ? 0f : anchor.dye() * (closing ? AnyDrop.smooth(0.08f, 0.26f, drop.t) : 1f - AnyDrop.smooth(0f, 0.10f, drop.t));
            int colour = anchor == null ? 0 : anchor.colour();
            pane.dye(colour, dye, colour, dye);
            AnyMaterial.Light one = none, other = none;
            if (bright > 0.004f) {
                // The light that a finger has left in the button goes into the menu with it and fades there.
                float in = Math.min(b.width() / 2f, 22f * dp);
                AnyBar.shine(flare.at(Math.max(b.left + in, Math.min(b.right - in, drop.bx - left)), b.centerY()), bright, material.dark, AnyBar.NEAR);
                one = other = flare;
            }
            pane.thick(drop.pageBlur(), drop.tone(), drop.thick());
            pane.bend(drop.deep());
            pane.record(w, h, left + offX, top + offY, null, null, 0f);
            float seen = drop.rowsShown() * shows;
            float sx = still ? a.width() / drop.mw : drop.rowsScale() * small, sy = still ? a.height() / drop.mh : sx;
            float mx = a.centerX(), my = still ? a.centerY() : drop.rowsAt() + pullY.x - top;
            touched(drop.mx, drop.my, sx, sy, mx, my, drop.rowsShown() * fade, left, top);
            pane.set(a, corner, two ? b : null, melt, null, 0f, one, other, shows);

            boolean bends = !still && seen > 0f;
            if (bends) {
                bend.setFloatUniform("ra", a.left, a.top, a.right, a.bottom);
                bend.setFloatUniform("rb", b.left, b.top, b.right, b.bottom);
                bend.setFloatUniform("rad", corner);
                bend.setFloatUniform("k", two ? melt : 0f);
                bend.setFloatUniform("power", 0.6f, 0.66f);
                bend.setFloatUniform("most", drop.band() * dp, drop.bend() * dp);
                bend.setFloatUniform("vis", seen * fade);
            }

            c.save();
            c.translate(left, top);
            c.drawRenderNode(pane.node);
            if (seen > 0f) {
                writeRows();
                bent.setPosition(0, 0, w, h);
                RecordingCanvas r = bent.beginRecording();
                r.translate(mx, my);
                r.scale(sx, sy);
                r.translate(-drop.mx, -drop.my);
                r.drawRenderNode(list);
                bent.endRecording();
                if (bends) {
                    RenderEffect e = RenderEffect.createRuntimeShaderEffect(bend, "content");
                    float s = drop.rowsBlur();
                    bent.setRenderEffect(s > 0.25f ? RenderEffect.createChainEffect(e, AnyMaterial.blur(s * dp)) : e);
                } else {
                    bent.setRenderEffect(null);
                    outline.setRoundRect(Math.round(a.left), Math.round(a.top), Math.round(a.right), Math.round(a.bottom), corner);
                    outline.setAlpha(1f);
                    bent.setOutline(outline);
                }
                bent.setClipToOutline(!bends);
                bent.setAlpha(bends ? 1f : fade);
                c.drawRenderNode(bent);
            }
            if (anchor != null) drawIcons(c, w, h, left, top, corner, two ? melt : 0f);
            c.restore();
            drawIcon(c);
        }

        /** The icons of the button's glass are part of it: its edge bends them, and they leave and come back with it. */
        private void drawIcons(Canvas c, int w, int h, int left, int top, float corner, float melt) {
            float seen = drop.iconShown();
            if (seen <= 0f || drop.buttonSize() < 1f) return;
            ghost.setPosition(0, 0, w, h);
            RecordingCanvas r = ghost.beginRecording();
            anchor.draw(r, drop.buttonX() - left, drop.buttonY() - top, drop.spread());
            ghost.endRecording();
            RectF s = melt > 0f ? a : b;
            iconBend.setFloatUniform("ra", s.left, s.top, s.right, s.bottom);
            iconBend.setFloatUniform("rb", b.left, b.top, b.right, b.bottom);
            iconBend.setFloatUniform("rad", melt > 0f ? corner : 9999f);
            iconBend.setFloatUniform("k", melt);
            iconBend.setFloatUniform("power", 0.5f, 1f - AnyDrop.smooth(0.14f, 0.24f, closing ? drop.t : 0f));
            iconBend.setFloatUniform("most", 9999f, 9999f);
            iconBend.setFloatUniform("vis", seen);
            RenderEffect e = RenderEffect.createRuntimeShaderEffect(iconBend, "content");
            float blur = drop.iconBlur();
            ghost.setRenderEffect(blur > 0.25f ? RenderEffect.createChainEffect(e, AnyMaterial.blur(blur * dp)) : e);
            c.drawRenderNode(ghost);
        }

        /** The menu below a card in [a], [s] times as big as where it rests. */
        private void drawMenu(Canvas c, float s) {
            float shown = lift.menuShown(), blur = lift.menuBlur();
            if (shown <= 0.004f) return;
            float corner = AnyDrop.CORNER * dp * Math.min(1f, s);
            tmp.set(a);
            tmp.inset(-SHADOW * dp, -SHADOW * dp);
            int left = (int) Math.floor(Math.max(0f, tmp.left)), top = (int) Math.floor(Math.max(0f, tmp.top));
            int w = (int) Math.ceil(Math.min(getWidth(), tmp.right)) - left, h = (int) Math.ceil(Math.min(getHeight(), tmp.bottom)) - top;
            if (w <= 0 || h <= 0) return;
            a.offset(-left, -top);
            calm.offset(-left, -top);
            pane.thick(AnyDrop.HAZE, 1f, 1f);
            pane.bend(lift.deep());
            pane.record(w, h, left + offX, top + offY, null, null, 0f);
            float wide = a.width() / Math.max(1f, calm.width()), high = a.height() / Math.max(1f, calm.height());
            touched(lift.menu.left, lift.menu.top, s * wide, s * high, a.left, a.top, 1f - 0.38f * faint.x, left, top);
            pane.set(a, corner, null, 0f, null, 0f, none, none, shown);
            writeRows();
            bent.setPosition(0, 0, w, h);
            RecordingCanvas r = bent.beginRecording();
            along(r);
            r.translate(calm.left, calm.top);
            r.scale(s, s);
            r.translate(-lift.menu.left, -lift.menu.top);
            r.drawRenderNode(list);
            bent.endRecording();
            bent.setRenderEffect(blur > 0.25f ? AnyMaterial.blur(blur * dp) : null);
            outline.setRoundRect(Math.round(a.left), Math.round(a.top), Math.round(a.right), Math.round(a.bottom), corner);
            outline.setAlpha(1f);
            bent.setOutline(outline);
            bent.setClipToOutline(true);
            bent.setAlpha(shown * (1f - 0.38f * faint.x));
            c.save();
            c.translate(left, top);
            c.drawRenderNode(pane.node);
            c.drawRenderNode(bent);
            c.restore();
        }

        private void drawNest(Canvas c) {
            float shown = nest.shown(), s = 1f, dy = nest.middle() - nest.head;
            if (shown <= 0.004f) return;
            nest.at(a);
            if (nest.both) {
                // The first menu takes this one along on its way back to the button.
                above.stage.outline(b);
                s = b.width() / Math.max(1f, first.width());
                float y = b.top + (nest.rest.top - first.top) * b.height() / Math.max(1f, first.height()), x = b.left + (nest.rest.left - first.left) * s;
                a.set(x, y, x + nest.rest.width() * s, y + nest.rest.height() * s);
                dy = 0f;
            }
            pull();
            float corner = Math.min(a.height() / 2f, nest.corner(AnyDrop.CORNER * dp)) * s;
            tmp.set(a);
            tmp.inset(-SHADOW * dp, -SHADOW * dp);
            int left = (int) Math.floor(Math.max(0f, tmp.left)), top = (int) Math.floor(Math.max(0f, tmp.top));
            int w = (int) Math.ceil(Math.min(getWidth(), tmp.right)) - left, h = (int) Math.ceil(Math.min(getHeight(), tmp.bottom)) - top;
            if (w <= 0 || h <= 0) return;
            behind.setPosition(0, 0, root.getWidth(), root.getHeight());
            RecordingCanvas u = behind.beginRecording();
            u.translate(above.stage.offX, above.stage.offY);
            if (!above.gone) u.drawRenderNode(above.stage.whole);
            behind.endRecording();
            a.offset(-left, -top);
            calm.offset(-left, -top);
            float thick = nest.thick();
            pane.thick(AnyDrop.mix(0.7f, AnyDrop.HAZE, thick), AnyDrop.mix(0.35f, 1f, thick), 1f);
            pane.bend(thick);
            pane.record(w, h, left + offX, top + offY, null, behind, 0f);
            float wide = a.width() / Math.max(1f, calm.width()), high = a.height() / Math.max(1f, calm.height());
            float shift = nest.both ? 0f : nest.rest.left - left - calm.left, down = nest.both ? 0f : nest.rest.top + dy - top - calm.top;
            touched(nest.rest.left, nest.rest.top, s * wide, s * high, a.left + shift * wide, a.top + down * high, nest.items(), left, top);
            pane.set(a, corner, null, 0f, null, 0f, none, none, shown);
            writeRows();
            bent.setPosition(0, 0, w, h);
            RecordingCanvas r = bent.beginRecording();
            along(r);
            r.translate(calm.left, nest.both ? calm.top : nest.rest.top + dy - top);
            r.scale(s, s);
            r.translate(-nest.rest.left, -nest.rest.top);
            // The title stays in the middle of both menus' options, so it moves only up and down.
            r.translate(nest.both ? 0f : nest.rest.left - left - calm.left, 0f);
            r.drawRenderNode(list);
            bent.endRecording();
            bent.setRenderEffect(null);
            outline.setRoundRect(Math.round(a.left), Math.round(a.top), Math.round(a.right), Math.round(a.bottom), corner);
            outline.setAlpha(1f);
            bent.setOutline(outline);
            bent.setClipToOutline(true);
            bent.setAlpha(nest.items());
            line.setPosition(0, 0, w, h);
            r = line.beginRecording();
            along(r);
            r.translate(nest.both ? calm.left : nest.rest.left - left, nest.both ? calm.top : nest.rest.top + dy - top);
            r.scale(s, s);
            drawTitle(r);
            line.endRecording();
            line.setAlpha(nest.both ? shown : 1f);
            c.save();
            c.translate(left, top);
            c.drawRenderNode(pane.node);
            c.drawRenderNode(bent);
            c.drawRenderNode(line);
            c.restore();
        }

        /** The first line, half way between an option of the first menu and the title of this one. */
        private void drawTitle(Canvas c) {
            float k = nest.title(), head = nest.head - nest.rest.top, w = nest.rest.width();
            View was = above.chosen;
            c.save();
            if (k >= 1f || nest.both || was == null) {
                c.translate(0f, head - title.getHeight() / 2f);
                title.draw(c);
            } else if (!(was instanceof ViewGroup) || !bolder(c, (ViewGroup) was, (ViewGroup) title, head, k)) {
                View v = k < 0.5f ? was : title;
                c.translate(0f, head - v.getHeight() / 2f);
                v.draw(c);
            }
            c.restore();
            c.save();
            c.translate(w - 22 * dp, head);
            c.rotate(90f * nest.turn());
            down.setBounds(0, 0, 0, 0);
            down.draw(c);
            c.restore();
        }

        /**
         * The words of an option turn into those of a title letter by letter, each where it is half way between the two.
         * One text fading into the other would show both. False if the words don't allow it.
         */
        private boolean bolder(Canvas c, ViewGroup was, ViewGroup is, float head, float k) {
            TextView from = above.stage.rows.title(was), to = rows.text(is);
            if (from == null || to == null || !one(from) || !one(to) || !from.getText().toString().contentEquals(to.getText())) return false;
            CharSequence s = to.getText();
            // Beyond these, letters can depend on their neighbours.
            for (int i = 0; i < s.length(); i++) if (s.charAt(i) >= 0x590) return false;
            c.translate(0f, head);
            for (int i = 0; i < is.getChildCount(); i++) {
                View v = is.getChildAt(i);
                if (v == to) continue;
                c.save();
                c.translate(v.getLeft(), v.getTop() - is.getHeight() / 2f);
                v.draw(c);
                c.restore();
            }
            // What stands below the words belongs to the option only.
            ViewGroup column = from.getParent() instanceof ViewGroup ? (ViewGroup) from.getParent() : was;
            if (column != was) for (int i = 0; i < column.getChildCount(); i++) {
                View v = column.getChildAt(i);
                if (v == from || v.getVisibility() != VISIBLE || k > 0.5f) continue;
                c.saveLayerAlpha(null, (int) (255 * (1f - 2f * k)));
                c.translate(inside(v, was, true), inside(v, was, false) - was.getHeight() / 2f);
                v.draw(c);
                c.restore();
            }
            Layout f = from.getLayout(), t = to.getLayout();
            Paint thin = from.getPaint(), bold = to.getPaint();
            thin.setColor(ink());
            bold.setColor(ink());
            float fx = inside(from, was, true) + from.getTotalPaddingLeft(), tx = inside(to, is, true) + to.getTotalPaddingLeft();
            float fy = inside(from, was, false) + from.getTotalPaddingTop() + f.getLineBaseline(0) - was.getHeight() / 2f;
            float ty = inside(to, is, false) + to.getTotalPaddingTop() + t.getLineBaseline(0) - is.getHeight() / 2f;
            float y = AnyDrop.mix(fy, ty, k);
            for (int i = 0; i < s.length(); i++) {
                float a = thin.measureText(s, i, i + 1), b = bold.measureText(s, i, i + 1);
                float x = AnyDrop.mix(fx + f.getPrimaryHorizontal(i) + a / 2f, tx + t.getPrimaryHorizontal(i) + b / 2f, k);
                c.drawText(s, i, i + 1, x - a / 2f, y, thin);
                bold.setAlpha((int) (255 * k));
                c.drawText(s, i, i + 1, x - b / 2f, y, bold);
                bold.setAlpha(255);
            }
            return true;
        }

        private boolean one(TextView t) {
            Layout l = t.getLayout();
            return l != null && l.getLineCount() == 1 && l.getParagraphDirection(0) == Layout.DIR_LEFT_TO_RIGHT;
        }

        /** How far right, or down, [v] lies in [of]. */
        private float inside(View v, View of, boolean right) {
            float d = 0f;
            for (; v != of && v != null; v = v.getParent() instanceof View ? (View) v.getParent() : null) d += right ? v.getLeft() : v.getTop();
            return d;
        }

        private void drawLift(Canvas c) {
            float dim = lift.dim();
            c.drawColor(Color.argb((int) (255 * dim * (night ? 0.53f : 0.25f)), 0, 0, 0));
            material.veil = dim * (night ? 0.3f : 0.1f);
            lift.menuAt(a);
            float s = lift.menuScale();
            s *= step(a);
            pull();
            drawMenu(c, s);
            lift.cardAt(b);
            float is = lift.isCard(), was = lift.isCover();
            int w = Math.max(1, Math.round(b.width())), h = Math.max(1, Math.round(b.height()));
            lifted.setPosition(0, 0, w, h);
            RecordingCanvas r = lifted.beginRecording();
            if (cover.hasDisplayList()) {
                // At no strength it stays in the picture all the same, or Android would empty it before it is needed again.
                cover.setAlpha(Math.max(0f, was));
                r.save();
                r.scale((float) w / cover.getWidth(), (float) w / cover.getWidth());
                r.drawRenderNode(cover);
                r.restore();
            }
            if (is > 0f) {
                card.setPosition(0, 0, face.getWidth(), face.getHeight());
                RecordingCanvas f = card.beginRecording();
                face.draw(f);
                card.endRecording();
                card.setAlpha(is);
                r.drawColor(Color.argb((int) (255 * is), Color.red(face.ground), Color.green(face.ground), Color.blue(face.ground)));
                r.scale((float) h / face.getHeight(), (float) h / face.getHeight());
                r.drawRenderNode(card);
            }
            lifted.endRecording();
            outline.setRoundRect(0, 0, w, h, lift.cardCorner());
            outline.setAlpha(1f);
            lifted.setOutline(outline);
            lifted.setClipToOutline(true);
            // The bars are part of the main window. They keep their place in front of a cover, which the page draws there.
            float front = below == null || !lift.cover ? 1f : lift.front();
            if (front < 1f) below.bars(bars, -offX, -offY);
            if (front >= 1f || bars.isEmpty()) {
                drawLifted(c, 1f);
                return;
            }
            c.save();
            c.clipOutPath(bars);
            drawLifted(c, 1f);
            c.restore();
            if (front <= 0.004f) return;
            c.save();
            c.clipPath(bars);
            drawLifted(c, front);
            c.restore();
        }

        private void drawLifted(Canvas c, float alpha) {
            if (alpha < 1f) c.saveLayerAlpha(b, (int) (255 * alpha));
            c.save();
            c.translate(b.left, b.top);
            c.drawRenderNode(lifted);
            c.restore();
            if (alpha < 1f) c.restore();
        }

        /**
         * The option under the finger, as the glass shows it: the rows move by [dx, dy] and grow by [sx, sy] around
         * [ox, oy], all in the glass's own pixels.
         */
        private void touched(float ox, float oy, float sx, float sy, float dx, float dy, float seen, int left, int top) {
            float hw = lw.x / 2f, hh = lh.x / 2f;
            row.set(dx + sx * (lx.x - hw - ox), dy + sy * (ly.x - hh - oy), dx + sx * (lx.x + hw - ox), dy + sy * (ly.x + hh - oy));
            pane.finger(glow, x - left, y - top, row, Math.min(21f * dp * Math.min(sx, sy), row.height() / 2f), shown.x * seen);
        }

        private void writeRows() {
            list.setPosition(0, 0, getWidth(), getHeight());
            RecordingCanvas r = list.beginRecording();
            if (kept != null) r.drawPicture(kept);
            else drawRows(r);
            list.endRecording();
        }

        private void drawRows(Canvas c) {
            drawChild(c, scroll, getDrawingTime());
        }

        /** The app empties the list as soon as its sheet closes, so the last look of it is kept. */
        void keepRows() {
            Picture p = new Picture();
            Canvas c = p.beginRecording(getWidth(), getHeight());
            try {
                drawRows(c);
            } catch (RuntimeException e) {
                Log.w(TAG, "the rows can't be kept", e);
            }
            p.endRecording();
            kept = p;
        }

        /** The button's icon goes under in the glass and comes back out of it. */
        private void drawIcon(Canvas c) {
            float seen = drop.iconShown() * iconAlpha;
            if (icon == null || seen <= 0f) return;
            int m = (int) (12 * dp), w = icon.getWidth(), h = icon.getHeight();
            ghost.setPosition(0, 0, w + 2 * m, h + 2 * m);
            RecordingCanvas r = ghost.beginRecording();
            r.translate(m, m);
            r.drawPicture(icon);
            ghost.endRecording();
            float s = drop.iconBlur();
            ghost.setRenderEffect(s > 0.25f ? AnyMaterial.blur(s * dp) : null);
            ghost.setAlpha(seen);
            c.save();
            c.translate(drop.buttonX() - drop.bx, drop.buttonY() - drop.by);
            int[] at = new int[2];
            button.getLocationInWindow(at);
            c.translate(at[0] - offX - m, at[1] - offY - m);
            c.drawRenderNode(ghost);
            c.restore();
        }

        // ---- Fingers

        @Override public boolean dispatchTouchEvent(MotionEvent e) {
            if (closing || !moves) return true;
            if (scrolls && !outside) super.dispatchTouchEvent(e);
            follow(e.getActionMasked(), e.getX(), e.getY(), false);
            return true;
        }

        /** [passed] marks the finger that opened the menu. It may rest where it is without choosing anything. */
        void follow(int action, float px, float py, boolean passed) {
            long now = SystemClock.uptimeMillis();
            if (action == MotionEvent.ACTION_DOWN || passed && !on && action == MotionEvent.ACTION_MOVE) {
                outside = !passed && !near(px, py, 8f * dp);
                if (outside) {
                    // A tap on the menu below goes back to it.
                    back = nest != null && above.stage.near(px + offX - above.stage.offX, py + offY - above.stage.offY, 0f);
                    cancel();
                    return;
                }
                on = true;
                moved = !passed;
                scrolled = entered = false;
                past = 0f;
                startX = lastX = px;
                startY = lastY = py;
                lastAt = now;
                x = px;
                y = py;
                if (moved) light(rows.at(px, py), false);
                glow.press();
                kick();
                return;
            }
            if (!on) return;
            float d = py - y;
            x = px;
            y = py;
            if (!moved && Math.hypot(px - startX, py - startY) > slop) moved = true;
            if (action == MotionEvent.ACTION_MOVE) {
                if (scrolls && Math.abs(py - startY) > slop) scrolled = true;
                if (scrolled && (past != 0f || !scroll.canScrollVertically(d > 0f ? -1 : 1))) {
                    float was = past;
                    past += d;
                    if (was * past < 0f) past = 0f;
                }
                if (moved && !scrolled) light(rows.at(px, py), true);
                kick();
                return;
            }
            View chosen = action == MotionEvent.ACTION_UP && moved && !scrolled ? lit : null;
            letGo();
            if (chosen != null) choose(chosen);
            else if (action == MotionEvent.ACTION_UP && !passed && lift != null && lift.card.contains(startX, startY) && lift.card.contains(px, py)) rows.follow();
            else light(null, false);
            kick();
        }

        private boolean near(float px, float py, float by) {
            if (nest != null) {
                tmp.set(nest.rest);
                tmp.inset(-by, -by);
                return tmp.contains(px, py);
            }
            if (lift != null) {
                tmp.set(lift.menu);
                tmp.inset(-by, -by);
                return tmp.contains(px, py) || lift.card.contains(px, py);
            }
            shape();
            return px > a.left - by && px < a.right + by && py > a.top - by && py < a.bottom + by;
        }

        void letGo() {
            on = false;
            past = 0f;
            glow.release();
            pullX.go(0f, 15f, 0.55f, 0f);
            pullY.go(0f, 15f, 0.55f, 0f);
        }

        private void choose(View row) {
            View v = tappable(row);
            nests = NESTS.contains(rows.name(row));
            chosen = row;
            if (v != null) v.performClick();
            if (closing) return;
            if (!nests) {
                light(null, false);
                return;
            }
            postDelayed(new Runnable() {
                @Override public void run() {
                    // The app had something else in mind.
                    if (nests && inner == null) release(false);
                }
            }, PATIENCE);
        }

        /** The glass leans the way the finger moves, and follows it a little when it leaves the menu. */
        private void aim() {
            if (nest != null) tmp.set(nest.rest);
            else base(tmp);
            entered |= lift == null && nest == null || tmp.contains(x, y);
            if (!entered) return;
            long now = SystemClock.uptimeMillis();
            float dt = Math.max(0.004f, (now - lastAt) / 1000f);
            float vx = (x - lastX) / dt, vy = (y - lastY) / dt, k = Math.min(1f, dt / 0.06f);
            lastX += (x - lastX) * k;
            lastY += (y - lastY) * k;
            lastAt = now;
            float outX = x - Math.max(tmp.left, Math.min(tmp.right, x)), outY = y - Math.max(tmp.top, Math.min(tmp.bottom, y));
            if (Math.abs(past) > Math.abs(outY)) outY = past;
            float toX = lean(outX), toY = lean(outY);
            if (!scrolls && moved) toY += Math.max(-8f * dp, Math.min(8f * dp, vy * 0.0065f));
            pullX.go(toX, 16f, 0.8f, 0f);
            pullY.go(toY, 16f, 0.8f, 0f);
        }

        private float lean(float out) {
            return Math.signum(out) * 24f * dp * (1f - (float) Math.exp(-Math.abs(out) / (160f * dp)));
        }

        private void light(View row, boolean sliding) {
            if (row == lit) return;
            View was = lit;
            lit = row;
            // The title of a second menu only gets the light of the finger.
            if (row == null || row == title) {
                shown.go(0f, 20f, 1f, 0f);
                return;
            }
            rows.place(row, tmp);
            if ((was == null || was == title) && shown.x < 0.05f) {
                lx.snap(tmp.centerX());
                ly.snap(tmp.centerY());
                lw.snap(tmp.width());
                lh.snap(tmp.height());
            } else {
                lx.go(tmp.centerX(), 30f, 0.82f, 0f);
                ly.go(tmp.centerY(), 30f, 0.82f, 0f);
                lw.go(tmp.width(), 30f, 0.9f, 0f);
                lh.go(tmp.height(), 30f, 0.9f, 0f);
            }
            shown.go(1f, 40f, 1f, 0f);
            if (sliding) performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
        }
    }

    /** What a cover turns into: its picture, small, with its name and whose it is. */
    private final class Card extends LinearLayout {
        private static final float PICTURE = 92f;
        final int ground = night ? 0xFF1E1E20 : 0xFFFFFFFF;
        private final Path round = new Path();

        private final ImageView theirs;
        private final ImageView own;
        private final View area;
        private final View picture;
        private boolean drawing;

        /** [area] is where the app puts the picture, and [own] the same picture on the page, which is there already. */
        Card(Context c, final View area, final ImageView own, List<String> says, boolean leads) {
            super(c);
            this.own = own;
            this.area = area;
            theirs = area == null ? null : first(area);
            setGravity(Gravity.CENTER_VERTICAL);
            int pad = (int) (16 * dp), side = (int) (PICTURE * dp);
            setPadding(pad, pad, pad, pad);
            setMinimumWidth((int) (250 * dp));
            picture = new View(c) {
                @Override protected void onDraw(Canvas k) {
                    drawing = true;
                    round.reset();
                    round.addRoundRect(0f, 0f, getWidth(), getHeight(), 8 * dp, 8 * dp, Path.Direction.CW);
                    k.clipPath(round);
                    boolean mine = own != null && (theirs == null || own.getWidth() >= 0.7f * getWidth() || !loaded(theirs));
                    // Android tells of a change only in what has been drawn, so the app's picture is drawn below ours too.
                    if (area != null) fit(k, area, null);
                    if (mine) {
                        fit(k, own, null);
                        if (area != null) fit(k, area, theirs);
                    }
                    drawing = false;
                }

                /** Draws [v] as big as this, or only what lies in front of [skip] in it. */
                private void fit(Canvas k, View v, View skip) {
                    if (v.getWidth() == 0 || v.getHeight() == 0) return;
                    float s = Math.min((float) getWidth() / v.getWidth(), (float) getHeight() / v.getHeight());
                    k.save();
                    k.translate((getWidth() - s * v.getWidth()) / 2f, (getHeight() - s * v.getHeight()) / 2f);
                    k.scale(s, s);
                    if (skip == null) {
                        v.draw(k);
                    } else {
                        ViewGroup g = (ViewGroup) v;
                        for (int i = g.indexOfChild(skip) + 1; i < g.getChildCount(); i++) {
                            View o = g.getChildAt(i);
                            if (o.getVisibility() != VISIBLE) continue;
                            k.save();
                            k.translate(o.getLeft(), o.getTop());
                            o.draw(k);
                            k.restore();
                        }
                    }
                    k.restore();
                }
            };
            addView(picture, new LayoutParams(side, side));
            LinearLayout words = new LinearLayout(c);
            words.setOrientation(VERTICAL);
            for (int i = 0; i < says.size() && i < 3; i++) {
                if (says.get(i).isEmpty()) continue;
                words.addView(i == 0 ? text(says.get(i), 17f, 2, "semibold", ink()) : text(says.get(i), 16f, 1, "regular", night ? 0x99EBEBF5 : 0x993C3C43));
            }
            LayoutParams l = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, 1f);
            l.setMargins(pad, 0, 0, 0);
            addView(words, l);
            if (!leads) return;
            ImageView arrow = new ImageView(c);
            arrow.setImageDrawable(new Arrow(night ? 0x4DEBEBF5 : 0x4D3C3C43, 2f));
            l = new LayoutParams((int) (9 * dp), (int) (16 * dp));
            l.setMargins((int) (12 * dp), 0, 0, 0);
            addView(arrow, l);
        }

        private ImageView first(View area) {
            if (area instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) area).getChildCount(); i++) {
                View v = ((ViewGroup) area).getChildAt(i);
                if (v instanceof ImageView) return (ImageView) v;
            }
            return null;
        }

        /** The app is still getting the picture. */
        boolean waits() {
            return theirs != null && !loaded(theirs);
        }

        /** Something in the app's sheet looks different now. */
        void changed(View v) {
            if (area == null || drawing) return;
            while (v != area) {
                if (!(v.getParent() instanceof View)) return;
                v = (View) v.getParent();
            }
            renew();
        }

        void renew() {
            picture.invalidate();
            if (!closing && started) kick();
        }

        private TextView text(String s, float size, int lines, String font, int color) {
            TextView t = new TextView(getContext());
            t.setText(s);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, size);
            t.setTextColor(color);
            t.setMaxLines(lines);
            t.setEllipsize(TextUtils.TruncateAt.END);
            t.setIncludeFontPadding(false);
            AnyMenu.this.font(t, font);
            return t;
        }
    }

    /** The chevron of iOS at the end of what leads somewhere. */
    private final class Arrow extends Stroke {
        Arrow(int color, float width) {
            super(color, width);
        }

        @Override void shape(Path p) {
            p.moveTo(-2.6f, -5.4f);
            p.lineTo(2.6f, 0f);
            p.lineTo(-2.6f, 5.4f);
        }
    }

    /** The tick of iOS before what is chosen already. */
    private final class Tick extends Stroke {
        Tick() {
            super(ink(), 2.1f);
        }

        @Override void shape(Path p) {
            p.moveTo(-5.4f, 0.8f);
            p.lineTo(-1.7f, 4.9f);
            p.lineTo(5.4f, -5.2f);
        }
    }

    private abstract class Stroke extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        Stroke(int color, float width) {
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(width);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
            shape(path);
        }

        /** The line in dp, around the middle. */
        abstract void shape(Path p);

        @Override public void draw(Canvas c) {
            c.save();
            c.translate(getBounds().exactCenterX(), getBounds().exactCenterY());
            c.scale(dp, dp);
            c.drawPath(path, p);
            c.restore();
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    /** The part of a cover on its way that lies behind the bars. The page draws it, so that their glass bends it. */
    private final class Below extends Drawable {
        private final AnyGlass glass;
        private final ViewGroup host;
        private final Path wide = new Path();
        private final Path round = new Path();
        private final RectF r = new RectF();
        private final int[] at = new int[2];

        Below(AnyGlass glass, ViewGroup host) {
            this.glass = glass;
            this.host = host;
            setBounds(0, 0, host.getWidth(), host.getHeight());
            host.getOverlay().add(this);
        }

        void go() {
            host.getOverlay().remove(this);
        }

        /** The outlines of the bars, from the main window's place to [dx, dy] more. */
        void bars(Path p, float dx, float dy) {
            p.rewind();
            glass.floating(p, 0f);
            glass.root.getLocationInWindow(at);
            p.offset(at[0] + dx, at[1] + dy);
        }

        @Override public void draw(Canvas c) {
            if (lift == null || !moves || gone || !lift.cover || lift.still()) return;
            host.getLocationInWindow(at);
            int hx = at[0], hy = at[1];
            lift.cardAt(r);
            r.offset(stage.offX - hx, stage.offY - hy);
            glass.root.getLocationInWindow(at);
            wide.rewind();
            // Glass bends in what lies a little way outside of it.
            glass.floating(wide, 40 * dp);
            wide.offset(at[0] - hx, at[1] - hy);
            round.rewind();
            round.addRoundRect(r, lift.cardCorner(), lift.cardCorner(), Path.Direction.CW);
            float was = lift.isCover();
            int n = c.save();
            c.clipPath(wide);
            c.clipPath(round);
            if (was < 1f) c.drawColor(stage.face.ground);
            if (was > 0f) {
                float s = r.width() / Math.max(1, hold.view.getWidth());
                if (was < 1f) c.saveLayerAlpha(r, (int) (255 * was));
                c.translate(r.left, r.top);
                c.scale(s, s);
                hold.draw(c);
            }
            c.restoreToCount(n);
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    private static View tappable(View v) {
        if (v.hasOnClickListeners()) return v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View found = tappable(g.getChildAt(i));
                if (found != null) return found;
            }
        }
        return null;
    }

    /** One option: a row, or one of the icons on top. */
    private static final class Item {
        final View v;
        final String name;
        boolean top;
        int group;
        int order;
        int left;
        int y;
        int width;
        int height;

        Item(View v, String name) {
            this.v = v;
            this.name = name;
        }
    }

    /**
     * The app's options in the order and the look of iOS. The app's list keeps its rows where it put them, and only
     * their translation moves them, or the list would lose track of its own rows.
     */
    private final class Rows extends ViewGroup implements ViewGroup.OnHierarchyChangeListener {
        private ViewGroup list;
        /** The list is one of ours, for the menu at the top of a tab, and lies as it should. */
        boolean simple;
        /** The colour the app paints an option that is on. */
        private final Map<View, Integer> paints = new HashMap<>();
        private final List<View> own = new ArrayList<>();
        private final List<View> below = new ArrayList<>();
        private final List<Item> items = new ArrayList<>();
        private final List<Integer> lines = new ArrayList<>();
        private View header;
        private View album;
        private final Paint line = new Paint();
        private final Arrow arrow = new Arrow(ink(), 2.2f);

        Rows(Context c) {
            super(c);
            line.setColor(night ? 0x1CFFFFFF : 0x1A000000);
            setMotionEventSplittingEnabled(false);
        }

        void fill(ViewGroup list, ViewGroup buttons) {
            this.list = list;
            list.setBackground(null);
            list.setVisibility(VISIBLE);
            list.setOverScrollMode(OVER_SCROLL_NEVER);
            list.setNestedScrollingEnabled(false);
            list.setPadding(0, 0, 0, 0);
            // Its animations would move the rows back to where the app has them.
            if (list instanceof RecyclerView) ((RecyclerView) list).setItemAnimator(null);
            addView(list, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
            // The two options the app keeps at the bottom of its sheet join the others.
            while (buttons != null && buttons.getChildCount() > 0) {
                View v = buttons.getChildAt(0);
                buttons.removeViewAt(0);
                own.add(v);
                addView(v, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
                if (v.getBackground() instanceof ColorDrawable) paints.put(v, ((ColorDrawable) v.getBackground()).getColor());
                bare(v);
            }
            for (int i = 0; i < list.getChildCount(); i++) bare(list.getChildAt(i));
            list.setOnHierarchyChangeListener(this);
        }

        private int px(float v) {
            return Math.round(v * dp);
        }

        /** Puts a line above a row of our own. */
        void line(View row) {
            below.add(row);
        }

        /** No background, so no ripple either. */
        private void bare(View v) {
            v.setBackground(null);
            v.setForeground(null);
        }

        @Override public void onChildViewAdded(View parent, View row) {
            bare(row);
            again();
        }

        /** The app fills a row anew once it knows more, and may take another view for it. */
        private void again() {
            if (!started || closing) return;
            stage.post(new Runnable() {
                @Override public void run() {
                    list.requestLayout();
                    requestLayout();
                }
            });
        }

        @Override public void onChildViewRemoved(View parent, View row) {
            if (row == header) header = null;
        }

        /** The app's picture can come long after the menu, and the card has only a drawing of it. */
        @Override public void onDescendantInvalidated(View child, View target) {
            super.onDescendantInvalidated(child, target);
            if (stage != null && stage.face != null) stage.face.changed(target);
        }

        // ---- Which option is which

        /** The app's names for its options: first those of the list, then those of the two buttons. */
        private List<List<String>> named() {
            List<List<String>> out = new ArrayList<>();
            if (sheet == null) return out;
            try {
                Object source = null;
                for (Class<?> c = sheet.getClass(); c != null && source == null; c = c.getSuperclass())
                    for (Field f : c.getDeclaredFields()) {
                        if (Modifier.isStatic(f.getModifiers()) || !f.getType().getName().endsWith("ActionSheetDialogViewModel")) continue;
                        f.setAccessible(true);
                        Object model = f.get(sheet);
                        source = model == null ? null : model.getClass().getMethod("getDataSource").invoke(model);
                    }
                for (Class<?> c = source == null ? null : source.getClass(); c != null; c = c.getSuperclass())
                    for (Field f : c.getDeclaredFields()) {
                        if (Modifier.isStatic(f.getModifiers()) || !List.class.isAssignableFrom(f.getType())) continue;
                        f.setAccessible(true);
                        List<?> l = (List<?>) f.get(source);
                        List<String> names = new ArrayList<>();
                        if (l != null) for (Object o : l) names.add(o instanceof Enum ? ((Enum<?>) o).name() : "");
                        out.add(names);
                    }
            } catch (ReflectiveOperationException | RuntimeException e) {
                Log.w(TAG, "the options go by their words", e);
            }
            return out;
        }

        /** Without the app's own names, the words of an option have to do. */
        private String byWords(View v) {
            TextView t = title(v);
            if (t == null) return "";
            String words = t.getText().toString();
            for (String[][] all : new String[][][]{TOP, GROUPS})
                for (String[] some : all)
                    for (String s : some) {
                        String r = string(s.toLowerCase(Locale.ROOT));
                        if (r != null && r.equals(words)) return s;
                    }
            return "";
        }

        private String string(String name) {
            int id = AnyNames.id(getContext(), name, "string");
            return id == 0 ? null : getResources().getString(id);
        }

        private boolean fits(String pattern, String name) {
            return pattern.endsWith("*") ? name.startsWith(pattern.substring(0, pattern.length() - 1)) : pattern.equals(name);
        }

        private void sort() {
            items.clear();
            header = null;
            List<View> rows = new ArrayList<>();
            for (int i = 0; i < list.getChildCount(); i++) {
                View v = list.getChildAt(i);
                if (v.findViewById(id("artwork_area")) != null) header = v;
                else if (v.getVisibility() == VISIBLE) rows.add(v);
            }
            Collections.sort(rows, new Comparator<View>() {
                @Override public int compare(View a, View b) {
                    return a.getTop() - b.getTop();
                }
            });
            List<String> names = null, buttons = null;
            for (List<String> l : named()) {
                if (names == null && l.size() == rows.size() && !l.isEmpty()) names = l;
                else if (buttons == null && l.size() == own.size()) buttons = l;
            }
            for (int i = 0; i < rows.size(); i++) items.add(new Item(rows.get(i), names != null ? names.get(i) : byWords(rows.get(i))));
            for (int i = 0; i < own.size(); i++) items.add(new Item(own.get(i), buttons != null ? buttons.get(i) : byWords(own.get(i))));
            if (header != null && sheet != null) wayToAlbum();
            if (album != null) items.add(new Item(album, ALBUM));

            List<Item> top = new ArrayList<>();
            for (String[] some : TOP) {
                Item best = null;
                for (String s : some) for (Item i : items) if (best == null && s.equals(i.name)) best = i;
                if (best != null) top.add(best);
            }
            if (top.size() > 1) for (Item i : top) i.top = true;

            int group = 0, order = -1;
            for (Item i : items) {
                boolean known = false;
                for (int g = 0; g < GROUPS.length && !known; g++)
                    for (int o = 0; o < GROUPS[g].length && !known; o++)
                        if (fits(GROUPS[g][o], i.name)) {
                            known = true;
                            group = g;
                            order = o;
                        }
                i.group = group;
                i.order = order;
            }
            final List<Item> as = new ArrayList<>(items);
            Collections.sort(items, new Comparator<Item>() {
                @Override public int compare(Item a, Item b) {
                    if (a.top != b.top) return a.top ? -1 : 1;
                    if (a.top) return slot(a.name) - slot(b.name);
                    if (a.group != b.group) return a.group - b.group;
                    if (a.order != b.order) return a.order - b.order;
                    return as.indexOf(a) - as.indexOf(b);
                }
            });
        }

        private int slot(String name) {
            for (int i = 0; i < TOP.length; i++) for (String s : TOP[i]) if (s.equals(name)) return i;
            return TOP.length;
        }

        /** The app's sheet starts with the song, and a tap on it opens the album. iOS has a row for that. */
        private void wayToAlbum() {
            View arrow = header.findViewById(id("chevron"));
            if (album != null || tappable(header) == null || arrow == null || arrow.getVisibility() != VISIBLE) return;
            Bundle a = sheet.getArguments();
            Object item = a == null ? null : a.getSerializable("item");
            int kind = item instanceof CollectionItemView ? ((CollectionItemView) item).getContentType() : 0;
            // At the top of an album's or a playlist's own page this would lead to where you are.
            if (kind != 1 && (lifts || anchor != null || inBar(button))) return;
            String words = string(kind == 1 || kind == 3 ? "player_go_to_album" : kind == 4 ? "player_go_to_playlist" : "");
            if (words == null) words = said(0);
            if (words.isEmpty()) return;
            int icon = getResources().getIdentifier("library_menu_item_filter_album", "drawable", getContext().getPackageName());
            album = line(words, kind == 1 ? said(2) : "", icon == 0 ? null : getContext().getDrawable(icon));
            album.setOnClickListener(new OnClickListener() {
                @Override public void onClick(View v) {
                    follow();
                }
            });
            addView(album, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        }

        /** Goes where the first row of the app's sheet leads. */
        void follow() {
            View h = header != null ? tappable(header) : hold != null ? tappable(hold.view) : null;
            if (h == null) return;
            if (header == null) cancel();
            h.performClick();
        }

        /** The card for a long press, with what the app's sheet starts with. Null if it doesn't start with anything. */
        Card face() {
            ImageView own = hold == null ? null : picture(hold.view);
            View area = header == null ? null : header.findViewById(id("artwork_area"));
            if (area != null && !said(0).isEmpty()) {
                return new Card(getContext(), area, own, Arrays.asList(said(0), said(1)), tappable(header) != null);
            }
            // Some sheets, such as a concert's, start with nothing. Then the page has to know.
            List<String> words = own == null ? new ArrayList<String>() : around(own);
            return words.isEmpty() ? null : new Card(getContext(), null, own, words, tappable(hold.view) != null);
        }

        /** What stands below a picture on the page. */
        private List<String> around(View picture) {
            List<String> out = new ArrayList<>();
            int[] at = new int[2];
            picture.getLocationInWindow(at);
            View v = picture;
            for (int up = 0; up < 4 && out.isEmpty() && v.getParent() instanceof ViewGroup; up++) {
                v = (View) v.getParent();
                if (v instanceof RecyclerView) break;
                gather(v, at[1] + picture.getHeight() * 0.9f, out);
            }
            return out;
        }

        private void gather(View v, float below, List<String> out) {
            if (v.getVisibility() != VISIBLE) return;
            if (v instanceof TextView) {
                int[] at = new int[2];
                v.getLocationInWindow(at);
                if (at[1] >= below && ((TextView) v).length() > 0) out.add(((TextView) v).getText().toString());
            } else if (v instanceof ViewGroup) {
                for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) gather(((ViewGroup) v).getChildAt(i), below, out);
            }
        }

        /** The title, the artist or the album that the app's sheet starts with. */
        private String said(int which) {
            View area = header == null ? null : header.findViewById(id("text_area"));
            if (!(area instanceof ViewGroup) || ((ViewGroup) area).getChildCount() <= which) return "";
            View v = ((ViewGroup) area).getChildAt(which);
            return v instanceof TextView && v.getVisibility() == VISIBLE ? ((TextView) v).getText().toString() : "";
        }

        /** A row of our own, built like the app's. */
        private View line(String words, String below, Drawable icon) {
            LinearLayout row = new LinearLayout(getContext()), column = new LinearLayout(getContext());
            column.setOrientation(LinearLayout.VERTICAL);
            ImageView i = new ImageView(getContext());
            i.setImageDrawable(icon);
            i.setColorFilter(ink());
            row.addView(i, new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
            TextView t = new TextView(getContext()), u = new TextView(getContext());
            t.setText(words);
            t.setTextColor(ink());
            font(t);
            font(u);
            column.addView(t);
            column.addView(u);
            u.setText(below);
            row.addView(column, new LinearLayout.LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
            return row;
        }

        // ---- Clothes

        private TextView title(View v) {
            TextView t = v.findViewById(id("list_title"));
            return t != null ? t : text(v);
        }

        private TextView text(View v) {
            if (v instanceof TextView) return (TextView) v;
            if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
                TextView t = text(((ViewGroup) v).getChildAt(i));
                if (t != null) return t;
            }
            return null;
        }

        private void dress(Item i) {
            if (!(i.v instanceof LinearLayout) || i.v.getTag() instanceof Item && same((Item) i.v.getTag(), i)) return;
            int on = paints.containsKey(i.v) ? paints.get(i.v) : 0;
            LinearLayout row = (LinearLayout) i.v;
            TextView title = title(row);
            boolean red = Arrays.asList(RED).contains(i.name);
            int color = red ? night ? 0xFFFF6B66 : 0xFFFF383C : Color.alpha(on) != 0 ? on : ink();
            row.setOrientation(i.top ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
            row.setGravity(i.top ? Gravity.CENTER_HORIZONTAL : Gravity.CENTER_VERTICAL);
            row.setMinimumHeight(i.top ? 0 : px(ROW));
            row.setPadding(i.top ? 0 : px(19), i.top ? px(14) : 0, i.top ? 0 : px(NESTS.contains(i.name) ? 38 : 20), i.top ? px(8) : 0);
            for (int j = 0; j < row.getChildCount(); j++) {
                View v = row.getChildAt(j);
                LinearLayout.LayoutParams p = (LinearLayout.LayoutParams) v.getLayoutParams();
                boolean words = v == title || title != null && v == title.getParent();
                if (j == 0) {
                    p.width = p.height = px(28);
                    p.setMargins(0, 0, 0, 0);
                    p.setMarginEnd(i.top ? 0 : px(15));
                    if (v instanceof ImageView) ((ImageView) v).setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                    if (v instanceof TintableImageView) ((TintableImageView) v).setTintColor(color);
                } else if (words) {
                    p.width = i.top ? px(76) : 0;
                    p.weight = i.top ? 0f : 1f;
                    p.setMargins(0, i.top ? px(2) : px(11), 0, i.top ? 0 : px(11));
                    p.setMarginEnd(0);
                } else {
                    p.topMargin = p.bottomMargin = 0;
                }
                p.gravity = i.top ? Gravity.CENTER_HORIZONTAL : Gravity.CENTER_VERTICAL;
                v.setLayoutParams(p);
            }
            if (title != null) {
                title.setTextSize(TypedValue.COMPLEX_UNIT_SP, i.top ? 12.5f : 17f);
                title.setTextColor(color);
                title.setGravity(i.top ? Gravity.CENTER_HORIZONTAL : Gravity.START);
                title.setMaxLines(3);
                title.setIncludeFontPadding(false);
                if (i.top) title.setHyphenationFrequency(Layout.HYPHENATION_FREQUENCY_NORMAL);
            }
            i.v.setTag(i);
        }

        private boolean same(Item a, Item b) {
            return a.top == b.top && a.name.equals(b.name);
        }

        /** Words the app doesn't have this way. It writes its own again whenever it fills a row anew. */
        private void word(Item i) {
            TextView title = title(i.v);
            if (title == null) return;
            if (i.top) for (String[] s : SHORT) if (fits(s[0], i.name)) say(title, string(s[1]));
            if (!i.name.equals("SHOW_ARTIST") && !i.name.equals(ALBUM)) return;
            if (i.name.equals("SHOW_ARTIST")) say(title, string("player_go_to_artist"));
            // Several artists fold out below the row, so there is no one name to show.
            View fold = i.v.findViewById(id("list_chevron_icon"));
            boolean one = fold == null || fold.getVisibility() != VISIBLE;
            TextView below = null;
            if (title.getParent() instanceof ViewGroup && ((ViewGroup) title.getParent()).getChildCount() > 1) {
                View v = ((ViewGroup) title.getParent()).getChildAt(1);
                below = v instanceof TextView ? (TextView) v : null;
            }
            if (below == null) return;
            if (i.name.equals("SHOW_ARTIST")) say(below, one ? said(1) : "");
            below.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.5f);
            below.setTextColor(night ? 0x80FFFFFF : 0x80000000);
            below.setMaxLines(2);
            int seen = below.length() == 0 ? GONE : VISIBLE;
            if (below.getVisibility() != seen) below.setVisibility(seen);
        }

        private void say(TextView t, String words) {
            if (words != null && !words.contentEquals(t.getText())) t.setText(words);
        }

        // ---- Place

        @Override protected void onMeasure(int ws, int hs) {
            int w = MeasureSpec.getSize(ws), wide = MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY);
            int free = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
            list.measure(wide, free);
            if (simple) {
                setMeasuredDimension(w, list.getMeasuredHeight() + px(10));
                return;
            }
            sort();
            for (Item i : items) {
                dress(i);
                word(i);
            }
            list.measure(wide, free);
            int cells = 0, high = 0;
            for (Item i : items) if (i.top) cells++;
            lines.clear();
            int y = 0, n = 0, group = -1;
            for (Item i : items) {
                if (i.v.getParent() != list) i.v.measure(wide, free);
                i.height = i.v.getMeasuredHeight();
                if (i.top) {
                    i.width = (w - px(12)) / cells;
                    i.left = px(6) + n++ * i.width;
                    i.y = 0;
                    high = Math.max(high, i.height);
                    y = high;
                    continue;
                }
                if (group < 0 && y == 0) y = px(5);
                if (group != i.group && y > px(5)) {
                    lines.add(y + px(9.5f));
                    y += px(19);
                }
                group = i.group;
                i.left = 0;
                i.width = w;
                i.y = y;
                y += i.height;
            }
            for (Item i : items) if (i.top) i.height = high;
            setMeasuredDimension(w, y + px(5));
        }

        @Override protected void onLayout(boolean changed, int l, int t, int r, int b) {
            if (simple) {
                list.layout(0, px(5), r - l, px(5) + list.getMeasuredHeight());
                return;
            }
            list.layout(0, 0, r - l, list.getMeasuredHeight());
            for (Item i : items) {
                if (i.v.getParent() != list) i.v.layout(0, 0, r - l, i.v.getMeasuredHeight());
            }
            hold();
            if (header != null) header.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }

        private void hold() {
            for (Item i : items) {
                // An icon on top is as wide as a row, with everything in its middle.
                float x = i.left + (i.width - getWidth()) / 2f, y = i.y - i.v.getTop();
                if (i.v.getTranslationX() != x) i.v.setTranslationX(x);
                if (i.v.getTranslationY() != y) i.v.setTranslationY(y);
            }
        }

        // ---- Drawing

        /** Only the options are drawn, not what the app's list puts around them. */
        @Override protected void dispatchDraw(Canvas c) {
            float thin = Math.max(1f, Math.round(0.5f * dp));
            if (simple) {
                super.dispatchDraw(c);
                for (View v : below) {
                    float y = list.getTop() + v.getTop() - px(9.5f);
                    c.drawRect(px(22), y, getWidth() - px(22), y + thin, line);
                }
                return;
            }
            hold();
            long now = getDrawingTime();
            for (Item i : items) {
                if (i.v == away) {
                    if (c.isHardwareAccelerated() && i.v.getParent() != null) {
                        // Android empties a drawing that no window shows any more, and the second menu's window goes
                        // before this one draws the row again. So the row stays in here too, at no strength.
                        unseen.setPosition(0, 0, getWidth(), getHeight());
                        unseen.setAlpha(0f);
                        drawChild(unseen.beginRecording(), i.v, now);
                        unseen.endRecording();
                        c.drawRenderNode(unseen);
                    }
                    continue;
                }
                if (i.v.getParent() != null) drawChild(c, i.v, now);
                if (i.top || !NESTS.contains(i.name)) continue;
                int x = i.left + i.width - px(22), y = i.y + i.height / 2;
                arrow.setBounds(x - px(8), y - px(8), x + px(8), y + px(8));
                arrow.draw(c);
            }
            for (int y : lines) c.drawRect(px(22), y, getWidth() - px(22), y + thin, line);
        }

        // ---- Fingers

        /** Touches are for the stage. These two only let a long menu scroll. */
        @Override public boolean onInterceptTouchEvent(MotionEvent e) {
            return true;
        }

        @Override public boolean onTouchEvent(MotionEvent e) {
            return true;
        }

        /** The option at a point of the window. */
        View at(float px, float py) {
            View s = stage.scroll;
            if (px < s.getLeft() || px > s.getRight() || py < s.getTop() || py > s.getBottom()) return null;
            float x = px - s.getLeft(), y = py - s.getTop() + s.getScrollY();
            if (simple) {
                for (int i = 0; i < list.getChildCount(); i++) {
                    View v = list.getChildAt(i);
                    float top = list.getTop() + v.getTop();
                    if (y >= top && y < top + v.getHeight()) return usable(v) ? v : null;
                }
                return null;
            }
            for (Item i : items)
                if (x >= i.left && x < i.left + i.width && y >= i.y && y < i.y + i.height) return usable(i.v) ? i.v : null;
            return null;
        }

        private boolean usable(View v) {
            if (v.getVisibility() != VISIBLE || !v.isEnabled()) return false;
            View t = tappable(v);
            return t != null && t.isEnabled();
        }

        /** The option that has become the title of a second menu. That one draws it. */
        private View away;
        private final RenderNode unseen = new RenderNode("menu row, unseen");

        void lend(View row) {
            if (row == away) return;
            if (away != null) anew(away);
            away = row;
            invalidate();
        }

        private void anew(View v) {
            v.invalidate();
            if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) anew(((ViewGroup) v).getChildAt(i));
        }

        /** The app's name for an option, or nothing. */
        String name(View row) {
            for (Item i : items) if (i.v == row) return i.name;
            return "";
        }

        /** Where the light of an option lies, in the window. */
        void place(View row, RectF out) {
            float x = stage.scroll.getLeft(), y = stage.scroll.getTop() - stage.scroll.getScrollY();
            if (simple) {
                y += list.getTop() + row.getTop();
                out.set(x + px(8), y + px(3), x + getWidth() - px(8), y + row.getHeight() - px(3));
                return;
            }
            for (Item i : items) if (i.v == row) {
                out.set(x + i.left, y + i.y, x + i.left + i.width, y + i.y + i.height);
                if (i.top) out.inset(px(4), px(6));
                else out.inset(px(8), px(3));
            }
        }
    }
}
