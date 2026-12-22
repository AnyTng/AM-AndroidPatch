
import android.animation.ValueAnimator;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;

/** A cover or a song grows a little under a finger that stays, until its menu opens. That is how iOS announces one. */
final class AnyHold implements Choreographer.FrameCallback {
    /** How much it grows, and how fast it gets there. */
    private static final float MORE = 0.085f;
    private static final float PACE = 0.25f;
    /** A finger that scrolls or taps is gone or away by then. */
    private static final float WAIT = 0.07f;
    /** Smaller things than this are buttons. */
    private static final float SMALLEST = 72f;

    private static AnyHold now;

    final View view;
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
        Choreographer.getInstance().postFrameCallback(this);
    }

    static void touch(MotionEvent e, View root) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            if (now != null) now.end();
            View v = at(root, e.getX(), e.getY());
            now = v == null || !ValueAnimator.areAnimatorsEnabled() ? null : new AnyHold(v, e.getX(), e.getY());
        } else if (now != null && now.going) {
            float slop = ViewConfiguration.get(root.getContext()).getScaledTouchSlop();
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL
                || Math.hypot(e.getX() - now.startX, e.getY() - now.startY) > slop) now.letGo();
        }
    }

    /** What is being held, for the menu that opens from it. It stays as big as it is until [end]. */
    static AnyHold take() {
        AnyHold h = now;
        if (h == null || !h.going || !h.view.isAttachedToWindow()) return null;
        h.going = false;
        h.over = true;
        return h;
    }

    private void letGo() {
        going = false;
        back.snap(view.getScaleX());
        back.go(1f, 25f, 1f, 0f);
    }

    void end() {
        going = false;
        over = true;
        view.setScaleX(1f);
        view.setScaleY(1f);
        if (now == this) now = null;
    }

    @Override public void doFrame(long at) {
        if (over) return;
        float dt = last == 0 ? 0f : Math.min(0.05f, (at - last) / 1e9f);
        last = at;
        if (going) {
            t += dt;
            float s = t < WAIT ? 1f : 1f + MORE * (1f - (float) Math.exp(-(t - WAIT) / PACE));
            view.setScaleX(s);
            view.setScaleY(s);
        } else {
            boolean on = back.step(dt, 0.0005f);
            view.setScaleX(back.x);
            view.setScaleY(back.x);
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
