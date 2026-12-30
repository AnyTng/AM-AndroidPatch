.class final LAnyMenu$Stage;
.super Landroid/view/ViewGroup;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stage"
.end annotation


# instance fields
.field private final a:Landroid/graphics/RectF;

.field private final b:Landroid/graphics/RectF;

.field private final bars:Landroid/graphics/Path;

.field private final behind:Landroid/graphics/RenderNode;

.field private final bend:Landroid/graphics/RuntimeShader;

.field private final bent:Landroid/graphics/RenderNode;

.field private final calm:Landroid/graphics/RectF;

.field private final card:Landroid/graphics/RenderNode;

.field private final cover:Landroid/graphics/RenderNode;

.field private final down:LAnyMenu$Arrow;

.field private entered:Z

.field private face:LAnyMenu$Card;

.field private final faint:LAnySpring;

.field private final far:LAnySpring;

.field private final first:Landroid/graphics/RectF;

.field private final flare:LAnyMaterial$Light;

.field private final ghost:Landroid/graphics/RenderNode;

.field private final glow:LAnyGlow;

.field private final iconBend:Landroid/graphics/RuntimeShader;

.field private kept:Landroid/graphics/Picture;

.field private lastAt:J

.field private lastX:F

.field private lastY:F

.field private final lh:LAnySpring;

.field private final lifted:Landroid/graphics/RenderNode;

.field private final line:Landroid/graphics/RenderNode;

.field private final list:Landroid/graphics/RenderNode;

.field private lit:Landroid/view/View;

.field private final lw:LAnySpring;

.field private final lx:LAnySpring;

.field private final ly:LAnySpring;

.field private moved:Z

.field private final none:LAnyMaterial$Light;

.field offX:F

.field offY:F

.field private on:Z

.field private options:Landroid/view/ViewGroup;

.field private final outline:Landroid/graphics/Outline;

.field private outside:Z

.field private final pane:LAnyMaterial$Pane;

.field private past:F

.field private final pullX:LAnySpring;

.field private final pullY:LAnySpring;

.field private final row:Landroid/graphics/RectF;

.field final rows:LAnyMenu$Rows;

.field private final scroll:Landroid/widget/ScrollView;

.field private scrolled:Z

.field private scrolls:Z

.field private final shown:LAnySpring;

.field private final slop:I

.field private source:Landroid/view/View;

.field private startX:F

.field private startY:F

.field final synthetic this$0:LAnyMenu;

.field title:Landroid/view/View;

.field private final tmp:Landroid/graphics/RectF;

.field final whole:Landroid/graphics/RenderNode;

.field private x:F

.field private y:F


