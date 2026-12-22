import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import apple.MediaBrowser;
import apple.MediaBrowserOwner;
import apple.MediaMetadata;
import apple.Player;
import apple.PlayerEvents;
import apple.PlayerHub;
import com.apple.android.music.common.fragment.MusicContentFragment;
import com.apple.android.music.player.fragment.PlayerMainFragment;
import java.util.Collections;
import java.util.Set;
import java.util.WeakHashMap;

/** Compares the mini player with what is playing, and puts it right when the app has stopped updating it. */
public final class AnyFollow implements Player.Listener, Runnable {
    private static final String TAG = "AnyGlass";

    /** The main screens that exist. There are two for a moment when the app opens a new one over the old. */
    private static final Set<Object> screens = Collections.newSetFromMap(new WeakHashMap<Object, Boolean>());

    private final Object fragment;
    private final View root;
    private final Handler main = new Handler(Looper.getMainLooper());
    private boolean on;
    private int wrong;

    AnyFollow(Object fragment, View root) {
        this.fragment = fragment;
        this.root = root;
        screens.add(fragment);
    }

    /**
     * Called by the app where a main screen that closes takes the event hub off the player. The hub is shared, so with
     * another screen open that would leave its mini player without news for good.
     */
    public static void leave(Player player, Player.Listener hub) {
        if (screens.isEmpty()) player.removeListener(hub);
        else Log.i(TAG, "the hub stays for the open screen");
    }

    void start() {
        if (on) return;
        on = true;
        screens.add(fragment);
        PlayerHub.add(this);
        main.postDelayed(this, 1500);
    }

    void stop() {
        on = false;
        screens.remove(fragment);
        PlayerHub.remove(this);
        main.removeCallbacks(this);
    }

    @Override public void onEvents(Player p, Player.Events e) {
        soon(250);
    }

    private void soon(long ms) {
        if (!on) return;
        main.removeCallbacks(this);
        main.postDelayed(this, ms);
    }

    @Override public void run() {
        if (!on) return;
        boolean ok = true;
        try {
            ok = check();
        } catch (Throwable t) {
            Log.w(TAG, "follow", t);
        }
        soon(ok ? 1000 : 250);
    }

    private boolean check() {
        MediaBrowser p = ((MediaBrowserOwner) fragment).getMediaBrowser();
        PlayerMainFragment f = ((MusicContentFragment) fragment).getPlayer();
        if (p == null || f == null || f.binding == null || !root.isShown()) return true;
        View player = ((ViewDataBinding) f.binding).root;
        int want = !p.getPlayWhenReady() ? 2 : p.getPlaybackState() == 3 ? 1 : 0;
        MediaMetadata m = p.getMediaMetadata();
        String title = m == null || m.title == null ? null : m.title.toString();
        View button = view(player, "mini_player_play_btn");
        TextView name = (TextView) view(player, "mini_player_title");
        if (button == null || name == null) return true;
        boolean showsPlay = text("play_button").contentEquals(String.valueOf(button.getContentDescription()));
        boolean right = (want == 0 || showsPlay == (want == 2)) && (title == null || String.valueOf(name.getText()).startsWith(title));
        if (right) {
            if (wrong > 1) Log.w(TAG, "bar right again after " + wrong);
            wrong = 0;
            return true;
        }
        if (++wrong < 2) return false;
        if (wrong == 2 || wrong % 20 == 0) {
            Log.w(TAG, "bar wrong " + wrong + ": wants " + want + " '" + title + "' shows " + (showsPlay ? "play" : "pause") + " '" + name.getText()
                + "' listening " + PlayerHub.listeners.contains(f.listener) + " of " + PlayerHub.listeners.size());
        }
        ViewDataBinding d = (ViewDataBinding) f.binding;
        if (wrong > 2) {
            // A refresh that never finished blocks every later one.
            d.executing = false;
            d.pending = false;
        }
        Player.Listener listener = (Player.Listener) f.listener;
        if (!PlayerHub.listeners.contains(listener)) PlayerHub.add(listener);
        p.removeListener(PlayerHub.hub);
        p.addListener(PlayerHub.hub);
        if (m != null) listener.onMediaMetadataChanged(m);
        listener.onEvents(p, PlayerEvents.of(4, 0, 8, 9));
        d.executePendingBindings();
        return false;
    }

    private String text(String name) {
        return root.getResources().getString(root.getResources().getIdentifier(name, "string", root.getContext().getPackageName()));
    }

    private static View view(View in, String name) {
        return in.findViewById(in.getResources().getIdentifier(name, "id", in.getContext().getPackageName()));
    }
}
