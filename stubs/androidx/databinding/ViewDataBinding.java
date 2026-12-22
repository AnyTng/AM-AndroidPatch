package androidx.databinding;

import android.view.View;

public abstract class ViewDataBinding {
    public boolean pending;
    public boolean executing;
    public final View root = null;

    public final void executePendingBindings() {}
}