# direct methods
.method constructor <init>(LAnyMenu;Landroid/content/Context;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    new-instance v0, LAnyMaterial$Pane;

    # getter for: LAnyMenu;->material:LAnyMaterial;
    invoke-static {p1}, LAnyMenu;->access$1100(LAnyMenu;)LAnyMaterial;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, LAnyMaterial$Pane;-><init>(LAnyMaterial;)V

    iput-object v0, p0, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    const-string v0, "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float rad;\nuniform float k;\nuniform float2 power;\nuniform float2 most;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nhalf4 main(float2 p) {\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float t = clamp(1.0 - max(-sd, 0.0) / max(min(power.x * ma, most.x), 1.0), 0.0, 1.0);\n    return content.eval(p - n * (min(power.y * ma, most.y) * (1.0 - sqrt(max(1.0 - t * t, 0.0))))) * half(cov * vis);\n}\n"

    invoke-static {v0}, LAnyShaders;->take(Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    iput-object v1, p0, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "menu rows"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "menu rows bent"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "menu icon"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    new-instance v1, LAnyMaterial$Light;

    invoke-direct {v1}, LAnyMaterial$Light;-><init>()V

    iput-object v1, p0, LAnyMenu$Stage;->none:LAnyMaterial$Light;

    new-instance v1, LAnyMaterial$Light;

    invoke-direct {v1}, LAnyMaterial$Light;-><init>()V

    iput-object v1, p0, LAnyMenu$Stage;->flare:LAnyMaterial$Light;

    invoke-static {v0}, LAnyShaders;->take(Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    iput-object v0, p0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu cover"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu card"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu cover and card"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/Outline;

    invoke-direct {v0}, Landroid/graphics/Outline;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu whole"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu behind"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->behind:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->bars:Landroid/graphics/Path;

    new-instance v0, LAnyMenu$Arrow;

    # invokes: LAnyMenu;->ink()I
    invoke-static {p1}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v1

    const v2, 0x400ccccd    # 2.2f

    invoke-direct {v0, p1, v1, v2}, LAnyMenu$Arrow;-><init>(LAnyMenu;IF)V

    iput-object v0, p0, LAnyMenu$Stage;->down:LAnyMenu$Arrow;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu title"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->far:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->faint:LAnySpring;

    new-instance v0, LAnyGlow;

    invoke-direct {v0}, LAnyGlow;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->glow:LAnyGlow;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyMenu$Stage;->row:Landroid/graphics/RectF;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->shown:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->lx:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->ly:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->lw:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyMenu$Stage;->lh:LAnySpring;

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, LAnyMenu$Stage;->slop:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LAnyMenu$Stage;->setWillNotDraw(Z)V

    new-instance v0, LAnyMenu$Rows;

    invoke-direct {v0, p1, p2}, LAnyMenu$Rows;-><init>(LAnyMenu;Landroid/content/Context;)V

    iput-object v0, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    # getter for: LAnyMenu;->night:Z
    invoke-static {p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result p2

    if-eqz p2, :cond_138

    const p2, -0x4c000001

    goto :goto_13a

    :cond_138
    const/high16 p2, -0x80000000

    :goto_13a
    invoke-virtual {v3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3fc00000    # 1.5f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    mul-float/2addr v2, p2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result p2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr p2, v2

    float-to-int p2, p2

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {v3, p2, v4}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    new-instance p2, Landroid/graphics/drawable/InsetDrawable;

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v4, v5

    float-to-int v6, v4

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v4, v2

    float-to-int v7, v4

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    mul-float/2addr v2, v5

    float-to-int v8, v2

    const/4 v4, 0x0

    move-object v2, p2

    move v5, v6

    move v6, v7

    move v7, v8

    invoke-direct/range {v2 .. v7}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v1, p2}, Landroid/widget/ScrollView;->setVerticalScrollbarThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x40c00000    # 6.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->setScrollBarSize(I)V

    const/4 p1, 0x2

    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 p2, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, p2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v1}, LAnyMenu$Stage;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(LAnyMenu$Stage;)LAnyMenu$Card;
    .registers 1

    iget-object p0, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    return-object p0
.end method

.method static synthetic access$6300(LAnyMenu$Stage;)Landroid/widget/ScrollView;
    .registers 1

    iget-object p0, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$900(LAnyMenu$Stage;Landroid/view/View;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, LAnyMenu$Stage;->light(Landroid/view/View;Z)V

    return-void
.end method

.method private aim()V
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v1, v1, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_1b

    :cond_16
    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p0, v0}, LAnyMenu$Stage;->base(Landroid/graphics/RectF;)V

    :goto_1b
    iget-boolean v0, p0, LAnyMenu$Stage;->entered:Z

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v1

    if-nez v1, :cond_2d

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    if-eqz v1, :cond_39

    :cond_2d
    iget-object v1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v2, p0, LAnyMenu$Stage;->x:F

    iget v3, p0, LAnyMenu$Stage;->y:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_3b

    :cond_39
    const/4 v1, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    or-int/2addr v0, v1

    iput-boolean v0, p0, LAnyMenu$Stage;->entered:Z

    if-nez v0, :cond_42

    return-void

    :cond_42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, LAnyMenu$Stage;->lastAt:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3b83126f    # 0.004f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v3, p0, LAnyMenu$Stage;->y:F

    iget v4, p0, LAnyMenu$Stage;->lastY:F

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    const v4, 0x3d75c28f    # 0.06f

    div-float/2addr v2, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v4, p0, LAnyMenu$Stage;->lastX:F

    iget v5, p0, LAnyMenu$Stage;->x:F

    sub-float v6, v5, v4

    mul-float/2addr v6, v2

    add-float/2addr v4, v6

    iput v4, p0, LAnyMenu$Stage;->lastX:F

    iget v4, p0, LAnyMenu$Stage;->lastY:F

    iget v6, p0, LAnyMenu$Stage;->y:F

    sub-float/2addr v6, v4

    mul-float/2addr v6, v2

    add-float/2addr v4, v6

    iput v4, p0, LAnyMenu$Stage;->lastY:F

    iput-wide v0, p0, LAnyMenu$Stage;->lastAt:J

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v2, p0, LAnyMenu$Stage;->x:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float/2addr v5, v0

    iget v0, p0, LAnyMenu$Stage;->y:F

    iget-object v1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget v4, p0, LAnyMenu$Stage;->y:F

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr v0, v1

    iget v1, p0, LAnyMenu$Stage;->past:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_b2

    iget v0, p0, LAnyMenu$Stage;->past:F

    :cond_b2
    invoke-direct {p0, v5}, LAnyMenu$Stage;->lean(F)F

    move-result v1

    invoke-direct {p0, v0}, LAnyMenu$Stage;->lean(F)F

    move-result v0

    iget-boolean v2, p0, LAnyMenu$Stage;->scrolls:Z

    if-nez v2, :cond_e1

    iget-boolean v2, p0, LAnyMenu$Stage;->moved:Z

    if-eqz v2, :cond_e1

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v4, -0x3f000000    # -8.0f

    mul-float/2addr v2, v4

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v4, v5

    const v5, 0x3bd4fdf4    # 0.0065f

    mul-float/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v0, v2

    :cond_e1
    iget-object v2, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    const/high16 v3, 0x41800000    # 16.0f

    const v4, 0x3f4ccccd    # 0.8f

    const/4 v5, 0x0

    invoke-virtual {v2, v1, v3, v4, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    invoke-virtual {v1, v0, v3, v4, v5}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method private along(Landroid/graphics/Canvas;)V
    .registers 6

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v3, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    iget-object v1, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method private bars()Landroid/graphics/Insets;
    .registers 4

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->root:Landroid/view/View;
    invoke-static {v0}, LAnyMenu;->access$800(LAnyMenu;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-nez v0, :cond_f

    sget-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    goto :goto_1c

    :cond_f
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    :goto_1c
    return-object v0
.end method

.method private bolder(Landroid/graphics/Canvas;Landroid/view/ViewGroup;Landroid/view/ViewGroup;FF)Z
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v9, p5

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v3}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v3

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v3}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v3

    iget-object v3, v3, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    # invokes: LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;
    invoke-static {v3, v1}, LAnyMenu$Rows;->access$500(LAnyMenu$Rows;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, v0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    # invokes: LAnyMenu$Rows;->text(Landroid/view/View;)Landroid/widget/TextView;
    invoke-static {v4, v2}, LAnyMenu$Rows;->access$3600(LAnyMenu$Rows;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v3, :cond_1b0

    if-eqz v4, :cond_1b0

    invoke-direct {v0, v3}, LAnyMenu$Stage;->one(Landroid/widget/TextView;)Z

    move-result v6

    if-eqz v6, :cond_1b0

    invoke-direct {v0, v4}, LAnyMenu$Stage;->one(Landroid/widget/TextView;)Z

    move-result v6

    if-eqz v6, :cond_1b0

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_45

    goto/16 :goto_1b0

    :cond_45
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    move v6, v5

    :goto_4a
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ge v6, v7, :cond_5c

    invoke-interface {v10, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    const/16 v11, 0x590

    if-lt v7, v11, :cond_59

    return v5

    :cond_59
    add-int/lit8 v6, v6, 0x1

    goto :goto_4a

    :cond_5c
    const/4 v6, 0x0

    move/from16 v7, p4

    invoke-virtual {v8, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    move v6, v5

    :goto_63
    invoke-virtual/range {p3 .. p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    const/high16 v11, 0x40000000    # 2.0f

    if-ge v6, v7, :cond_92

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-ne v7, v4, :cond_72

    goto :goto_8f

    :cond_72
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual/range {p3 .. p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v11

    sub-float/2addr v13, v14

    invoke-virtual {v8, v12, v13}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v7, v8}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_8f
    add-int/lit8 v6, v6, 0x1

    goto :goto_63

    :cond_92
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/ViewGroup;

    if-eqz v6, :cond_a1

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    goto :goto_a2

    :cond_a1
    move-object v6, v1

    :goto_a2
    const/high16 v12, 0x437f0000    # 255.0f

    const/4 v13, 0x1

    if-eq v6, v1, :cond_eb

    move v7, v5

    :goto_a8
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v14

    if-ge v7, v14, :cond_eb

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    if-eq v14, v3, :cond_e5

    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v15

    if-nez v15, :cond_e5

    const/high16 v15, 0x3f000000    # 0.5f

    cmpl-float v15, v9, v15

    if-lez v15, :cond_c1

    goto :goto_e5

    :cond_c1
    const/high16 v15, 0x3f800000    # 1.0f

    mul-float v16, v9, v11

    sub-float v15, v15, v16

    mul-float/2addr v15, v12

    float-to-int v15, v15

    const/4 v12, 0x0

    invoke-virtual {v8, v12, v15}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    invoke-direct {v0, v14, v1, v13}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v12

    invoke-direct {v0, v14, v1, v5}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v15

    invoke-virtual/range {p2 .. p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v11

    sub-float/2addr v15, v5

    invoke-virtual {v8, v12, v15}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v14, v8}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_e5
    :goto_e5
    add-int/lit8 v7, v7, 0x1

    const/4 v5, 0x0

    const/high16 v12, 0x437f0000    # 255.0f

    goto :goto_a8

    :cond_eb
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v12

    invoke-virtual {v4}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v14

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v15

    invoke-virtual {v4}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    iget-object v5, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {v5}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v5

    invoke-virtual {v15, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {v5}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-direct {v0, v3, v1, v13}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v5

    invoke-virtual {v3}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v6

    int-to-float v6, v6

    add-float v17, v5, v6

    invoke-direct {v0, v4, v2, v13}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v5

    invoke-virtual {v4}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v6

    int-to-float v6, v6

    add-float v18, v5, v6

    const/4 v5, 0x0

    invoke-direct {v0, v3, v1, v5}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v6

    invoke-virtual {v3}, Landroid/widget/TextView;->getTotalPaddingTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v6, v3

    invoke-virtual {v12, v5}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v6, v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v11

    sub-float/2addr v6, v1

    invoke-direct {v0, v4, v2, v5}, LAnyMenu$Stage;->inside(Landroid/view/View;Landroid/view/View;Z)F

    move-result v1

    invoke-virtual {v4}, Landroid/widget/TextView;->getTotalPaddingTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    invoke-virtual {v14, v5}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    invoke-virtual/range {p3 .. p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v11

    sub-float/2addr v1, v2

    invoke-static {v6, v1, v9}, LAnyDrop;->mix(FFF)F

    move-result v19

    const/4 v6, 0x0

    :goto_157
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v6, v1, :cond_1af

    add-int/lit8 v5, v6, 0x1

    invoke-virtual {v15, v10, v6, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v1

    invoke-virtual {v7, v10, v6, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v2

    invoke-virtual {v12, v6}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    add-float v3, v17, v3

    div-float/2addr v1, v11

    add-float/2addr v3, v1

    invoke-virtual {v14, v6}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    add-float v4, v18, v4

    div-float v16, v2, v11

    add-float v4, v4, v16

    invoke-static {v3, v4, v9}, LAnyDrop;->mix(FFF)F

    move-result v20

    sub-float v21, v20, v1

    move-object/from16 v1, p1

    move-object v2, v10

    move v3, v6

    move v4, v5

    move/from16 v22, v5

    move/from16 v5, v21

    move/from16 v21, v6

    move/from16 v6, v19

    move-object v11, v7

    move-object v7, v15

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    const/high16 v23, 0x437f0000    # 255.0f

    mul-float v1, v9, v23

    float-to-int v1, v1

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    sub-float v5, v20, v16

    move-object/from16 v1, p1

    move/from16 v3, v21

    move/from16 v4, v22

    move-object v7, v11

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    const/16 v1, 0xff

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    move/from16 v6, v22

    const/high16 v11, 0x40000000    # 2.0f

    goto :goto_157

    :cond_1af
    return v13

    :cond_1b0
    :goto_1b0
    move v1, v5

    return v1
.end method

.method private choose(Landroid/view/View;)V
    .registers 6

    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {p1}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->NESTS:Ljava/util/List;
    invoke-static {}, LAnyMenu;->access$4400()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v3, p1}, LAnyMenu$Rows;->name(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    # setter for: LAnyMenu;->nests:Z
    invoke-static {v1, v2}, LAnyMenu;->access$4302(LAnyMenu;Z)Z

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # setter for: LAnyMenu;->chosen:Landroid/view/View;
    invoke-static {v1, p1}, LAnyMenu;->access$2002(LAnyMenu;Landroid/view/View;)Landroid/view/View;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_21
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {p1}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result p1

    if-eqz p1, :cond_2a

    return-void

    :cond_2a
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nests:Z
    invoke-static {p1}, LAnyMenu;->access$4300(LAnyMenu;)Z

    move-result p1

    if-nez p1, :cond_38

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, LAnyMenu$Stage;->light(Landroid/view/View;Z)V

    return-void

    :cond_38
    new-instance p1, LAnyMenu$Stage$2;

    invoke-direct {p1, p0}, LAnyMenu$Stage$2;-><init>(LAnyMenu$Stage;)V

    const-wide/16 v0, 0x4b0

    invoke-virtual {p0, p1, v0, v1}, LAnyMenu$Stage;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private drawIcon(Landroid/graphics/Canvas;)V
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    invoke-virtual {v0}, LAnyDrop;->iconShown()F

    move-result v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->iconAlpha:F
    invoke-static {v1}, LAnyMenu;->access$3800(LAnyMenu;)F

    move-result v1

    mul-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->icon:Landroid/graphics/Picture;
    invoke-static {v1}, LAnyMenu;->access$3900(LAnyMenu;)Landroid/graphics/Picture;

    move-result-object v1

    if-eqz v1, :cond_d9

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_20

    goto/16 :goto_d9

    :cond_20
    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->icon:Landroid/graphics/Picture;
    invoke-static {v2}, LAnyMenu;->access$3900(LAnyMenu;)Landroid/graphics/Picture;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Picture;->getWidth()I

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->icon:Landroid/graphics/Picture;
    invoke-static {v3}, LAnyMenu;->access$3900(LAnyMenu;)Landroid/graphics/Picture;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Picture;->getHeight()I

    move-result v3

    iget-object v4, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    mul-int/lit8 v5, v1, 0x2

    add-int/2addr v2, v5

    add-int/2addr v3, v5

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v2, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    int-to-float v1, v1

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->icon:Landroid/graphics/Picture;
    invoke-static {v3}, LAnyMenu;->access$3900(LAnyMenu;)Landroid/graphics/Picture;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/RecordingCanvas;->drawPicture(Landroid/graphics/Picture;)V

    iget-object v2, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->iconBlur()F

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    const/high16 v4, 0x3e800000    # 0.25f

    cmpl-float v4, v2, v4

    if-lez v4, :cond_7e

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v2, v4

    invoke-static {v2}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v2

    goto :goto_7f

    :cond_7e
    const/4 v2, 0x0

    :goto_7f
    invoke-virtual {v3, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v2, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    invoke-virtual {v0}, LAnyDrop;->buttonX()F

    move-result v0

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget v2, v2, LAnyDrop;->bx:F

    sub-float/2addr v0, v2

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->buttonY()F

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->by:F

    sub-float/2addr v2, v3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->button:Landroid/view/View;
    invoke-static {v2}, LAnyMenu;->access$4000(LAnyMenu;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationInWindow([I)V

    aget v2, v0, v5

    int-to-float v2, v2

    iget v3, p0, LAnyMenu$Stage;->offX:F

    sub-float/2addr v2, v3

    sub-float/2addr v2, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    int-to-float v0, v0

    iget v3, p0, LAnyMenu$Stage;->offY:F

    sub-float/2addr v0, v3

    sub-float/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_d9
    :goto_d9
    return-void
.end method

.method private drawIcons(Landroid/graphics/Canvas;IIIIFF)V
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p7

    iget-object v2, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->iconShown()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v4, v2, v3

    if-lez v4, :cond_11a

    iget-object v4, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v4}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v4

    invoke-virtual {v4}, LAnyDrop;->buttonSize()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_25

    goto/16 :goto_11a

    :cond_25
    iget-object v4, v0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    const/4 v6, 0x0

    move/from16 v7, p2

    move/from16 v8, p3

    invoke-virtual {v4, v6, v6, v7, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v4, v0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v4

    iget-object v6, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v6}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v6

    iget-object v7, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v7}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v7

    invoke-virtual {v7}, LAnyDrop;->buttonX()F

    move-result v7

    move/from16 v8, p4

    int-to-float v8, v8

    sub-float/2addr v7, v8

    iget-object v8, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v8}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v8

    invoke-virtual {v8}, LAnyDrop;->buttonY()F

    move-result v8

    move/from16 v9, p5

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget-object v9, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v9}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v9

    invoke-virtual {v9}, LAnyDrop;->spread()F

    move-result v9

    invoke-virtual {v6, v4, v7, v8, v9}, LAnyMenu$Anchor;->draw(Landroid/graphics/Canvas;FFF)V

    iget-object v4, v0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->endRecording()V

    cmpl-float v4, v1, v3

    if-lez v4, :cond_70

    iget-object v6, v0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    goto :goto_72

    :cond_70
    iget-object v6, v0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    :goto_72
    iget-object v7, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    iget v9, v6, Landroid/graphics/RectF;->left:F

    iget v10, v6, Landroid/graphics/RectF;->top:F

    iget v11, v6, Landroid/graphics/RectF;->right:F

    iget v12, v6, Landroid/graphics/RectF;->bottom:F

    const-string v8, "ra"

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v13, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    iget-object v6, v0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v15, v6, Landroid/graphics/RectF;->left:F

    iget-object v6, v0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    const-string v14, "rb"

    move/from16 v16, v6

    move/from16 v17, v7

    move/from16 v18, v8

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v6, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    const v7, 0x461c3c00    # 9999.0f

    if-lez v4, :cond_a8

    move/from16 v4, p6

    goto :goto_a9

    :cond_a8
    move v4, v7

    :goto_a9
    const-string v8, "rad"

    invoke-virtual {v6, v8, v4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v4, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    const-string v6, "k"

    invoke-virtual {v4, v6, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v1, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    iget-object v4, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v4}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v4

    if-eqz v4, :cond_c7

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->t:F

    :cond_c7
    const v4, 0x3e0f5c29    # 0.14f

    const v6, 0x3e75c28f    # 0.24f

    invoke-static {v4, v6, v3}, LAnyDrop;->smooth(FFF)F

    move-result v3

    sub-float/2addr v5, v3

    const-string v3, "power"

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v1, v3, v4, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v1, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    const-string v3, "most"

    invoke-virtual {v1, v3, v7, v7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v1, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    const-string v3, "vis"

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v1, v0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    const-string v2, "content"

    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v1

    iget-object v2, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->iconBlur()F

    move-result v2

    iget-object v3, v0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    const/high16 v4, 0x3e800000    # 0.25f

    cmpl-float v4, v2, v4

    if-lez v4, :cond_110

    iget-object v4, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v2, v4

    invoke-static {v2}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    :cond_110
    invoke-virtual {v3, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v1, v0, LAnyMenu$Stage;->ghost:Landroid/graphics/RenderNode;

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_11a
    :goto_11a
    return-void
.end method

.method private drawLift(Landroid/graphics/Canvas;)V
    .registers 14

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->dim()F

    move-result v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float v2, v0, v1

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->night:Z
    invoke-static {v3}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v3

    if-eqz v3, :cond_1a

    const v3, 0x3f07ae14    # 0.53f

    goto :goto_1c

    :cond_1a
    const/high16 v3, 0x3e800000    # 0.25f

    :goto_1c
    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->material:LAnyMaterial;
    invoke-static {v2}, LAnyMenu;->access$1100(LAnyMenu;)LAnyMaterial;

    move-result-object v2

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->night:Z
    invoke-static {v4}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v4

    if-eqz v4, :cond_38

    const v4, 0x3e99999a    # 0.3f

    goto :goto_3b

    :cond_38
    const v4, 0x3dcccccd    # 0.1f

    :goto_3b
    mul-float/2addr v0, v4

    iput v0, v2, LAnyMaterial;->veil:F

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-object v2, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, LAnyLift;->menuAt(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->menuScale()F

    move-result v0

    iget-object v2, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-direct {p0, v2}, LAnyMenu$Stage;->step(Landroid/graphics/RectF;)F

    move-result v2

    mul-float/2addr v0, v2

    invoke-direct {p0}, LAnyMenu$Stage;->pull()V

    invoke-direct {p0, p1, v0}, LAnyMenu$Stage;->drawMenu(Landroid/graphics/Canvas;F)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-object v2, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, LAnyLift;->cardAt(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->isCard()F

    move-result v0

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v2

    invoke-virtual {v2}, LAnyLift;->isCover()F

    move-result v2

    iget-object v4, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v9

    iget-object v4, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget-object v4, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v3, v3, v9, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v4, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v4

    iget-object v6, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_d9

    iget-object v6, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    invoke-virtual {v4}, Landroid/graphics/RecordingCanvas;->save()I

    int-to-float v2, v9

    iget-object v6, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v2, v6

    iget-object v8, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v8}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v2, v8

    invoke-virtual {v4, v6, v2}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    iget-object v2, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v2}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {v4}, Landroid/graphics/RecordingCanvas;->restore()V

    :cond_d9
    cmpl-float v2, v0, v7

    if-lez v2, :cond_13e

    iget-object v2, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    iget-object v6, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v6}, LAnyMenu$Card;->getWidth()I

    move-result v6

    iget-object v7, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v7}, LAnyMenu$Card;->getHeight()I

    move-result v7

    invoke-virtual {v2, v3, v3, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v2, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    iget-object v3, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v3, v2}, LAnyMenu$Card;->draw(Landroid/graphics/Canvas;)V

    iget-object v2, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v2, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    iget v1, v1, LAnyMenu$Card;->ground:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget-object v2, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    iget v2, v2, LAnyMenu$Card;->ground:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    iget v3, v3, LAnyMenu$Card;->ground:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    int-to-float v0, v10

    iget-object v1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v1}, LAnyMenu$Card;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v0, v1

    iget-object v2, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v2}, LAnyMenu$Card;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-virtual {v4, v1, v0}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_13e
    iget-object v0, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v6, p0, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->cardCorner()F

    move-result v11

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    iget-object v0, p0, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Outline;->setAlpha(F)V

    iget-object v0, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    iget-object v2, p0, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setOutline(Landroid/graphics/Outline;)Z

    iget-object v0, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v5}, Landroid/graphics/RenderNode;->setClipToOutline(Z)Z

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->below:LAnyMenu$Below;
    invoke-static {v0}, LAnyMenu;->access$3700(LAnyMenu;)LAnyMenu$Below;

    move-result-object v0

    if-eqz v0, :cond_185

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-boolean v0, v0, LAnyLift;->cover:Z

    if-nez v0, :cond_17a

    goto :goto_185

    :cond_17a
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->front()F

    move-result v0

    goto :goto_186

    :cond_185
    :goto_185
    move v0, v1

    :goto_186
    cmpg-float v2, v0, v1

    if-gez v2, :cond_19b

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->below:LAnyMenu$Below;
    invoke-static {v2}, LAnyMenu;->access$3700(LAnyMenu;)LAnyMenu$Below;

    move-result-object v2

    iget-object v3, p0, LAnyMenu$Stage;->bars:Landroid/graphics/Path;

    iget v4, p0, LAnyMenu$Stage;->offX:F

    neg-float v4, v4

    iget v5, p0, LAnyMenu$Stage;->offY:F

    neg-float v5, v5

    invoke-virtual {v2, v3, v4, v5}, LAnyMenu$Below;->bars(Landroid/graphics/Path;FF)V

    :cond_19b
    cmpl-float v2, v0, v1

    if-gez v2, :cond_1cd

    iget-object v2, p0, LAnyMenu$Stage;->bars:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a8

    goto :goto_1cd

    :cond_1a8
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, p0, LAnyMenu$Stage;->bars:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    invoke-direct {p0, p1, v1}, LAnyMenu$Stage;->drawLifted(Landroid/graphics/Canvas;F)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const v1, 0x3b83126f    # 0.004f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1be

    return-void

    :cond_1be
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, p0, LAnyMenu$Stage;->bars:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    invoke-direct {p0, p1, v0}, LAnyMenu$Stage;->drawLifted(Landroid/graphics/Canvas;F)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_1cd
    :goto_1cd
    invoke-direct {p0, p1, v1}, LAnyMenu$Stage;->drawLifted(Landroid/graphics/Canvas;F)V

    return-void
.end method

.method private drawLifted(Landroid/graphics/Canvas;F)V
    .registers 6

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_f

    iget-object v1, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr p2, v2

    float-to-int p2, p2

    invoke-virtual {p1, v1, p2}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    :cond_f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object p2, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p0, LAnyMenu$Stage;->lifted:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    if-gez v0, :cond_2a

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_2a
    return-void
.end method

.method private drawMenu(Landroid/graphics/Canvas;F)V
    .registers 39

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p2

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->menuShown()F

    move-result v23

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->menuBlur()F

    move-result v24

    const v0, 0x3b83126f    # 0.004f

    cmpg-float v0, v23, v0

    if-gtz v0, :cond_22

    return-void

    :cond_22
    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v0, v1

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v12}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v25, v0, v1

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v2, -0x3dc00000    # -48.0f

    mul-float/2addr v1, v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v3}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v8, v2

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v9, v0

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    sub-int v14, v0, v8

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    sub-int v13, v0, v9

    if-lez v14, :cond_21d

    if-gtz v13, :cond_9c

    goto/16 :goto_21d

    :cond_9c
    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    neg-int v1, v8

    int-to-float v1, v1

    neg-int v2, v9

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v0, v1, v15, v15}, LAnyMaterial$Pane;->thick(FFF)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v1

    invoke-virtual {v1}, LAnyLift;->deep()F

    move-result v1

    invoke-virtual {v0, v1}, LAnyMaterial$Pane;->bend(F)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    int-to-float v7, v8

    iget v1, v10, LAnyMenu$Stage;->offX:F

    add-float v29, v7, v1

    int-to-float v6, v9

    iget v1, v10, LAnyMenu$Stage;->offY:F

    add-float v30, v6, v1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v31, 0x0

    move-object/from16 v26, v0

    move/from16 v27, v14

    move/from16 v28, v13

    invoke-virtual/range {v26 .. v33}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v2

    iget-object v2, v2, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v3

    iget-object v3, v3, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    mul-float v4, v12, v0

    mul-float v5, v12, v1

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v15, v10, LAnyMenu$Stage;->faint:LAnySpring;

    iget v15, v15, LAnySpring;->x:F

    const v26, 0x3ec28f5c    # 0.38f

    mul-float v15, v15, v26

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v15, v16, v15

    move/from16 v17, v0

    move-object/from16 v0, p0

    move/from16 v18, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move/from16 v5, v18

    move/from16 v34, v6

    move/from16 v6, v17

    move/from16 v35, v7

    move v7, v15

    invoke-direct/range {v0 .. v9}, LAnyMenu$Stage;->touched(FFFFFFFII)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    const/16 v19, 0x0

    iget-object v2, v10, LAnyMenu$Stage;->none:LAnyMaterial$Light;

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move v4, v13

    move-object v13, v0

    move v0, v14

    move-object v14, v1

    move/from16 v1, v16

    move/from16 v15, v25

    move-object/from16 v16, v3

    move-object/from16 v20, v2

    move-object/from16 v21, v2

    move/from16 v22, v23

    invoke-virtual/range {v13 .. v22}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->writeRows()V

    iget-object v2, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    invoke-direct {v10, v0}, LAnyMenu$Stage;->along(Landroid/graphics/Canvas;)V

    iget-object v2, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    invoke-virtual {v0, v12, v12}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v2

    iget-object v2, v2, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v3

    iget-object v3, v3, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    neg-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v2, v10, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v2}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/high16 v2, 0x3e800000    # 0.25f

    cmpl-float v2, v24, v2

    if-lez v2, :cond_1b8

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    mul-float v24, v24, v2

    invoke-static/range {v24 .. v24}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v2

    goto :goto_1b9

    :cond_1b8
    const/4 v2, 0x0

    :goto_1b9
    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v2, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    move/from16 v7, v25

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    iget-object v0, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v0, v1}, Landroid/graphics/Outline;->setAlpha(F)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    iget-object v2, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setOutline(Landroid/graphics/Outline;)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setClipToOutline(Z)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    iget-object v2, v10, LAnyMenu$Stage;->faint:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    mul-float v2, v2, v26

    sub-float v15, v1, v2

    mul-float v1, v23, v15

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move/from16 v1, v34

    move/from16 v0, v35

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v0, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_21d
    :goto_21d
    return-void
.end method

.method private drawNest(Landroid/graphics/Canvas;)V
    .registers 36

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->shown()F

    move-result v22

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->middle()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget v1, v1, LAnyNest;->head:F

    sub-float/2addr v0, v1

    const v1, 0x3b83126f    # 0.004f

    cmpg-float v1, v22, v1

    if-gtz v1, :cond_29

    return-void

    :cond_29
    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v2, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, LAnyNest;->at(Landroid/graphics/RectF;)V

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-boolean v1, v1, LAnyNest;->both:Z

    const/4 v15, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v1, :cond_c1

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v0}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v0

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    iget-object v1, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, LAnyMenu$Stage;->outline(Landroid/graphics/RectF;)V

    iget-object v0, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-object v2, v2, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, v10, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget-object v3, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v2, v3

    iget-object v3, v10, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v14, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v10, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iget-object v3, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    iget-object v4, v4, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v4, v0

    add-float/2addr v4, v2

    iget-object v5, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v5}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v5

    iget-object v5, v5, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v5, v0

    add-float/2addr v5, v1

    invoke-virtual {v3, v2, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    move v13, v0

    move/from16 v23, v15

    goto :goto_c4

    :cond_c1
    move/from16 v23, v0

    move v13, v14

    :goto_c4
    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->pull()V

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, LAnyNest;->corner(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v24, v0, v13

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v2, -0x3dc00000    # -48.0f

    mul-float/2addr v1, v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v3}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v15, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v8, v0

    iget-object v0, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v15, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v9, v0

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    sub-int v12, v0, v8

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    sub-int v7, v0, v9

    if-lez v12, :cond_407

    if-gtz v7, :cond_151

    goto/16 :goto_407

    :cond_151
    iget-object v0, v10, LAnyMenu$Stage;->behind:Landroid/graphics/RenderNode;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->root:Landroid/view/View;
    invoke-static {v1}, LAnyMenu;->access$800(LAnyMenu;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->root:Landroid/view/View;
    invoke-static {v2}, LAnyMenu;->access$800(LAnyMenu;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v6, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, v10, LAnyMenu$Stage;->behind:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    iget v1, v1, LAnyMenu$Stage;->offX:F

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v2}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v2

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v2}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v2

    iget v2, v2, LAnyMenu$Stage;->offY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->gone:Z
    invoke-static {v1}, LAnyMenu;->access$200(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_1a7

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    iget-object v1, v1, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_1a7
    iget-object v0, v10, LAnyMenu$Stage;->behind:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    neg-int v1, v8

    int-to-float v1, v1

    neg-int v2, v9

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->thick()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    const v2, 0x3f333333    # 0.7f

    const/high16 v3, 0x40b00000    # 5.5f

    invoke-static {v2, v3, v0}, LAnyDrop;->mix(FFF)F

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    invoke-static {v3, v14, v0}, LAnyDrop;->mix(FFF)F

    move-result v3

    invoke-virtual {v1, v2, v3, v14}, LAnyMaterial$Pane;->thick(FFF)V

    iget-object v1, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    invoke-virtual {v1, v0}, LAnyMaterial$Pane;->bend(F)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    int-to-float v5, v8

    iget v1, v10, LAnyMenu$Stage;->offX:F

    add-float v28, v5, v1

    int-to-float v4, v9

    iget v1, v10, LAnyMenu$Stage;->offY:F

    add-float v29, v4, v1

    iget-object v1, v10, LAnyMenu$Stage;->behind:Landroid/graphics/RenderNode;

    const/16 v32, 0x0

    const/16 v30, 0x0

    move-object/from16 v25, v0

    move/from16 v26, v12

    move/from16 v27, v7

    move-object/from16 v31, v1

    invoke-virtual/range {v25 .. v32}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-boolean v2, v2, LAnyNest;->both:Z

    if-eqz v2, :cond_229

    move v2, v15

    goto :goto_239

    :cond_229
    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-object v2, v2, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v5

    iget-object v3, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    :goto_239
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-boolean v3, v3, LAnyNest;->both:Z

    if-eqz v3, :cond_245

    move v3, v15

    goto :goto_257

    :cond_245
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v23

    sub-float/2addr v3, v4

    iget-object v6, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v6

    :goto_257
    iget-object v6, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v6}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v6

    iget-object v6, v6, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v14, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v14}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v14

    iget-object v14, v14, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    mul-float v18, v13, v0

    mul-float v19, v13, v1

    iget-object v15, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->left:F

    mul-float/2addr v2, v0

    add-float/2addr v15, v2

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v3, v1

    add-float v21, v0, v3

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->items()F

    move-result v25

    move-object/from16 v0, p0

    move v1, v6

    move v2, v14

    move/from16 v3, v18

    move v14, v4

    move/from16 v4, v19

    move v6, v5

    move v5, v15

    move v15, v6

    move/from16 v6, v21

    move/from16 v33, v7

    move/from16 v7, v25

    invoke-direct/range {v0 .. v9}, LAnyMenu$Stage;->touched(FFFFFFFII)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    const/16 v18, 0x0

    iget-object v2, v10, LAnyMenu$Stage;->none:LAnyMaterial$Light;

    const/4 v3, 0x0

    const/16 v16, 0x0

    const/4 v4, 0x0

    move v7, v12

    move-object v12, v0

    move v0, v13

    move-object v13, v1

    move v8, v14

    const/high16 v9, 0x3f800000    # 1.0f

    move/from16 v14, v24

    move v6, v15

    const/4 v1, 0x0

    move-object v15, v3

    move-object/from16 v17, v4

    move-object/from16 v19, v2

    move-object/from16 v20, v2

    move/from16 v21, v22

    invoke-virtual/range {v12 .. v21}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->writeRows()V

    iget-object v2, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    move/from16 v12, v33

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v13, v7, v12}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v2, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    invoke-direct {v10, v2}, LAnyMenu$Stage;->along(Landroid/graphics/Canvas;)V

    iget-object v3, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    iget-boolean v4, v4, LAnyNest;->both:Z

    if-eqz v4, :cond_2e5

    iget-object v4, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    goto :goto_2f2

    :cond_2e5
    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    iget-object v4, v4, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float v4, v4, v23

    sub-float/2addr v4, v8

    :goto_2f2
    invoke-virtual {v2, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    invoke-virtual {v2, v0, v0}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    neg-float v3, v3

    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    iget-object v4, v4, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    neg-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-boolean v3, v3, LAnyNest;->both:Z

    if-eqz v3, :cond_31d

    move v15, v1

    goto :goto_32e

    :cond_31d
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v6

    iget-object v4, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float v15, v3, v4

    :goto_32e
    invoke-virtual {v2, v15, v1}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v1, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v1, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v1, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    iget-object v2, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v3, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v5, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    move v14, v6

    move/from16 v6, v24

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    iget-object v1, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v1, v9}, Landroid/graphics/Outline;->setAlpha(F)V

    iget-object v1, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    iget-object v2, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setOutline(Landroid/graphics/Outline;)Z

    iget-object v1, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setClipToOutline(Z)Z

    iget-object v1, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    invoke-virtual {v2}, LAnyNest;->items()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v1, v10, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v13, v13, v7, v12}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v1, v10, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v1

    invoke-direct {v10, v1}, LAnyMenu$Stage;->along(Landroid/graphics/Canvas;)V

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-boolean v2, v2, LAnyNest;->both:Z

    if-eqz v2, :cond_3a7

    iget-object v2, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    goto :goto_3b2

    :cond_3a7
    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-object v2, v2, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v14

    :goto_3b2
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-boolean v3, v3, LAnyNest;->both:Z

    if-eqz v3, :cond_3c1

    iget-object v3, v10, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    goto :goto_3ce

    :cond_3c1
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v23

    sub-float/2addr v3, v8

    :goto_3ce
    invoke-virtual {v1, v2, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    invoke-virtual {v1, v0, v0}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    invoke-direct {v10, v1}, LAnyMenu$Stage;->drawTitle(Landroid/graphics/Canvas;)V

    iget-object v0, v10, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, v10, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-boolean v1, v1, LAnyNest;->both:Z

    if-eqz v1, :cond_3ea

    move/from16 v9, v22

    :cond_3ea
    invoke-virtual {v0, v9}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v11, v14, v8}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v0, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v10, LAnyMenu$Stage;->line:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_407
    :goto_407
    return-void
