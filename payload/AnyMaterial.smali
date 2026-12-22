.class final LAnyMaterial;
.super Ljava/lang/Object;
.source "AnyMaterial.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyMaterial$Soft;,
        LAnyMaterial$Lens;,
        LAnyMaterial$Pane;,
        LAnyMaterial$Light;
    }
.end annotation


# instance fields
.field backdrop:I

.field dark:F

.field final dp:F

.field private final page:Landroid/graphics/RenderNode;

.field final soft:LAnyMaterial$Soft;


# direct methods
.method constructor <init>(Landroid/graphics/RenderNode;F)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LAnyMaterial;->page:Landroid/graphics/RenderNode;

    iput p2, p0, LAnyMaterial;->dp:F

    new-instance p1, LAnyMaterial$Soft;

    invoke-direct {p1, p0}, LAnyMaterial$Soft;-><init>(LAnyMaterial;)V

    iput-object p1, p0, LAnyMaterial;->soft:LAnyMaterial$Soft;

    return-void
.end method

.method static synthetic access$000(LAnyMaterial;)Landroid/graphics/RenderNode;
    .registers 1

    iget-object p0, p0, LAnyMaterial;->page:Landroid/graphics/RenderNode;

    return-object p0
.end method

.method static blur(F)Landroid/graphics/RenderEffect;
    .registers 2

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p0, v0

    const v0, 0x3f13cd36

    div-float/2addr p0, v0

    const v0, 0x3c23d70a    # 0.01f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p0, p0, v0}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method static mix(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method


# virtual methods
.method behind(Landroid/graphics/Canvas;FFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V
    .registers 8

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v0, p0, LAnyMaterial;->backdrop:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    neg-float p2, p2

    neg-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p0, LAnyMaterial;->page:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    if-eqz p5, :cond_17

    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_17
    if-eqz p4, :cond_2c

    # getter for: LAnyMaterial$Soft;->top:I
    invoke-static {p4}, LAnyMaterial$Soft;->access$100(LAnyMaterial$Soft;)I

    move-result p2

    int-to-float p2, p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p4, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p2, p6}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object p2, p4, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_2c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method haze()F
    .registers 4

    const v0, 0x3f47ae14    # 0.78f

    iget v1, p0, LAnyMaterial;->dark:F

    const v2, 0x3f07ae14    # 0.53f

    invoke-static {v2, v0, v1}, LAnyMaterial;->mix(FFF)F

    move-result v0

    return v0
.end method

.method stale()V
    .registers 3

    iget-object v0, p0, LAnyMaterial;->soft:LAnyMaterial$Soft;

    const/high16 v1, -0x80000000

    # setter for: LAnyMaterial$Soft;->top:I
    invoke-static {v0, v1}, LAnyMaterial$Soft;->access$102(LAnyMaterial$Soft;I)I

    return-void
.end method
