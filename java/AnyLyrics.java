import android.animation.TimeInterpolator;
import android.graphics.RenderEffect;
import android.graphics.Shader;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewPropertyAnimator;
import android.view.animation.AnimationUtils;
import androidx.recyclerview.widget.RecyclerView;
import apple.Adapter;
import apple.LineLyrics;
import apple.LineMove;
import apple.ViewHolder;
import apple.WordLyrics;
import com.apple.android.music.player.fragment.PlayerLyricsViewFragment;
import java.util.ArrayList;
import java.util.WeakHashMap;

/** Lyrics as iOS shows them: lines away from the current one are out of focus, and each line moves on its own spring. */
public final class AnyLyrics {
    /** Blur in dp (sigma) by how many lines away a line is, measured from a recording of iOS. */
    private static final float[] SOFT = {0f, 2f, 3f, 4f};
    private static final int STEPS = 16;
    private static final float W = 11.6f;
    private static final float Z = .885f;
    private static final float GAP = .05f;
    private static final float WD = W * (float) Math.sqrt(1f - Z * Z);

    private static final WeakHashMap<View, Curve> moving = new WeakHashMap<>();

    private final RenderEffect[] effects = new RenderEffect[STEPS + 1];
    private final float dp;
    private final int listId;
    private final int fragmentTag;
    private RecyclerView list;
    private PlayerLyricsViewFragment fragment;
    private Object song;
    private int first;
    private int last;
    private boolean free;
    private long looked;
    private long before;

    private static final class Line {
        final AnySpring blur = new AnySpring(0f);
        int at = -1;
        int step;
    }

    AnyLyrics(View in, float dp) {
        this.dp = dp;
        String p = in.getContext().getPackageName();
        listId = in.getResources().getIdentifier("lyrics_main_content", "id", p);
        fragmentTag = in.getResources().getIdentifier("fragment_container_view_tag", "id", p);
    }

    /** Runs before each frame is drawn, after layout, so a line that was just laid out never shows unblurred first. */
    void sync(View sheet) {
        if (listId == 0 || fragmentTag == 0) return;
        if (list == null || !list.isAttachedToWindow() || !list.isShown()) {
            long now = SystemClock.uptimeMillis();
            if (now - looked < 150) return;
            looked = now;
            find(sheet);
            if (list == null) return;
        }
        Adapter a = list.getAdapter();
        // `setprop log.tag.AnySharp DEBUG` turns the blur off, to measure what it costs.
        boolean timed = timed(a) && !Log.isLoggable("AnySharp", Log.DEBUG);
        boolean follows = a instanceof LineLyrics ? ((LineLyrics) a).following : a instanceof WordLyrics && ((WordLyrics) a).following;
        if (list.getScrollState() == 1) free = true;
        else if (follows) free = false;

        if (fragment.song != song) {
            song = fragment.song;
            first = last = 0;
            free = false;
        }
        // Between two lines the app has no current one. The last one keeps the focus until the next begins.
        if (fragment.firstLine >= 0) {
            first = fragment.firstLine;
            last = Math.max(first, fragment.lastLine);
        }

        long now = System.nanoTime();
        float dt = (now - before) / 1e9f;
        before = now;
        if (dt > .1f) dt = .016f;
        boolean busy = false;
        for (int i = list.getChildCount() - 1; i >= 0; i--) {
            View v = list.getChildAt(i);
            Line l = (Line) v.getTag(listId);
            if (l == null) v.setTag(listId, l = new Line());
            int at = RecyclerView.getChildPosition(v);
            if (at >= 0) {
                int away = at < first ? first - at : at > last ? at - last : 0;
                float to = free || !timed ? 0f : SOFT[Math.min(away, SOFT.length - 1)];
                // The breathing dots push the lines after them one place down, so one place is the same line.
                if (l.at < 0 || Math.abs(l.at - at) > 1) l.blur.snap(to);
                else l.blur.go(to, 28f, 1f, 0f);
                l.at = at;
            }
            busy |= l.blur.step(dt, .02f);
            int step = Math.round(l.blur.x / SOFT[SOFT.length - 1] * STEPS);
            step = Math.max(0, Math.min(STEPS, step));
            if (step != l.step) {
                l.step = step;
                v.setRenderEffect(effect(step));
            }
        }
        if (busy) list.postInvalidateOnAnimation();
    }