.end method

.method private drawRows(Landroid/graphics/Canvas;)V
    .registers 5

    iget-object v0, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0}, LAnyMenu$Stage;->getDrawingTime()J

    move-result-wide v1

    invoke-virtual {p0, p1, v0, v1, v2}, LAnyMenu$Stage;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    return-void
.end method

.method private drawTitle(Landroid/graphics/Canvas;)V
    .registers 14

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->title()F

    move-result v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget v1, v1, LAnyNest;->head:F

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v2}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v2

    iget-object v2, v2, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float v7, v1, v2

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v1, v1, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v8

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->chosen:Landroid/view/View;
    invoke-static {v1}, LAnyMenu;->access$2000(LAnyMenu;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v11, 0x0

    if-gez v1, :cond_7b

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-boolean v1, v1, LAnyNest;->both:Z

    if-nez v1, :cond_7b

    if-nez v9, :cond_4d

    goto :goto_7b

    :cond_4d
    instance-of v1, v9, Landroid/view/ViewGroup;

    if-eqz v1, :cond_63

    move-object v3, v9

    check-cast v3, Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    move-object v1, p0

    move-object v2, p1

    move v5, v7

    move v6, v0

    invoke-direct/range {v1 .. v6}, LAnyMenu$Stage;->bolder(Landroid/graphics/Canvas;Landroid/view/ViewGroup;Landroid/view/ViewGroup;FF)Z

    move-result v1

    if-nez v1, :cond_8d

    :cond_63
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_6a

    goto :goto_6c

    :cond_6a
    iget-object v9, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    :goto_6c
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v10

    sub-float v0, v7, v0

    invoke-virtual {p1, v11, v0}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v9, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_8d

    :cond_7b
    :goto_7b
    iget-object v0, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v10

    sub-float v0, v7, v0

    invoke-virtual {p1, v11, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_8d
    :goto_8d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v0, v1

    sub-float/2addr v8, v0

    invoke-virtual {p1, v8, v7}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    invoke-virtual {v0}, LAnyNest;->turn()F

    move-result v0

    const/high16 v1, 0x42b40000    # 90.0f

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    iget-object v0, p0, LAnyMenu$Stage;->down:LAnyMenu$Arrow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, LAnyMenu$Arrow;->setBounds(IIII)V

    iget-object v0, p0, LAnyMenu$Stage;->down:LAnyMenu$Arrow;

    invoke-virtual {v0, p1}, LAnyMenu$Arrow;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private inside(Landroid/view/View;Landroid/view/View;Z)F
    .registers 6

    const/4 v0, 0x0

    :goto_1
    if-eq p1, p2, :cond_23

    if-eqz p1, :cond_23

    if-eqz p3, :cond_c

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    :goto_10
    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_21

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_1

    :cond_21
    const/4 p1, 0x0

    goto :goto_1

    :cond_23
    return v0
.end method

.method private lean(F)F
    .registers 5

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v0

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    neg-float p1, p1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr v1, v2

    div-float/2addr p1, v1

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    return v0
.end method

.method private light(Landroid/view/View;Z)V
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->lit:Landroid/view/View;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, LAnyMenu$Stage;->lit:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p1, :cond_99

    iget-object v3, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    if-ne p1, v3, :cond_12

    goto/16 :goto_99

    :cond_12
    iget-object v3, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    iget-object v4, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v3, p1, v4}, LAnyMenu$Rows;->place(Landroid/view/View;Landroid/graphics/RectF;)V

    if-eqz v0, :cond_1f

    iget-object p1, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    if-ne v0, p1, :cond_57

    :cond_1f
    iget-object p1, p0, LAnyMenu$Stage;->shown:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_57

    iget-object p1, p0, LAnyMenu$Stage;->lx:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyMenu$Stage;->ly:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyMenu$Stage;->lw:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyMenu$Stage;->lh:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    goto :goto_8b

    :cond_57
    iget-object p1, p0, LAnyMenu$Stage;->lx:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    const/high16 v3, 0x41f00000    # 30.0f

    const v4, 0x3f51eb85    # 0.82f

    invoke-virtual {p1, v0, v3, v4, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyMenu$Stage;->ly:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-virtual {p1, v0, v3, v4, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyMenu$Stage;->lw:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v4, 0x3f666666    # 0.9f

    invoke-virtual {p1, v0, v3, v4, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyMenu$Stage;->lh:LAnySpring;

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-virtual {p1, v0, v3, v4, v2}, LAnySpring;->go(FFFF)V

    :goto_8b
    iget-object p1, p0, LAnyMenu$Stage;->shown:LAnySpring;

    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p1, v1, v0, v1, v2}, LAnySpring;->go(FFFF)V

    if-eqz p2, :cond_98

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, LAnyMenu$Stage;->performHapticFeedback(I)Z

    :cond_98
    return-void

    :cond_99
    :goto_99
    iget-object p1, p0, LAnyMenu$Stage;->shown:LAnySpring;

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, v2, p2, v1, v2}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method private near(FFF)Z
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v1, v1, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    neg-float p3, p3

    invoke-virtual {v0, p3, p3}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p3, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1

    :cond_22
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_58

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v3

    iget-object v3, v3, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    neg-float p3, p3

    invoke-virtual {v0, p3, p3}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p3, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-nez p3, :cond_57

    iget-object p3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object p3

    iget-object p3, p3, LAnyLift;->card:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_56

    goto :goto_57

    :cond_56
    move v1, v2

    :cond_57
    :goto_57
    return v1

    :cond_58
    invoke-direct {p0}, LAnyMenu$Stage;->shape()V

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p3

    cmpl-float v0, p1, v0

    if-lez v0, :cond_80

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, p3

    cmpg-float p1, p1, v0

    if-gez p1, :cond_80

    iget-object p1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, p3

    cmpl-float p1, p2, p1

    if-lez p1, :cond_80

    iget-object p1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p1, p3

    cmpg-float p1, p2, p1

    if-gez p1, :cond_80

    goto :goto_81

    :cond_80
    move v1, v2

    :goto_81
    return v1
.end method

.method private one(Landroid/widget/TextView;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/text/Layout;->getLineCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_15

    invoke-virtual {p1, v0}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result p1

    if-ne p1, v2, :cond_15

    move v0, v2

    :cond_15
    return v0
.end method

.method private over(I)V
    .registers 10

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    invoke-virtual {v1, v0}, LAnyMenu$Stage;->base(Landroid/graphics/RectF;)V

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    iget-object v1, v1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v2}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v2

    # getter for: LAnyMenu;->chosen:Landroid/view/View;
    invoke-static {v2}, LAnyMenu;->access$2000(LAnyMenu;)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v3}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v3

    iget-object v3, v3, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v3}, LAnyMenu$Rows;->place(Landroid/view/View;Landroid/graphics/RectF;)V

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    iget v1, v1, LAnyMenu$Stage;->offX:F

    iget v2, p0, LAnyMenu$Stage;->offX:F

    sub-float/2addr v1, v2

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v2}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v2

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v2}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v2

    iget v2, v2, LAnyMenu$Stage;->offY:F

    iget v3, p0, LAnyMenu$Stage;->offY:F

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    iget-object v1, v1, LAnyNest;->row:Landroid/graphics/RectF;

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v2}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v2

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v2}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v2

    iget v2, v2, LAnyMenu$Stage;->offX:F

    iget v3, p0, LAnyMenu$Stage;->offX:F

    sub-float/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v3}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v3

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v3}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v3

    iget v3, v3, LAnyMenu$Stage;->offY:F

    iget v4, p0, LAnyMenu$Stage;->offY:F

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    invoke-direct {p0}, LAnyMenu$Stage;->bars()Landroid/graphics/Insets;

    move-result-object v1

    iget-object v2, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Insets;->top:I

    int-to-float v3, v3

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr p1, v1

    int-to-float p1, p1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    mul-float/2addr v1, v5

    sub-float/2addr p1, v1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v1, v4

    iget-object v4, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v1, v4

    sub-float v4, v2, v1

    iget-object v5, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v5}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v5

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v5, v6

    div-float/2addr v4, v5

    iget-object v5, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v5}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v5

    iget-object v5, v5, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v6, 0x40600000    # 3.5f

    sub-float/2addr v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    div-float/2addr v4, v6

    invoke-static {v4}, LAnyDrop;->clamp(F)F

    move-result v4

    const/high16 v6, 0x41680000    # 14.5f

    const/high16 v7, 0x41e80000    # 29.0f

    invoke-static {v6, v7, v4}, LAnyDrop;->mix(FFF)F

    move-result v4

    iget-object v6, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v6

    mul-float/2addr v4, v6

    sub-float/2addr v5, v4

    sub-float/2addr v5, v1

    sub-float/2addr p1, v2

    invoke-static {p1, v5}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v0, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-object v3, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getMeasuredWidth()I

    move-result v3

    iget-object v4, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    add-int/2addr v3, v0

    float-to-int v5, v2

    add-int/2addr v5, p1

    invoke-virtual {v4, v0, p1, v3, v5}, Landroid/widget/ScrollView;->layout(IIII)V

    iget-object v4, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v4}, LAnyMenu$Rows;->getMeasuredHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v5, v2

    cmpl-float v4, v4, v5

    if-lez v4, :cond_119

    const/4 v4, 0x1

    goto :goto_11a

    :cond_119
    const/4 v4, 0x0

    :goto_11a
    iput-boolean v4, p0, LAnyMenu$Stage;->scrolls:Z

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    iget-object v4, v4, LAnyNest;->rest:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float p1, p1

    int-to-float v3, v3

    add-float/2addr v2, p1

    invoke-virtual {v4, v0, p1, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    add-float/2addr p1, v1

    iput p1, v0, LAnyNest;->head:F

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {p1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object p1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p1

    iget-object v0, p0, LAnyMenu$Stage;->first:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, LAnyMenu$Stage;->outline(Landroid/graphics/RectF;)V

    return-void
.end method

.method private paint(Landroid/graphics/Canvas;)V
    .registers 41

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-direct/range {p0 .. p1}, LAnyMenu$Stage;->drawNest(Landroid/graphics/Canvas;)V

    return-void

    :cond_10
    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-direct/range {p0 .. p1}, LAnyMenu$Stage;->drawLift(Landroid/graphics/Canvas;)V

    return-void

    :cond_1c
    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->shape()V

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-direct {v10, v0}, LAnyMenu$Stage;->step(Landroid/graphics/RectF;)F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->faint:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v2

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v13, v12, v1

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->melt()F

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->corner()F

    move-result v15

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->glass()F

    move-result v23

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->still()Z

    move-result v24

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    cmpl-float v2, v1, v2

    const/16 v25, 0x1

    if-gtz v2, :cond_95

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget-boolean v2, v2, LAnyDrop;->glazed:Z

    if-eqz v2, :cond_92

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v2}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v2

    if-eqz v2, :cond_82

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->lost()Z

    move-result v2

    if-nez v2, :cond_92

    goto :goto_95

    :cond_82
    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget v2, v2, LAnyDrop;->t:F

    const v3, 0x3d0f5c29    # 0.035f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_92

    goto :goto_95

    :cond_92
    const/16 v26, 0x0

    goto :goto_97

    :cond_95
    :goto_95
    move/from16 v26, v25

    :goto_97
    if-eqz v26, :cond_a6

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_a6
    move/from16 v27, v1

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v2, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    if-eqz v26, :cond_b8

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v2, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    :cond_b8
    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v3, -0x3dc00000    # -48.0f

    mul-float/2addr v2, v3

    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v4, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/4 v9, 0x0

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v8, v1

    iget-object v1, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v7, v1

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    sub-int v6, v1, v8

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v10, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    sub-int v5, v1, v7

    if-lez v6, :cond_4af

    if-gtz v5, :cond_11a

    goto/16 :goto_4af

    :cond_11a
    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    neg-int v2, v8

    int-to-float v2, v2

    neg-int v3, v7

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v1}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v1

    if-eqz v1, :cond_143

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v1}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v1

    if-eqz v1, :cond_143

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v1}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v1

    invoke-virtual {v1}, LAnyMenu$Anchor;->glow()F

    move-result v1

    goto :goto_154

    :cond_143
    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->flash:F
    invoke-static {v1}, LAnyMenu;->access$3500(LAnyMenu;)F

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->flash()F

    move-result v2

    mul-float/2addr v1, v2

    :goto_154
    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v2}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v2

    if-nez v2, :cond_15e

    move v2, v9

    goto :goto_195

    :cond_15e
    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v2}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v2

    invoke-virtual {v2}, LAnyMenu$Anchor;->dye()F

    move-result v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v3}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v3

    if-eqz v3, :cond_183

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->t:F

    const v4, 0x3da3d70a    # 0.08f

    const v14, 0x3e851eb8    # 0.26f

    invoke-static {v4, v14, v3}, LAnyDrop;->smooth(FFF)F

    move-result v3

    goto :goto_194

    :cond_183
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->t:F

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v9, v4, v3}, LAnyDrop;->smooth(FFF)F

    move-result v3

    sub-float v3, v12, v3

    :goto_194
    mul-float/2addr v2, v3

    :goto_195
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v3}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v3

    if-nez v3, :cond_19f

    const/4 v3, 0x0

    goto :goto_1a9

    :cond_19f
    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v3}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v3

    invoke-virtual {v3}, LAnyMenu$Anchor;->colour()I

    move-result v3

    :goto_1a9
    iget-object v4, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    invoke-virtual {v4, v3, v2, v3, v2}, LAnyMaterial$Pane;->dye(IFIF)V

    iget-object v2, v10, LAnyMenu$Stage;->none:LAnyMaterial$Light;

    const v3, 0x3b83126f    # 0.004f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_207

    iget-object v2, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v3}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, v10, LAnyMenu$Stage;->flare:LAnyMaterial$Light;

    iget-object v4, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v2

    iget-object v14, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    sub-float/2addr v14, v2

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget v2, v2, LAnyDrop;->bx:F

    int-to-float v9, v8

    sub-float/2addr v2, v9

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v4, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v3, v2, v4}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    move-result-object v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->material:LAnyMaterial;
    invoke-static {v3}, LAnyMenu;->access$1100(LAnyMenu;)LAnyMaterial;

    move-result-object v3

    iget v3, v3, LAnyMaterial;->dark:F

    const/high16 v4, 0x42180000    # 38.0f

    invoke-static {v2, v1, v3, v4}, LAnyBar;->shine(LAnyMaterial$Light;FFF)V

    iget-object v1, v10, LAnyMenu$Stage;->flare:LAnyMaterial$Light;

    move-object/from16 v21, v1

    goto :goto_209

    :cond_207
    move-object/from16 v21, v2

    :goto_209
    move-object/from16 v22, v21

    iget-object v1, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->pageBlur()F

    move-result v2

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    invoke-virtual {v3}, LAnyDrop;->tone()F

    move-result v3

    iget-object v4, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v4}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v4

    invoke-virtual {v4}, LAnyDrop;->thick()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, LAnyMaterial$Pane;->thick(FFF)V

    iget-object v1, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v2, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->deep()F

    move-result v2

    invoke-virtual {v1, v2}, LAnyMaterial$Pane;->bend(F)V

    iget-object v1, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    int-to-float v14, v8

    iget v2, v10, LAnyMenu$Stage;->offX:F

    add-float v31, v14, v2

    int-to-float v9, v7

    iget v2, v10, LAnyMenu$Stage;->offY:F

    add-float v32, v9, v2

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v33, 0x0

    move-object/from16 v28, v1

    move/from16 v29, v6

    move/from16 v30, v5

    invoke-virtual/range {v28 .. v35}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->rowsShown()F

    move-result v1

    mul-float v28, v1, v23

    if-eqz v24, :cond_276

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->mw:F

    div-float/2addr v0, v1

    goto :goto_281

    :cond_276
    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->rowsScale()F

    move-result v1

    mul-float/2addr v0, v1

    :goto_281
    move v4, v0

    if-eqz v24, :cond_295

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->mh:F

    div-float/2addr v0, v1

    move v3, v0

    goto :goto_296

    :cond_295
    move v3, v4

    :goto_296
    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    if-eqz v24, :cond_2a5

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    goto :goto_2b5

    :cond_2a5
    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    invoke-virtual {v0}, LAnyDrop;->rowsAt()F

    move-result v0

    iget-object v1, v10, LAnyMenu$Stage;->pullY:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    add-float/2addr v0, v1

    sub-float/2addr v0, v9

    :goto_2b5
    move v1, v0

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget v0, v0, LAnyDrop;->mx:F

    iget-object v12, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v12}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v12

    iget v12, v12, LAnyDrop;->my:F

    move/from16 v18, v0

    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    invoke-virtual {v0}, LAnyDrop;->rowsShown()F

    move-result v0

    mul-float v19, v0, v13

    move-object/from16 v0, p0

    move/from16 v30, v1

    move/from16 v1, v18

    move/from16 v31, v2

    move v2, v12

    move v12, v3

    move v3, v4

    move/from16 v36, v4

    move v4, v12

    move/from16 v32, v12

    move v12, v5

    move/from16 v5, v31

    move/from16 v37, v6

    move/from16 v6, v30

    move/from16 v33, v7

    move/from16 v7, v19

    move/from16 v34, v8

    move/from16 v38, v12

    const/16 v35, 0x0

    move v12, v9

    move/from16 v9, v33

    invoke-direct/range {v0 .. v9}, LAnyMenu$Stage;->touched(FFFFFFFII)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    const/4 v2, 0x0

    if-eqz v26, :cond_307

    iget-object v3, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    move-object/from16 v17, v3

    goto :goto_309

    :cond_307
    move-object/from16 v17, v2

    :goto_309
    const/16 v19, 0x0

    const/16 v20, 0x0

    move v3, v14

    const/4 v4, 0x0

    move-object v14, v0

    move v9, v15

    move-object v15, v1

    move/from16 v16, v9

    move/from16 v18, v27

    invoke-virtual/range {v14 .. v23}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    if-nez v24, :cond_320

    cmpl-float v0, v28, v35

    if-lez v0, :cond_320

    goto :goto_322

    :cond_320
    move/from16 v25, v4

    :goto_322
    if-eqz v25, :cond_3b8

    iget-object v14, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v5, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget-object v6, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    const-string v15, "ra"

    move/from16 v16, v0

    move/from16 v17, v1

    move/from16 v18, v5

    move/from16 v19, v6

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    iget-object v1, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v5, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget-object v7, v10, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    const-string v17, "rb"

    move-object/from16 v16, v0

    move/from16 v18, v1

    move/from16 v19, v5

    move/from16 v20, v6

    move/from16 v21, v7

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    const-string v1, "rad"

    invoke-virtual {v0, v1, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    if-eqz v26, :cond_372

    move/from16 v1, v27

    goto :goto_374

    :cond_372
    move/from16 v1, v35

    :goto_374
    const-string v5, "k"

    invoke-virtual {v0, v5, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    const v1, 0x3f19999a    # 0.6f

    const v5, 0x3f28f5c3    # 0.66f

    const-string v6, "power"

    invoke-virtual {v0, v6, v1, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->band()F

    move-result v1

    iget-object v5, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v5}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v5

    mul-float/2addr v1, v5

    iget-object v5, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v5}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v5

    invoke-virtual {v5}, LAnyDrop;->bend()F

    move-result v5

    iget-object v6, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v6

    mul-float/2addr v5, v6

    const-string v6, "most"

    invoke-virtual {v0, v6, v1, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    const-string v1, "vis"

    mul-float v5, v28, v13

    invoke-virtual {v0, v1, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    :cond_3b8
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v11, v3, v12}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, v10, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v0, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    cmpl-float v0, v28, v35

    if-lez v0, :cond_488

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->writeRows()V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    move/from16 v12, v37

    move/from16 v14, v38

    invoke-virtual {v0, v4, v4, v12, v14}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    move/from16 v3, v30

    move/from16 v1, v31

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    move/from16 v4, v32

    move/from16 v1, v36

    invoke-virtual {v0, v1, v4}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->mx:F

    neg-float v1, v1

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->my:F

    neg-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v1, v10, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    if-eqz v25, :cond_439

    iget-object v0, v10, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    const-string v1, "content"

    invoke-static {v0, v1}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v0

    iget-object v1, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->rowsBlur()F

    move-result v1

    iget-object v2, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    const/high16 v3, 0x3e800000    # 0.25f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_433

    iget-object v3, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v3}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v1, v3

    invoke-static {v1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v0

    :cond_433
    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_472

    :cond_439
    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v3, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object v0, v10, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    move v8, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    iget-object v0, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Outline;->setAlpha(F)V

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    iget-object v2, v10, LAnyMenu$Stage;->outline:Landroid/graphics/Outline;

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setOutline(Landroid/graphics/Outline;)Z

    :goto_472
    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    xor-int/lit8 v2, v25, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setClipToOutline(Z)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    if-eqz v25, :cond_47e

    goto :goto_47f

    :cond_47e
    move v1, v13

    :goto_47f
    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v0, v10, LAnyMenu$Stage;->bent:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_48c

    :cond_488
    move/from16 v12, v37

    move/from16 v14, v38

    :goto_48c
    iget-object v0, v10, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v0}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v0

    if-eqz v0, :cond_4a9

    if-eqz v26, :cond_499

    move/from16 v7, v27

    goto :goto_49b

    :cond_499
    move/from16 v7, v35

    :goto_49b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v14

    move/from16 v4, v34

    move/from16 v5, v33

    move v6, v9

    invoke-direct/range {v0 .. v7}, LAnyMenu$Stage;->drawIcons(Landroid/graphics/Canvas;IIIIFF)V

    :cond_4a9
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-direct/range {p0 .. p1}, LAnyMenu$Stage;->drawIcon(Landroid/graphics/Canvas;)V

    :cond_4af
    :goto_4af
    return-void
.end method

.method private place(II)V
    .registers 20

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->bars()Landroid/graphics/Insets;

    move-result-object v1

    iget-object v2, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v2

    iget-object v2, v2, LAnyLift;->from:Landroid/graphics/RectF;

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v3}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_75

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v3}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v3

    if-eqz v3, :cond_24

    invoke-virtual/range {p0 .. p0}, LAnyMenu$Stage;->whereCover()V

    goto :goto_62

    :cond_24
    # getter for: LAnyMenu;->downX:F
    invoke-static {}, LAnyMenu;->access$2400()F

    move-result v3

    iget-object v6, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    mul-float/2addr v6, v7

    sub-float/2addr v3, v6

    # getter for: LAnyMenu;->downY:F
    invoke-static {}, LAnyMenu;->access$2500()F

    move-result v6

    iget-object v8, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v8}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v8

    mul-float/2addr v8, v7

    sub-float/2addr v6, v8

    # getter for: LAnyMenu;->downX:F
    invoke-static {}, LAnyMenu;->access$2400()F

    move-result v8

    iget-object v9, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v9}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v9

    mul-float/2addr v9, v7

    add-float/2addr v8, v9

    # getter for: LAnyMenu;->downY:F
    invoke-static {}, LAnyMenu;->access$2500()F

    move-result v9

    iget-object v10, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v10}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v10

    mul-float/2addr v10, v7

    add-float/2addr v9, v10

    invoke-virtual {v2, v3, v6, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget v3, v0, LAnyMenu$Stage;->offX:F

    neg-float v3, v3

    iget v6, v0, LAnyMenu$Stage;->offY:F

    neg-float v6, v6

    invoke-virtual {v2, v3, v6}, Landroid/graphics/RectF;->offset(FF)V

    :goto_62
    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v3

    iget-object v6, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v6}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v6

    if-eqz v6, :cond_72

    move v6, v4

    goto :goto_73

    :cond_72
    move v6, v5

    :goto_73
    iput-boolean v6, v3, LAnyLift;->cover:Z

    :cond_75
    iget-object v3, v0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v3}, LAnyMenu$Card;->getMeasuredWidth()I

    move-result v3

    iget-object v6, v0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v6}, LAnyMenu$Card;->getMeasuredHeight()I

    move-result v6

    iget-object v7, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v7}, Landroid/widget/ScrollView;->getMeasuredWidth()I

    move-result v7

    iget-object v8, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v8}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v8

    iget-object v9, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v9}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    mul-float/2addr v9, v10

    iget v10, v1, Landroid/graphics/Insets;->top:I

    int-to-float v10, v10

    iget-object v11, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v11}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    sub-int v1, p2, v1

    int-to-float v1, v1

    iget-object v11, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v11}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v11

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v11, v12

    sub-float/2addr v1, v11

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    move/from16 v12, p1

    int-to-float v12, v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float v14, v12, v13

    cmpg-float v11, v11, v14

    if-gez v11, :cond_c3

    move v11, v4

    goto :goto_c4

    :cond_c3
    move v11, v5

    :goto_c4
    sub-float/2addr v12, v9

    int-to-float v14, v3

    sub-float/2addr v12, v14

    if-eqz v11, :cond_cc

    iget v15, v2, Landroid/graphics/RectF;->left:F

    goto :goto_cf

    :cond_cc
    iget v15, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v15, v14

    :goto_cf
    invoke-static {v12, v15}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-static {v9, v12}, Ljava/lang/Math;->max(FF)F

    move-result v9

    int-to-float v12, v6

    sub-float/2addr v1, v12

    iget-object v15, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v15}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v15

    const/high16 v16, 0x41900000    # 18.0f

    mul-float v15, v15, v16

    sub-float/2addr v1, v15

    int-to-float v15, v8

    sub-float/2addr v1, v15

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    div-float/2addr v12, v13

    sub-float/2addr v15, v12

    invoke-static {v1, v15}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v10, v0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v10, v5, v5, v3, v6}, LAnyMenu$Card;->layout(IIII)V

    iget-object v10, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v10}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v10

    iget-object v10, v10, LAnyLift;->card:Landroid/graphics/RectF;

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    int-to-float v13, v13

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v15, v3

    int-to-float v3, v15

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v1, v6

    int-to-float v1, v1

    invoke-virtual {v10, v12, v13, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v11, :cond_11d

    goto :goto_120

    :cond_11d
    add-float/2addr v9, v14

    int-to-float v1, v7

    sub-float/2addr v9, v1

    :goto_120
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v3}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v3

    iget-object v3, v3, LAnyLift;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v6

    mul-float v6, v6, v16

    add-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v6, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    add-int/2addr v7, v1

    add-int v9, v3, v8

    invoke-virtual {v6, v1, v3, v7, v9}, Landroid/widget/ScrollView;->layout(IIII)V

    iget-object v6, v0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v6}, LAnyMenu$Rows;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v8, v4

    if-le v6, v8, :cond_14d

    goto :goto_14e

    :cond_14d
    move v4, v5

    :goto_14e
    iput-boolean v4, v0, LAnyMenu$Stage;->scrolls:Z

    iget-object v4, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v4}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v4

    iget-object v4, v4, LAnyLift;->menu:Landroid/graphics/RectF;

    int-to-float v13, v1

    int-to-float v14, v3

    int-to-float v15, v7

    int-to-float v1, v9

    invoke-virtual {v4, v13, v14, v15, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v10

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    move/from16 v16, v1

    invoke-virtual/range {v10 .. v16}, LAnyDrop;->place(FFFFFF)V

    return-void
.end method

.method private pull()V
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->calm:Landroid/graphics/RectF;

    iget-object v1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v1, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget-object v2, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3f866666    # 1.05f

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    const v3, 0x3e19999a    # 0.15f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v4, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    const v5, 0x3f666666    # 0.9f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v6, v5

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    add-float/2addr v4, v0

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    add-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    sub-float v6, v4, v2

    div-float/2addr v3, v5

    sub-float v5, v0, v3

    add-float/2addr v4, v2

    add-float/2addr v0, v3

    invoke-virtual {v1, v6, v5, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private shape()V
    .registers 9

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    invoke-virtual {v0}, LAnyDrop;->width()F

    move-result v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->height()F

    move-result v1

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget v2, v2, LAnyDrop;->my:F

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->by:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v3}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v3

    if-nez v3, :cond_5e

    const v3, -0x4079999a    # -1.05f

    mul-float/2addr v3, v2

    iget-object v4, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    mul-float/2addr v3, v4

    iget-object v4, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    add-float/2addr v0, v3

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    mul-float/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    add-float/2addr v1, v2

    :cond_5e
    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget-object v2, v2, LAnyDrop;->x:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    iget-object v3, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    add-float/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget-object v3, v3, LAnyDrop;->y:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    iget-object v4, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    add-float/2addr v3, v4

    iget-object v4, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    sub-float v6, v2, v0

    div-float/2addr v1, v5

    sub-float v7, v3, v1

    add-float/2addr v2, v0

    add-float/2addr v3, v1

    invoke-virtual {v4, v6, v7, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_a7

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v0}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v0

    if-eqz v0, :cond_a7

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v0}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v0

    invoke-virtual {v0}, LAnyMenu$Anchor;->swell()F

    move-result v0

    div-float/2addr v0, v5

    goto :goto_a8

    :cond_a7
    const/4 v0, 0x0

    :goto_a8
    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->buttonSize()F

    move-result v1

    div-float/2addr v1, v5

    add-float/2addr v1, v0

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->buttonWidth()F

    move-result v2

    div-float/2addr v2, v5

    add-float/2addr v2, v0

    iget-object v0, p0, LAnyMenu$Stage;->b:Landroid/graphics/RectF;

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    invoke-virtual {v3}, LAnyDrop;->buttonX()F

    move-result v3

    sub-float/2addr v3, v2

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v4}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v4

    invoke-virtual {v4}, LAnyDrop;->buttonY()F

    move-result v4

    sub-float/2addr v4, v1

    iget-object v5, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v5}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v5

    invoke-virtual {v5}, LAnyDrop;->buttonX()F

    move-result v5

    add-float/2addr v5, v2

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    invoke-virtual {v2}, LAnyDrop;->buttonY()F

    move-result v2

    add-float/2addr v2, v1

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private step(Landroid/graphics/RectF;)F
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->far:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3ce56042    # 0.028f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_11

    return v0

    :cond_11
    iget v2, p1, Landroid/graphics/RectF;->left:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v4}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v4

    if-eqz v4, :cond_34

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v4}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v4

    iget-object v4, v4, LAnyLift;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v5, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v1

    cmpl-float v1, v4, v5

    if-lez v1, :cond_31

    iget v1, p1, Landroid/graphics/RectF;->right:F

    goto :goto_3c

    :cond_31
    iget v1, p1, Landroid/graphics/RectF;->left:F

    goto :goto_3c

    :cond_34
    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->bx:F

    :goto_3c
    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v2

    if-nez v2, :cond_64

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v2}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v2

    iget v2, v2, LAnyDrop;->my:F

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->by:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_61

    goto :goto_64

    :cond_61
    iget v2, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_66

    :cond_64
    :goto_64
    iget v2, p1, Landroid/graphics/RectF;->top:F

    :goto_66
    iget v3, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v1

    mul-float/2addr v3, v0

    add-float/2addr v3, v1

    iget v4, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v2

    mul-float/2addr v4, v0

    add-float/2addr v4, v2

    iget v5, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v1

    mul-float/2addr v5, v0

    add-float/2addr v1, v5

    iget v5, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v2

    mul-float/2addr v5, v0

    add-float/2addr v2, v5

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return v0
.end method

