
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.RecordingCanvas;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * The glass of the buttons at the top of a page. As on iOS it keeps its place while pages come and go, and the shapes
 * of one page's buttons run together into those of the next. Sizes are in dp until they meet [dp].
 */
public final class AnyBar extends View {
    static final float SIZE = 44f;
    private static final float EDGE = 16f;
    private static final float GAP = 12f;
    /** From one icon to the next in the same glass, and from the first to the end of it. */
    private static final float STEP = 46f;
    private static final float INSET = 23f;
    /** What a finger adds to the glass at every side. */
    private static final float SWELL = 5f;
    private static final float SHADOW = 16f;
    /** A menu opens under a finger that stays, without waiting for it to leave. */
    private static final long HOLD = 140;
    /** A new page can take this long to bring its buttons, and until then the old ones stay. */
    private static final long EMPTY = 110;
    /** How long a button that the app has just made may take to find its place. */
    private static final long FRESH = 250;
    /** The app needs a moment to bring a menu, and a second tap before that would bring it twice. */
    private static final long BUSY = 700;
    /** What iOS colours a button with that finishes something. */
    private static final int DONE_LIGHT = 0xFF0088FF;
    private static final int DONE_DARK = 0xFF0091FF;

    private static final List<AnyButton> all = new ArrayList<>();
    static AnyBar last;

    /** One piece of glass. */
    static final class Shape {
        final AnySpring x = new AnySpring(0f);
        final AnySpring y = new AnySpring(0f);
        final AnySpring w = new AnySpring(0f);
        final AnySpring seen = new AnySpring(0f);
        final AnySpring dye = new AnySpring(0f);

        void go(float toX, float toY, float toW, boolean jump) {
            if (jump) {
                x.snap(toX);
                y.snap(toY);
                w.snap(toW);
            } else {
                x.go(toX, 27f, 0.78f, 0f);
                y.go(toY, 23f, 0.9f, 0f);
                w.go(toW, 27f, 0.74f, 0f);
            }
        }

        boolean step(float dt, float eps) {
            return x.step(dt, eps) | y.step(dt, eps) | w.step(dt, eps) | seen.step(dt, 0.004f) | dye.step(dt, 0.004f);
        }
    }

    private final AnyGlass glass;
    private final float dp;
    private final AnyMaterial material;
    private final AnyMaterial.Pane right;
    private final AnyMaterial.Pane left;
    private final AnyMaterial.Light lightA = new AnyMaterial.Light();
    private final AnyMaterial.Light lightB = new AnyMaterial.Light();
    private final RectF a = new RectF();
    private final RectF b = new RectF();
    private final RectF tmp = new RectF();

    private final Shape back = new Shape();
    private final Shape main = new Shape();
    /** The button at the right end. It may lie inside [main], and then the two are one glass. */
    private final Shape end = new Shape();
    private boolean joined;
    /** How many icons lie in [main]. With none, it hides behind [end]. */
    private int mains;
    private List<AnyButton> row = new ArrayList<>();
    private final List<AnyButton> leaving = new ArrayList<>();
    private View host;
    private long count;
    private long emptyAt;
    /** The main window's own view, and the last of the buttons while another screen comes over them. */
    private ViewGroup window;
    private Last going;
    /** Runs from 1 to 0 while the shapes change into others. */
    private final AnySpring flow = new AnySpring(0f);
    private final AnySpring dark = new AnySpring(1f);

    // The finger
    private AnyButton held;
    private Shape pressed;
    private boolean inside;
    private boolean done;
    private float downX;
    private float downY;
    private float fingerX;
    private float fingerY;
    private final AnySpring press = new AnySpring(0f);
    private final AnySpring glow = new AnySpring(0f);
    private final AnySpring pullX = new AnySpring(0f);
    private final AnySpring pullY = new AnySpring(0f);
    /** The glass that a menu has taken along, and that menu's hold on it. */
    private Shape away;
    private Grip taker;
    private long tapped;
    private final Runnable hold = new Runnable() {
        @Override public void run() {
            if (held != null && inside && !done) tap();
        }
    };

