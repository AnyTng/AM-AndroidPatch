/**
 * The way a menu comes out of its button and goes back into it, measured from iOS 26. Two shapes melt into one: the
 * menu itself, and what is left of the button. Lengths are in pixels, and [dp] turns the measured ones into them.
 */
final class AnyDrop {
    /** The button's side on iOS. The glass starts and ends as a circle of this size. */
    static final float BUTTON = 44f;
    /** How blurred the page is behind a menu, as the standard deviation in dp. */
    static final float HAZE = 5.5f;
    /** The corner a menu comes to rest with. */
    static final float CORNER = 28f;

    private final float dp;
    /** The middle of the button. */
    float bx;
    float by;
    /** The glass the button lies in: the middle of it and its width. It may hold other buttons too. */
    float gx;
    float gw;
    private final AnySpring mid = new AnySpring(0f);
    /** Since when the page has no button there any more, or -1. The glass then goes out where it is. */
    private float lost = -1f;
    /** How much bigger a finger has made that glass. */
    float swell;
    /** The button has glass of its own, which is there before the menu and after it. */
    boolean glazed;
    /** Where the menu comes to rest: its middle and its size. */
    float mx;
    float my;
    float mw;
    float mh;

    // The menu's shape as it is now
    final AnySpring x = new AnySpring(0f);
    final AnySpring y = new AnySpring(0f);
    final AnySpring w = new AnySpring(0f);
    final AnySpring h = new AnySpring(0f);
    final AnySpring r = new AnySpring(0f);
    /** The rows inside move by themselves, a little ahead of the glass. */
    final AnySpring scale = new AnySpring(1f);
    final AnySpring rowsY = new AnySpring(0f);
    // The button's own glass
    private final AnySpring size = new AnySpring(0f);
    private final AnySpring lift = new AnySpring(0f);
    private final AnySpring side = new AnySpring(0f);
    /** What the button's glass has in width over its height. */
    private final AnySpring span = new AnySpring(0f);

    /** The button has no glass of its own, so nothing melts: clear glass comes up where it was and takes on colour. */
    boolean plain;
    boolean closing;
    /** Seconds since the menu started to open or to close. */
    float t;

    AnyDrop(float dp) {
        this.dp = dp;
    }

    void place(float bx, float by, float left, float top, float right, float bottom) {
        this.bx = bx;
        this.by = by;
        mx = (left + right) / 2f;
        my = (top + bottom) / 2f;
        mw = right - left;
        mh = bottom - top;
        if (!glazed) {
            gx = bx;
            gw = BUTTON * dp;
        }
    }

    /** iOS moves a short menu a little differently from a long one. Between 147 and 441 dp the two mix. */
    private float tall() {
        return clamp((mh / dp - 147f) / 294f);
    }

    void open() {
        t = 0f;
        closing = false;
        x.snap(bx);
        y.snap(by);
        w.snap(18.7f * dp);
        h.snap(18.7f * dp);
        r.snap(178f * dp);
        // The rows come up faster than the glass, grow a little too big, and shrink back while they turn sharp.
        scale.snap(-0.531f);
        scale.v = 33f;
        rowsY.snap(by);
        rowsY.v = mix(10.7f, 20.15f, tall()) * (my - by);
        push();
        mid.snap(gx);
        size.snap(BUTTON * dp + swell);
        size.go(0f, 52f, 1f, 0f);
        span.snap(gw - BUTTON * dp);
        span.go(0f, 52f, 1f, 0f);
        lift.snap(0f);
        side.snap(0f);
        settle();
    }

    /** The speed the glass leaves with. */
    private void push() {
        float k = tall();
        x.v = k * 10.2f * (mx - x.x);
        w.v = k * 8.9f * (mw - w.x);
        y.v = mix(Math.signum(my - by) * 608f * dp * clamp(Math.abs(my - by) / (50f * dp)), 12.2f * (my - y.x), k);
        h.v = k * 2.95f * (mh - h.x);
    }

    /** Goes on from where an earlier menu of the same button is on its way back. */
    void from(AnyDrop o) {
        if (!o.closing || plain && o.t > 0.15f) return;
        x.x = o.x.x;
        y.x = o.y.x;
        w.x = o.width();
        h.x = o.height();
        push();
        x.v += 0.5f * o.x.v;
        r.x = o.corner();
        size.x = o.size.x + swell;
        span.x = Math.max(0f, o.span.x);
        mid.x = o.mid.x;
    }

    /** There is no button left to go back to. */
    void lose() {
        if (!closing || lost >= 0f) return;
        lost = t;
        x.go(x.x, 13f, 1f, 0f);
        y.go(y.x, 13f, 1f, 0f);
        w.go(0.9f * w.x, 13f, 1f, 0f);
        h.go(0.9f * h.x, 13f, 1f, 0f);
        x.v = y.v = w.v = h.v = 0f;
        size.go(0f, 40f, 1f, 0f);
        span.go(0f, 40f, 1f, 0f);
    }