.method private still()Z
    .registers 2

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->x:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->y:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->w:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->h:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->r:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->scale:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget-object v0, v0, LAnyDrop;->rowsY:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_6c

    const/4 v0, 0x1

    goto :goto_6d

    :cond_6c
    const/4 v0, 0x0

    :goto_6d
    return v0
.end method

.method private touched(FFFFFFFII)V
    .registers 19

    move-object v0, p0

    iget-object v1, v0, LAnyMenu$Stage;->lw:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget-object v3, v0, LAnyMenu$Stage;->lh:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    div-float/2addr v3, v2

    iget-object v4, v0, LAnyMenu$Stage;->row:Landroid/graphics/RectF;

    iget-object v5, v0, LAnyMenu$Stage;->lx:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    sub-float/2addr v5, v1

    sub-float/2addr v5, p1

    mul-float/2addr v5, p3

    add-float/2addr v5, p5

    iget-object v6, v0, LAnyMenu$Stage;->ly:LAnySpring;

    iget v6, v6, LAnySpring;->x:F

    sub-float/2addr v6, v3

    sub-float/2addr v6, p2

    mul-float/2addr v6, p4

    add-float/2addr v6, p6

    iget-object v7, v0, LAnyMenu$Stage;->lx:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    add-float/2addr v7, v1

    sub-float/2addr v7, p1

    mul-float v1, p3, v7

    add-float/2addr v1, p5

    iget-object v7, v0, LAnyMenu$Stage;->ly:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    add-float/2addr v7, v3

    sub-float/2addr v7, p2

    mul-float v3, p4, v7

    add-float/2addr v3, p6

    invoke-virtual {v4, v5, v6, v1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    iget-object v3, v0, LAnyMenu$Stage;->glow:LAnyGlow;

    iget v4, v0, LAnyMenu$Stage;->x:F

    move/from16 v5, p8

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v0, LAnyMenu$Stage;->y:F

    move/from16 v6, p9

    int-to-float v6, v6

    sub-float/2addr v5, v6

    iget-object v6, v0, LAnyMenu$Stage;->row:Landroid/graphics/RectF;

    iget-object v7, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v7}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v7

    const/high16 v8, 0x41a80000    # 21.0f

    mul-float/2addr v7, v8

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v7, v8

    iget-object v8, v0, LAnyMenu$Stage;->row:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    div-float/2addr v8, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v7, v0, LAnyMenu$Stage;->shown:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    mul-float v7, v7, p7

    move-object p1, v1

    move-object p2, v3

    move p3, v4

    move p4, v5

    move-object p5, v6

    move p6, v2

    move/from16 p7, v7

    invoke-virtual/range {p1 .. p7}, LAnyMaterial$Pane;->finger(LAnyGlow;FFLandroid/graphics/RectF;FF)V

    return-void
