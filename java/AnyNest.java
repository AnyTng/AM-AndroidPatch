import android.graphics.RectF;

/**
 * The way the options behind an option open on a phone, measured from iOS 26. The light on that option becomes glass,
 * its row becomes the first line of the second menu, and the others roll out below it. Lengths are in pixels.
 */
final class AnyNest {
    /** The light on the option in the first menu. */
    final RectF row = new RectF();
    /** Where the second menu comes to rest, and the middle of its first line there. */
    final RectF rest = new RectF();
    float head;
    private final AnySpring up = new AnySpring(0f);
    private final AnySpring down = new AnySpring(0f);
    private final AnySpring turn = new AnySpring(0f);
    boolean closing;
    /** The first menu closes too, and takes this one along. */
    boolean both;
    float t;

    void open() {
        t = 0f;
        closing = false;
        up.snap(0f);
        up.go(1f, 21f, 1f, 0f);
        down.snap(0f);
        down.go(1f, 17f, 1f, 0f);
        turn.snap(0f);
        turn.go(1f, 26f, 1f, 0f);
    }

    void close(boolean both) {
        t = 0f;
        closing = true;
        this.both = both;
        if (both) return;
        up.go(0f, 15.5f, 1f, 0f);
        down.go(0f, 15.5f, 1f, 0f);
        turn.go(0f, 15.5f, 1f, 0f);
    }

    boolean step(float dt) {
        t += dt;
        return up.step(dt, 0.0005f) | down.step(dt, 0.0005f) | turn.step(dt, 0.0005f) || t < 0.1f;
    }

    /** How long it takes to close. */
    float most() {
        return both ? 0.14f : 0.46f;
    }

    void at(RectF r) {
        float p = up.x, y = middle();
        r.left = AnyDrop.mix(row.left, rest.left, p);
        r.right = AnyDrop.mix(row.right, rest.right, p);
        r.top = y - AnyDrop.mix(row.height() / 2f, head - rest.top, p);
        r.bottom = Math.max(y + row.height() / 2f, AnyDrop.mix(row.bottom, rest.bottom, down.x));
    }

    /** The middle of the first line. */
    float middle() {
        return AnyDrop.mix(row.centerY(), head, up.x);
    }

    float corner(float most) {
        return AnyDrop.mix(row.height() / 2f, most, AnyDrop.clamp(up.x));
    }

    /** How much of the first line is a title by now and no longer an option. */
    float title() {
        return AnyDrop.clamp(up.x);
    }

    /** Its chevron points right at 0 and down at 1. */
    float turn() {
        return turn.x;
    }

    float shown() {
        if (!closing) return AnyDrop.smooth(0f, 0.05f, t);
        return 1f - (both ? AnyDrop.smooth(0f, 0.11f, t) : AnyDrop.smooth(0.24f, 0.44f, t));
    }

    /** The options below the first line. They are cut off where the glass ends. */
    float items() {
        return closing ? 1f - (both ? AnyDrop.smooth(0f, 0.11f, t) : AnyDrop.smooth(0.10f, 0.25f, t)) : AnyDrop.smooth(0f, 0.06f, t);
    }

    /** From clear glass to that of a menu. */
    float thick() {
        return closing ? both ? 1f : 1f - AnyDrop.smooth(0.05f, 0.26f, t) : AnyDrop.smooth(0.02f, 0.17f, t);
    }
}
