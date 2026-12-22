package androidx.recyclerview.widget;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import apple.Adapter;

public class RecyclerView extends ViewGroup {
    public RecyclerView(Context c) { super(c); }
    public static int getChildPosition(View v) { return 0; }
    public Adapter getAdapter() { return null; }
    public void setItemAnimator(ItemAnimator a) {}
    public int getScrollState() { return 0; }
    public int computeVerticalScrollOffset() { return 0; }
    @Override protected void onLayout(boolean changed, int l, int t, int r, int b) {}

    public static class ItemAnimator {}
}