.end method

.method private writeRows()V
    .registers 5

    iget-object v0, p0, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, LAnyMenu$Stage;->getWidth()I

    move-result v1

    invoke-virtual {p0}, LAnyMenu$Stage;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Stage;->kept:Landroid/graphics/Picture;

    if-eqz v1, :cond_1c

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawPicture(Landroid/graphics/Picture;)V

    goto :goto_1f

    :cond_1c
    invoke-direct {p0, v0}, LAnyMenu$Stage;->drawRows(Landroid/graphics/Canvas;)V

    :goto_1f
    iget-object v0, p0, LAnyMenu$Stage;->list:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method


# virtual methods
.method base(Landroid/graphics/RectF;)V
    .registers 8

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-object v0, v0, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_61

    :cond_14
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v0}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v0

    iget v0, v0, LAnyDrop;->mx:F

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->mw:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    iget v1, v1, LAnyDrop;->my:F

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->mh:F

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    iget-object v3, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v3

    iget v3, v3, LAnyDrop;->mx:F

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v4}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v4

    iget v4, v4, LAnyDrop;->mw:F

    div-float/2addr v4, v2

    add-float/2addr v3, v4

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v4}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v4

    iget v4, v4, LAnyDrop;->my:F

    iget-object v5, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v5}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v5

    iget v5, v5, LAnyDrop;->mh:F

    div-float/2addr v5, v2

    add-float/2addr v4, v5

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    :goto_61
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 6

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->moves:Z
    invoke-static {v0}, LAnyMenu;->access$3100(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_86

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->gone:Z
    invoke-static {v0}, LAnyMenu;->access$200(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_86

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_86

    :cond_17
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->paused:Z
    invoke-static {v0}, LAnyMenu;->access$3200(LAnyMenu;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # setter for: LAnyMenu;->paused:Z
    invoke-static {v0, v1}, LAnyMenu;->access$3202(LAnyMenu;Z)Z

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {v0}, LAnyMenu;->access$2200(LAnyMenu;)V

    :cond_2a
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->page:Landroid/graphics/RenderNode;
    invoke-static {v0}, LAnyMenu;->access$3300(LAnyMenu;)Landroid/graphics/RenderNode;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v0

    if-nez v0, :cond_3b

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->picturePage()V
    invoke-static {v0}, LAnyMenu;->access$3400(LAnyMenu;)V

    :cond_3b
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    if-eqz v0, :cond_66

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-boolean v0, v0, LAnyLift;->cover:Z

    if-eqz v0, :cond_66

    iget-object v0, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v0

    if-nez v0, :cond_66

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {p0}, LAnyMenu$Stage;->takeCover()V

    :cond_66
    iget-object v0, p0, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, LAnyMenu$Stage;->getWidth()I

    move-result v2

    invoke-virtual {p0}, LAnyMenu$Stage;->getHeight()I

    move-result v3

    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    invoke-direct {p0, v0}, LAnyMenu$Stage;->paint(Landroid/graphics/Canvas;)V

    iget-object v0, p0, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, p0, LAnyMenu$Stage;->whole:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_86
    :goto_86
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2d

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->moves:Z
    invoke-static {v0}, LAnyMenu;->access$3100(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_2d

    :cond_12
    iget-boolean v0, p0, LAnyMenu$Stage;->scrolls:Z

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, LAnyMenu$Stage;->outside:Z

    if-nez v0, :cond_1d

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, p1, v3}, LAnyMenu$Stage;->follow(IFFZ)V

    :cond_2d
    :goto_2d
    return v1
.end method

.method follow(IFFZ)V
    .registers 15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_e2

    const/4 v5, 0x2

    if-eqz p4, :cond_14

    iget-boolean v6, p0, LAnyMenu$Stage;->on:Z

    if-nez v6, :cond_14

    if-ne p1, v5, :cond_14

    goto/16 :goto_e2

    :cond_14
    iget-boolean v0, p0, LAnyMenu$Stage;->on:Z

    if-nez v0, :cond_19

    return-void

    :cond_19
    iget v0, p0, LAnyMenu$Stage;->y:F

    sub-float v0, p3, v0

    iput p2, p0, LAnyMenu$Stage;->x:F

    iput p3, p0, LAnyMenu$Stage;->y:F

    iget-boolean v1, p0, LAnyMenu$Stage;->moved:Z

    if-nez v1, :cond_3c

    iget v1, p0, LAnyMenu$Stage;->startX:F

    sub-float v1, p2, v1

    float-to-double v6, v1

    iget v1, p0, LAnyMenu$Stage;->startY:F

    sub-float v1, p3, v1

    float-to-double v8, v1

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    iget v1, p0, LAnyMenu$Stage;->slop:I

    int-to-double v8, v1

    cmpl-double v1, v6, v8

    if-lez v1, :cond_3c

    iput-boolean v4, p0, LAnyMenu$Stage;->moved:Z

    :cond_3c
    if-ne p1, v5, :cond_8f

    iget-boolean p1, p0, LAnyMenu$Stage;->scrolls:Z

    if-eqz p1, :cond_53

    iget p1, p0, LAnyMenu$Stage;->startY:F

    sub-float p1, p3, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p4, p0, LAnyMenu$Stage;->slop:I

    int-to-float p4, p4

    cmpl-float p1, p1, p4

    if-lez p1, :cond_53

    iput-boolean v4, p0, LAnyMenu$Stage;->scrolled:Z

    :cond_53
    iget-boolean p1, p0, LAnyMenu$Stage;->scrolled:Z

    if-eqz p1, :cond_78

    iget p1, p0, LAnyMenu$Stage;->past:F

    cmpl-float p1, p1, v3

    if-nez p1, :cond_6c

    iget-object p1, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    cmpl-float p4, v0, v3

    if-lez p4, :cond_65

    const/4 p4, -0x1

    goto :goto_66

    :cond_65
    move p4, v4

    :goto_66
    invoke-virtual {p1, p4}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_78

    :cond_6c
    iget p1, p0, LAnyMenu$Stage;->past:F

    add-float/2addr v0, p1

    iput v0, p0, LAnyMenu$Stage;->past:F

    mul-float/2addr p1, v0

    cmpg-float p1, p1, v3

    if-gez p1, :cond_78

    iput v3, p0, LAnyMenu$Stage;->past:F

    :cond_78
    iget-boolean p1, p0, LAnyMenu$Stage;->moved:Z

    if-eqz p1, :cond_89

    iget-boolean p1, p0, LAnyMenu$Stage;->scrolled:Z

    if-nez p1, :cond_89

    iget-object p1, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {p1, p2, p3}, LAnyMenu$Rows;->at(FF)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, v4}, LAnyMenu$Stage;->light(Landroid/view/View;Z)V

    :cond_89
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {p1}, LAnyMenu;->access$2200(LAnyMenu;)V

    return-void

    :cond_8f
    const/4 v0, 0x0

    if-ne p1, v4, :cond_9d

    iget-boolean v1, p0, LAnyMenu$Stage;->moved:Z

    if-eqz v1, :cond_9d

    iget-boolean v1, p0, LAnyMenu$Stage;->scrolled:Z

    if-nez v1, :cond_9d

    iget-object v1, p0, LAnyMenu$Stage;->lit:Landroid/view/View;

    goto :goto_9e

    :cond_9d
    move-object v1, v0

    :goto_9e
    invoke-virtual {p0}, LAnyMenu$Stage;->letGo()V

    if-eqz v1, :cond_a7

    invoke-direct {p0, v1}, LAnyMenu$Stage;->choose(Landroid/view/View;)V

    goto :goto_dc

    :cond_a7
    if-ne p1, v4, :cond_d9

    if-nez p4, :cond_d9

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object p1

    if-eqz p1, :cond_d9

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object p1

    iget-object p1, p1, LAnyLift;->card:Landroid/graphics/RectF;

    iget p4, p0, LAnyMenu$Stage;->startX:F

    iget v1, p0, LAnyMenu$Stage;->startY:F

    invoke-virtual {p1, p4, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_d9

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object p1

    iget-object p1, p1, LAnyLift;->card:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_d9

    iget-object p1, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {p1}, LAnyMenu$Rows;->follow()V

    goto :goto_dc

    :cond_d9
    invoke-direct {p0, v0, v2}, LAnyMenu$Stage;->light(Landroid/view/View;Z)V

    :goto_dc
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {p1}, LAnyMenu;->access$2200(LAnyMenu;)V

    return-void

    :cond_e2
    :goto_e2
    if-nez p4, :cond_f5

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result p1

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr p1, v5

    invoke-direct {p0, p2, p3, p1}, LAnyMenu$Stage;->near(FFF)Z

    move-result p1

    if-nez p1, :cond_f5

    move p1, v4

    goto :goto_f6

    :cond_f5
    move p1, v2

    :goto_f6
    iput-boolean p1, p0, LAnyMenu$Stage;->outside:Z

    if-eqz p1, :cond_13c

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {p1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object p4

    if-eqz p4, :cond_133

    iget-object p4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {p4}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object p4

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p4}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p4

    iget v0, p0, LAnyMenu$Stage;->offX:F

    add-float/2addr p2, v0

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v0}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v0

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    iget v0, v0, LAnyMenu$Stage;->offX:F

    sub-float/2addr p2, v0

    iget v0, p0, LAnyMenu$Stage;->offY:F

    add-float/2addr p3, v0

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {v0}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object v0

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    iget v0, v0, LAnyMenu$Stage;->offY:F

    sub-float/2addr p3, v0

    invoke-direct {p4, p2, p3, v3}, LAnyMenu$Stage;->near(FFF)Z

    move-result p2

    if-eqz p2, :cond_133

    move v2, v4

    :cond_133
    # setter for: LAnyMenu;->back:Z
    invoke-static {p1, v2}, LAnyMenu;->access$4102(LAnyMenu;Z)Z

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    invoke-virtual {p1}, LAnyMenu;->cancel()V

    return-void

    :cond_13c
    iput-boolean v4, p0, LAnyMenu$Stage;->on:Z

    xor-int/lit8 p1, p4, 0x1

    iput-boolean p1, p0, LAnyMenu$Stage;->moved:Z

    iput-boolean v2, p0, LAnyMenu$Stage;->entered:Z

    iput-boolean v2, p0, LAnyMenu$Stage;->scrolled:Z

    iput v3, p0, LAnyMenu$Stage;->past:F

    iput p2, p0, LAnyMenu$Stage;->lastX:F

    iput p2, p0, LAnyMenu$Stage;->startX:F

    iput p3, p0, LAnyMenu$Stage;->lastY:F

    iput p3, p0, LAnyMenu$Stage;->startY:F

    iput-wide v0, p0, LAnyMenu$Stage;->lastAt:J

    iput p2, p0, LAnyMenu$Stage;->x:F

    iput p3, p0, LAnyMenu$Stage;->y:F

    if-eqz p1, :cond_161

    iget-object p1, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {p1, p2, p3}, LAnyMenu$Rows;->at(FF)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, v2}, LAnyMenu$Stage;->light(Landroid/view/View;Z)V

    :cond_161
    iget-object p1, p0, LAnyMenu$Stage;->glow:LAnyGlow;

    invoke-virtual {p1}, LAnyGlow;->press()V

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {p1}, LAnyMenu;->access$2200(LAnyMenu;)V

    return-void
.end method

.method free()V
    .registers 3

    iget-object v0, p0, LAnyMenu$Stage;->pane:LAnyMaterial$Pane;

    invoke-virtual {v0}, LAnyMaterial$Pane;->free()V

    iget-object v0, p0, LAnyMenu$Stage;->bend:Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float rad;\nuniform float k;\nuniform float2 power;\nuniform float2 most;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nhalf4 main(float2 p) {\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float t = clamp(1.0 - max(-sd, 0.0) / max(min(power.x * ma, most.x), 1.0), 0.0, 1.0);\n    return content.eval(p - n * (min(power.y * ma, most.y) * (1.0 - sqrt(max(1.0 - t * t, 0.0))))) * half(cov * vis);\n}\n"

    invoke-static {v1, v0}, LAnyShaders;->give(Ljava/lang/String;Landroid/graphics/RuntimeShader;)V

    iget-object v0, p0, LAnyMenu$Stage;->iconBend:Landroid/graphics/RuntimeShader;

    invoke-static {v1, v0}, LAnyShaders;->give(Ljava/lang/String;Landroid/graphics/RuntimeShader;)V

    return-void
.end method

.method keepRows()V
    .registers 5

    new-instance v0, Landroid/graphics/Picture;

    invoke-direct {v0}, Landroid/graphics/Picture;-><init>()V

    invoke-virtual {p0}, LAnyMenu$Stage;->getWidth()I

    move-result v1

    invoke-virtual {p0}, LAnyMenu$Stage;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v1

    :try_start_11
    invoke-direct {p0, v1}, LAnyMenu$Stage;->drawRows(Landroid/graphics/Canvas;)V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_14} :catch_15

    goto :goto_1d

    :catch_15
    move-exception v1

    const-string v2, "AnyMenu"

    const-string v3, "the rows can\'t be kept"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1d
    invoke-virtual {v0}, Landroid/graphics/Picture;->endRecording()V

    iput-object v0, p0, LAnyMenu$Stage;->kept:Landroid/graphics/Picture;

    return-void