    boolean lost() {
        return lost >= 0f;
    }

    /** The button a closing menu goes back to may have moved, or be another one by now. */
    void aim(float bx, float by, float gx, float gw) {
        if (!closing || lost()) return;
        if (bx != this.bx) x.go(bx, 13.05f, 0.836f, 0f);
        if (by != this.by) y.go(by, 12.86f, 0.666f, 0f);
        if (gx != this.gx) mid.go(gx, 26f, 0.9f, 0f);
        if (gw != this.gw) span.go(gw - BUTTON * dp, 26f, 1f, Math.max(0f, 0.125f - t));
        this.bx = bx;
        this.by = by;
        this.gx = gx;
        this.gw = gw;
    }

    /** Sends everything to its place, also when the menu changes size while it is open. */
    void settle() {
        float k = tall();
        x.go(mx, mix(19f, 16.8f, k), 0.776f, 0f);
        w.go(mw, mix(18.6f, 17.6f, k), 0.767f, 0f);
        y.go(my, mix(19.4f, 20.2f, k), mix(0.555f, 0.64f, k), 0f);
        h.go(mh, mix(24.6f, 17.6f, k), mix(0.80f, 0.709f, k), 0f);
        r.go(CORNER * dp, 14.7f, 0.84f, t == 0f ? 0.05f : 0f);
        scale.go(1f, 18f, 0.874f, 0f);
        rowsY.go(my, 21f, mix(0.59f, 0.714f, k), 0f);
    }

    void close() {
        t = 0f;
        closing = true;
        mid.snap(gx);
        float away = Math.signum(my - by);
        // The menu first swings a little further from the button, as if it took a run-up.
        y.v += away * (554f * dp + 1.675f * mh) * clamp(Math.abs(my - by) / (50f * dp));
        x.go(bx, 13.05f, 0.836f, 0f);
        w.go(12f * dp, 12.8f, 0.727f, 0f);
        y.go(by, 12.86f, 0.666f, 0f);
        h.go(18f * dp, 16f, 0.90f, 0f);
        size.snap(0f);
        size.v = 21.7f * BUTTON * dp;
        size.go(BUTTON * dp, 18.8f, 1f, 0.108f);
        span.snap(0f);
        span.go(gw - BUTTON * dp, 26f, 1f, 0.125f);
        lost = -1f;
        lift.snap(16.5f * dp * away * clamp(Math.abs(my - by) / (50f * dp)));
        lift.v = -21.3f * lift.x;
        lift.go(0f, 13.3f, 0.77f, 0.108f);
        side.snap(16f * dp * Math.signum(mx - bx) * clamp(Math.abs(mx - bx) / (50f * dp)));
        side.go(0f, 16.8f, 0.633f, 0.108f);
    }

    /** False once everything rests. */
    boolean step(float dt) {
        t += dt;
        float eps = 0.05f * dp;
        boolean on = x.step(dt, eps);
        on |= y.step(dt, eps);
        on |= w.step(dt, eps);
        on |= h.step(dt, eps);
        on |= r.step(dt, eps);
        on |= scale.step(dt, 0.0003f);
        on |= rowsY.step(dt, eps);
        on |= size.step(dt, eps);
        on |= lift.step(dt, eps);
        on |= side.step(dt, eps);
        on |= span.step(dt, eps);
        on |= mid.step(dt, eps);
        return on || t < 0.3f;
    }

    // ---- The two shapes

    float width() {
        return Math.max(1f, w.x);
    }

    float height() {
        return Math.max(1f, h.x);
    }

    float corner() {
        float most = Math.min(width(), height()) / 2f;
        if (!closing) return Math.min(r.x, most);
        return Math.min(mix(CORNER, 60f, smooth(0f, 0.087f, t)) * dp, mix(0.946f, 1f, smooth(0.12f, 0.19f, t)) * most);
    }

    float buttonSize() {
        return Math.max(0f, size.x);
    }

    float buttonWidth() {
        return buttonSize() + Math.max(0f, span.x);
    }

    /** On the way out, the menu drags what is left of the button along until it is swallowed. */
    float buttonX() {
        if (!closing) return mix(mid.x, x.x, smooth(0.0135f, 0.1125f, t));
        float aside = clamp(Math.abs(bx - gx) / (57f * dp));
        // Wide glass comes back from the side of the button that was tapped.
        return mid.x + mix(side.x * (plain ? 0.25f : 1f), Math.signum(bx - gx) * 15f * dp * (float) Math.exp(-Math.max(0f, t - 0.15f) / 0.075f), aside);
    }

    /** How far apart the icons in the button's glass lie. */
    float spread() {
        return mix(0.82f, 1f, clamp(buttonWidth() / Math.max(1f, gw)));
    }

    /** What is left of a finger's light. */
    float flash() {
        return closing ? 0f : 1f - smooth(0.01f, 0.10f, t);
    }