    // ---- For the others. Without this feature, all of these do nothing

    static Object make(AnyGlass g, ViewGroup root, int at) {
        AnyBar b = new AnyBar(g, root.getContext());
        root.addView(b, at, new ViewGroup.LayoutParams(-1, -1));
        last = b;
        return b;
    }

    static void sync(Object bar) {
        if (bar != null) ((AnyBar) bar).sync();
    }

    /** Adds the outlines of the buttons to [p]. */
    static void floating(Object bar, Path p, float more) {
        if (bar == null) return;
        AnyBar b = (AnyBar) bar;
        RectF r = new RectF();
        for (Shape s : new Shape[]{b.back, b.main, b.end}) {
            if (s.seen.x < 0.5f || s == b.away) continue;
            b.rect(s, r);
            AnyGlass.outline(p, r, r.height() / 2f, more);
        }
    }

    static boolean step(Object bar, float dt) {
        return bar != null && ((AnyBar) bar).going == null && ((AnyBar) bar).step(dt);
    }

    static void add(AnyButton b) {
        if (!all.contains(b)) all.add(b);
        stale();
    }

    static void remove(AnyButton b) {
        all.remove(b);
        b.since = 0;
        b.take(false);
        stale();
    }

    static void stale() {
        if (last != null) last.invalidate();
    }

    private AnyBar(AnyGlass glass, Context c) {
        super(c);
        this.glass = glass;
        dp = glass.dp;
        material = new AnyMaterial(glass.page.node, dp);
        right = material.new Pane();
        left = material.new Pane();
        right.clear(5f);
        left.clear(5f);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    // ---- Which buttons there are

    /** Finds the row of the page that came last. Runs before every frame, so the glass never lags behind the app. */
    private void sync() {
        if (getWidth() == 0) return;
        AnyButton newest = null;
        for (AnyButton b : all) {
            boolean seen = find(b);
            if (!seen && b.fresh && settle(b)) glass.kick();
            if (!seen) b.since = 0;
            else if (b.since == 0) b.since = ++count;
            b.take(seen);
            if (seen && (newest == null || b.since > newest.since)) newest = b;
        }
        List<AnyButton> found = new ArrayList<>();
        if (buried()) {
            if (!row.isEmpty()) goOnTop();
            emptyAt = 0;
        } else if (newest != null) {
            View h = host(newest);
            for (AnyButton b : all)
                if (b.since != 0 && host(b) == h && Math.abs(b.y - newest.y) < 14f * dp) found.add(b);
            Collections.sort(found, new Comparator<AnyButton>() {
                @Override public int compare(AnyButton a, AnyButton b) {
                    return Float.compare(a.x, b.x);
                }
            });
            emptyAt = 0;
        } else if (!row.isEmpty()) {
            long t = SystemClock.uptimeMillis();
            if (emptyAt == 0) emptyAt = t;
            if (t - emptyAt < EMPTY) {
                glass.kick();
                return;
            }
        }
        if (!found.equals(row)) change(found);
        else if (!row.isEmpty()) follow();
        look();
    }

    /** Whether another of the app's screens, such as the settings, lies over the one that all of this belongs to. */
    private boolean buried() {
        for (View v = this; v.getParent() instanceof ViewGroup; v = (View) v.getParent()) {
            ViewGroup g = (ViewGroup) v.getParent();
            if (!g.getClass().getName().endsWith("FragmentContainerView")) continue;
            for (int i = g.indexOfChild(v) + 1; i < g.getChildCount(); i++) {
                View o = g.getChildAt(i);
                if (o != v && o.getVisibility() == VISIBLE && o.getWidth() == g.getWidth()) return true;
            }
        }
        return false;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        View r = getRootView();
        window = r instanceof ViewGroup ? (ViewGroup) r : null;
    }

    @Override protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (!row.isEmpty() && going == null) {
            goOnTop();
            change(new ArrayList<AnyButton>());
        }
    }

