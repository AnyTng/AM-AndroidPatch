import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.RecordingCanvas;
import android.graphics.RenderNode;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.Choreographer;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import java.util.ArrayList;
import java.util.List;

/** A page outside the tabs, such as the settings, or a sheet over them. Its buttons get the same glass. */
final class AnyPlace implements AnyGround, ViewTreeObserver.OnPreDrawListener, Choreographer.FrameCallback, View.OnAttachStateChangeListener {
    private static final String TAG = "AnyPlace";
    private static final List<AnyPlace> all = new ArrayList<>();

    /** Holds the page and, in front of it, the glass. */
    private final FrameLayout over;
    private final View page;
    private final boolean sheet;
    private final RenderNode picture = new RenderNode("page of its own");
    private final AnyBar bar;
    private final Choreographer choreographer = Choreographer.getInstance();
    private final int[] at = new int[2];
    private final int[] own = new int[2];
    private ViewTreeObserver frames;
    private boolean running;
    private long last;

    /** Makes a place for the page that [v] lies on, unless there is one or the main screen has it. */
    static void take(View v) {
        try {
            AnyGlass g = AnyGlass.live();
            if (g != null && g.holds(v)) return;
            for (AnyPlace p : all) if (p.holds(v)) return;
            // The outermost Compose view has the whole page or the whole sheet.
            View compose = null;
            for (View c = v; c != null; c = up(c)) if (c.getClass().getName().endsWith("ComposeView")) compose = c;
            if (compose == null) return;
            ViewParent p = compose.getParent();
            if (p instanceof FrameLayout && !fragments(p) && AnyGlass.activity(v.getContext()) != null && !main(v)) {
                new AnyPlace((FrameLayout) p, compose, true);
                return;
            }
            // Pages come and go in the outermost of these, and the glass stays. Nothing but pages may be added there.
            View holder = null, content = v.getRootView().findViewById(android.R.id.content);
            for (View c = compose; c != null && c != content; c = up(c)) if (fragments(c.getParent())) holder = (View) c.getParent();
            if (holder != null && content instanceof FrameLayout) new AnyPlace((FrameLayout) content, holder, false);
        } catch (RuntimeException e) {
            Log.w(TAG, "the app's own buttons stay", e);
        }
    }

    private static View up(View v) {
        return v.getParent() instanceof View ? (View) v.getParent() : null;
    }

    private static boolean fragments(Object v) {
        return v != null && v.getClass().getName().endsWith("FragmentContainerView");
    }

    private static boolean main(View v) {
        Activity a = AnyGlass.activity(v.getContext());
        return a != null && a.getWindow().getDecorView() == v.getRootView();
    }

    private AnyPlace(FrameLayout over, View page, boolean sheet) {
        this.over = over;
        this.page = page;
        this.sheet = sheet;
        bar = new AnyBar(this, over.getContext(), over.getResources().getDisplayMetrics().density);
        all.add(this);
        over.addOnAttachStateChangeListener(this);
        // The page is being put together right now, and this is not the moment to add to it.
        over.post(new Runnable() {
            @Override public void run() {
                if (AnyPlace.this.over.isAttachedToWindow()) start();
            }
        });
    }

    private void start() {
        if (bar.getParent() == null) over.addView(bar, new FrameLayout.LayoutParams(-1, -1));
        if (frames != null) return;
        frames = over.getViewTreeObserver();
        frames.addOnPreDrawListener(this);
        over.invalidate();
    }

    @Override public void onViewAttachedToWindow(View v) {
        if (bar.getParent() != null) start();
    }

    @Override public void onViewDetachedFromWindow(View v) {
        if (frames != null && frames.isAlive()) frames.removeOnPreDrawListener(this);
        frames = null;
        choreographer.removeFrameCallback(this);
        running = false;
        // A sheet doesn't come back, and neither does what an activity had.
        all.remove(this);
        over.removeOnAttachStateChangeListener(this);
        final FrameLayout from = over;
        from.post(new Runnable() {
            @Override public void run() {
                if (bar.getParent() == from) from.removeView(bar);
            }
        });
    }

    // ---- Frames

    @Override public boolean onPreDraw() {
        try {
            bar.sync();
        } catch (RuntimeException e) {
            Log.e(TAG, "sync", e);
        }
        return true;
    }

    @Override public void kick() {
        if (running) return;
        running = true;
        last = 0;
        choreographer.postFrameCallback(this);
    }

    @Override public void doFrame(long now) {
        running = false;
        if (!over.isAttachedToWindow() || over.getWindowVisibility() != View.VISIBLE) return;
        float dt = last == 0 ? 1f / 120f : Math.min(AnyBar.LONGEST, (now - last) / 1e9f);
        last = now;
        if (!ValueAnimator.areAnimatorsEnabled()) dt = 10f;
        if (!bar.step(dt)) return;
        running = true;
        choreographer.postFrameCallback(this);
    }

    // ---- What the glass wants to know

    @Override public RenderNode picture() {
        return picture;
    }

    /** Draws the page once more, which costs next to nothing: its views are drawings already and only named here. */
    void draw() {
        over.getLocationInWindow(at);
        page.getLocationInWindow(own);
        picture.setPosition(0, 0, over.getWidth(), over.getHeight());
        RecordingCanvas c = picture.beginRecording();
        c.translate(own[0] - at[0], own[1] - at[1]);
        page.draw(c);
        picture.endRecording();
    }

    @Override public boolean holds(View v) {
        AnyGlass g = AnyGlass.live();
        if (g != null && g.holds(v)) return false;
        for (View c = v; c != null; c = up(c)) if (c == page) return true;
        return false;
    }

    @Override public int backdrop() {
        for (View c = page; c != null; c = up(c)) {
            Drawable d = c.getBackground();
            if (d instanceof ColorDrawable && Color.alpha(((ColorDrawable) d).getColor()) == 255) return ((ColorDrawable) d).getColor();
            if (sheet && c == over) break;
        }
        int id = sheet ? AnyNames.id(over.getContext(), "background_color_layer1", "color") : 0;
        if (id != 0) return over.getContext().getColor(id) | 0xFF000000;
        boolean night = (over.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return night ? Color.BLACK : Color.WHITE;
    }

    @Override public boolean covered() {
        return false;
    }

    @Override public float top() {
        WindowInsets i = sheet ? null : over.getRootWindowInsets();
        Insets in = i == null ? Insets.NONE : i.getInsets(WindowInsets.Type.statusBars() | WindowInsets.Type.displayCutout());
        return in.top;
    }
}
