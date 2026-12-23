
import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RenderNode;
import android.os.Build;
import android.util.Log;
import android.view.View;
import apple.AndroidCanvas;
import apple.DrawScope;
import apple.Function0;
import apple.Function1;
import apple.Modifier;
import apple.Modifiers;
import eightbitlab.com.blurview.BlurTarget;
import java.lang.reflect.Field;

/**
 * A round button at the top of a page. The app builds it with Compose, and on the way asks the static methods here for
 * its colours and its drawing. What the app draws in it lands in [icon], and [AnyBar] puts the glass around it.
 */
public final class AnyButton implements Function1, Function0 {
    private static final String TAG = "AnyButton";
    static final int OTHER = 0;
    static final int MORE = 1;
    static final int BACK = 2;
    static final int SHARE = 3;
    static final int DONE = 4;
    static final int CLOSE = 5;
    /** What the app calls each of these to a screen reader. */
    private static final String[][] NAMES = {{"more_options"}, {"navigate_up", "nav_app_bar_navigate_up_description"}, {"share"},
        {"library_edit_done", "done", "ok"}, {"ax_close_button", "cancel"}};

    /** The button the app is building right now. */
    private static AnyButton now;
    private static AnyGlass glass;
    /** Where that is. Null where the app's own buttons stay. */
    private static Activity in;
    private static BlurTarget nothing;

    private final Function1 app;
    private final Look look = new Look();
    private final RenderNode place = new RenderNode("button in its place");
    private final RenderNode unseen = new RenderNode("button icon, unseen");
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    final RenderNode icon = new RenderNode("button icon");
    Mark mark;
    private Function0 tap;
    /** What the drop-down below this button holds, kept here so that it lives as long as the button. */
    private Object drop;
    int kind = OTHER;
    int tint = Color.WHITE;
    /** The app draws a picture with colours of its own, which fills the whole button. */
    boolean whole;
    private int fill;
    private int ring;
    /** The bar at the top draws this button, so it stays empty in its own place. */
    private boolean taken;

    // What the bar keeps with it
    final RenderNode shown = new RenderNode("button icon on glass");
    final AnySpring seen = new AnySpring(0f);
    AnyBar.Shape on;
    float off;
    /** Where it lies in its glass, from the left end, 0, to the right one, 1. */
    float seat;
    float x;
    float y;
    long since;
    /** The bar hasn't said yet whether it takes this one. */
    boolean fresh = true;
    long born;

    private AnyButton(Function1 app) {
        this.app = app;
    }

    // ---- What the app asks while it builds a button

    public static Activity activity(Activity a) {
        now = null;
        glass = AnyGlass.live();
        Activity own = AnyGlass.activity();
        if (own == null || a != null && a != own) glass = null;
        in = Build.VERSION.SDK_INT < 33 ? null : a != null ? a : own;
        return in == null ? a : in;
    }

    /** Without something to blur, the app would draw the button in another way. */
    public static BlurTarget target(BlurTarget t) {
        if (t != null || in == null) return t;
        if (glass != null) return glass.page;
        // Nothing is ever drawn into this one. The app only wants to see that there is one.
        if (nothing == null) nothing = new BlurTarget(in.getApplicationContext());
        return nothing;
    }

    /** What makes the view behind the button. The app keeps it as long as the button lives. */
    public static Function1 view(Function1 app) {
        return in == null ? app : new AnyButton(app);
    }

    public static void build(Function1 view, Function0 tap, Object content) {
        now = view instanceof AnyButton ? (AnyButton) view : null;
        if (now == null) return;
        // When the app builds the button anew, it hands back what it got from [tap].
        if (tap != now) now.tap = tap;
        now.kind = kind(words(content));
    }

    public static Function0 tap(Function0 app) {
        return now == null ? app : now;
    }

    /** A tap, whether from a finger or a screen reader. */
    @Override public Object invoke() {
        Function0 t = tap;
        if (t != null) t.invoke();
        AnyChoices.check();
        return null;
    }

