
import android.content.Context;
import android.content.res.Resources;
import android.util.Log;
import android.view.View;
import apple.Function0;
import apple.Navigation;
import apple.Option;
import apple.Options;
import apple.State;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/** The drop-downs and sheets of options that the app builds with Compose. Their options go into our menu instead. */
public final class AnyChoices {
    private static final String TAG = "AnyChoices";
    private static final int MOST = 12;

    private static final class Drop {
        final WeakReference<State> open;
        final WeakReference<Object> content;

        Drop(State open, Object content) {
            this.open = new WeakReference<>(open);
            this.content = new WeakReference<>(content);
        }
    }

    private static final List<Drop> drops = new ArrayList<>();

    private AnyChoices() {}

    /** The app is about to build a drop-down. True to keep it from doing so, because it will open as ours. */
    public static boolean take(State open, Object content) {
        try {
            AnyGlass g = AnyGlass.live();
            if (g == null || AnyBar.last == null || read(content, g.root) == null) return false;
            boolean known = false;
            for (Drop d : drops) known |= d.open.get() == open;
            if (!known && !AnyButton.here()) return false;
            for (int i = drops.size() - 1; i >= 0; i--) {
                Object s = drops.get(i).open.get();
                if (s == null || s == open || drops.size() >= MOST && i == 0) drops.remove(i);
            }
            drops.add(new Drop(open, content));
            AnyButton.keep(content);
            return true;
        } catch (Throwable e) {
            Log.w(TAG, "the app's own drop-down stays", e);
            return false;
        }
    }

    /** The app says that a drop-down is open by changing its state, so that is where to look. */
    static void check() {
        final AnyBar bar = AnyBar.last;
        if (bar == null) return;
        for (final Drop d : drops) {
            State s = d.open.get();
            if (s == null || !Boolean.TRUE.equals(s.getValue())) continue;
            s.setValue(Boolean.FALSE);
            final Object content = d.content.get();
            if (content == null) continue;
            bar.post(new Runnable() {
                @Override public void run() {
                    open(content, bar);
                }
            });
            return;
        }
    }

    private static void open(Object content, AnyBar bar) {
        try {
            List<AnyMenu.Choice> c = read(content, bar);
            if (c != null && !c.isEmpty()) AnyMenu.choose(bar, c, bar.more());
        } catch (Throwable e) {
            Log.e(TAG, "no menu", e);
        }
    }

    /** A page is about to show a sheet of options. True if they open as our menu, out of the button that was tapped. */
    public static boolean sheet(Options o) {
        try {
            final AnyBar bar = AnyBar.last;
            final AnyMenu.Anchor from = AnyMenu.tapped();
            if (bar == null || from == null) return false;
            final List<AnyMenu.Choice> all = read(o);
            if (all == null) return false;
            bar.post(new Runnable() {
                @Override public void run() {
                    try {
                        AnyMenu.choose(bar, all, from);
                    } catch (Throwable e) {
                        Log.e(TAG, "no menu", e);
                    }
                }
            });
            return true;
        } catch (Throwable e) {
            Log.w(TAG, "the app's own sheet stays", e);
            return false;
        }
    }

    /** What a sheet holds, or null if there is more to it than options with icons of the app's own. */
    private static List<AnyMenu.Choice> read(Options o) {
        if (o == null || o.all == null || o.all.isEmpty()) return null;
        List<AnyMenu.Choice> out = new ArrayList<>();
        for (Object x : o.all) {
            if (!(x instanceof Option)) return null;
            Option i = (Option) x;
            final Function0 go = i.go;
            if (go == null || i.words == null || i.words.text == null || i.icon != null && i.icon.id == null) return null;
            AnyMenu.Choice c = new AnyMenu.Choice(i.words.text, i.icon == null ? 0 : i.icon.id, new Runnable() {
                @Override public void run() {
                    go.invoke();
                }
            });
            // These lead to a sheet, a question or another page.
            c.leaves = true;
            out.add(c);
        }
        return out;
    }

    /**
     * What a drop-down holds, or null if it is one we don't know. The app has two kinds: a plain list of options, and
     * the one at the top of a tab, which also leads to the settings.
     */
    private static List<AnyMenu.Choice> read(Object content, View v) throws IllegalAccessException {
        Object inside = AnyButton.field(content, Object.class);
        if (inside == null) return null;
        List<?> list = (List<?>) AnyButton.field(inside, List.class);
        if (list == null) list = (List<?>) AnyButton.field(inside, ArrayList.class);
        final Context c = (Context) AnyButton.field(inside, Context.class);
        if (list == null && c == null) return null;
        List<AnyMenu.Choice> out = new ArrayList<>();
        if (list != null) for (Object o : list) {
            Object words = AnyButton.field(o, String.class);
            final Object go = AnyButton.field(o, Function0.class);
            Object icon = AnyButton.field(o, int.class);
            if (words == null || go == null) return null;
            out.add(new AnyMenu.Choice((String) words, icon == null ? 0 : (Integer) icon, new Runnable() {
                @Override public void run() {
                    ((Function0) go).invoke();
                }
            }));
        }
        if (c == null) return out;
        Object known = AnyButton.field(inside, boolean.class);
        lead(out, v, c, "settings", "action_settings", list != null && !list.isEmpty());
        if (Boolean.TRUE.equals(known)) lead(out, v, c, "account_settings", "action_account_settings", false);
        return out;
    }

    private static void lead(List<AnyMenu.Choice> out, View v, final Context c, String words, String to, boolean line) {
        Resources r = v.getResources();
        String p = v.getContext().getPackageName();
        int s = r.getIdentifier(words, "string", p);
        final int id = r.getIdentifier(to, "id", p);
        if (s == 0 || id == 0) return;
        AnyMenu.Choice o = new AnyMenu.Choice(r.getString(s), 0, new Runnable() {
            @Override public void run() {
                Navigation.to(c, id, null, 6);
            }
        });
        o.line = line;
        o.leaves = true;
        o.drawn = new AnyGlyph(to.equals("action_settings"), v.getResources(), v.getContext().getPackageName());
        out.add(o);
    }
}
