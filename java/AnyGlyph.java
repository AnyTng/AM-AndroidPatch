
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;

/** The gear and the person of iOS, for the two options that the app shows without an icon. */
final class AnyGlyph extends Drawable {
    private static final float SIDE = 26f;
    private static final int TEETH = 8;

    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final Path round = new Path();
    private final int side;

    AnyGlyph(boolean gear, float dp) {
        side = Math.round(SIDE * dp);
        line.setColor(0xFFFFFFFF);
        line.setStyle(Paint.Style.STROKE);
        line.setStrokeWidth(1.7f * dp);
        line.setStrokeJoin(Paint.Join.ROUND);
        line.setStrokeCap(Paint.Cap.ROUND);
        float c = side / 2f;
        if (gear) gear(c, dp);
        else person(c, dp);
    }

    private void gear(float c, float dp) {
        float out = 10.6f * dp, in = 8.3f * dp;
        for (int i = 0; i < TEETH; i++) {
            double a = 2 * Math.PI * i / TEETH - Math.PI / 2;
            corner(c, in, a - 0.29, i == 0);
            corner(c, out, a - 0.17, false);
            corner(c, out, a + 0.17, false);
            corner(c, in, a + 0.29, false);
        }
        path.close();
        path.addCircle(c, c, 3.5f * dp, Path.Direction.CW);
    }

    private void corner(float c, float r, double a, boolean first) {
        float x = c + r * (float) Math.cos(a), y = c + r * (float) Math.sin(a);
        if (first) path.moveTo(x, y);
        else path.lineTo(x, y);
    }

    private void person(float c, float dp) {
        round.addCircle(c, c, 10f * dp, Path.Direction.CW);
        path.addCircle(c, c, 10f * dp, Path.Direction.CW);
        path.addCircle(c, c - 2.6f * dp, 3.4f * dp, Path.Direction.CW);
        path.addOval(c - 6.4f * dp, c + 3.4f * dp, c + 6.4f * dp, c + 14f * dp, Path.Direction.CW);
    }

    @Override public void draw(Canvas c) {
        c.save();
        c.translate(getBounds().left + (getBounds().width() - side) / 2f, getBounds().top + (getBounds().height() - side) / 2f);
        if (!round.isEmpty()) {
            c.save();
            c.clipPath(round);
            c.drawPath(path, line);
            c.restore();
            // The clip cuts the ring in half, so it is drawn once more.
            c.drawPath(round, line);
        } else {
            c.drawPath(path, line);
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
    }

    @Override public void setColorFilter(ColorFilter f) {
        line.setColorFilter(f);
        invalidateSelf();
    }

    @Override public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