    /** The buttons go in front of whatever comes over them, as they would on a page without any. */
    private void goOnTop() {
        if (going != null || window == null || !window.isAttachedToWindow() || glass.covered()) return;
        going = new Last();
        invalidate();
    }

    /** Draws the buttons over the whole window until they are gone. */
    private final class Last extends Drawable implements Choreographer.FrameCallback {
        private final int[] at = new int[2];
        private long before;
        private float t;

        Last() {
            getLocationInWindow(at);
            setBounds(0, 0, window.getWidth(), window.getHeight());
            window.getOverlay().add(this);
            Choreographer.getInstance().postFrameCallback(this);
        }

        @Override public void doFrame(long now) {
            float dt = before == 0 ? 1f / 120f : Math.max(0f, Math.min(1f / 30f, (now - before) / 1e9f));
            before = now;
            t += dt;
            AnyBar.this.step(dt);
            invalidateSelf();
            if (t < 0.4f && (main.seen.x > 0.004f || end.seen.x > 0.004f || back.seen.x > 0.004f)) {
                Choreographer.getInstance().postFrameCallback(this);
                return;
            }
            window.getOverlay().remove(this);
            going = null;
            AnyBar.this.invalidate();
            glass.kick();
        }

        @Override public void draw(Canvas c) {
            if (!c.isHardwareAccelerated()) return;
            c.save();
            c.translate(at[0], at[1]);
            paint(c);
            c.restore();
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    /** Where a button lies once its page has come to rest. Pages slide in, and the glass doesn't slide with them. */
    private boolean find(AnyButton b) {
        View v = b.mark;
        if (v == null || !v.isAttachedToWindow() || v.getWidth() == 0 || !v.isShown()) return false;
        float x = v.getWidth() / 2f, y = v.getHeight() / 2f;
        View c = v;
        while (c != glass.page) {
            x += c.getLeft();
            y += c.getTop();
            ViewParent p = c.getParent();
            if (!(p instanceof View)) return false;
            c = (View) p;
            x -= c.getScrollX();
            y -= c.getScrollY();
        }
        b.x = x + c.getLeft();
        b.y = y + c.getTop();
        WindowInsets i = getRootWindowInsets();
        Insets in = i == null ? Insets.NONE : i.getInsets(WindowInsets.Type.statusBars() | WindowInsets.Type.displayCutout());
        return b.y > in.top - 24f * dp && b.y < in.top + 72f * dp;
    }

    /** Whether a button may still come to where the glass is. Until that is clear, it isn't to be seen at all. */
    private boolean settle(AnyButton b) {
        long t = SystemClock.uptimeMillis();
        if (b.born == 0) b.born = t;
        boolean below = b.mark != null && b.mark.getWidth() > 0 && b.mark.isShown() && b.y > 160f * dp;
        if (!below && t - b.born < FRESH) return true;
        b.fresh = false;
        b.show();
        return false;
    }

    /** The Compose view that a button belongs to. */
    private static View host(AnyButton b) {
        View v = b.mark;
        for (int i = 0; i < 3 && v.getParent() instanceof View; i++) v = (View) v.getParent();
        return v;
    }

    private boolean leading(AnyButton b) {
        return b.x < getWidth() * 0.35f;
    }

    private void change(List<AnyButton> to) {
        // A new page lays itself out a few times. While its buttons are hardly there, they go straight to their place.
        boolean first = main.seen.x < 0.35f && end.seen.x < 0.35f;
        boolean firstBack = back.seen.x < 0.35f;
        for (AnyButton b : row) if (!to.contains(b)) {
            b.seen.go(0f, 25f, 1f, 0f);
            if (!leaving.contains(b)) leaving.add(b);
            if (b == held) letGo(false);
        }
        for (AnyButton b : to) {
            leaving.remove(b);
            if (!row.contains(b)) b.seen.snap(0f);
            b.seen.go(1f, 27f, 1f, first ? 0f : 0.04f);
        }
        row = to;

        List<AnyButton> some = new ArrayList<>();
        AnyButton lead = null;
        for (AnyButton b : to) {
            if (leading(b) && lead == null) lead = b;
            else some.add(b);
        }
        int n = some.size();
        float at = getWidth() - EDGE * dp, size = SIZE * dp;
        if (n > 0) {
            joined = n > 1 && lead == null;
            mains = joined ? n : n - 1;
            float y = some.get(n - 1).y;
            end.go(at - size / 2f, y, size, first);
            float r = joined || n == 1 ? at : at - size - GAP * dp;
            int icons = Math.max(1, mains);
            float w = icons == 1 ? size : (2f * INSET + STEP * (icons - 1)) * dp;
            main.go(r - w / 2f, y, w, first);
            for (int i = 0; i < n; i++) {
                AnyButton b = some.get(i);
                boolean alone = !joined && i == n - 1;
                b.on = alone ? end : main;
                b.off = alone || icons == 1 ? 0f : (INSET + STEP * i) * dp - w / 2f;
            }
        }
        if (lead != null) {
            back.go((EDGE + SIZE / 2f) * dp, lead.y, size, firstBack);
            lead.on = back;
            lead.off = 0f;
        }
        boolean ready = n == 1 && some.get(0).kind == AnyButton.DONE;
        for (Shape s : new Shape[]{main, end}) {
            if (first) s.dye.snap(ready ? 1f : 0f);
            else if (n > 0) s.dye.go(ready ? 1f : 0f, 24f, 1f, 0f);
        }
        end.seen.go(n > 0 ? 1f : 0f, 24f, 1f, 0f);
        main.seen.go(n > 0 ? 1f : 0f, 24f, 1f, 0f);
        back.seen.go(lead != null ? 1f : 0f, 24f, 1f, 0f);
        if (!first && n > 0) {
            flow.snap(1f);
            flow.go(0f, 19f, 1f, 0f);
        }
        glass.kick();
        invalidate();
    }

    /** The same buttons as before, though the page may have scrolled them. */
    private void follow() {
        for (AnyButton b : row) {
            if (b.on == null) continue;
            float d = b.y - b.on.y.to;
            if (d == 0f) continue;
            b.on.y.x += d;
            b.on.y.to += d;
            invalidate();
        }
        // The one of the two that has no icons of its own goes along.
        if (joined) along(end, main);
        else if (mains == 0) along(main, end);
    }

    private static void along(Shape s, Shape with) {
        s.y.x += with.y.to - s.y.to;
        s.y.to = with.y.to;
    }

    /** White icons lie on dark glass and black ones on light glass, whatever the phone's theme. */
    private void look() {
        material.backdrop = glass.material.backdrop;
        AnyButton tells = null;
        for (AnyButton b : row) if (!b.whole) tells = b;
        if (tells == null) return;
        float to = Color.luminance(tells.tint) > 0.4f ? 1f : 0f;
        if (dark.to == to) return;
        if (main.seen.x < 0.02f && back.seen.x < 0.02f) dark.snap(to);
        else dark.go(to, 18f, 1f, 0f);
        glass.kick();
        invalidate();
    }

    // ---- Motion

    private boolean step(float dt) {
        float e = 0.05f * dp;
        boolean on = back.step(dt, e) | main.step(dt, e) | end.step(dt, e) | flow.step(dt, 0.004f) | dark.step(dt, 0.01f);
        on |= press.step(dt, 0.004f) | glow.step(dt, 0.004f) | pullX.step(dt, e) | pullY.step(dt, e);
        for (AnyButton b : row) on |= b.seen.step(dt, 0.004f);
        for (int i = leaving.size() - 1; i >= 0; i--) {
            on |= leaving.get(i).seen.step(dt, 0.004f);
            if (leaving.get(i).seen.x <= 0.004f) leaving.remove(i);
        }
        if (on) invalidate();
        return on || emptyAt != 0 && !row.isEmpty();
    }

    // ---- Drawing

    private void rect(Shape s, RectF r) {
        float more = 2.5f * dp * flow.x, px = 0f, py = 0f;
        // The two on the right can be one glass, and then a finger moves both.
        if (s == pressed || pressed != null && (joined || mains == 0) && s != back && pressed != back) {
            more += SWELL * dp * press.x;
            px = pullX.x;
            py = pullY.x;
        }
        // iOS lets a button grow a little while it goes, and shrink into place while it comes.
        float small = 1f + 0.11f * (1f - Math.max(0f, Math.min(1f, s.seen.x)));
        float w = Math.max(1f, s.w.x * small / 2f + more), h = SIZE * dp * small / 2f + more;
        w += 0.12f * Math.abs(px);
        h = Math.max(1f, h - 0.08f * Math.abs(px));
        r.set(s.x.x + px - w, s.y.x + py - h, s.x.x + px + w, s.y.x + py + h);
    }

    private AnyMaterial.Light lit(Shape s, AnyMaterial.Light l, float x, float y) {
        l.at(fingerX - x, fingerY - y);
        shine(l, s == pressed ? glow.x : 0f, material.dark);
        return l;
    }

    /** The light of a finger that rests on a button. On dark glass it goes up to white. */
    static void shine(AnyMaterial.Light l, float amount, float dark) {
        amount = Math.max(0f, amount);
        l.all = amount * AnyMaterial.mix(0.10f, 0.9f, dark);
        l.spot = amount * AnyMaterial.mix(0.35f, 3.1f, dark);
        l.reach = 38f;
    }

    @Override protected void onDraw(Canvas c) {
        if (c.isHardwareAccelerated() && !glass.covered() && going == null) paint(c);
    }

    private void paint(Canvas c) {
        material.dark = dark.x;
        if (back.seen.x > 0.004f && away != back) {
            rect(back, a);
            pane(c, left, a, null, 0f, back, back, back.seen.x);
        }
        float seen = Math.max(main.seen.x, end.seen.x);
        boolean noEnd = away == end, noMain = away == main || noEnd && mains == 0;
        if (seen > 0.004f && !(noEnd && noMain) && !(noMain && (joined || mains == 0))) {
            rect(main, a);
            rect(end, b);
            // They reach out for each other, but not while one lies in the other, or that end would swell.
            float apart = Math.abs(b.right - a.right) / (24f * dp);
            float melt = (10f + 26f * flow.x) * dp * Math.min(1f, apart);
            boolean one = noEnd || noMain || melt < 0.5f * dp;
            // A finger on glass that is still one with its neighbour lights both.
            Shape both = apart < 0.9f && (pressed == main || pressed == end) ? pressed : null;
            boolean wide = noEnd || !noMain && a.width() >= b.width();
            if (one) pane(c, right, wide ? a : b, null, 0f, both != null ? both : wide ? main : end, end, seen);
            else pane(c, right, a, b, melt, both != null ? both : main, both != null ? both : end, seen);
        }
        // Without their glass, which a menu has, they would hang in the air.
        for (AnyButton b : leaving) if (away == null || (b.on == back) != (away == back)) icon(c, b);
        for (AnyButton b : row) if (b.on != null && b.on != away) icon(c, b);
    }

    private void pane(Canvas c, AnyMaterial.Pane p, RectF one, RectF two, float melt, Shape s, Shape t, float seen) {
        tmp.set(one);
        if (two != null) tmp.union(two);
        tmp.inset(-SHADOW * dp, -SHADOW * dp);
        int x = (int) Math.floor(Math.max(0f, tmp.left)), y = (int) Math.floor(Math.max(0f, tmp.top));
        int w = (int) Math.ceil(Math.min(getWidth(), tmp.right)) - x, h = (int) Math.ceil(Math.min(getHeight(), tmp.bottom)) - y;
        if (w <= 0 || h <= 0) return;
        one.offset(-x, -y);
        if (two != null) two.offset(-x, -y);
        int done = AnyGlass.blend(DONE_LIGHT, DONE_DARK, material.dark);
        p.dye(done, s.dye.x, done, t.dye.x);
        p.record(w, h, x, y, null, null, 0f);
        p.set(one, 9999f, two, melt, null, 0f, lit(s, lightA, x, y), lit(t, lightB, x, y), Math.min(1f, seen));
        c.save();
        c.translate(x, y);
        c.drawRenderNode(p.node);
        c.restore();
    }

    private void icon(Canvas c, AnyButton b) {
        if (b.on == null) return;
        float px = b.on == pressed ? pullX.x : 0f, py = b.on == pressed ? pullY.x : 0f;
        icon(c, b, b.on.x.x + b.off + px, b.on.y.x + py, dp);
    }

    /** An icon comes out of a blur and goes back into it. */
    static void icon(Canvas c, AnyButton b, float x, float y, float dp) {
        float seen = Math.max(0f, Math.min(1f, b.seen.x));
        if (seen <= 0.004f) return;
        int m = (int) (20 * dp), w = b.width() + 2 * m, h = b.height() + 2 * m;
        RenderNode n = b.shown;
        n.setPosition(0, 0, w, h);
        RecordingCanvas r = n.beginRecording();
        r.translate(w / 2f, h / 2f);
        b.paint(r, dp);
        n.endRecording();
        float s = 6.5f * (1f - seen);
        n.setRenderEffect(s > 0.25f ? AnyMaterial.blur(s * dp) : null);
        n.setAlpha(seen);
        c.save();
        c.translate(x - w / 2f, y - h / 2f);
        c.drawRenderNode(n);
        c.restore();
    }

    // ---- Fingers

    private AnyButton at(float x, float y) {
        AnyButton best = null;
        float near = Float.MAX_VALUE;
        for (AnyButton b : row) {
            if (b.on == null || b.on.seen.to == 0f || Math.abs(y - b.on.y.to) > 32f * dp) continue;
            float d = Math.abs(x - b.on.x.to - b.off);
            if (d < near) {
                near = d;
                best = b;
            }
        }
        return near < 30f * dp || best != null && best.on != back && x > best.on.x.to + best.off ? best : null;
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        float x = e.getX(), y = e.getY();
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                AnyButton b = at(x, y);
                if (b == null) return false;
                held = b;
                pressed = b.on;
                inside = true;
                done = false;
                downX = fingerX = x;
                downY = fingerY = y;
                press.go(1f, 42f, 0.8f, 0f);
                glow.go(1f, 46f, 1f, 0f);
                AnyMenu.anchor(new Grip(b.on));
                if (b.kind == AnyButton.MORE) postDelayed(hold, HOLD);
                glass.kick();
                return true;
            }
            case MotionEvent.ACTION_MOVE: {
                if (held == null) return true;
                fingerX = x;
                fingerY = y;
                pullX.go(lean(x - downX), 40f, 1f, 0f);
                pullY.go(lean(y - downY), 40f, 1f, 0f);
                float half = held.on.w.to / 2f + 24f * dp;
                boolean in = Math.abs(x - held.on.x.to) < half && Math.abs(y - held.on.y.to) < 50f * dp;
                if (in != inside) {
                    inside = in;
                    press.go(in ? 1f : 0f, 26f, 1f, 0f);
                    glow.go(in ? 1f : 0f, 20f, 1f, 0f);
                }
                glass.kick();
                invalidate();
                return true;
            }
            case MotionEvent.ACTION_UP:
                if (held != null && inside && !done) tap();
                letGo(true);
                return true;
            case MotionEvent.ACTION_CANCEL:
                letGo(true);
                return true;
            default:
                return true;
        }
    }

