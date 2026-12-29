import android.animation.Keyframe;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.res.Resources;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;

/**
 * The star in the open player, and the button beside it. iOS shows no highlight on either. The star jumps when it is
 * filled, and just changes when it is emptied.
 */
final class AnyStar {
    /** How long the app may take to fill the star after a tap, in milliseconds. */
    private static final long LATE = 3000;

    private final int[] at = new int[2];
    private int starId;
    private int moreId;
    private String undo;
    private View tapped;
    private long since;

    /** Reads a touch before the app does, so that Android's highlight is gone by the time it would start. */
    void touch(View sheet, float x, float y) {
        if (undo == null) {
            Resources r = sheet.getResources();
            String p = sheet.getContext().getPackageName();
            starId = r.getIdentifier("list_favorite_icon", "id", p);
            moreId = r.getIdentifier("list_left_icon", "id", p);
            int s = r.getIdentifier("undo_favorite_button", "string", p);
            undo = s == 0 ? "" : r.getString(s);
        }
        tapped = null;
        if (starId == 0) return;
        View v = find(sheet, x, y);
        if (v == null) return;
        if (v.getBackground() != null) {
            // Android takes the padding from a new background too.
            int l = v.getPaddingLeft(), t = v.getPaddingTop(), r = v.getPaddingRight(), b = v.getPaddingBottom();
            v.setBackground(null);
            v.setPadding(l, t, r, b);
        }
        if (v.getId() != starId || filled(v)) return;
        tapped = v;
        since = SystemClock.uptimeMillis();
    }

    /** Runs before every frame of the open player. */
    void sync() {
        View v = tapped;
        if (v == null) return;
        if (filled(v)) {
            tapped = null;
            jump(v);
        } else if (SystemClock.uptimeMillis() - since > LATE || !v.isAttachedToWindow()) {
            tapped = null;
        }
    }

    private boolean filled(View v) {
        return v.getContentDescription() != null && undo.contentEquals(v.getContentDescription());
    }

    private View find(View v, float x, float y) {
        if (v.getVisibility() != View.VISIBLE) return null;
        int id = v.getId();
        if (id == starId || id == moreId && v.getParent() instanceof View && ((View) v.getParent()).findViewById(starId) != null) {
            v.getLocationInWindow(at);
            return x >= at[0] && y >= at[1] && x < at[0] + v.getWidth() && y < at[1] + v.getHeight() ? v : null;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                View found = find(g.getChildAt(i), x, y);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static void jump(View v) {
        int l = v.getPaddingLeft(), t = v.getPaddingTop();
        v.setPivotX(l + (v.getWidth() - l - v.getPaddingRight()) / 2f);
        v.setPivotY(t + (v.getHeight() - t - v.getPaddingBottom()) / 2f);
        ObjectAnimator a = ObjectAnimator.ofPropertyValuesHolder(v,
                PropertyValuesHolder.ofKeyframe(View.SCALE_X, sizes()), PropertyValuesHolder.ofKeyframe(View.SCALE_Y, sizes()));
        a.setDuration(700);
        a.start();
    }

    /** Measured from the player on iOS. */
    private static Keyframe[] sizes() {
        float[][] k = {{0f, 1f}, {0.31f, 1.25f}, {0.61f, 0.92f}, {1f, 1f}};
        Keyframe[] f = new Keyframe[k.length];
        for (int i = 0; i < k.length; i++) {
            f[i] = Keyframe.ofFloat(k[i][0], k[i][1]);
            f[i].setInterpolator(new AccelerateDecelerateInterpolator());
        }
        return f;
    }
}
