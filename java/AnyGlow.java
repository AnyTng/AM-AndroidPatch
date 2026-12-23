/** The light of a finger on glass, measured from iOS 26. When the finger leaves, the light runs out into the glass. */
final class AnyGlow {
    /** How far the light runs, in dp. */
    static final float RUN = 420f;
    private static final float RISE = 75f;
    private static final float FALL = 12f;

    final AnySpring on = new AnySpring(0f);
    private final AnySpring wide = new AnySpring(0f);
    private boolean owed;

    void press() {
        owed = false;
        on.go(1f, RISE, 1f, 0f);
        gather(on.x);
    }

    /** The next finger gets its light where it is, but what is [left] of the last one doesn't jump there. */
    void gather(float left) {
        if (left < 0.05f) wide.snap(0f);
        else wide.go(0f, RISE, 1f, 0f);
    }

    /** A quick tap still gets most of the light. */
    void release() {
        if (on.to > 0f && on.x < 0.8f) owed = true;
        else fade();
    }

    private void fade() {
        owed = false;
        on.go(0f, FALL, 1f, 0f);
        run();
    }

    /** For glass whose light has a pace of its own. */
    void run() {
        wide.go(1f, FALL, 1f, 0f);
    }

    boolean step(float dt) {
        boolean m = on.step(dt, 0.004f) | wide.step(dt, 0.004f);
        if (owed && on.x >= 0.8f) fade();
        return m || owed;
    }

    float amount() {
        return Math.max(0f, on.x);
    }

    /** How far the light reaches by now, in dp, if it reaches [near] around the finger. */
    float reach(float near) {
        return near + RUN * Math.max(0f, wide.x);
    }
}