    /** The app builds the main screen, not one of its other windows. */
    static boolean here() {
        return glass != null;
    }

    static void keep(Object content) {
        if (now != null) now.drop = content;
    }

    public static Modifier draw(Modifier m, Function1 behind) {
        return now == null ? Modifiers.drawBehind(m, behind) : Modifiers.drawWithContent(m, now.look);
    }

    public static float shadow(float height) {
        return now == null ? height : 0f;
    }

    public static long fill(long c) {
        if (now == null) return c;
        now.fill = argb(c);
        return 0L;
    }

    public static long ring(long c) {
        if (now == null) return c;
        now.ring = argb(c);
        return 0L;
    }

    public static Object ripple(Object r) {
        return now == null ? r : null;
    }

    public static void tint(long c) {
        if (now == null) return;
        // "No colour" in Compose is one without any strength. Only the plain colour space packs its numbers this way.
        now.whole = (c & 0x3f) == 0 ? c >>> 56 == 0 : (c >>> 6 & 0x3ff) == 0;
        int t = now.whole ? now.tint : argb(c) | 0xFF000000;
        if (t == now.tint) return;
        now.tint = t;
        AnyBar.stale();
    }

    private static int argb(long c) {
        try {
            return Color.toArgb(c);
        } catch (IllegalArgumentException e) {
            return Color.WHITE;
        }
    }

    /** The button's name for a screen reader. It is the one text in what the app draws. */
    private static String words(Object content) {
        try {
            Object inside = field(content, Object.class);
            Object s = inside == null ? null : field(inside, String.class);
            return s == null ? "" : (String) s;
        } catch (ReflectiveOperationException | RuntimeException e) {
            Log.w(TAG, "a button without a name", e);
            return "";
        }
    }

    static Object field(Object from, Class<?> type) throws IllegalAccessException {
        for (Field f : from.getClass().getDeclaredFields()) {
            if (f.getType() != type) continue;
            f.setAccessible(true);
            return f.get(from);
        }
        return null;
    }

    private static int kind(String name) {
        if (name.isEmpty() || in == null) return OTHER;
        for (int i = 0; i < NAMES.length; i++) for (String n : NAMES[i]) {
            int id = AnyNames.id(in, n, "string");
            if (id != 0 && name.equals(in.getString(id))) return i + 1;
        }
        return OTHER;
    }

    // ---- The view behind it

    @Override public Object invoke(Object context) {
        mark = new Mark((Context) context, this);
        return mark;
    }

    /** An empty view that says where the app has put the button. */
    static final class Mark extends View {
        private final AnyButton of;

        Mark(Context c, AnyButton of) {
            super(c);
            this.of = of;
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            AnyBar.add(of);
        }

