package com.google.android.material.bottomsheet;

import android.view.View;
import apple.DragHelper;
import apple.SettleRunnable;

public class BottomSheetBehavior<V extends View> {
    public int peekHeight;
    public int state;
    public int collapsedOffset;
    public final SettleRunnable settling = null;
    public DragHelper dragHelper;

    public static <V extends View> BottomSheetBehavior<V> from(V v) { return null; }
    public final void setPeekHeight(int height, boolean animate) {}
    public final void dispatchOnSlide(int top) {}
    public final void setStateInternal(int state) {}
}
