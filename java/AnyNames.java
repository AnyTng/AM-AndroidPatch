import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/** The app's numbers for its own names. Android takes long to look one up, so each is looked up once. */
final class AnyNames {
    private static final Map<String, Integer> known = new HashMap<>();

    /** The number of a "string", an "id" or a "font", or 0 if the app has none of that name. */
    static int id(Context c, String name, String type) {
        String key = type + "/" + name;
        Integer n = known.get(key);
        if (n == null) known.put(key, n = c.getResources().getIdentifier(name, type, c.getPackageName()));
        return n;
    }

    private AnyNames() {}
}
