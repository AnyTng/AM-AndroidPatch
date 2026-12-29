import android.animation.Animator;
import android.animation.AnimatorSet;
import android.view.View;
import apple.CoverSize;
import java.util.ArrayList;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * The cover flies between the two players by its scale. The app animates that same scale whenever the music starts,
 * stops or loads, and works out where the cover goes from the scale it finds. So a change waits until the player rests.
 */
public final class AnyArt {
    private static final class Change {
        CoverSize by;
        int state;
        boolean seeking;
    }

    private static final Map<View, Change> waiting = new WeakHashMap<>();
    private static Animator running;
    private static float wasX;
    private static float wasY;

    /** Whether this change has to wait. */
    public static boolean waits(CoverSize by, View cover, int state, boolean seeking) {
        if (!AnyGlass.travels()) {
            waiting.remove(cover);
            return false;
        }
        Change c = new Change();
        c.by = by;
        c.state = state;
        c.seeking = seeking;
        waiting.put(cover, c);
        return true;
    }

    public static void start(AnimatorSet change) {
        running = change;
        change.start();
    }

    /** The app is about to read the cover's own scale, so that has to be the final one. */
    public static void settle(View cover) {
        settle();
        moving(cover);
    }

    /** Runs before the app moves the cover to where it belongs at a new height of the player. */
    public static void moving(View cover) {
        if (cover == null) return;
        wasX = cover.getScaleX();
        wasY = cover.getScaleY();
    }

    /** The app places the cover by the size it had a frame ago, which shows when the player is fast. */
    public static void moved(View cover, float open) {
        if (cover == null) return;
        cover.setTranslationX(cover.getTranslationX() + (cover.getScaleX() - wasX) * cover.getPivotX() * (1f - open));
        cover.setTranslationY(cover.getTranslationY() + (cover.getScaleY() - wasY) * cover.getPivotY() * (1f - open));
    }

    static void settle() {
        Animator a = running;
        running = null;
        if (a != null && a.isRunning()) a.end();
    }

    /** The player is open or closed again. */
    static void rest() {
        if (waiting.isEmpty()) return;
        ArrayList<Map.Entry<View, Change>> all = new ArrayList<>(waiting.entrySet());
        waiting.clear();
        for (Map.Entry<View, Change> e : all) {
            View cover = e.getKey();
            Change c = e.getValue();
            if (cover != null) c.by.set(cover, c.state, c.seeking);
        }
    }
}
