package apple;

import java.util.concurrent.CopyOnWriteArraySet;

/** Passes the player's events on to the app's screens. */
public final class PlayerHub implements Player.Listener {
    public static final PlayerHub hub = null;
    public static final CopyOnWriteArraySet<Player.Listener> listeners = null;

    public static void add(Player.Listener l) {}
    public static void remove(Player.Listener l) {}
}
