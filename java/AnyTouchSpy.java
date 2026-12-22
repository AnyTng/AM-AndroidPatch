
import android.view.ActionMode;
import android.view.KeyEvent;
import android.view.KeyboardShortcutGroup;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.SearchEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import java.util.List;

/** Reads which way a page is dragged. Pages are lists, Compose and web views, and only the window sees them all. */
final class AnyTouchSpy implements Window.Callback {
    private final Window.Callback base;
    AnyGlass glass;
    /** An open menu took this touch, and the page below no longer hears of it. */
    private boolean taken;

    AnyTouchSpy(Window.Callback base, AnyGlass glass) {
        this.base = base;
        this.glass = glass;
    }

    @Override public boolean dispatchTouchEvent(MotionEvent e) {
        AnyGlass g = glass;
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) taken = false;
        if (g != null && AnyMenu.before(e, g.root.getRootView())) {
            if (!taken) {
                taken = true;
                MotionEvent c = MotionEvent.obtain(e);
                c.setAction(MotionEvent.ACTION_CANCEL);
                base.dispatchTouchEvent(c);
                g.pageTouch(c);
                c.recycle();
            }
            return true;
        }
        if (taken) return true;
        if (g != null) g.beforeTouch(e);
        boolean r = base.dispatchTouchEvent(e);
        if (g != null) g.pageTouch(e);
        return r;
    }

    @Override public boolean dispatchKeyEvent(KeyEvent e) { return base.dispatchKeyEvent(e); }
    @Override public boolean dispatchKeyShortcutEvent(KeyEvent e) { return base.dispatchKeyShortcutEvent(e); }
    @Override public boolean dispatchTrackballEvent(MotionEvent e) { return base.dispatchTrackballEvent(e); }
    @Override public boolean dispatchGenericMotionEvent(MotionEvent e) { return base.dispatchGenericMotionEvent(e); }
    @Override public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent e) { return base.dispatchPopulateAccessibilityEvent(e); }
    @Override public View onCreatePanelView(int f) { return base.onCreatePanelView(f); }
    @Override public boolean onCreatePanelMenu(int f, Menu m) { return base.onCreatePanelMenu(f, m); }
    @Override public boolean onPreparePanel(int f, View v, Menu m) { return base.onPreparePanel(f, v, m); }
    @Override public boolean onMenuOpened(int f, Menu m) { return base.onMenuOpened(f, m); }
    @Override public boolean onMenuItemSelected(int f, MenuItem i) { return base.onMenuItemSelected(f, i); }
    @Override public void onWindowAttributesChanged(WindowManager.LayoutParams a) { base.onWindowAttributesChanged(a); }
    @Override public void onContentChanged() { base.onContentChanged(); }
    @Override public void onWindowFocusChanged(boolean f) { base.onWindowFocusChanged(f); }
    @Override public void onAttachedToWindow() { base.onAttachedToWindow(); }
    @Override public void onDetachedFromWindow() { base.onDetachedFromWindow(); }
    @Override public void onPanelClosed(int f, Menu m) { base.onPanelClosed(f, m); }
    @Override public boolean onSearchRequested() { return base.onSearchRequested(); }
    @Override public boolean onSearchRequested(SearchEvent e) { return base.onSearchRequested(e); }
    @Override public ActionMode onWindowStartingActionMode(ActionMode.Callback c) { return base.onWindowStartingActionMode(c); }
    @Override public ActionMode onWindowStartingActionMode(ActionMode.Callback c, int t) { return base.onWindowStartingActionMode(c, t); }
    @Override public void onActionModeStarted(ActionMode m) { base.onActionModeStarted(m); }
    @Override public void onActionModeFinished(ActionMode m) { base.onActionModeFinished(m); }
    @Override public void onProvideKeyboardShortcuts(List<KeyboardShortcutGroup> d, Menu m, int id) { base.onProvideKeyboardShortcuts(d, m, id); }
    @Override public void onPointerCaptureChanged(boolean h) { base.onPointerCaptureChanged(h); }
}
