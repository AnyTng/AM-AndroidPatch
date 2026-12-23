.class final LAnyNest;
.super Ljava/lang/Object;
.source "AnyNest.java"


# instance fields
.field both:Z

.field closing:Z

.field private final down:LAnySpring;

.field head:F

.field final rest:Landroid/graphics/RectF;

.field final row:Landroid/graphics/RectF;

.field t:F

.field private final turn:LAnySpring;

.field private final up:LAnySpring;


# direct methods
.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyNest;->row:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyNest;->rest:Landroid/graphics/RectF;

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyNest;->up:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyNest;->down:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyNest;->turn:LAnySpring;

    return-void
.end method


# virtual methods
.method at(Landroid/graphics/RectF;)V
    .registers 8

    iget-object v0, p0, LAnyNest;->up:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-virtual {p0}, LAnyNest;->middle()F

    move-result v1

    iget-object v2, p0, LAnyNest;->row:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    invoke-static {v2, v3, v0}, LAnyDrop;->mix(FFF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, LAnyNest;->row:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    invoke-static {v2, v3, v0}, LAnyDrop;->mix(FFF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v4, p0, LAnyNest;->head:F

    iget-object v5, p0, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    invoke-static {v2, v4, v0}, LAnyDrop;->mix(FFF)F

    move-result v0

    sub-float v0, v1, v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v3

    add-float/2addr v1, v0

    iget-object v0, p0, LAnyNest;->row:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v2, p0, LAnyNest;->rest:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, LAnyNest;->down:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    invoke-static {v0, v2, v3}, LAnyDrop;->mix(FFF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method close(Z)V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, LAnyNest;->t:F

    const/4 v1, 0x1

    iput-boolean v1, p0, LAnyNest;->closing:Z

    iput-boolean p1, p0, LAnyNest;->both:Z

    if-eqz p1, :cond_b

    return-void

    :cond_b
    iget-object p1, p0, LAnyNest;->up:LAnySpring;

    const/high16 v1, 0x41780000    # 15.5f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1, v2, v0}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyNest;->down:LAnySpring;

    invoke-virtual {p1, v0, v1, v2, v0}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyNest;->turn:LAnySpring;

    invoke-virtual {p1, v0, v1, v2, v0}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method corner(F)F
    .registers 4

    iget-object v0, p0, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v1, p0, LAnyNest;->up:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-static {v1}, LAnyDrop;->clamp(F)F

    move-result v1

    invoke-static {v0, p1, v1}, LAnyDrop;->mix(FFF)F

    move-result p1

    return p1
.end method

.method items()F
    .registers 4

    iget-boolean v0, p0, LAnyNest;->closing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    iget-boolean v0, p0, LAnyNest;->both:Z

    if-eqz v0, :cond_13

    const v0, 0x3de147ae    # 0.11f

    iget v2, p0, LAnyNest;->t:F

    invoke-static {v1, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    goto :goto_1e

    :cond_13
    const/high16 v0, 0x3e800000    # 0.25f

    iget v1, p0, LAnyNest;->t:F

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    :goto_1e
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_2b

    :cond_22
    const v0, 0x3d75c28f    # 0.06f

    iget v2, p0, LAnyNest;->t:F

    invoke-static {v1, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_2b
    return v1
.end method

.method middle()F
    .registers 4

    iget-object v0, p0, LAnyNest;->row:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v1, p0, LAnyNest;->head:F

    iget-object v2, p0, LAnyNest;->up:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    invoke-static {v0, v1, v2}, LAnyDrop;->mix(FFF)F

    move-result v0

    return v0
.end method

.method most()F
    .registers 2

    iget-boolean v0, p0, LAnyNest;->both:Z

    if-eqz v0, :cond_8

    const v0, 0x3e0f5c29    # 0.14f

    goto :goto_b

    :cond_8
    const v0, 0x3eeb851f    # 0.46f

    :goto_b
    return v0
.end method

.method open()V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, LAnyNest;->t:F

    const/4 v1, 0x0

    iput-boolean v1, p0, LAnyNest;->closing:Z

    iget-object v1, p0, LAnyNest;->up:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyNest;->up:LAnySpring;

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyNest;->down:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyNest;->down:LAnySpring;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v3, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyNest;->turn:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyNest;->turn:LAnySpring;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-virtual {v1, v3, v2, v3, v0}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method shown()F
    .registers 4

    iget-boolean v0, p0, LAnyNest;->closing:Z

    const/4 v1, 0x0

    if-nez v0, :cond_f

    const v0, 0x3d4ccccd    # 0.05f

    iget v2, p0, LAnyNest;->t:F

    invoke-static {v1, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    return v0

    :cond_f
    iget-boolean v0, p0, LAnyNest;->both:Z

    if-eqz v0, :cond_1d

    const v0, 0x3de147ae    # 0.11f

    iget v2, p0, LAnyNest;->t:F

    invoke-static {v1, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    goto :goto_29

    :cond_1d
    const v0, 0x3ee147ae    # 0.44f

    iget v1, p0, LAnyNest;->t:F

    const v2, 0x3e75c28f    # 0.24f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    :goto_29
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    return v1
.end method

.method step(F)Z
    .registers 5

    iget v0, p0, LAnyNest;->t:F

    add-float/2addr v0, p1

    iput v0, p0, LAnyNest;->t:F

    iget-object v0, p0, LAnyNest;->up:LAnySpring;

    const v1, 0x3a03126f    # 5.0E-4f

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    iget-object v2, p0, LAnyNest;->down:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyNest;->turn:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, v0

    if-nez p1, :cond_2a

    iget p1, p0, LAnyNest;->t:F

    const v0, 0x3dcccccd    # 0.1f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_28

    goto :goto_2a

    :cond_28
    const/4 p1, 0x0

    goto :goto_2b

    :cond_2a
    :goto_2a
    const/4 p1, 0x1

    :goto_2b
    return p1
.end method

.method thick()F
    .registers 5

    iget-boolean v0, p0, LAnyNest;->closing:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, LAnyNest;->both:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_b

    goto :goto_25

    :cond_b
    const v0, 0x3e851eb8    # 0.26f

    iget v2, p0, LAnyNest;->t:F

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    goto :goto_25

    :cond_19
    const v0, 0x3e2e147b    # 0.17f

    iget v1, p0, LAnyNest;->t:F

    const v2, 0x3ca3d70a    # 0.02f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_25
    return v1
.end method

.method title()F
    .registers 2

    iget-object v0, p0, LAnyNest;->up:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    return v0
.end method

.method turn()F
    .registers 2

    iget-object v0, p0, LAnyNest;->turn:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    return v0
.end method
