
import android.graphics.RectF;

/**
 * The way a cover becomes a small card with its menu below, measured from iOS 26. [card] is what the cover turns into,
 * and [menu] grows out from under it. Lengths are in pixels.
 */
final class AnyLift {
    /** The corners of a cover, of the card, and of the menu. */
    static final float COVER = 8f;
    static final float CARD = 22f;
    private static final float SMALL_WIDTH = 0.45f;
    private static final float SMALL_HEIGHT = 0.22f;

    private final float dp;
    final RectF from = new RectF();
    final RectF card = new RectF();
    final RectF menu = new RectF();
    /** 0 is the cover in its place and 1 the card. */
    private final AnySpring k = new AnySpring(0f);
    private final AnySpring grown = new AnySpring(0f);
    private final AnySpring dim = new AnySpring(0f);
    boolean closing;
    /** There is a cover to start from. Without one, the card comes out of nothing. */
    boolean cover;
    float t;

    AnyLift(float dp) {
        this.dp = dp;
    }

    void open() {
        t = 0f;
        closing = false;
        k.snap(0f);
        k.go(1f, 30f, 1f, 0f);
        grown.snap(0f);
        grown.go(1f, 30f, 1f, 0.012f);
        dim.snap(0f);
        dim.go(1f, 22f, 1f, 0f);
    }

    void close() {
        t = 0f;
        closing = true;
        k.go(0f, 25f, 1f, 0f);
        grown.go(0f, 28f, 1f, 0f);
        dim.go(0f, 20f, 1f, 0f);
    }

    boolean step(float dt) {
        t += dt;
        return k.step(dt, 0.0005f) | grown.step(dt, 0.0005f) | dim.step(dt, 0.002f) || t < 0.1f;
    }

    boolean still() {
        return !closing && k.idle() && grown.idle();
    }

    void cardAt(RectF r) {
        float p = k.x;
        r.set(mix(from.left, card.left, p), mix(from.top, card.top, p), mix(from.right, card.right, p), mix(from.bottom, card.bottom, p));
    }

    float cardCorner() {
        return mix(COVER, CARD, Math.max(0f, Math.min(1f, k.x))) * dp;
    }

    /** How much of the card is there. The rest is still the cover. */
    float isCard() {
        return closing ? 1f - AnyDrop.smooth(0f, 0.07f, t) : AnyDrop.smooth(0.016f, 0.085f, t);
    }

    float isCover() {
        if (!cover) return 0f;
        return closing ? AnyDrop.smooth(0f, 0.075f, t) : 1f - AnyDrop.smooth(0.03f, 0.085f, t);
    }

    /**
     * How far the card has come up in front of the bars. A cover comes from behind them and goes back there, but a
     * card may have to rest on them.
     */
    float front() {
        return closing ? 1f - AnyDrop.smooth(0f, 0.08f, t) : AnyDrop.smooth(0.05f, 0.14f, t);
    }

    float menuScale() {
        return mix(SMALL_WIDTH, 1f, grown.x);
    }

    /** The menu hangs from the card and keeps to the middle of the cover while it grows. */
    void menuAt(RectF r) {
        cardAt(r);
        float below = r.bottom + (menu.top - card.bottom) * Math.max(0f, grown.x);
        float w = menu.width() * menuScale(), h = menu.height() * mix(SMALL_HEIGHT, 1f, grown.x);
        float at = Math.max(0.15f, Math.min(0.85f, (from.centerX() - menu.left) / Math.max(1f, menu.width())));
        float left = menu.left + (menu.width() - w) * at;
        r.set(left, below, left + w, below + h);
    }

    float menuShown() {
        return closing ? 1f - AnyDrop.smooth(0.015f, 0.09f, t) : AnyDrop.smooth(0.005f, 0.075f, t);
    }

    float menuBlur() {
        return closing ? 5f * AnyDrop.smooth(0f, 0.05f, t) : 4f * (1f - AnyDrop.smooth(0.02f, 0.12f, t));
    }

    /** From the bend of glass on the move, 0, to the deep edge of a menu at rest, 1. */
    float deep() {
        return closing ? 1f - AnyDrop.smooth(0f, 0.06f, t) : AnyDrop.smooth(0.08f, 0.24f, t);
    }

    float dim() {
        return Math.max(0f, Math.min(1f, dim.x));
    }

    private static float mix(float a, float b, float p) {
        return a + (b - a) * p;
    }
}
