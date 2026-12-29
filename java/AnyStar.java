import android.animation.Keyframe;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.ImageView;

/**
 * The star and the dots in the open player, plain as on iOS: no circle behind them and no highlight. The star jumps when
 * it is filled, and just changes when it is emptied.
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

    private boolean ready(View sheet) {
        if (undo == null) {
            Resources r = sheet.getResources();
            String p = sheet.getContext().getPackageName();
            starId = r.getIdentifier("list_favorite_icon", "id", p);
            moreId = r.getIdentifier("list_left_icon", "id", p);
            int s = r.getIdentifier("undo_favorite_button", "string", p);
            undo = s == 0 ? "" : r.getString(s);
        }
        return starId != 0 && !undo.isEmpty();
    }

    /** Reads a touch before the app does. */
    void touch(View sheet, float x, float y) {
        tapped = null;
        if (!ready(sheet)) return;
        View v = find(sheet, x, y);
        if (v == null || filled(v)) return;
        tapped = v;
        since = SystemClock.uptimeMillis();
    }

    /** Runs before every frame of the open player, so that the app's own icons never show. */
    void sync(View sheet) {
        if (!ready(sheet)) return;
        dress(sheet);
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

    /** A list's rows have views with the same names, and those stay as they are. */
    private static boolean list(View v) {
        return v instanceof androidx.recyclerview.widget.RecyclerView;
    }

    private void dress(View v) {
        if (v.getVisibility() != View.VISIBLE || list(v) || !(v instanceof ViewGroup)) return;
        ViewGroup g = (ViewGroup) v;
        ImageView star = null, more = null;
        for (int i = g.getChildCount() - 1; i >= 0; i--) {
            View c = g.getChildAt(i);
            if (c.getId() == starId && c instanceof ImageView) star = (ImageView) c;
            else if (c.getId() == moreId && c instanceof ImageView) more = (ImageView) c;
            else dress(c);
        }
        if (star == null) return;
        wear(star, filled(star) ? Icon.FILLED : Icon.EMPTY);
        if (more != null) wear(more, Icon.DOTS);
    }

    private static void wear(ImageView v, int kind) {
        Drawable d = v.getDrawable();
        // The app takes the picture away where there is nothing to like.
        if (d != null && !(d instanceof Icon && ((Icon) d).kind == kind)) v.setImageDrawable(new Icon(kind, v.getResources().getDisplayMetrics().density));
        if (v.getBackground() != null) {
            // Android takes the padding from a new background too.
            int l = v.getPaddingLeft(), t = v.getPaddingTop(), r = v.getPaddingRight(), b = v.getPaddingBottom();
            v.setBackground(null);
            v.setPadding(l, t, r, b);
        }
    }

    private View find(View v, float x, float y) {
        if (v.getVisibility() != View.VISIBLE || list(v)) return null;
        if (v.getId() == starId) {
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

    /** As wide as the app's own with their circle, so that nothing around them moves. The rest is measured from iOS. */
    private static final class Icon extends Drawable {
        static final int EMPTY = 0, FILLED = 1, DOTS = 2;
        private static final float SIDE = 28f, LINE = 2f;

        final int kind;
        private final float dp;
        private final Path star = new Path();
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        Icon(int kind, float dp) {
            this.kind = kind;
            this.dp = dp;
            paint.setColor(0xFFFFFFFF);
            paint.setStrokeWidth(LINE * dp);
            paint.setStrokeJoin(Paint.Join.ROUND);
            if (kind == DOTS) return;
            paint.setStyle(kind == FILLED ? Paint.Style.FILL_AND_STROKE : Paint.Style.STROKE);
            float out = (kind == FILLED ? 10.25f : 10.78f) * dp;
            for (int i = 0; i < 10; i++) {
                double a = Math.PI * (i / 5.0 - 0.5);
                float r = i % 2 == 0 ? out : out * 0.382f;
                float x = r * (float) Math.cos(a), y = r * (float) Math.sin(a);
                if (i == 0) star.moveTo(x, y);
                else star.lineTo(x, y);
            }
            star.close();
            if (kind == FILLED) paint.setShadowLayer(6f * dp, 0f, 0f, 0x22FFFFFF);
        }

        @Override public void draw(Canvas c) {
            float x = getBounds().exactCenterX(), y = getBounds().exactCenterY();
            if (kind == DOTS) {
                for (int i = -1; i <= 1; i++) c.drawCircle(x + 7.35f * dp * i, y, 2.1f * dp, paint);
                return;
            }
            c.save();
            c.translate(x, y);
            c.drawPath(star, paint);
            c.restore();
        }

        @Override public int getIntrinsicWidth() {
            return Math.round(SIDE * dp);
        }

        @Override public int getIntrinsicHeight() {
            return Math.round(SIDE * dp);
        }

        @Override public boolean isStateful() {
            return tint != null && tint.isStateful();
        }

        private ColorStateList tint;

        @Override public void setTintList(ColorStateList tint) {
            this.tint = tint;
            onStateChange(getState());
        }

        @Override protected boolean onStateChange(int[] state) {
            int c = tint == null ? 0xFFFFFFFF : tint.getColorForState(state, tint.getDefaultColor());
            paint.setColorFilter(tint == null ? null : new PorterDuffColorFilter(c, PorterDuff.Mode.SRC_IN));
            invalidateSelf();
            return true;
        }

        @Override public void setAlpha(int alpha) {
            paint.setAlpha(alpha);
        }

        @Override public void setColorFilter(ColorFilter f) {
            paint.setColorFilter(f);
        }

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
