import android.view.View;
import android.graphics.RenderNode;

/** What lies under the glass of the buttons at the top: the app's main screen, or any other page with such buttons. */
interface AnyGround {
    /** The page as one drawing, in the place where the glass lies. */
    RenderNode picture();

    /** Whether [v] is on this page. */
    boolean holds(View v);

    /** What shows where the page is empty. */
    int backdrop();

    /** Whether something hides the buttons. */
    boolean covered();

    /** How far the status bar reaches into the page, in pixels. */
    float top();

    /** Asks for frames until the glass rests. */
    void kick();
}
