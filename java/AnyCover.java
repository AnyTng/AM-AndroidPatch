import apple.Saved;
import com.apple.android.music.mediaapi.models.Album;
import com.apple.android.music.mediaapi.models.MediaEntity;
import com.apple.android.music.model.ArtworkVariant;
import com.apple.android.music.model.ArtworkVariantType;
import com.apple.android.music.model.ArtworkVariants;
import com.apple.android.music.model.ArtworkVariantsInfo;
import com.apple.android.music.model.CollectionItemView;
import com.apple.android.music.model.JoeColor;
import java.util.Map;

/** Gives a song its own cover. The app asks the library for the album's, and the library keeps two albums with the same name as one. */
public final class AnyCover {
    private static final String STORE = "https://is1-ssl.mzstatic.com/image/thumb/";
    private static final int SONG = 1, ALBUM = 3, OTHER_SONG = 36;

    /** Where the song's cover is, with room for its size, or null to leave it to the app. */
    public static String of(CollectionItemView song, ArtworkVariantType kind) {
        String cover = kind == ArtworkVariantType.DEFAULT ? find(song) : null;
        return cover == null ? null : cover + "/{w}x{h}{c}.jpg";
    }

    /** The number that the playing song's picture goes by: its own, or its album's. */
    public static long id(CollectionItemView song) {
        long own = song.getPersistentId();
        return own != 0 && find(song) != null ? own : song.getCollectionPersistentId();
    }

    /** What that number belongs to. The app never uses a song's here, so file() knows ours by it. */
    public static int kind(long id, CollectionItemView song) {
        return id == song.getCollectionPersistentId() ? ALBUM : SONG;
    }

    /** The picture for the notification, the mini player and the player's background. */
    public static String file(int kind, String token) {
        return kind == SONG && inStore(token) ? STORE + token + "/600x600bb.jpg" : null;
    }

    /**
     * An album's page takes its colours from the library first, and for two albums with the same name those may be the
     * other one's. The store's page knows its own. The library's page finds them in its songs that have the same cover.
     */
    public static void colours(Album page, CollectionItemView album) {
        String kept = album == null ? null : background(album.getArtworkVariantsInfo());
        if (kept == null) return;
        String own = page.getArtworkBGColor();
        if (own != null) {
            if (!own.equalsIgnoreCase(kept)) album.setArtworkVariantsInfo("{}");
            return;
        }
        MediaEntity[] songs = page.getTrackEntities();
        String cover = token(album);
        if (songs == null || cover == null) return;
        for (MediaEntity song : songs) {
            if (song == null || song.getArtworkBGColor() == null || !cover.equals(song.getFetchableArtworkToken())) continue;
            if (!song.getArtworkBGColor().equalsIgnoreCase(kept)) album.setArtworkVariantsInfo(written(song));
            return;
        }
    }

    private static String background(ArtworkVariantsInfo all) {
        ArtworkVariants covers = all == null ? null : all.getArtworkContentMap();
        ArtworkVariant square = covers == null ? null : covers.getStaticSquare();
        JoeColor colours = square == null ? null : square.getJoeColor();
        return colours == null ? null : colours.getBgColor();
    }

    /** A song's colours, the way the library writes down an album's. */
    private static String written(MediaEntity song) {
        StringBuilder s = new StringBuilder("{\"artworkContentMap\":{\"static-square\":{\"joeColor\":{\"bgColor\":\"");
        s.append(song.getArtworkBGColor()).append('"');
        String[] text = song.getArtworkJoeColors();
        for (int i = 0; text != null && i < text.length && i < 4; i++) {
            s.append(",\"textColor").append(i + 1).append("\":\"").append(text[i]).append('"');
        }
        return s.append("}}}}").toString();
    }

    private static String token(CollectionItemView item) {
        Map<ArtworkVariantType, String> all = item.getAllArtworkTokens();
        return all == null ? null : all.get(ArtworkVariantType.DEFAULT);
    }

    private static String find(CollectionItemView song) {
        int type = song.getContentType();
        if (type != SONG && type != OTHER_SONG) return null;
        long album = song.getCollectionPersistentId();
        // A download has to show its cover without a connection.
        if (album == 0 || Saved.has(album)) return null;
        String token = token(song);
        return inStore(token) ? STORE + token : null;
    }

    /** Covers that people add themselves have only a number, and only the library knows where they are. */
    private static boolean inStore(String token) {
        return token != null && token.contains("/v4/") && !token.contains("://");
    }
}
