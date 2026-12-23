
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.graphics.Canvas;
import android.graphics.Color;

/** The glass itself. The page is already on the GPU as one node, and every pane draws that node through a shader. */
final class AnyMaterial {
    /** How much of the light and the dark look a page gets, from 0 to 1. */
    float dark;
    final float dp;
    private final RenderNode page;
    final Soft soft;
    int backdrop;
    /** How much darker the page is than it was drawn, from 0 to 1. */
    float veil;

    AnyMaterial(RenderNode page, float dp) {
        this.page = page;
        this.dp = dp;
        soft = new Soft();
    }

    /** How much of the page is seen only as a wide blur. White text on a black page needs more of it. */
    float haze() {
        return mix(0.53f, 0.78f, dark);
    }

    static RenderEffect blur(float sigma) {
        float r = Math.max(0.01f, (sigma - 0.5f) / 0.57735f);
        return RenderEffect.createBlurEffect(r, r, Shader.TileMode.CLAMP);
    }

    /** The page under a wide blur. One layer serves every pane that looks at the same part of it. */
    final class Soft {
        final RenderNode node = new RenderNode("glass soft");
        private int top = Integer.MIN_VALUE;
        private int height;
        private int width;

        Soft() {
            node.setRenderEffect(blur(15f * AnyMaterial.this.dp));
        }

        /** [over] lies on the page and is blurred with it. */
        void record(int width, int top, int height, RenderNode over) {
            if (over == null && this.top == top && this.height == height && this.width == width && node.hasDisplayList()) return;
            this.top = top;
            this.height = height;
            this.width = width;
            node.setPosition(0, 0, width, height);
            RecordingCanvas c = node.beginRecording();
            c.drawColor(backdrop);
            c.translate(0f, -top);
            c.drawRenderNode(page);
            if (over != null) c.drawRenderNode(over);
            node.endRecording();
        }
    }

    /** Light under a finger: [all] over the whole shape and [spot] more at [x, y], fading over [reach] dp. */
    static final class Light {
        float x;
        float y;
        float spot;
        float all;
        float reach = 70f;

        Light at(float x, float y) {
            this.x = x;
            this.y = y;
            return this;
        }

        /** What iOS does with a button that is held. */
        Light pressed(float amount) {
            amount = Math.max(0f, amount);
            spot = 0.49f * amount;
            all = 0.26f * amount;
            reach = 70f;
            return this;
        }

        /** The same while the light runs out into the glass. */
        Light pressed(float amount, AnyGlow g) {
            pressed(amount);
            reach = g.reach(reach);
            return this;
        }
    }

    void stale() {
        soft.top = Integer.MIN_VALUE;
    }

    /** Draws what is behind the glass into [c], whose origin is at [left, top] of the page. */
    void behind(Canvas c, float left, float top, Soft wide, RenderNode over, float amount) {
        c.save();
        c.drawColor(backdrop);
        c.translate(-left, -top);
        c.drawRenderNode(page);
        if (veil > 0f) c.drawColor(Color.argb((int) (255 * veil), 0, 0, 0));
        if (over != null) c.drawRenderNode(over);
        if (wide != null) {
            c.translate(0f, wide.top);
            wide.node.setAlpha(amount);
            c.drawRenderNode(wide.node);
        }
        c.restore();
    }

    /** How far the light of a finger on a menu reaches, in dp. */
    private static final float NEAR = 127f;

    final class Pane {
        final RenderNode node = new RenderNode("glass pane");
        final RuntimeShader shader = AnyShaders.take(AnyShaders.GLASS);
        private RenderEffect fine = blur(0.8f * dp);
        private boolean menu;
        private RectF option;
        /** How much colour the glass has of its own. At 0 it is clear and only bends what lies behind it. */
        private float tone = 1f;
        /** From the glass of a button, 0, to that of a menu, 1. */
        private float body = 1f;

        /** A menu is a thicker glass: darker or whiter, with a wide shadow, and the page behind it blurred by [sigma]. */
        void thick(float sigma, float tone, float body) {
            menu = true;
            this.tone = tone;
            this.body = body;
            fine = blur(Math.max(0.5f, sigma) * dp);
        }

        /**
         * How much the edge bends what lies behind like that of a menu at rest, from 0 to 1: over 18 dp, and up to 48 dp
         * far. Small glass, and glass on the move, bends by its own size.
         */
        void bend(float amount) {
            shader.setFloatUniform("deep", 18f * dp, 48f * dp, amount);
        }

        /** Colours the two shapes, each with a strength from 0 to 1. It counts from the next [set] on. */
        void dye(int a, float strongA, int b, float strongB) {
            shader.setFloatUniform("dyea", red(a) * strongA, green(a) * strongA, blue(a) * strongA, strongA);
            shader.setFloatUniform("dyeb", red(b) * strongB, green(b) * strongB, blue(b) * strongB, strongB);
        }

