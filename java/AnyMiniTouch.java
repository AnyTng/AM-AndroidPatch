
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.TextView;

/** Lights the mini player up under the finger, and slides to the track beside this one. */
final class AnyMiniTouch implements View.OnTouchListener {
    private static final int IDLE = 0;
    private static final int LEAVING = 1;
    private static final int ARRIVED = 2;

    private final AnyGlass g;
    private final TextPaint paint = new TextPaint();
    private VelocityTracker velocity;
    private float downX;
    private float downY;
    private boolean swiping;
    private int state = IDLE;
    private int side;
    private CharSequence[] names;
    private String left = "";
    private long since;

    AnyMiniTouch(AnyGlass g) {
        this.g = g;
    }

    void on(View content) {
        content.setOnTouchListener(this);
        reset();
    }

    @Override public boolean onTouch(View v, MotionEvent e) {
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                if (velocity != null) velocity.recycle();
                velocity = VelocityTracker.obtain();
                track(e);
                downX = e.getRawX();
                downY = e.getRawY();
                swiping = false;
                g.pressX = e.getX();
                if (!g.onPlay(e.getX(), e.getY())) g.press.go(1f, 24f, 0.7f, 0f);
                g.lamp.gather(g.press.x);
                g.kick();
                return false;
            case MotionEvent.ACTION_MOVE: {
                if (velocity == null) return false;
                track(e);
                float dx = e.getRawX() - downX;
                float dy = e.getRawY() - downY;
                g.pressX = e.getX();
                int slop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
                if (!swiping) {
                    if (state != IDLE || Math.abs(dx) < slop || Math.abs(dx) < Math.abs(dy) * 1.2f) return false;
                    swiping = true;
                    v.getParent().requestDisallowInterceptTouchEvent(true);
                    MotionEvent c = MotionEvent.obtain(e);
                    c.setAction(MotionEvent.ACTION_CANCEL);
                    v.onTouchEvent(c);
                    c.recycle();
                    downX += Math.signum(dx) * slop;
                    dx = e.getRawX() - downX;
                    side = 0;
                }
                int want = dx < 0 ? 1 : -1;
                if (want != side) {
                    side = want;
                    names = side > 0 ? g.nextNames() : null;
                }
                float by = side > 0 && names == null ? dx * 0.25f : dx;
                g.text.snap(by);
                g.kick();
                return true;
            }
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL: {
                boolean was = swiping;
                swiping = false;
                if (was) {
                    velocity.computeCurrentVelocity(1000);
                    float vx = velocity.getXVelocity();
                    float at = g.text.x;
                    boolean far = Math.abs(at) > g.wordsWidth() * 0.4f || Math.abs(vx) > 420 * g.dp && Math.signum(vx) == Math.signum(at);
                    if (e.getActionMasked() == MotionEvent.ACTION_UP && (names != null || side < 0) && far) {
                        state = LEAVING;
                        left = String.valueOf(g.title.getText());
                        g.text.go(-side * reach(), 15f, 1f, 0f);
                        g.text.v = vx;
                    } else {
                        g.text.go(0f, 20f, 0.9f, 0f);
                    }
                }
                if (velocity != null) velocity.recycle();
                velocity = null;
                g.kick();
                return was;
            }
            default:
                return swiping;
        }
    }

    private void track(MotionEvent e) {
        MotionEvent c = MotionEvent.obtain(e);
        c.offsetLocation(e.getRawX() - e.getX(), 0f);
        velocity.addMovement(c);
        c.recycle();
    }

    private float reach() {
        return g.wordsWidth() + 24 * g.dp;
    }

    boolean waiting() {
        return state != IDLE;
    }

    /** The app names the new track a moment later. Until it does, the name that slid in stays. */
    void frame() {
        if (state == LEAVING && Math.abs(g.text.x - g.text.to) < 2 * g.dp) {
            state = ARRIVED;
            since = System.nanoTime();
            g.hideWords(true);
            g.skip(side);
        } else if (state == ARRIVED) {
            boolean named = !String.valueOf(g.title.getText()).equals(left);
            if (!named && System.nanoTime() - since < 1200000000L) return;
            boolean back = names == null;
            float from = side * reach();
            reset();
            if (back) {
                g.text.snap(from);
                g.text.go(0f, 17f, 1f, 0f);
            }
        }
    }

    private void reset() {
        state = IDLE;
        names = null;
        side = 0;
        g.text.snap(0f);
        g.hideWords(false);
    }

    void draw(Canvas c, RectF r) {
        if (names == null || g.title == null || g.text.x == 0f) return;
        float from = r.left + g.wordsLeft();
        float width = g.wordsWidth();
        float x = from + (state == ARRIVED ? 0f : g.text.x + side * reach());
        c.save();
        c.clipRect(from, r.top, from + width, r.bottom);
        line(c, g.title, names[0], x, from + width, r);
        line(c, g.artist, names[1], x, from + width, r);
        c.restore();
    }

    private void line(Canvas c, TextView t, CharSequence s, float x, float end, RectF r) {
        if (t == null || t.getLayout() == null) return;
        paint.set(t.getPaint());
        int color = t.getCurrentTextColor();
        paint.setColor(color);
        float fade = 18 * g.dp;
        paint.setShader(new LinearGradient(end - fade, 0f, end, 0f, color, color & 0xFFFFFF, Shader.TileMode.CLAMP));
        View box = (View) t.getParent();
        float y = r.centerY() - box.getHeight() / 2f + t.getTop() + t.getBaseline();
        c.drawText(s.toString(), x, y, paint);
        paint.setShader(null);
    }
}
