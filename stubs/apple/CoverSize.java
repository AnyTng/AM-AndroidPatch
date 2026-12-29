package apple;

import android.view.View;

/** Makes the open player's cover smaller while the music is paused. */
public class CoverSize {
    public native void set(View cover, int state, boolean seeking);
}
