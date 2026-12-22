package apple;

public abstract class Timeline {
    public int getNextWindowIndex(int index, int repeatMode, boolean shuffle) { return 0; }
    public final boolean isEmpty() { return false; }
    public final void getWindow(int index, Window w) {}

    public static final class Window {
        public MediaItem mediaItem;
    }
}
