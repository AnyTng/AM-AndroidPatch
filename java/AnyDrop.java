/**
 * The way a menu comes out of its button and goes back into it, measured from iOS 26. Two shapes melt into one: the
 * menu itself, and what is left of the button. Lengths are in pixels, and [dp] turns the measured ones into them.
 */
final class AnyDrop {
    /** The button's side on iOS. The glass starts and ends as a circle of this size. */
    static final float BUTTON = 44f;
    /** The corner a menu comes to rest with. */
    static final float CORNER = 28f;

    private final float dp;
    /** The middle of the button. */
    float bx;
    float by;
    /** The glass the button lies in: the middle of it and its width. It may hold other buttons too. */
    float gx;
    float gw;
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
        scale.snap(0.2f);
        rowsY.snap(by);
        y.v = Math.signum(my - by) * 608f * dp * clamp(Math.abs(my - by) / (50f * dp));
        rowsY.v = 10.7f * (my - by);
        size.snap(BUTTON * dp + swell);
        size.go(0f, 52f, 1f, 0f);
        span.snap(gw - BUTTON * dp);
        span.go(0f, 52f, 1f, 0f);
        lift.snap(0f);
        side.snap(0f);
        settle();
    }

    /** Sends everything to its place, also when the menu changes size while it is open. */
    void settle() {
        x.go(mx, 19f, 0.78f, 0f);
        w.go(mw, 18.6f, 0.765f, 0f);
        y.go(my, 19.4f, 0.555f, 0f);
        h.go(mh, mix(24.6f, 15.5f, tall()), mix(0.80f, 0.69f, tall()), 0f);
        r.go(CORNER * dp, 14.7f, 0.84f, t == 0f ? 0.05f : 0f);
        scale.go(1f, 21.5f, 0.63f, 0f);
        rowsY.go(my, 21.3f, 0.59f, 0f);
    }

    void close() {
        t = 0f;
        closing = true;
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
        if (!closing) return mix(gx, x.x, smooth(0.0135f, 0.1125f, t));
        float aside = clamp(Math.abs(bx - gx) / (57f * dp));
        // Wide glass comes back from the side of the button that was tapped.
        return gx + mix(side.x * (plain ? 0.25f : 1f), Math.signum(bx - gx) * 15f * dp * (float) Math.exp(-Math.max(0f, t - 0.15f) / 0.075f), aside);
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
        if (plain) return 0f;
        if (!closing) return 38f * dp * (1f - smooth(0.082f, 0.1535f, t));
        float k = 73f * dp * smooth(0.0525f, 0.099f, t);
        return t < 0.1575f ? k : k * (float) Math.exp(-(t - 0.1575f) / 0.049f);
    }

    // ---- What is inside

    float rowsScale() {
        if (!closing) return scale.x;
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
        return closing ? 1f - smooth(0.035f, 0.125f, t) : smooth(0.02f, 0.17f, t);
    }

    /** How blurred the rows are, as the standard deviation in dp. */
    float rowsBlur() {
        return closing ? 4f * smooth(0.02f, 0.10f, t) : 4f * (1f - smooth(0.03f, 0.21f, t));
    }

    /** How strongly the edge of the glass bends the rows. Once the menu is open they lie flat. */
    float bend() {
        return closing ? smooth(0f, 0.05f, t) : 1f - smooth(0.19f, 0.275f, t);
    }

    /** How blurred the page is behind the glass. It is almost clear while the glass moves. */
    float pageBlur() {
        if (glazed && closing && t > 0.12f) return 0.7f + 4.3f * smooth(0.12f, 0.3f, t);
        return closing ? 8f - 7.3f * smooth(0f, 0.035f, t) : 0.7f + 7.3f * smooth(0.07f, 0.13f, t);
    }

    float iconShown() {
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