.end method

.method letGo()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyMenu$Stage;->on:Z

    const/4 v0, 0x0

    iput v0, p0, LAnyMenu$Stage;->past:F

    iget-object v1, p0, LAnyMenu$Stage;->glow:LAnyGlow;

    invoke-virtual {v1}, LAnyGlow;->release()V

    iget-object v1, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    const/high16 v2, 0x41700000    # 15.0f

    const v3, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, v0, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    invoke-virtual {v1, v0, v2, v3, v0}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 22

    move-object/from16 v0, p0

    const/4 v1, 0x2

    new-array v2, v1, [I

    new-array v1, v1, [I

    invoke-virtual {v0, v2}, LAnyMenu$Stage;->getLocationOnScreen([I)V

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->root:Landroid/view/View;
    invoke-static {v3}, LAnyMenu;->access$800(LAnyMenu;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v3, 0x0

    aget v4, v2, v3

    aget v5, v1, v3

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iput v4, v0, LAnyMenu$Stage;->offX:F

    const/4 v4, 0x1

    aget v2, v2, v4

    aget v1, v1, v4

    sub-int/2addr v2, v1

    int-to-float v1, v2

    iput v1, v0, LAnyMenu$Stage;->offY:F

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v1}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v1

    if-eqz v1, :cond_78

    iget-object v1, v0, LAnyMenu$Stage;->source:Landroid/view/View;

    sub-int v2, p4, p2

    sub-int v4, p5, p3

    invoke-virtual {v1, v3, v3, v2, v4}, Landroid/view/View;->layout(IIII)V

    iget-object v1, v0, LAnyMenu$Stage;->title:Landroid/view/View;

    if-nez v1, :cond_57

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    iget-object v2, v0, LAnyMenu$Stage;->options:Landroid/view/ViewGroup;

    # invokes: LAnyMenu;->read(Landroid/view/ViewGroup;)Ljava/util/List;
    invoke-static {v1, v2}, LAnyMenu;->access$2600(LAnyMenu;Landroid/view/ViewGroup;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_49

    return-void

    :cond_49
    iget-object v2, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->fill(Ljava/util/List;)V
    invoke-static {v2, v1}, LAnyMenu;->access$2700(LAnyMenu;Ljava/util/List;)V

    new-instance v1, LAnyMenu$Stage$1;

    invoke-direct {v1, v0}, LAnyMenu$Stage$1;-><init>(LAnyMenu$Stage;)V

    invoke-virtual {v0, v1}, LAnyMenu$Stage;->post(Ljava/lang/Runnable;)Z

    goto :goto_77

    :cond_57
    iget-object v1, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v1

    if-lez v1, :cond_77

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v1}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_77

    invoke-direct {v0, v4}, LAnyMenu$Stage;->over(I)V

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v1}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_77

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->start()V
    invoke-static {v1}, LAnyMenu;->access$2800(LAnyMenu;)V

    :cond_77
    :goto_77
    return-void

    :cond_78
    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v1

    if-eqz v1, :cond_a3

    sub-int v1, p4, p2

    sub-int v2, p5, p3

    invoke-direct {v0, v1, v2}, LAnyMenu$Stage;->place(II)V

    iget-object v1, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v1

    if-lez v1, :cond_9d

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v1}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_9d

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->start()V
    invoke-static {v1}, LAnyMenu;->access$2800(LAnyMenu;)V

    goto :goto_a2

    :cond_9d
    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {v1}, LAnyMenu;->access$2200(LAnyMenu;)V

    :goto_a2
    return-void

    :cond_a3
    iget-object v1, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getMeasuredWidth()I

    move-result v1

    iget-object v2, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v2

    iget-object v5, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->iconX:F
    invoke-static {v5}, LAnyMenu;->access$2900(LAnyMenu;)F

    move-result v5

    iget v6, v0, LAnyMenu$Stage;->offX:F

    sub-float v8, v5, v6

    iget-object v5, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->iconY:F
    invoke-static {v5}, LAnyMenu;->access$3000(LAnyMenu;)F

    move-result v5

    iget v6, v0, LAnyMenu$Stage;->offY:F

    sub-float v9, v5, v6

    iget-object v5, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v5}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v5

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v5, v6

    iget-object v6, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr v6, v7

    invoke-direct/range {p0 .. p0}, LAnyMenu$Stage;->bars()Landroid/graphics/Insets;

    move-result-object v7

    sub-int v10, p4, p2

    int-to-float v10, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v10, v11

    cmpl-float v12, v8, v12

    if-lez v12, :cond_e9

    add-float v13, v8, v5

    int-to-float v14, v1

    sub-float/2addr v13, v14

    goto :goto_eb

    :cond_e9
    sub-float v13, v8, v5

    :goto_eb
    iget-object v14, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v14}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v14

    if-eqz v14, :cond_13f

    iget-object v13, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v13}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v13

    iget-object v14, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v14}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v14

    iget v14, v14, LAnyMenu$Anchor;->middle:F

    iget v15, v0, LAnyMenu$Stage;->offX:F

    sub-float/2addr v14, v15

    iput v14, v13, LAnyDrop;->gx:F

    iget-object v13, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v13}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v13

    iget-object v14, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v14}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v14

    iget v14, v14, LAnyMenu$Anchor;->width:F

    iput v14, v13, LAnyDrop;->gw:F

    if-lez v12, :cond_12c

    iget-object v12, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v12}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v12

    iget v12, v12, LAnyDrop;->gx:F

    iget-object v13, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v13}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v13

    iget v13, v13, LAnyDrop;->gw:F

    div-float/2addr v13, v11

    add-float/2addr v12, v13

    int-to-float v13, v1

    goto :goto_13d

    :cond_12c
    iget-object v12, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v12}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v12

    iget v12, v12, LAnyDrop;->gx:F

    iget-object v13, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v13}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v13

    iget v13, v13, LAnyDrop;->gw:F

    div-float/2addr v13, v11

    :goto_13d
    sub-float/2addr v12, v13

    move v13, v12

    :cond_13f
    sub-float/2addr v10, v6

    int-to-float v12, v1

    sub-float/2addr v10, v12

    invoke-static {v10, v13}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    iget v12, v7, Landroid/graphics/Insets;->top:I

    int-to-float v12, v12

    div-float v11, v6, v11

    add-float/2addr v12, v11

    sub-int v11, p5, p3

    iget v7, v7, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v11, v7

    int-to-float v7, v11

    sub-float/2addr v7, v6

    sub-float v6, v9, v5

    int-to-float v11, v2

    add-float v13, v6, v11

    cmpl-float v13, v13, v7

    if-lez v13, :cond_16a

    add-float/2addr v5, v9

    sub-float/2addr v5, v11

    cmpl-float v6, v5, v12

    if-ltz v6, :cond_168

    move v6, v5

    goto :goto_16a

    :cond_168
    sub-float/2addr v7, v11

    move v6, v7

    :cond_16a
    :goto_16a
    invoke-static {v12, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget-object v7, v0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    add-int/2addr v1, v6

    add-int v10, v5, v2

    invoke-virtual {v7, v6, v5, v1, v10}, Landroid/widget/ScrollView;->layout(IIII)V

    iget-object v7, v0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v7}, LAnyMenu$Rows;->getMeasuredHeight()I

    move-result v7

    add-int/lit8 v11, v2, 0x1

    if-le v7, v11, :cond_189

    move v3, v4

    :cond_189
    iput-boolean v3, v0, LAnyMenu$Stage;->scrolls:Z

    iget-object v3, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v3}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v7

    int-to-float v3, v6

    int-to-float v11, v5

    int-to-float v12, v1

    int-to-float v13, v10

    move v10, v3

    invoke-virtual/range {v7 .. v13}, LAnyDrop;->place(FFFFFF)V

    if-nez v2, :cond_19c

    return-void

    :cond_19c
    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v1}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_1aa

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->start()V
    invoke-static {v1}, LAnyMenu;->access$2800(LAnyMenu;)V

    goto :goto_1c8

    :cond_1aa
    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v1}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v1

    if-nez v1, :cond_1c8

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->moves:Z
    invoke-static {v1}, LAnyMenu;->access$3100(LAnyMenu;)Z

    move-result v1

    if-eqz v1, :cond_1c8

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->drop:LAnyDrop;
    invoke-static {v1}, LAnyMenu;->access$2100(LAnyMenu;)LAnyDrop;

    move-result-object v1

    invoke-virtual {v1}, LAnyDrop;->settle()V

    iget-object v1, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {v1}, LAnyMenu;->access$2200(LAnyMenu;)V

    :cond_1c8
    :goto_1c8
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, LAnyMenu$Stage;->setMeasuredDimension(II)V

    invoke-direct {p0}, LAnyMenu$Stage;->bars()Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->top:I

    sub-int v1, p2, v1

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v1, v0

    int-to-float v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    const/high16 v3, 0x437e0000    # 254.0f

    mul-float/2addr v1, v3

    int-to-float v3, p1

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v4, v2

    sub-float v2, v3, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v4}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v4

    if-eqz v4, :cond_77

    iget-object v1, p0, LAnyMenu$Stage;->source:Landroid/view/View;

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {v1, p1, p2}, Landroid/view/View;->measure(II)V

    iget-object p1, p0, LAnyMenu$Stage;->title:Landroid/view/View;

    if-nez p1, :cond_5a

    return-void

    :cond_5a
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->above:LAnyMenu;
    invoke-static {p1}, LAnyMenu;->access$1600(LAnyMenu;)LAnyMenu;

    move-result-object p1

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p1

    iget-object p2, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, LAnyMenu$Stage;->base(Landroid/graphics/RectF;)V

    iget-object p1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    :cond_77
    iget-object p1, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    const/high16 p2, -0x80000000

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/widget/ScrollView;->measure(II)V

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lifts:Z
    invoke-static {p1}, LAnyMenu;->access$1700(LAnyMenu;)Z

    move-result p1

    if-eqz p1, :cond_9e

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result p1

    if-nez p1, :cond_9e

    iget-object p1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    if-nez p1, :cond_9e

    iget-object p1, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {p1}, LAnyMenu$Rows;->face()LAnyMenu$Card;

    move-result-object p1

    iput-object p1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    :cond_9e
    iget-object p1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    if-nez p1, :cond_a3

    return-void

    :cond_a3
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object p1

    if-nez p1, :cond_cb

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    new-instance v2, LAnyLift;

    iget-object v4, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v4}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v4

    invoke-direct {v2, v4}, LAnyLift;-><init>(F)V

    # setter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {p1, v2}, LAnyMenu;->access$1802(LAnyMenu;LAnyLift;)LAnyLift;

    iget-object p1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {p0, p1}, LAnyMenu$Stage;->addView(Landroid/view/View;)V

    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->look:Ljava/lang/Runnable;
    invoke-static {p1}, LAnyMenu;->access$1900(LAnyMenu;)Ljava/lang/Runnable;

    move-result-object p1

    const-wide/16 v4, 0x64

    invoke-virtual {p0, p1, v4, v5}, LAnyMenu$Stage;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_cb
    iget-object p1, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v2, v4

    sub-float/2addr v3, v2

    float-to-int v2, v3

    invoke-static {v2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {p1, v2, v3}, LAnyMenu$Card;->measure(II)V

    iget-object p1, p0, LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, LAnyMenu$Stage;->face:LAnyMenu$Card;

    invoke-virtual {v2}, LAnyMenu$Card;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget-object v2, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {p1, v1, p2}, Landroid/widget/ScrollView;->measure(II)V

    return-void
.end method

.method outline(Landroid/graphics/RectF;)V
    .registers 3

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nest:LAnyNest;
    invoke-static {v0}, LAnyMenu;->access$1500(LAnyMenu;)LAnyNest;

    move-result-object v0

    iget-object v0, v0, LAnyNest;->rest:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_2e

    :cond_14
    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0, p1}, LAnyLift;->menuAt(Landroid/graphics/RectF;)V

    goto :goto_2e

    :cond_26
    invoke-direct {p0}, LAnyMenu$Stage;->shape()V

    iget-object v0, p0, LAnyMenu$Stage;->a:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :goto_2e
    return-void
