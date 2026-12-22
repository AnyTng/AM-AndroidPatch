package apple;

import android.content.Context;
import android.content.res.ColorStateList;
import android.view.Menu;
import android.widget.FrameLayout;

public abstract class NavigationBar extends FrameLayout {
    public NavigationBar(Context c) { super(c); }
    public Menu getMenu() { return null; }
    public int getSelectedItemId() { return 0; }
    public void setSelectedItemId(int id) {}
    public ColorStateList getItemTextColor() { return null; }
}
