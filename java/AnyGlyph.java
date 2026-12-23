import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.CornerPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;

/**
 * Icons for the two options that the app shows without one, as big and as thick as those of the others. The app has a
 * person among its own, which it shows elsewhere, but no gear.
 */
final class AnyGlyph extends Drawable {
    private static final float SIDE = 26f;
    private static final float LINE = 1.55f;
    private static final int TEETH = 8;
    /** How wide the app's person is drawn, with the empty edge around it, for a ring of 20 dp. */
    private static final float PERSON = 30.9f;

    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final Path inner = new Path();
    private final Path round = new Path();
    private final Drawable theirs;
    private final float dp;
    private final int side;

    AnyGlyph(boolean gear, Resources r, String app) {
        dp = r.getDisplayMetrics().density;
        side = Math.round(SIDE * dp);
        line.setColor(0xFFFFFFFF);
        line.setStyle(Paint.Style.STROKE);
        line.setStrokeWidth(LINE * dp);
        line.setStrokeJoin(Paint.Join.ROUND);
        line.setStrokeCap(Paint.Cap.ROUND);
        int id = gear ? 0 : r.getIdentifier("ic_person_crop_circle_regular", "drawable", app);
        theirs = id == 0 ? null : r.getDrawable(id, null).mutate();
        float c = side / 2f;
        if (gear) gear(c);
        else person(c);
    }

    private void gear(float c) {
        // Teeth as wide as the gaps between them, with everything rounded off.
        float out = 9.6f * dp, in = 7.6f * dp;
        for (int i = 0; i < TEETH; i++) {
            double a = 2 * Math.PI * i / TEETH - Math.PI / 2;
            corner(c, in, a - 0.25, i == 0);
            corner(c, out, a - 0.165, false);
            corner(c, out, a + 0.165, false);
            corner(c, in, a + 0.25, false);
        }
        path.close();
        line.setPathEffect(new CornerPathEffect(0.95f * dp));
        inner.addCircle(c, c, 3.55f * dp, Path.Direction.CW);
    }

    private void corner(float c, float r, double a, boolean first) {
        float x = c + r * (float) Math.cos(a), y = c + r * (float) Math.sin(a);
        if (first) path.moveTo(x, y);
        else path.lineTo(x, y);
    }

    private void person(float c) {
        float r = (20f - LINE) / 2f * dp;
        round.addCircle(c, c, r, Path.Direction.CW);
        inner.addCircle(c, c - 2.3f * dp, 3.1f * dp, Path.Direction.CW);
        inner.addOval(c - 5.9f * dp, c + 3.2f * dp, c + 5.9f * dp, c + 13f * dp, Path.Direction.CW);
    }

    @Override public void draw(Canvas c) {
        if (theirs != null) {
            int half = Math.round(PERSON * dp / 2f), x = getBounds().centerX(), y = getBounds().centerY();
            theirs.setBounds(x - half, y - half, x + half, y + half);
            theirs.draw(c);
            return;
        }
        c.save();
        c.translate(getBounds().left + (getBounds().width() - side) / 2f, getBounds().top + (getBounds().height() - side) / 2f);
        if (round.isEmpty()) {
            c.drawPath(path, line);
            c.drawPath(inner, line);
        } else {
            c.save();
            c.clipPath(round);
            c.drawPath(inner, line);
            c.restore();
            c.drawPath(round, line);
        }
        c.restore();
    }

    @Override public int getIntrinsicWidth() {
        return side;
    }

    @Override public int getIntrinsicHeight() {
        return side;
    }

    @Override public void setAlpha(int a) {
        line.setAlpha(a);
        if (theirs != null) theirs.setAlpha(a);
    }

    @Override public void setColorFilter(ColorFilter f) {
        line.setColorFilter(f);
        if (theirs != null) theirs.setColorFilter(f);
        invalidateSelf();
    }

    @Override public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