.end method

.method recede(Z)V
    .registers 7

    iget-object v0, p0, LAnyMenu$Stage;->far:LAnySpring;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p1, :cond_9

    move v3, v1

    goto :goto_a

    :cond_9
    move v3, v2

    :goto_a
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v0, v3, v4, v1, v2}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyMenu$Stage;->faint:LAnySpring;

    if-eqz p1, :cond_15

    move v3, v1

    goto :goto_16

    :cond_15
    move v3, v2

    :goto_16
    if-eqz p1, :cond_1b

    const/high16 v4, 0x41000000    # 8.0f

    goto :goto_1d

    :cond_1b
    const/high16 v4, 0x41400000    # 12.0f

    :goto_1d
    invoke-virtual {v0, v3, v4, v1, v2}, LAnySpring;->go(FFFF)V

    if-eqz p1, :cond_2a

    iget-object p1, p0, LAnyMenu$Stage;->shown:LAnySpring;

    invoke-virtual {p1, v2}, LAnySpring;->snap(F)V

    const/4 p1, 0x0

    iput-object p1, p0, LAnyMenu$Stage;->lit:Landroid/view/View;

    :cond_2a
    iget-object p1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {p1}, LAnyMenu;->access$2200(LAnyMenu;)V

    return-void
.end method