    private RenderEffect effect(int step) {
        if (step == 0) return null;
        if (effects[step] == null) {
            float sigma = SOFT[SOFT.length - 1] * dp * step / STEPS;
            float r = Math.max(.1f, (sigma - .5f) / .57735f);
            effects[step] = RenderEffect.createBlurEffect(r, r, Shader.TileMode.DECAL);
        }
        return effects[step];
    }

    private void find(View in) {
        list = shown(in);
        fragment = null;
        if (list == null) return;
        for (ViewParent p = list.getParent(); p instanceof View; p = p.getParent()) {
            Object f = ((View) p).getTag(fragmentTag);
            if (f instanceof PlayerLyricsViewFragment) {
                fragment = (PlayerLyricsViewFragment) f;
                break;
            }
        }
        if (fragment == null) {
            list = null;
            return;
        }
        // The blur reaches past a line's own edges.
        list.setClipChildren(false);
    }

    /** Whether the lyrics follow the song, line by line or word by word. */
    private static boolean timed(Adapter a) {
        return a instanceof LineLyrics || a instanceof WordLyrics;
    }

    /** The app can keep the lyrics of the previous song around, unseen. */
    private RecyclerView shown(View v) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v.getId() == listId && v instanceof RecyclerView) return (RecyclerView) v;
        if (!(v instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) v;
        for (int i = g.getChildCount() - 1; i >= 0; i--) {
            RecyclerView r = shown(g.getChildAt(i));
            if (r != null) return r;
        }
        return null;
    }

    // ---- Springs

    /** Called by the app's own line animator, just before it starts moving a line. */
    public static void spring(ViewPropertyAnimator a, ViewHolder holder, ArrayList<?> moves) {
        try {
            View v = holder.itemView;
            if (!(v.getParent() instanceof RecyclerView)) return;
            RecyclerView list = (RecyclerView) v.getParent();
            if (!timed(list.getAdapter())) return;
            float from = v.getTranslationY();
            if (Math.abs(from) < 1f) return;
            int mine = 0;
            for (Object o : moves) if (((LineMove) o).holder == holder) mine = ((LineMove) o).fromY;
            int above = 0;
            for (Object o : moves) {
                LineMove e = (LineMove) o;
                if (e.fromY < mine && e.fromY + e.holder.itemView.getHeight() > 0) above++;
            }
            Curve c = new Curve(from, Math.min(above, 12) * GAP, moving.get(v));
            moving.put(v, c);
            a.setStartDelay(0);
            a.setInterpolator(c);
            a.setDuration(Math.round(c.length * 1000f));
        } catch (Throwable t) {
            Log.e("AnyGlass", "lyrics", t);
        }
    }

    /** A line's way to its new place. It keeps the speed it had, and follows its old way until its turn comes. */
    private static final class Curve implements TimeInterpolator {
        final long began = AnimationUtils.currentAnimationTimeMillis();
        final float from;
        final float delay;
        final float length;
        final float speed;
        final float left;
        private Curve old;
        private float oldTime;
        private float oldPlace;

        Curve(float from, float delay, Curve old) {
            this.from = from;
            this.delay = delay;
            if (old != null) {
                oldTime = (began - old.began) / 1000f;
                if (oldTime < old.length) {
                    this.old = old;
                    oldPlace = old.place(oldTime);
                    if (oldTime > old.delay) old.old = null;
                }
            }
            left = before(delay);
            speed = this.old == null ? 0f : this.old.speed(oldTime + delay);
            float reach = Math.abs(left) + Math.abs(speed) / W;
            length = delay + Math.max(.25f, (float) Math.log(Math.max(2f, reach * 5f)) / (Z * W));
        }

        private float before(float t) {
            return old == null ? from : from + old.place(oldTime + t) - oldPlace;
        }

        float place(float t) {
            if (t < delay) return before(t);
            t -= delay;
            float e = (float) Math.exp(-Z * W * t);
            return e * (left * (float) Math.cos(WD * t) + (speed + Z * W * left) / WD * (float) Math.sin(WD * t));
        }

        float speed(float t) {
            return (place(t + .004f) - place(t)) / .004f;
        }

        @Override public float getInterpolation(float x) {
            return x >= 1f ? 1f : 1f - place(x * length) / from;
        }
    }
}
