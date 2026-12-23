
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/** A cover or a song grows a little under a finger that stays, until its menu opens. That is how iOS announces one. */
final class AnyHold implements Choreographer.FrameCallback {
    /** How much it grows, and how fast it gets there. */
    private static final float MORE = 0.085f;
    private static final float PACE = 0.25f;
    /** A finger that scrolls or taps is gone or away by then. */
    private static final float WAIT = 0.07f;
    /** Smaller things than this are buttons. */
    private static final float SMALLEST = 72f;

    /** From here on it was a long press, in seconds, and this many milliseconds later its menu can still come. */
    private static final float LONG = 0.35f;
    private static final long LATE = 5000;

    private static AnyHold now;
    private static WeakReference<View> left = new WeakReference<>(null);
    private static long leftAt;

    final View view;
    /** What lies on the cover, such as the date of a concert, and where. It goes wherever the cover goes. */
    private final List<View> on = new ArrayList<>();
    private final List<float[]> at = new ArrayList<>();
    private float alpha = 1f;
    private float size = 1f;
    private boolean hidden;
    private boolean taken;
    /** Where the cover may grow over what lies around it. In its own place, its row would cut it off. */
    private ViewGroup host;
    private Grown grown;
    private final float startX;
    private final float startY;
    private final AnySpring back = new AnySpring(1f);
    private boolean going = true;
    private boolean over;
    private float t;
    private long last;

    private AnyHold(View v, float x, float y) {
        view = v;
        startX = x;
        startY = y;
        collect();
    }

    /** A cover that says nothing of its own about being held. */
    static AnyHold of(View v) {
        AnyHold h = new AnyHold(v, 0f, 0f);
        h.going = false;
        h.over = true;
        return h;
    }

    private void collect() {
        float left = view.getLeft(), top = view.getTop();
        View v = view;
        for (int up = 0; up < 3 && v.getParent() instanceof ViewGroup; up++) {
            ViewGroup g = (ViewGroup) v.getParent();
            for (int i = g.indexOfChild(v) + 1; i < g.getChildCount(); i++) {
                View s = g.getChildAt(i);
                if (s.getVisibility() != View.VISIBLE || s.getWidth() == 0 || s.getHeight() == 0) continue;
                float x = s.getLeft() - left, y = s.getTop() - top;
                if (x < 0f || y < 0f || x + s.getWidth() > view.getWidth() || y + s.getHeight() > view.getHeight()) continue;
                on.add(s);
                at.add(new float[]{x, y, s.getAlpha()});
            }
            left += g.getLeft();
            top += g.getTop();
            v = g;
        }
    }

    /** The whole page that [v] lies on, or null. */
    static ViewGroup page(View v) {
        AnyGlass g = AnyGlass.live();
        if (g == null || !g.holds(v)) return null;
        while (v.getParent() != g.page) v = (View) v.getParent();
        return v instanceof ViewGroup ? (ViewGroup) v : null;
    }

    private void size(float s) {
        size = s;
        if (grown == null && s != 1f && !hidden) {
            host = page(view);
            if (host != null) {
                grown = new Grown();
                hide();
            }
        }
        if (grown != null) {
            grown.invalidateSelf();
            return;
        }
        if (host != null) return;
        view.setScaleX(s);
        view.setScaleY(s);
        for (int i = 0; i < on.size(); i++) {
            View v = on.get(i);
            v.setPivotX(view.getWidth() / 2f - at.get(i)[0]);
            v.setPivotY(view.getHeight() / 2f - at.get(i)[1]);
            v.setScaleX(s);
            v.setScaleY(s);
        }
    }

    /** Where the cover is now and how big, in its window. */
    void where(RectF r) {
        int[] a = new int[2];
        view.getLocationInWindow(a);
        r.set(a[0], a[1], a[0] + view.getWidth() * view.getScaleX(), a[1] + view.getHeight() * view.getScaleY());
        if (grown != null) r.inset((1f - size) * view.getWidth() / 2f, (1f - size) * view.getHeight() / 2f);
    }

    /** Takes the cover off the page, for something else to draw it. */
    void hide() {
        if (hidden) return;
        hidden = true;
        alpha = view.getAlpha();
        view.setAlpha(0f);
        for (View v : on) v.setAlpha(0f);
    }