.method source(Landroid/view/View;Landroid/view/ViewGroup;)V
    .registers 3

    iput-object p1, p0, LAnyMenu$Stage;->source:Landroid/view/View;

    iput-object p2, p0, LAnyMenu$Stage;->options:Landroid/view/ViewGroup;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setImportantForAccessibility(I)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, LAnyMenu$Stage;->addView(Landroid/view/View;I)V

    return-void
.end method

.method step(F)Z
    .registers 6

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    iget-object v1, p0, LAnyMenu$Stage;->glow:LAnyGlow;

    invoke-virtual {v1, p1}, LAnyGlow;->step(F)Z

    move-result v1

    iget-object v2, p0, LAnyMenu$Stage;->shown:LAnySpring;

    const v3, 0x3b83126f    # 0.004f

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v1, v2

    iget-object v2, p0, LAnyMenu$Stage;->pullX:LAnySpring;

    invoke-virtual {v2, p1, v0}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v1, v2

    iget-object v2, p0, LAnyMenu$Stage;->pullY:LAnySpring;

    invoke-virtual {v2, p1, v0}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v1, v2

    iget-object v2, p0, LAnyMenu$Stage;->lx:LAnySpring;

    invoke-virtual {v2, p1, v0}, LAnySpring;->step(FF)Z

    move-result v2

    iget-object v3, p0, LAnyMenu$Stage;->ly:LAnySpring;

    invoke-virtual {v3, p1, v0}, LAnySpring;->step(FF)Z

    move-result v3

    or-int/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->lw:LAnySpring;

    invoke-virtual {v3, p1, v0}, LAnySpring;->step(FF)Z

    move-result v3

    or-int/2addr v2, v3

    iget-object v3, p0, LAnyMenu$Stage;->lh:LAnySpring;

    invoke-virtual {v3, p1, v0}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyMenu$Stage;->far:LAnySpring;

    const v3, 0x3a83126f    # 0.001f

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyMenu$Stage;->faint:LAnySpring;

    const v3, 0x3b03126f    # 0.002f

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, v0

    or-int/2addr p1, v1

    iget-boolean v0, p0, LAnyMenu$Stage;->on:Z

    if-eqz v0, :cond_5f

    invoke-direct {p0}, LAnyMenu$Stage;->aim()V

    :cond_5f
    iget-boolean v0, p0, LAnyMenu$Stage;->scrolled:Z

    if-eqz v0, :cond_84

    iget-object v0, p0, LAnyMenu$Stage;->lit:Landroid/view/View;

    if-eqz v0, :cond_84

    iget-object v1, p0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    iget-object v2, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v2}, LAnyMenu$Rows;->place(Landroid/view/View;Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->lx:LAnySpring;

    iget-object v1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0, v1}, LAnySpring;->snap(F)V

    iget-object v0, p0, LAnyMenu$Stage;->ly:LAnySpring;

    iget-object v1, p0, LAnyMenu$Stage;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {v0, v1}, LAnySpring;->snap(F)V

    :cond_84
    if-nez p1, :cond_8d

    iget-boolean p1, p0, LAnyMenu$Stage;->on:Z

    if-eqz p1, :cond_8b

    goto :goto_8d

    :cond_8b
    const/4 p1, 0x0

    goto :goto_8e

    :cond_8d
    :goto_8d
    const/4 p1, 0x1

    :goto_8e
    return p1
.end method

.method takeCover()V
    .registers 5

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {v0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    iget-object v2, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {v2, v1, v1, v3, v0}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v1}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v1

    invoke-virtual {v1, v0}, LAnyHold;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, LAnyMenu$Stage;->cover:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method

.method whereCover()V
    .registers 4

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v1}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v1

    iget-object v1, v1, LAnyLift;->from:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, LAnyHold;->where(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1800(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-object v0, v0, LAnyLift;->from:Landroid/graphics/RectF;

    iget v1, p0, LAnyMenu$Stage;->offX:F

    neg-float v1, v1

    iget v2, p0, LAnyMenu$Stage;->offY:F

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method