        /**
         * The light of a finger at [x, y] on a menu, and the option under it in [row], as strong as [shown]. Both are
         * from iOS 26. On dark glass the option is light that is added, so colours stay as strong as they are. On white
         * glass it is a shade, and what shows there is how the finger's light takes the shade away. They count from the
         * next [set] on.
         */
        void finger(AnyGlow g, float x, float y, RectF row, float round, float shown) {
            float k = dark;
            option = shown > 0.004f ? row : null;
            shader.setFloatUniform("beam", x, y, g.reach(NEAR) * dp, g.amount());
            shader.setFloatUniform("bright", mix(0.020f, 0.049f, k), 0.104f);
            shader.setFloatUniform("mark", option == null ? 0f : Math.min(1f, shown) * (k > 0.5f ? 0.094f : -0.148f), k > 0.5f ? 0.67f : 0f, round);
        }

        /** For the last time: this pane is never drawn again. */
        void free() {
            shader.setFloatUniform("beam", 0f, 0f, 1f, 0f);
            shader.setFloatUniform("mark", 0f, 0f, 0f);
            shader.setFloatUniform("deep", 0f, 0f, 0f);
            dye(0, 0f, 0, 0f);
            AnyShaders.give(AnyShaders.GLASS, shader);
        }

        /** Blurs what lies behind by [sigma] and does without the wide blur, for small glass on its own. */
        void clear(float sigma) {
            fine = blur(sigma * dp);
        }

        /** [a] and [b] are the shapes and [pill] the selected tab, all in the pane's own pixels. */
        void set(RectF a, float radius, RectF b, float merge, RectF pill, float pillAlpha, Light la, Light lb, float alpha) {
            float k = dark;
            shader.setFloatUniform("ra", a.left, a.top, a.right, a.bottom);
            RectF s = b == null ? a : b;
            shader.setFloatUniform("rb", s.left, s.top, s.right, s.bottom);
            RectF p = option != null ? option : pill == null ? a : pill;
            shader.setFloatUniform("pill", p.left, p.top, p.right, p.bottom);
            shader.setFloatUniform("rad", radius);
            shader.setFloatUniform("k", b == null ? 0f : merge);
            shader.setFloatUniform("u", dp);
            float m = menu ? body : 0f;
            shader.setFloatUniform("mixl", mix(mix(0.58f, 0.62f, k), mix(0.38f, 0.95f, k), m), mix(mix(1.2f, 0.95f, k), mix(0.55f, 0.95f, k), m));
            shader.setFloatUniform("lift", mix(mix(108f, 43f, k), mix(150f, 29f, k), m) / 255f);
            shader.setFloatUniform("tone", tone);
            // White text needs 4.5 times the light of what it lies on, so the glass gets no brighter than 0.183. It
            // slows down from 0.09 on, or bright covers would turn flat. Black text on light glass has enough.
            shader.setFloatUniform("limit", mix(1.2f, mix(0.09f, 0.03f, m), k), mix(1.4f, 0.183f, k));
            shader.setFloatUniform("edge", mix(0.26f, 0.20f, k), mix(mix(0.40f, 0.12f, m), 0.45f, k),
                mix(mix(0.035f, 0.05f, k), mix(0.13f, 0.24f, k), m), mix(5f, 16f, m));
            shader.setFloatUniform("shade", pillAlpha * mix(0.045f, 0.42f, k), pillAlpha * mix(0.28f, 0f, k));
            shader.setFloatUniform("glow", la.x, la.y, lb.x, lb.y);
            shader.setFloatUniform("glowA", la.spot, la.all, la.reach * dp);
            shader.setFloatUniform("glowB", lb.spot, lb.all, lb.reach * dp);
            shader.setFloatUniform("vis", alpha);
            node.setRenderEffect(RenderEffect.createChainEffect(RenderEffect.createRuntimeShaderEffect(shader, "content"), fine));
        }

        void record(int width, int height, float left, float top, Soft wide, RenderNode over, float amount) {
            node.setPosition(0, 0, width, height);
            RecordingCanvas c = node.beginRecording();
            behind(c, left, top, wide, over, amount);
            node.endRecording();
        }
    }

    final class Lens {
        final RenderNode node = new RenderNode("glass lens");
        final RuntimeShader shader = new RuntimeShader(AnyShaders.LENS);

        void set(RectF a, float strength, float alpha) {
            float k = dark;
            shader.setFloatUniform("ra", a.left, a.top, a.right, a.bottom);
            shader.setFloatUniform("u", dp);
            shader.setFloatUniform("power", 0.40f, 0.85f * strength);
            shader.setFloatUniform("edge", mix(0.14f, 0.10f, k) * strength, 0.55f * strength, mix(0.10f, 0.18f, k) * strength, 0.5f * strength);
            shader.setFloatUniform("vis", alpha);
            node.setRenderEffect(RenderEffect.createRuntimeShaderEffect(shader, "content"));
        }
    }

    private static float red(int c) {
        return (c >> 16 & 255) / 255f;
    }

    private static float green(int c) {
        return (c >> 8 & 255) / 255f;
    }

    private static float blue(int c) {
        return (c & 255) / 255f;
    }

    static float mix(float a, float b, float t) {
        return a + (b - a) * t;
    }
}
