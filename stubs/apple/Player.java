package apple;

public interface Player {
    int getCurrentMediaItemIndex();
    Timeline getCurrentTimeline();
    int getRepeatMode();
    boolean getShuffleModeEnabled();
    void seekToNextMediaItem();
    void seekToPreviousMediaItem();
    boolean getPlayWhenReady();
    int getPlaybackState();
    MediaMetadata getMediaMetadata();
    void addListener(Listener l);
    void removeListener(Listener l);

    interface Listener {
        default void onEvents(Player p, Events e) {}
        default void onMediaMetadataChanged(MediaMetadata m) {}
    }

    final class Events {}
}