    private float lean(float d) {
        return Math.signum(d) * 9f * dp * (1f - (float) Math.exp(-Math.abs(d) / (90f * dp)));
    }

    private void letGo(boolean slowly) {
        removeCallbacks(hold);
        held = null;
        press.go(0f, 21f, 0.7f, 0f);
        // The light drops at once and then lingers.
        glow.v = Math.min(glow.v, -8f * glow.x);
        glow.go(0f, slowly ? 6f : 30f, 1f, 0f);
        pullX.go(0f, 21f, 0.5f, 0f);
        pullY.go(0f, 21f, 0.5f, 0f);
        glass.kick();
    }

    private void tap() {
        AnyButton b = held;
        done = true;
        removeCallbacks(hold);
        if (b == null || AnyMenu.leaving()) return;
        if (b.kind == AnyButton.MORE) {
            long t = SystemClock.uptimeMillis();
            if (tapped != 0 && t - tapped < BUSY) return;
            tapped = t;
        }
        b.invoke();
    }

    /** What lies over the page at [x, y]. The app puts some of its screens over all of this. */
    private List<View> over(float x, float y) {
        List<View> all = new ArrayList<>();
        View v = this;
        while (v.getParent() instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v.getParent();
            for (int i = g.indexOfChild(v) + 1; i < g.getChildCount(); i++) paints(g.getChildAt(i), x, y, all);
            x += g.getLeft() - g.getScrollX();
            y += g.getTop() - g.getScrollY();
            v = g;
        }
        return all;
    }