    void show() {
        if (!hidden) return;
        hidden = false;
        view.setAlpha(alpha);
        for (int i = 0; i < on.size(); i++) on.get(i).setAlpha(at.get(i)[2]);
    }

    /** The cover, drawn by the page under the bars. */
    private final class Grown extends Drawable {
        private final RectF r = new RectF();
        private final int[] a = new int[2];
        private final Path shape = new Path();

        Grown() {
            setBounds(0, 0, host.getWidth(), host.getHeight());
            host.getOverlay().add(this);
        }

        @Override public void draw(Canvas c) {
            where(r);
            host.getLocationInWindow(a);
            c.save();
            c.translate(r.left - a[0], r.top - a[1]);
            c.scale(size, size);
            // The view's own outline doesn't count when something else draws it.
            float round = AnyLift.COVER * view.getResources().getDisplayMetrics().density;
            shape.rewind();
            shape.addRoundRect(0f, 0f, view.getWidth(), view.getHeight(), round, round, Path.Direction.CW);
            c.clipPath(shape);
            AnyHold.this.draw(c);
            c.restore();
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    void draw(Canvas c) {
        view.draw(c);
        for (int i = 0; i < on.size(); i++) {
            c.save();
            c.translate(at.get(i)[0], at.get(i)[1]);
            on.get(i).draw(c);
            c.restore();
        }
    }

    static void touch(MotionEvent e, View root) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            if (now != null) now.end();
            View v = at(root, e.getX(), e.getY());
            now = v == null || !ValueAnimator.areAnimatorsEnabled() ? null : new AnyHold(v, e.getX(), e.getY());
            if (now != null) Choreographer.getInstance().postFrameCallback(now);
        } else if (now != null && now.going) {
            float slop = ViewConfiguration.get(root.getContext()).getScaledTouchSlop();
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL
                || Math.hypot(e.getX() - now.startX, e.getY() - now.startY) > slop) now.letGo();
        }
    }

    /** What is being held, for the menu that opens from it. It stays as big as it is until [end]. */
    static AnyHold take() {
        AnyHold h = now;
        if (h == null || !h.going && h.t < LONG) {
            // The app can be so late that the finger is gone and the cover small again.
            View v = SystemClock.uptimeMillis() - leftAt < LATE ? left.get() : null;
            return v == null || !v.isAttachedToWindow() ? null : of(v);
        }
        if (!h.view.isAttachedToWindow()) return null;
        h.going = false;
        h.over = true;
        return h;
    }

    private void letGo() {
        going = false;
        if (t >= LONG) {
            left = new WeakReference<>(view);
            leftAt = SystemClock.uptimeMillis();
        }
        back.snap(size);
        back.go(1f, 25f, 1f, 0f);
    }

    /** Leaves the cover away once it doesn't grow any more. A menu has it, until [show]. */
    void give() {
        hide();
        taken = true;
        end();
    }

    void end() {
        going = false;
        over = true;
        if (grown != null) {
            host.getOverlay().remove(grown);
            grown = null;
            if (!taken) show();
        }
        size(1f);
        for (View v : on) v.resetPivot();
        if (now == this) now = null;
    }

    @Override public void doFrame(long at) {
        if (over) return;
        float dt = last == 0 ? 0f : Math.min(0.05f, (at - last) / 1e9f);
        last = at;
        if (going) {
            t += dt;
            float s = t < WAIT ? 1f : 1f + MORE * (1f - (float) Math.exp(-(t - WAIT) / PACE));
            size(s);
        } else {
            boolean on = back.step(dt, 0.0005f);
            size(back.x);
            if (!on) {
                end();
                return;
            }
        }
        Choreographer.getInstance().postFrameCallback(this);
    }

    /** The innermost thing at [x, y] that has a long press, if it is a cover or a row and nothing in it is a button. */
    private static View at(View root, float x, float y) {
        View v = AnyMenu.under(root, x, y);
        float dp = root.getResources().getDisplayMetrics().density;
        for (; v != null; v = parent(v)) {
            if (v.getWidth() < SMALLEST * dp && v.getHeight() < SMALLEST * dp) return null;
            if (v.isLongClickable()) break;
        }
        return v == null || v.getHeight() > root.getHeight() * 0.6f || v.getScaleX() != 1f ? null : v;
    }

    private static View parent(View v) {
        ViewParent p = v.getParent();
        return p instanceof ViewGroup ? (View) p : null;
    }
}