    /** From the glass of a button, 0, to the thicker glass of a menu, 1. */
    float thick() {
        if (!glazed) return 1f;
        return closing ? 1f - smooth(0.08f, 0.26f, t) : smooth(0.02f, 0.14f, t);
    }

    float buttonY() {
        if (closing) return by + lift.x * (plain ? 0.4f : 1f);
        float away = Math.signum(my - by), edge = y.x - away * height() / 2f;
        float at = mix(by, edge - away * 14f * dp, smooth(0.0135f, 0.124f, t));
        // A menu that opens far from its button never tears loose from it.
        float reach = edge - away * (buttonSize() / 2f + 0.3f * melt());
        return away < 0f ? Math.min(at, reach) : Math.max(at, reach);
    }

    /** How far the two reach out for each other. 0 means that only the menu's shape counts. */
    float melt() {
        if (plain || lost()) return 0f;
        if (!closing) return 38f * dp * (1f - smooth(0.082f, 0.1535f, t)) * (glazed ? smooth(0f, 0.035f, t) : 1f);
        float k = 73f * dp * smooth(0.0525f, 0.099f, t);
        return t < 0.1575f ? k : k * (float) Math.exp(-(t - 0.1575f) / 0.049f);
    }

    // ---- What is inside

    float rowsScale() {
        if (!closing) return Math.max(0.2f, scale.x);
        float p = clamp(1f - w.x / Math.max(1f, mw));
        return 1f - 1.7f * p * p;
    }

    /** The middle of the rows. While closing, they hang from the top of the glass. */
    float rowsAt() {
        if (!closing) return rowsY.x;
        float s = Math.signum(my - by);
        float near = y.x - s * height() / 2f;
        return near + s * (rowsScale() * mh / 2f - 22f * dp * smooth(0f, 0.07f, t));
    }

    float rowsShown() {
        if (closing) return 1f - smooth(0.005f, 0.09f, t);
        float left = 1f - clamp((t - 0.022f) / 0.2f);
        return 1f - left * left;
    }

    /** How blurred the rows are, as the standard deviation in dp. They are still soft when they are at their biggest. */
    float rowsBlur() {
        if (closing) return 4f * smooth(0f, 0.09f, t);
        return 3f * (float) Math.pow(1f - clamp((t - 0.08f) / 0.18f), 1.6f);
    }

    /** How far in from the edge of the glass the rows are bent, in dp. */
    float band() {
        return closing ? 12f : mix(46f, 12f, clamp((t - 0.11f) / 0.14f));
    }

    /** How far the very edge bends them, in dp. Rows that go away again hardly bend. */
    float bend() {
        if (closing) return 5f * smooth(0f, 0.05f, t);
        return 40f * (float) Math.pow(1f - clamp((t - 0.11f) / 0.15f), 1.2f);
    }

    /** How blurred the page is behind the glass. It is almost clear while the glass moves. */
    float pageBlur() {
        if (glazed && closing && t > 0.12f) return 0.7f + 4.3f * smooth(0.12f, 0.3f, t);
        return closing ? HAZE - (HAZE - 0.7f) * smooth(0f, 0.035f, t) : 0.7f + (HAZE - 0.7f) * smooth(0.07f, 0.13f, t);
    }

    /** From the bend of glass on the move, 0, to the deep edge of a menu at rest, 1. */
    float deep() {
        return closing ? 1f - smooth(0f, 0.07f, t) : smooth(0.16f, 0.36f, t);
    }

    float iconShown() {
        if (closing && lost()) return 0f;
        if (plain) return closing ? smooth(0.15f, 0.21f, t) : 1f - smooth(0f, 0.015f, t);
        return closing ? smooth(0.12f, 0.24f, t) : 1f - smooth(glazed ? 0.03f : 0f, glazed ? 0.09f : 0.06f, t);
    }

    float iconBlur() {
        if (plain) return closing ? 4f * (1f - smooth(0.15f, 0.22f, t)) : 0f;
        return closing ? 5f * (1f - smooth(0.13f, 0.25f, t)) : 5f * smooth(0f, 0.06f, t);
    }

    /** How much of the glass is there at all. */
    float glass() {
        if (plain) return closing ? 1f - smooth(0.15f, 0.22f, t) : smooth(0.01f, 0.04f, t);
        if (closing && lost()) return 1f - smooth(0f, 0.16f, t - lost);
        if (glazed) return 1f;
        return closing ? 1f - smooth(0.24f, 0.40f, t) : smooth(0f, 0.05f, t);
    }

    /** How much colour the glass has. Clear glass only bends what is behind it. */
    float tone() {
        if (!plain) return 1f;
        return closing ? 1f - smooth(0f, 0.09f, t) : smooth(0.02f, 0.15f, t);
    }

    static float clamp(float v) {
        return Math.max(0f, Math.min(1f, v));
    }

    static float mix(float a, float b, float k) {
        return a + (b - a) * k;
    }

    static float smooth(float a, float b, float v) {
        float k = clamp((v - a) / (b - a));
        return k * k * (3f - 2f * k);
    }
}