    private static void paints(View v, float x, float y, List<View> all) {
        x -= v.getLeft();
        y -= v.getTop();
        if (v.getVisibility() != VISIBLE || v.getAlpha() < 0.5f || x < 0 || y < 0 || x >= v.getWidth() || y >= v.getHeight()) return;
        Drawable d = v.getBackground();
        if (d instanceof ColorDrawable && Color.alpha(((ColorDrawable) d).getColor()) == 255 || v.getClass().getName().endsWith("ComposeView")) {
            all.add(v);
        } else if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) paints(g.getChildAt(i), x, y, all);
        }
    }

    /** The glass of a ⋮ button, for a menu that opens without a finger on it. */
    AnyMenu.Anchor more() {
        for (AnyButton b : row) if (b.kind == AnyButton.MORE && b.on != null) return new Grip(b.on);
        return null;
    }

    // ---- Menus

    /** The glass that a menu grows out of, with every icon in it. */
    private final class Grip extends AnyMenu.Anchor {
        private Shape s;
        private final List<AnyButton> icons = new ArrayList<>();
        /** What lay over the button when it was tapped. The app keeps an empty layer for dialogs there. */
        private final List<View> clear;

        Grip(Shape s) {
            this.s = s;
            read(held);
            clear = over(x, y);
        }

        private void read(AnyButton own) {
            icons.clear();
            for (AnyButton b : row) if (b.on == s) icons.add(b);
            for (AnyButton b : icons) if (own == null || own.on != s || held == null && b.kind == AnyButton.MORE) own = b;
            x = s.x.to + (own == null || own.on != s ? 0f : own.off);
            y = s.y.to;
            middle = s.x.to;
            width = s.w.to;
        }

        /** An option can change the buttons, and then the menu goes back into the ones that are there now. */
        @Override boolean find() {
            Shape now = s == back ? back : joined || s == main && mains > 0 ? main : end;
            if (now != s) {
                if (away == s && taker == this) away = now;
                s = now;
            }
            read(null);
            return s.seen.to > 0f && clear.containsAll(over(x, y));
        }

        @Override float swell() {
            return s == pressed ? 2f * SWELL * dp * Math.max(0f, press.x) : 0f;
        }

        @Override float glow() {
            return s == pressed ? Math.max(0f, glow.x) : 0f;
        }

        @Override float dye() {
            return s.dye.x;
        }

        @Override int colour() {
            return AnyGlass.blend(DONE_LIGHT, DONE_DARK, dark.x);
        }

        @Override void draw(Canvas c, float x, float y, float spread) {
            for (AnyButton b : icons) icon(c, b, x + b.off * spread, y, dp);
        }

        @Override void hide(boolean on) {
            if (on) {
                away = s;
                taker = this;
                tapped = 0;
                letGo(false);
                press.snap(0f);
                glow.snap(0f);
                pullX.snap(0f);
                pullY.snap(0f);
            } else if (taker == this) {
                away = null;
                taker = null;
            }
            invalidate();
        }
    }
}
