.class final LAnyLift;
.super Ljava/lang/Object;
.source "AnyLift.java"


# static fields
.field static final CARD:F = 22.0f

.field static final COVER:F = 8.0f

.field private static final SMALL_HEIGHT:F = 0.22f

.field private static final SMALL_WIDTH:F = 0.45f


# instance fields
.field final card:Landroid/graphics/RectF;

.field closing:Z

.field cover:Z

.field private final dim:LAnySpring;

.field private final dp:F

.field final from:Landroid/graphics/RectF;

.field private final grown:LAnySpring;

.field private final k:LAnySpring;

.field final menu:Landroid/graphics/RectF;

.field t:F


# direct methods
.method constructor <init>(F)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyLift;->from:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyLift;->card:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyLift;->k:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyLift;->grown:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyLift;->dim:LAnySpring;

    iput p1, p0, LAnyLift;->dp:F

    return-void
.end method

.method private static mix(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method


# virtual methods
.method cardAt(Landroid/graphics/RectF;)V
    .registers 8

    iget-object v0, p0, LAnyLift;->k:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v1, p0, LAnyLift;->from:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, LAnyLift;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-static {v1, v2, v0}, LAnyLift;->mix(FFF)F

    move-result v1

    iget-object v2, p0, LAnyLift;->from:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, LAnyLift;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-static {v2, v3, v0}, LAnyLift;->mix(FFF)F

    move-result v2

    iget-object v3, p0, LAnyLift;->from:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, LAnyLift;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-static {v3, v4, v0}, LAnyLift;->mix(FFF)F

    move-result v3

    iget-object v4, p0, LAnyLift;->from:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, LAnyLift;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-static {v4, v5, v0}, LAnyLift;->mix(FFF)F

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method cardCorner()F
    .registers 4

    iget-object v0, p0, LAnyLift;->k:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v1, v2, v0}, LAnyLift;->mix(FFF)F

    move-result v0

    iget v1, p0, LAnyLift;->dp:F

    mul-float/2addr v0, v1

    return v0
.end method

.method close()V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, LAnyLift;->t:F

    const/4 v1, 0x1

    iput-boolean v1, p0, LAnyLift;->closing:Z

    iget-object v1, p0, LAnyLift;->k:LAnySpring;

    const/high16 v2, 0x41c80000    # 25.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyLift;->grown:LAnySpring;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {v1, v0, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyLift;->dim:LAnySpring;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v0, v2, v3, v0}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method deep()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3d75c28f    # 0.06f

    iget v1, p0, LAnyLift;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_1e

    :cond_12
    const v0, 0x3e75c28f    # 0.24f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3da3d70a    # 0.08f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_1e
    return v1
.end method

.method dim()F
    .registers 3

    iget-object v0, p0, LAnyLift;->dim:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method front()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3da3d70a    # 0.08f

    iget v1, p0, LAnyLift;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_1e

    :cond_12
    const v0, 0x3e0f5c29    # 0.14f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_1e
    return v1
.end method

.method isCard()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3d8f5c29    # 0.07f

    iget v1, p0, LAnyLift;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_1e

    :cond_12
    const v0, 0x3dae147b    # 0.085f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3c83126f    # 0.016f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_1e
    return v1
.end method

.method isCover()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->cover:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_14

    const v0, 0x3d99999a    # 0.075f

    iget v2, p0, LAnyLift;->t:F

    invoke-static {v1, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    goto :goto_24

    :cond_14
    const v0, 0x3dae147b    # 0.085f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3cf5c28f    # 0.03f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    :goto_24
    return v0
.end method

.method menuAt(Landroid/graphics/RectF;)V
    .registers 8

    invoke-virtual {p0, p1}, LAnyLift;->cardAt(Landroid/graphics/RectF;)V

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, LAnyLift;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v2

    iget-object v2, p0, LAnyLift;->grown:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget-object v1, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p0}, LAnyLift;->menuScale()F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v3, p0, LAnyLift;->grown:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    const v4, 0x3e6147ae    # 0.22f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v3}, LAnyLift;->mix(FFF)F

    move-result v3

    mul-float/2addr v2, v3

    iget-object v3, p0, LAnyLift;->from:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    iget-object v4, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v3, v4

    const v4, 0x3f59999a    # 0.85f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v4, 0x3e19999a    # 0.15f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, LAnyLift;->menu:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    sub-float/2addr v5, v1

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    add-float/2addr v1, v4

    add-float/2addr v2, v0

    invoke-virtual {p1, v4, v0, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method menuBlur()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3d4ccccd    # 0.05f

    iget v1, p0, LAnyLift;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v0, v1

    goto :goto_24

    :cond_12
    const v0, 0x3df5c28f    # 0.12f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3ca3d70a    # 0.02f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v1

    :goto_24
    return v0
.end method

.method menuScale()F
    .registers 4

    iget-object v0, p0, LAnyLift;->grown:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v0}, LAnyLift;->mix(FFF)F

    move-result v0

    return v0
.end method

.method menuShown()F
    .registers 4

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-eqz v0, :cond_14

    const v0, 0x3db851ec    # 0.09f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3c75c28f    # 0.015f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_20

    :cond_14
    const v0, 0x3d99999a    # 0.075f

    iget v1, p0, LAnyLift;->t:F

    const v2, 0x3ba3d70a    # 0.005f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_20
    return v1
.end method

.method open()V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, LAnyLift;->t:F

    const/4 v1, 0x0

    iput-boolean v1, p0, LAnyLift;->closing:Z

    iget-object v1, p0, LAnyLift;->k:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyLift;->k:LAnySpring;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2, v3, v2, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyLift;->grown:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyLift;->grown:LAnySpring;

    const v4, 0x3c449ba6    # 0.012f

    invoke-virtual {v1, v2, v3, v2, v4}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyLift;->dim:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyLift;->dim:LAnySpring;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v1, v2, v3, v2, v0}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method step(F)Z
    .registers 5

    iget v0, p0, LAnyLift;->t:F

    add-float/2addr v0, p1

    iput v0, p0, LAnyLift;->t:F

    iget-object v0, p0, LAnyLift;->k:LAnySpring;

    const v1, 0x3a03126f    # 5.0E-4f

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    iget-object v2, p0, LAnyLift;->grown:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, LAnyLift;->dim:LAnySpring;

    const v2, 0x3b03126f    # 0.002f

    invoke-virtual {v1, p1, v2}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, v0

    if-nez p1, :cond_2d

    iget p1, p0, LAnyLift;->t:F

    const v0, 0x3dcccccd    # 0.1f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 p1, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    :goto_2e
    return p1
.end method

.method still()Z
    .registers 2

    iget-boolean v0, p0, LAnyLift;->closing:Z

    if-nez v0, :cond_16

    iget-object v0, p0, LAnyLift;->k:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, LAnyLift;->grown:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method
