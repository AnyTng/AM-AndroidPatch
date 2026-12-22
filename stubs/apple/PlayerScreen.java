package apple;

import android.view.View;
import java.util.List;

/** What fills the open player: the song, the lyrics or the queue. */
public interface PlayerScreen {
    List<View> getViews();
}