        @Override protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            AnyBar.remove(of);
        }
    }

    // ---- What it looks like

    /** Catches what the app draws in the button. */
    private final class Look implements Function1 {
        @Override public Object invoke(Object scope) {
            DrawScope s = (DrawScope) scope;
            AndroidCanvas c = (AndroidCanvas) s.getDrawContext().getCanvas();
            Canvas real = c.canvas;
            int w = mark == null ? 0 : mark.getWidth(), h = mark == null ? 0 : mark.getHeight();
            if (w == 0 || h == 0 || !real.isHardwareAccelerated()) {
                circle(real, w, h);
                s.drawContent();
                return null;
            }
            icon.setPosition(0, 0, w, h);
            c.canvas = icon.beginRecording(w, h);
            try {
                s.drawContent();
            } finally {
                c.canvas = real;
                icon.endRecording();
            }
            place.setPosition(0, 0, w, h);
            picture();
            real.drawRenderNode(place);
            return null;
        }
    }

    void take(boolean on) {
        if (on) fresh = false;
        if (taken == on) return;
        taken = on;
        show();
    }

    void show() {
        if (place.getWidth() == 0) return;
        picture();
        if (mark != null) mark.invalidate();
    }

    private void picture() {
        RecordingCanvas c = place.beginRecording();
        if (taken || fresh) {
            // Android empties a drawing that no window shows any more. The icon goes from the bar's window to the
            // menu's and back, so its own page keeps showing it too, at no strength.
            unseen.setPosition(0, 0, place.getWidth(), place.getHeight());
            unseen.setAlpha(0f);
            RecordingCanvas u = unseen.beginRecording();
            u.drawRenderNode(icon);
            unseen.endRecording();
            c.drawRenderNode(unseen);
        } else {
            circle(c, place.getWidth(), place.getHeight());
            c.drawRenderNode(icon);
        }
        place.endRecording();
    }

    /** The app's own look of a button, for the places the glass doesn't reach. */
    private void circle(Canvas c, int w, int h) {
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(fill);
        c.drawCircle(w / 2f, h / 2f, Math.min(w, h) / 2f, paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(2f);
        paint.setColor(ring);
        c.drawCircle(w / 2f, h / 2f, Math.min(w, h) / 2f - 1f, paint);
    }

    int width() {
        return Math.max(1, icon.getWidth());
    }

    int height() {
        return Math.max(1, icon.getHeight());
    }

    /** Draws the icon around [0, 0]. Some of them look different on iOS. */
    void paint(Canvas c, float dp) {
        if (kind == OTHER) {
            float s = whole ? AnyBar.SIZE * dp / Math.min(width(), height()) : 1f;
            c.scale(s, s);
            c.translate(-width() / 2f, -height() / 2f);
            c.drawRenderNode(icon);
            return;
        }
        paint.setColor(tint);
        if (kind == MORE) {
            paint.setStyle(Paint.Style.FILL);
            for (int i = -1; i < 2; i++) c.drawCircle(7.6f * dp * i, 0f, 2.3f * dp, paint);
            return;
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        paint.setStrokeWidth((kind == SHARE ? 2.1f : 2.7f) * dp);
        path.reset();
        if (kind == DONE) {
            paint.setColor(Color.WHITE);
            path.moveTo(-7.4f * dp, 0.8f * dp);
            path.lineTo(-2.4f * dp, 6.6f * dp);
            path.lineTo(7.2f * dp, -7f * dp);
        } else if (kind == CLOSE) {
            path.moveTo(-6.6f * dp, -6.6f * dp);
            path.lineTo(6.6f * dp, 6.6f * dp);
            path.moveTo(6.6f * dp, -6.6f * dp);
            path.lineTo(-6.6f * dp, 6.6f * dp);
        } else if (kind == BACK) {
            path.moveTo(3.6f * dp, -8.4f * dp);
            path.lineTo(-5f * dp, 0f);
            path.lineTo(3.6f * dp, 8.4f * dp);
        } else {
            path.moveTo(-4.6f * dp, -4.4f * dp);
            path.lineTo(-6f * dp, -4.4f * dp);
            path.quadTo(-8.8f * dp, -4.4f * dp, -8.8f * dp, -1.6f * dp);
            path.lineTo(-8.8f * dp, 8f * dp);
            path.quadTo(-8.8f * dp, 10.8f * dp, -6f * dp, 10.8f * dp);
            path.lineTo(6f * dp, 10.8f * dp);
            path.quadTo(8.8f * dp, 10.8f * dp, 8.8f * dp, 8f * dp);
            path.lineTo(8.8f * dp, -1.6f * dp);
            path.quadTo(8.8f * dp, -4.4f * dp, 6f * dp, -4.4f * dp);
            path.lineTo(4.6f * dp, -4.4f * dp);
            path.moveTo(0f, 3.4f * dp);
            path.lineTo(0f, -12.4f * dp);
            path.moveTo(-4.4f * dp, -8.2f * dp);
            path.lineTo(0f, -12.6f * dp);
            path.lineTo(4.4f * dp, -8.2f * dp);
        }
        c.drawPath(path, paint);
    }
}
