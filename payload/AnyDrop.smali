.class final LAnyDrop;
.super Ljava/lang/Object;
.source "AnyDrop.java"


# static fields
.field static final BUTTON:F = 44.0f

.field static final CORNER:F = 28.0f

.field static final HAZE:F = 5.5f


# instance fields
.field bx:F

.field by:F

.field closing:Z

.field private final dp:F

.field glazed:Z

.field gw:F

.field gx:F

.field final h:LAnySpring;

.field private final lift:LAnySpring;

.field private lost:F

.field mh:F

.field private final mid:LAnySpring;

.field mw:F

.field mx:F

.field my:F

.field plain:Z

.field final r:LAnySpring;

.field final rowsY:LAnySpring;

.field final scale:LAnySpring;

.field private final side:LAnySpring;

.field private final size:LAnySpring;

.field private final span:LAnySpring;

.field swell:F

.field t:F

.field final w:LAnySpring;

.field final x:LAnySpring;

.field final y:LAnySpring;


# direct methods
.method constructor <init>(F)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->mid:LAnySpring;

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, LAnyDrop;->lost:F

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->x:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->y:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->w:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->h:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->r:LAnySpring;

    new-instance v0, LAnySpring;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->scale:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->rowsY:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->size:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->lift:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->side:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyDrop;->span:LAnySpring;

    iput p1, p0, LAnyDrop;->dp:F

    return-void
.end method

.method static clamp(F)F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static mix(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private push()V
    .registers 7

    invoke-direct {p0}, LAnyDrop;->tall()F

    move-result v0

    iget-object v1, p0, LAnyDrop;->x:LAnySpring;

    const v2, 0x41233333    # 10.2f

    mul-float/2addr v2, v0

    iget v3, p0, LAnyDrop;->mx:F

    iget v4, v1, LAnySpring;->x:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    iput v2, v1, LAnySpring;->v:F

    iget-object v1, p0, LAnyDrop;->w:LAnySpring;

    const v2, 0x410e6666    # 8.9f

    mul-float/2addr v2, v0

    iget v3, p0, LAnyDrop;->mw:F

    iget v4, v1, LAnySpring;->x:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    iput v2, v1, LAnySpring;->v:F

    iget-object v1, p0, LAnyDrop;->y:LAnySpring;

    iget v2, p0, LAnyDrop;->my:F

    iget v3, p0, LAnyDrop;->by:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    const/high16 v3, 0x44180000    # 608.0f

    mul-float/2addr v2, v3

    iget v3, p0, LAnyDrop;->dp:F

    mul-float/2addr v2, v3

    iget v3, p0, LAnyDrop;->my:F

    iget v4, p0, LAnyDrop;->by:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x42480000    # 50.0f

    iget v5, p0, LAnyDrop;->dp:F

    mul-float/2addr v5, v4

    div-float/2addr v3, v5

    invoke-static {v3}, LAnyDrop;->clamp(F)F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, p0, LAnyDrop;->my:F

    iget-object v4, p0, LAnyDrop;->y:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    sub-float/2addr v3, v4

    const v4, 0x41433333    # 12.2f

    mul-float/2addr v3, v4

    invoke-static {v2, v3, v0}, LAnyDrop;->mix(FFF)F

    move-result v2

    iput v2, v1, LAnySpring;->v:F

    iget-object v1, p0, LAnyDrop;->h:LAnySpring;

    const v2, 0x403ccccd    # 2.95f

    mul-float/2addr v0, v2

    iget v2, p0, LAnyDrop;->mh:F

    iget v3, v1, LAnySpring;->x:F

    sub-float/2addr v2, v3

    mul-float/2addr v0, v2

    iput v0, v1, LAnySpring;->v:F

    return-void
.end method

.method static smooth(FFF)F
    .registers 3

    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    invoke-static {p2}, LAnyDrop;->clamp(F)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method private tall()F
    .registers 3

    iget v0, p0, LAnyDrop;->mh:F

    iget v1, p0, LAnyDrop;->dp:F

    div-float/2addr v0, v1

    const/high16 v1, 0x43130000    # 147.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x43930000    # 294.0f

    div-float/2addr v0, v1

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method aim(FFFF)V
    .registers 11

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_63

    invoke-virtual {p0}, LAnyDrop;->lost()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_63

    :cond_b
    iget v0, p0, LAnyDrop;->bx:F

    cmpl-float v0, p1, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    const v2, 0x4150cccd    # 13.05f

    const v3, 0x3f560419    # 0.836f

    invoke-virtual {v0, p1, v2, v3, v1}, LAnySpring;->go(FFFF)V

    :cond_1d
    iget v0, p0, LAnyDrop;->by:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, LAnyDrop;->y:LAnySpring;

    const v2, 0x414dc28f    # 12.86f

    const v3, 0x3f2a7efa    # 0.666f

    invoke-virtual {v0, p2, v2, v3, v1}, LAnySpring;->go(FFFF)V

    :cond_2e
    iget v0, p0, LAnyDrop;->gx:F

    cmpl-float v0, p3, v0

    const/high16 v2, 0x41d00000    # 26.0f

    if-eqz v0, :cond_3e

    iget-object v0, p0, LAnyDrop;->mid:LAnySpring;

    const v3, 0x3f666666    # 0.9f

    invoke-virtual {v0, p3, v2, v3, v1}, LAnySpring;->go(FFFF)V

    :cond_3e
    iget v0, p0, LAnyDrop;->gw:F

    cmpl-float v0, p4, v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, LAnyDrop;->span:LAnySpring;

    const/high16 v3, 0x42300000    # 44.0f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    sub-float v3, p4, v4

    const/high16 v4, 0x3e000000    # 0.125f

    iget v5, p0, LAnyDrop;->t:F

    sub-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v2, v4, v1}, LAnySpring;->go(FFFF)V

    :cond_5b
    iput p1, p0, LAnyDrop;->bx:F

    iput p2, p0, LAnyDrop;->by:F

    iput p3, p0, LAnyDrop;->gx:F

    iput p4, p0, LAnyDrop;->gw:F

    :cond_63
    :goto_63
    return-void
.end method

.method band()F
    .registers 4

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const/high16 v1, 0x41400000    # 12.0f

    if-eqz v0, :cond_7

    goto :goto_1b

    :cond_7
    iget v0, p0, LAnyDrop;->t:F

    const v2, 0x3de147ae    # 0.11f

    sub-float/2addr v0, v2

    const v2, 0x3e0f5c29    # 0.14f

    div-float/2addr v0, v2

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    const/high16 v2, 0x42380000    # 46.0f

    invoke-static {v2, v1, v0}, LAnyDrop;->mix(FFF)F

    move-result v1

    :goto_1b
    return v1
.end method

.method bend()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3d4ccccd    # 0.05f

    iget v1, p0, LAnyDrop;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    :goto_10
    mul-float/2addr v0, v1

    return v0

    :cond_12
    iget v0, p0, LAnyDrop;->t:F

    const v1, 0x3de147ae    # 0.11f

    sub-float/2addr v0, v1

    const v1, 0x3e19999a    # 0.15f

    div-float/2addr v0, v1

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    float-to-double v0, v1

    const-wide v2, 0x3ff3333340000000L    # 1.2000000476837158

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42200000    # 40.0f

    goto :goto_10
.end method

.method buttonSize()F
    .registers 3

    iget-object v0, p0, LAnyDrop;->size:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method buttonWidth()F
    .registers 4

    invoke-virtual {p0}, LAnyDrop;->buttonSize()F

    move-result v0

    iget-object v1, p0, LAnyDrop;->span:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method buttonX()F
    .registers 7

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, LAnyDrop;->mid:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v1, p0, LAnyDrop;->x:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const v2, 0x3de66666    # 0.1125f

    iget v3, p0, LAnyDrop;->t:F

    const v4, 0x3c5d2f1b    # 0.0135f

    invoke-static {v4, v2, v3}, LAnyDrop;->smooth(FFF)F

    move-result v2

    invoke-static {v0, v1, v2}, LAnyDrop;->mix(FFF)F

    move-result v0

    return v0

    :cond_1d
    iget v0, p0, LAnyDrop;->bx:F

    iget v1, p0, LAnyDrop;->gx:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x42640000    # 57.0f

    iget v2, p0, LAnyDrop;->dp:F

    mul-float/2addr v2, v1

    div-float/2addr v0, v2

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    iget-object v1, p0, LAnyDrop;->mid:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget-object v2, p0, LAnyDrop;->side:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    iget-boolean v3, p0, LAnyDrop;->plain:Z

    if-eqz v3, :cond_3f

    const/high16 v3, 0x3e800000    # 0.25f

    goto :goto_41

    :cond_3f
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_41
    mul-float/2addr v2, v3

    iget v3, p0, LAnyDrop;->bx:F

    iget v4, p0, LAnyDrop;->gx:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v3

    const/high16 v4, 0x41700000    # 15.0f

    mul-float/2addr v3, v4

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v3, v4

    iget v4, p0, LAnyDrop;->t:F

    const v5, 0x3e19999a    # 0.15f

    sub-float/2addr v4, v5

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    neg-float v4, v4

    const v5, 0x3d99999a    # 0.075f

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    invoke-static {v2, v3, v0}, LAnyDrop;->mix(FFF)F

    move-result v0

    add-float/2addr v1, v0

    return v1
.end method

.method buttonY()F
    .registers 9

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_17

    iget v0, p0, LAnyDrop;->by:F

    iget-object v1, p0, LAnyDrop;->lift:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget-boolean v2, p0, LAnyDrop;->plain:Z

    if-eqz v2, :cond_12

    const v2, 0x3ecccccd    # 0.4f

    goto :goto_14

    :cond_12
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_14
    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0

    :cond_17
    iget v0, p0, LAnyDrop;->my:F

    iget v1, p0, LAnyDrop;->by:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    iget-object v1, p0, LAnyDrop;->y:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-virtual {p0}, LAnyDrop;->height()F

    move-result v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, LAnyDrop;->by:F

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v0

    iget v5, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v5

    sub-float v4, v1, v4

    const v5, 0x3dfdf3b6    # 0.124f

    iget v6, p0, LAnyDrop;->t:F

    const v7, 0x3c5d2f1b    # 0.0135f

    invoke-static {v7, v5, v6}, LAnyDrop;->smooth(FFF)F

    move-result v5

    invoke-static {v2, v4, v5}, LAnyDrop;->mix(FFF)F

    move-result v2

    invoke-virtual {p0}, LAnyDrop;->buttonSize()F

    move-result v4

    div-float/2addr v4, v3

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {p0}, LAnyDrop;->melt()F

    move-result v5

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    mul-float/2addr v4, v0

    sub-float/2addr v1, v4

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_61

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_65

    :cond_61
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_65
    return v0
.end method

.method close()V
    .registers 11

    const/4 v0, 0x0

    iput v0, p0, LAnyDrop;->t:F

    const/4 v1, 0x1

    iput-boolean v1, p0, LAnyDrop;->closing:Z

    iget-object v1, p0, LAnyDrop;->mid:LAnySpring;

    iget v2, p0, LAnyDrop;->gx:F

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget v1, p0, LAnyDrop;->my:F

    iget v2, p0, LAnyDrop;->by:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    iget-object v2, p0, LAnyDrop;->y:LAnySpring;

    iget v3, v2, LAnySpring;->v:F

    const v4, 0x440a8000    # 554.0f

    iget v5, p0, LAnyDrop;->dp:F

    mul-float/2addr v5, v4

    const v4, 0x3fd66666    # 1.675f

    iget v6, p0, LAnyDrop;->mh:F

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    iget v4, p0, LAnyDrop;->my:F

    iget v6, p0, LAnyDrop;->by:F

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v6, p0, LAnyDrop;->dp:F

    const/high16 v7, 0x42480000    # 50.0f

    mul-float/2addr v6, v7

    div-float/2addr v4, v6

    invoke-static {v4}, LAnyDrop;->clamp(F)F

    move-result v4

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    iput v3, v2, LAnySpring;->v:F

    iget-object v2, p0, LAnyDrop;->x:LAnySpring;

    iget v3, p0, LAnyDrop;->bx:F

    const v4, 0x4150cccd    # 13.05f

    const v5, 0x3f560419    # 0.836f

    invoke-virtual {v2, v3, v4, v5, v0}, LAnySpring;->go(FFFF)V

    iget-object v2, p0, LAnyDrop;->w:LAnySpring;

    const/high16 v3, 0x41400000    # 12.0f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    const v3, 0x414ccccd    # 12.8f

    const v5, 0x3f3a1cac    # 0.727f

    invoke-virtual {v2, v4, v3, v5, v0}, LAnySpring;->go(FFFF)V

    iget-object v2, p0, LAnyDrop;->y:LAnySpring;

    iget v3, p0, LAnyDrop;->by:F

    const v4, 0x414dc28f    # 12.86f

    const v5, 0x3f2a7efa    # 0.666f

    invoke-virtual {v2, v3, v4, v5, v0}, LAnySpring;->go(FFFF)V

    iget-object v2, p0, LAnyDrop;->h:LAnySpring;

    const/high16 v3, 0x41900000    # 18.0f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    const v3, 0x3f666666    # 0.9f

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v2, v4, v5, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object v2, p0, LAnyDrop;->size:LAnySpring;

    invoke-virtual {v2, v0}, LAnySpring;->snap(F)V

    iget-object v2, p0, LAnyDrop;->size:LAnySpring;

    const v3, 0x446eb334    # 954.80005f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    iput v4, v2, LAnySpring;->v:F

    iget-object v2, p0, LAnyDrop;->size:LAnySpring;

    iget v3, p0, LAnyDrop;->dp:F

    const/high16 v4, 0x42300000    # 44.0f

    mul-float/2addr v3, v4

    const v6, 0x41966666    # 18.8f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3ddd2f1b    # 0.108f

    invoke-virtual {v2, v3, v6, v8, v9}, LAnySpring;->go(FFFF)V

    iget-object v2, p0, LAnyDrop;->span:LAnySpring;

    invoke-virtual {v2, v0}, LAnySpring;->snap(F)V

    iget-object v2, p0, LAnyDrop;->span:LAnySpring;

    iget v3, p0, LAnyDrop;->gw:F

    iget v6, p0, LAnyDrop;->dp:F

    mul-float/2addr v6, v4

    sub-float/2addr v3, v6

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v6, 0x3e000000    # 0.125f

    invoke-virtual {v2, v3, v4, v8, v6}, LAnySpring;->go(FFFF)V

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, LAnyDrop;->lost:F

    iget-object v2, p0, LAnyDrop;->lift:LAnySpring;

    const/high16 v3, 0x41840000    # 16.5f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    mul-float/2addr v4, v1

    iget v1, p0, LAnyDrop;->my:F

    iget v3, p0, LAnyDrop;->by:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, LAnyDrop;->dp:F

    mul-float/2addr v3, v7

    div-float/2addr v1, v3

    invoke-static {v1}, LAnyDrop;->clamp(F)F

    move-result v1

    mul-float/2addr v4, v1

    invoke-virtual {v2, v4}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->lift:LAnySpring;

    const v2, -0x3e55999a    # -21.3f

    iget v3, v1, LAnySpring;->x:F

    mul-float/2addr v3, v2

    iput v3, v1, LAnySpring;->v:F

    iget-object v1, p0, LAnyDrop;->lift:LAnySpring;

    const v2, 0x4154cccd    # 13.3f

    const v3, 0x3f451eb8    # 0.77f

    invoke-virtual {v1, v0, v2, v3, v9}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->side:LAnySpring;

    iget v2, p0, LAnyDrop;->dp:F

    mul-float/2addr v2, v5

    iget v3, p0, LAnyDrop;->mx:F

    iget v4, p0, LAnyDrop;->bx:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, p0, LAnyDrop;->mx:F

    iget v4, p0, LAnyDrop;->bx:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v7

    div-float/2addr v3, v4

    invoke-static {v3}, LAnyDrop;->clamp(F)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->side:LAnySpring;

    const v2, 0x41866666    # 16.8f

    const v3, 0x3f220c4a    # 0.633f

    invoke-virtual {v1, v0, v2, v3, v9}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method corner()F
    .registers 6

    invoke-virtual {p0}, LAnyDrop;->width()F

    move-result v0

    invoke-virtual {p0}, LAnyDrop;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-boolean v1, p0, LAnyDrop;->closing:Z

    if-nez v1, :cond_1c

    iget-object v1, p0, LAnyDrop;->r:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0

    :cond_1c
    const v1, 0x3db22d0e    # 0.087f

    iget v2, p0, LAnyDrop;->t:F

    const/4 v3, 0x0

    invoke-static {v3, v1, v2}, LAnyDrop;->smooth(FFF)F

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {v2, v3, v1}, LAnyDrop;->mix(FFF)F

    move-result v1

    iget v2, p0, LAnyDrop;->dp:F

    mul-float/2addr v1, v2

    const v2, 0x3e428f5c    # 0.19f

    iget v3, p0, LAnyDrop;->t:F

    const v4, 0x3df5c28f    # 0.12f

    invoke-static {v4, v2, v3}, LAnyDrop;->smooth(FFF)F

    move-result v2

    const v3, 0x3f722d0e    # 0.946f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4, v2}, LAnyDrop;->mix(FFF)F

    move-result v2

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method deep()F
    .registers 4

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3d8f5c29    # 0.07f

    iget v1, p0, LAnyDrop;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    goto :goto_1e

    :cond_12
    const v0, 0x3eb851ec    # 0.36f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3e23d70a    # 0.16f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_1e
    return v1
.end method

.method flash()F
    .registers 4

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_16

    :cond_6
    const v0, 0x3dcccccd    # 0.1f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    :goto_16
    return v0
.end method

.method from(LAnyDrop;)V
    .registers 6

    iget-boolean v0, p1, LAnyDrop;->closing:Z

    if-eqz v0, :cond_6b

    iget-boolean v0, p0, LAnyDrop;->plain:Z

    if-eqz v0, :cond_12

    iget v0, p1, LAnyDrop;->t:F

    const v1, 0x3e19999a    # 0.15f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    goto :goto_6b

    :cond_12
    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    iget-object v1, p1, LAnyDrop;->x:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->y:LAnySpring;

    iget-object v1, p1, LAnyDrop;->y:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->w:LAnySpring;

    invoke-virtual {p1}, LAnyDrop;->width()F

    move-result v1

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->h:LAnySpring;

    invoke-virtual {p1}, LAnyDrop;->height()F

    move-result v1

    iput v1, v0, LAnySpring;->x:F

    invoke-direct {p0}, LAnyDrop;->push()V

    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    iget v1, v0, LAnySpring;->v:F

    iget-object v2, p1, LAnyDrop;->x:LAnySpring;

    iget v2, v2, LAnySpring;->v:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, v0, LAnySpring;->v:F

    iget-object v0, p0, LAnyDrop;->r:LAnySpring;

    invoke-virtual {p1}, LAnyDrop;->corner()F

    move-result v1

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->size:LAnySpring;

    iget-object v1, p1, LAnyDrop;->size:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget v2, p0, LAnyDrop;->swell:F

    add-float/2addr v1, v2

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->span:LAnySpring;

    iget-object v1, p1, LAnyDrop;->span:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, LAnySpring;->x:F

    iget-object v0, p0, LAnyDrop;->mid:LAnySpring;

    iget-object p1, p1, LAnyDrop;->mid:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    iput p1, v0, LAnySpring;->x:F

    :cond_6b
    :goto_6b
    return-void
.end method

.method glass()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->plain:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_25

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_18

    const v0, 0x3e6147ae    # 0.22f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3e19999a    # 0.15f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    goto :goto_24

    :cond_18
    const v0, 0x3d23d70a    # 0.04f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_24
    return v1

    :cond_25
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, LAnyDrop;->lost()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget v0, p0, LAnyDrop;->t:F

    iget v3, p0, LAnyDrop;->lost:F

    sub-float/2addr v0, v3

    const v3, 0x3e23d70a    # 0.16f

    invoke-static {v2, v3, v0}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    return v1

    :cond_3e
    iget-boolean v0, p0, LAnyDrop;->glazed:Z

    if-eqz v0, :cond_43

    return v1

    :cond_43
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_55

    const v0, 0x3ecccccd    # 0.4f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3e75c28f    # 0.24f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    goto :goto_5e

    :cond_55
    const v0, 0x3d4ccccd    # 0.05f

    iget v1, p0, LAnyDrop;->t:F

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_5e
    return v1
.end method

.method height()F
    .registers 3

    iget-object v0, p0, LAnyDrop;->h:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method iconBlur()F
    .registers 6

    iget-boolean v0, p0, LAnyDrop;->plain:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_1c

    const v0, 0x3e6147ae    # 0.22f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3e19999a    # 0.15f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v2, v1, v0

    :cond_1c
    return v2

    :cond_1d
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const/high16 v3, 0x40a00000    # 5.0f

    if-eqz v0, :cond_31

    const/high16 v0, 0x3e800000    # 0.25f

    iget v2, p0, LAnyDrop;->t:F

    const v4, 0x3e051eb8    # 0.13f

    invoke-static {v4, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    mul-float/2addr v1, v3

    goto :goto_3c

    :cond_31
    const v0, 0x3d75c28f    # 0.06f

    iget v1, p0, LAnyDrop;->t:F

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    mul-float v1, v0, v3

    :goto_3c
    return v1
.end method

.method iconShown()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, LAnyDrop;->lost()Z

    move-result v0

    if-eqz v0, :cond_c

    return v1

    :cond_c
    iget-boolean v0, p0, LAnyDrop;->plain:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2f

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_23

    const v0, 0x3e570a3d    # 0.21f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3e19999a    # 0.15f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    goto :goto_2e

    :cond_23
    const v0, 0x3c75c28f    # 0.015f

    iget v3, p0, LAnyDrop;->t:F

    invoke-static {v1, v0, v3}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float v0, v2, v0

    :goto_2e
    return v0

    :cond_2f
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_40

    const v0, 0x3e75c28f    # 0.24f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3df5c28f    # 0.12f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    goto :goto_58

    :cond_40
    iget-boolean v0, p0, LAnyDrop;->glazed:Z

    if-eqz v0, :cond_47

    const v1, 0x3cf5c28f    # 0.03f

    :cond_47
    if-eqz v0, :cond_4d

    const v0, 0x3db851ec    # 0.09f

    goto :goto_50

    :cond_4d
    const v0, 0x3d75c28f    # 0.06f

    :goto_50
    iget v3, p0, LAnyDrop;->t:F

    invoke-static {v1, v0, v3}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float v0, v2, v0

    :goto_58
    return v0
.end method

.method lose()V
    .registers 7

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_51

    iget v0, p0, LAnyDrop;->lost:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_c

    goto :goto_51

    :cond_c
    iget v0, p0, LAnyDrop;->t:F

    iput v0, p0, LAnyDrop;->lost:F

    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    iget v2, v0, LAnySpring;->x:F

    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyDrop;->y:LAnySpring;

    iget v2, v0, LAnySpring;->x:F

    invoke-virtual {v0, v2, v3, v4, v1}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyDrop;->w:LAnySpring;

    iget v2, v0, LAnySpring;->x:F

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2, v3, v4, v1}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyDrop;->h:LAnySpring;

    iget v2, v0, LAnySpring;->x:F

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2, v3, v4, v1}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    iget-object v2, p0, LAnyDrop;->y:LAnySpring;

    iget-object v3, p0, LAnyDrop;->w:LAnySpring;

    iget-object v5, p0, LAnyDrop;->h:LAnySpring;

    iput v1, v5, LAnySpring;->v:F

    iput v1, v3, LAnySpring;->v:F

    iput v1, v2, LAnySpring;->v:F

    iput v1, v0, LAnySpring;->v:F

    iget-object v0, p0, LAnyDrop;->size:LAnySpring;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {v0, v1, v2, v4, v1}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyDrop;->span:LAnySpring;

    invoke-virtual {v0, v1, v2, v4, v1}, LAnySpring;->go(FFFF)V

    :cond_51
    :goto_51
    return-void
.end method

.method lost()Z
    .registers 3

    iget v0, p0, LAnyDrop;->lost:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method melt()F
    .registers 6

    iget-boolean v0, p0, LAnyDrop;->plain:Z

    const/4 v1, 0x0

    if-nez v0, :cond_5e

    invoke-virtual {p0}, LAnyDrop;->lost()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_5e

    :cond_c
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-nez v0, :cond_35

    const/high16 v0, 0x42180000    # 38.0f

    iget v2, p0, LAnyDrop;->dp:F

    mul-float/2addr v2, v0

    const v0, 0x3e1d2f1b    # 0.1535f

    iget v3, p0, LAnyDrop;->t:F

    const v4, 0x3da7ef9e    # 0.082f

    invoke-static {v4, v0, v3}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v0, v3, v0

    mul-float/2addr v2, v0

    iget-boolean v0, p0, LAnyDrop;->glazed:Z

    if-eqz v0, :cond_33

    const v0, 0x3d0f5c29    # 0.035f

    iget v3, p0, LAnyDrop;->t:F

    invoke-static {v1, v0, v3}, LAnyDrop;->smooth(FFF)F

    move-result v3

    :cond_33
    mul-float/2addr v2, v3

    return v2

    :cond_35
    const/high16 v0, 0x42920000    # 73.0f

    iget v1, p0, LAnyDrop;->dp:F

    mul-float/2addr v1, v0

    const v0, 0x3dcac083    # 0.099f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3d570a3d    # 0.0525f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    mul-float/2addr v1, v0

    iget v0, p0, LAnyDrop;->t:F

    const v2, 0x3e2147ae    # 0.1575f

    cmpg-float v3, v0, v2

    if-gez v3, :cond_51

    goto :goto_5e

    :cond_51
    sub-float/2addr v0, v2

    neg-float v0, v0

    const v2, 0x3d48b439    # 0.049f

    div-float/2addr v0, v2

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v0, v2

    mul-float/2addr v1, v0

    :cond_5e
    :goto_5e
    return v1
.end method

.method open()V
    .registers 8

    const/4 v0, 0x0

    iput v0, p0, LAnyDrop;->t:F

    const/4 v1, 0x0

    iput-boolean v1, p0, LAnyDrop;->closing:Z

    iget-object v1, p0, LAnyDrop;->x:LAnySpring;

    iget v2, p0, LAnyDrop;->bx:F

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->y:LAnySpring;

    iget v2, p0, LAnyDrop;->by:F

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->w:LAnySpring;

    iget v2, p0, LAnyDrop;->dp:F

    const v3, 0x4195999a    # 18.7f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->h:LAnySpring;

    iget v2, p0, LAnyDrop;->dp:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->r:LAnySpring;

    const/high16 v2, 0x43320000    # 178.0f

    iget v3, p0, LAnyDrop;->dp:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->scale:LAnySpring;

    const v2, -0x40f81062    # -0.531f

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->scale:LAnySpring;

    const/high16 v2, 0x42040000    # 33.0f

    iput v2, v1, LAnySpring;->v:F

    iget-object v1, p0, LAnyDrop;->rowsY:LAnySpring;

    iget v2, p0, LAnyDrop;->by:F

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->rowsY:LAnySpring;

    const v2, 0x41a13333    # 20.15f

    invoke-direct {p0}, LAnyDrop;->tall()F

    move-result v3

    const v4, 0x412b3333    # 10.7f

    invoke-static {v4, v2, v3}, LAnyDrop;->mix(FFF)F

    move-result v2

    iget v3, p0, LAnyDrop;->my:F

    iget v4, p0, LAnyDrop;->by:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    iput v2, v1, LAnySpring;->v:F

    invoke-direct {p0}, LAnyDrop;->push()V

    iget-object v1, p0, LAnyDrop;->mid:LAnySpring;

    iget v2, p0, LAnyDrop;->gx:F

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->size:LAnySpring;

    iget v2, p0, LAnyDrop;->dp:F

    const/high16 v3, 0x42300000    # 44.0f

    mul-float/2addr v2, v3

    iget v4, p0, LAnyDrop;->swell:F

    add-float/2addr v2, v4

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->size:LAnySpring;

    const/high16 v2, 0x42500000    # 52.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v2, v4, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->span:LAnySpring;

    iget v5, p0, LAnyDrop;->gw:F

    iget v6, p0, LAnyDrop;->dp:F

    mul-float/2addr v6, v3

    sub-float/2addr v5, v6

    invoke-virtual {v1, v5}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->span:LAnySpring;

    invoke-virtual {v1, v0, v2, v4, v0}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->lift:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyDrop;->side:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    invoke-virtual {p0}, LAnyDrop;->settle()V

    return-void
.end method

.method pageBlur()F
    .registers 6

    iget-boolean v0, p0, LAnyDrop;->glazed:Z

    const v1, 0x3f333333    # 0.7f

    if-eqz v0, :cond_21

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_21

    iget v0, p0, LAnyDrop;->t:F

    const v2, 0x3df5c28f    # 0.12f

    cmpl-float v3, v0, v2

    if-lez v3, :cond_21

    const v3, 0x3e99999a    # 0.3f

    invoke-static {v2, v3, v0}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const v2, 0x4089999a    # 4.3f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0

    :cond_21
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const v2, 0x4099999a    # 4.8f

    if-eqz v0, :cond_37

    const v0, 0x3d0f5c29    # 0.035f

    iget v1, p0, LAnyDrop;->t:F

    const/4 v3, 0x0

    invoke-static {v3, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    mul-float/2addr v0, v2

    const/high16 v1, 0x40b00000    # 5.5f

    sub-float/2addr v1, v0

    goto :goto_45

    :cond_37
    const v0, 0x3e051eb8    # 0.13f

    iget v3, p0, LAnyDrop;->t:F

    const v4, 0x3d8f5c29    # 0.07f

    invoke-static {v4, v0, v3}, LAnyDrop;->smooth(FFF)F

    move-result v0

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    :goto_45
    return v1
.end method

.method place(FFFFFF)V
    .registers 8

    iput p1, p0, LAnyDrop;->bx:F

    iput p2, p0, LAnyDrop;->by:F

    add-float p2, p3, p5

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    iput p2, p0, LAnyDrop;->mx:F

    add-float p2, p4, p6

    div-float/2addr p2, v0

    iput p2, p0, LAnyDrop;->my:F

    sub-float/2addr p5, p3

    iput p5, p0, LAnyDrop;->mw:F

    sub-float/2addr p6, p4

    iput p6, p0, LAnyDrop;->mh:F

    iget-boolean p2, p0, LAnyDrop;->glazed:Z

    if-nez p2, :cond_23

    iput p1, p0, LAnyDrop;->gx:F

    const/high16 p1, 0x42300000    # 44.0f

    iget p2, p0, LAnyDrop;->dp:F

    mul-float/2addr p2, p1

    iput p2, p0, LAnyDrop;->gw:F

    :cond_23
    return-void
.end method

.method rowsAt()F
    .registers 8

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-nez v0, :cond_9

    iget-object v0, p0, LAnyDrop;->rowsY:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    return v0

    :cond_9
    iget v0, p0, LAnyDrop;->my:F

    iget v1, p0, LAnyDrop;->by:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    iget-object v1, p0, LAnyDrop;->y:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-virtual {p0}, LAnyDrop;->height()F

    move-result v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {p0}, LAnyDrop;->rowsScale()F

    move-result v2

    iget v4, p0, LAnyDrop;->mh:F

    mul-float/2addr v2, v4

    div-float/2addr v2, v3

    const/high16 v3, 0x41b00000    # 22.0f

    iget v4, p0, LAnyDrop;->dp:F

    mul-float/2addr v4, v3

    const v3, 0x3d8f5c29    # 0.07f

    iget v5, p0, LAnyDrop;->t:F

    const/4 v6, 0x0

    invoke-static {v6, v3, v5}, LAnyDrop;->smooth(FFF)F

    move-result v3

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    return v1
.end method

.method rowsBlur()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_12

    const v0, 0x3db851ec    # 0.09f

    iget v1, p0, LAnyDrop;->t:F

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    :goto_10
    mul-float/2addr v0, v1

    return v0

    :cond_12
    iget v0, p0, LAnyDrop;->t:F

    const v1, 0x3da3d70a    # 0.08f

    sub-float/2addr v0, v1

    const v1, 0x3e3851ec    # 0.18f

    div-float/2addr v0, v1

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    float-to-double v0, v1

    const-wide v2, 0x3ff99999a0000000L    # 1.600000023841858

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x40400000    # 3.0f

    goto :goto_10
.end method

.method rowsScale()F
    .registers 4

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-nez v0, :cond_10

    iget-object v0, p0, LAnyDrop;->scale:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_10
    iget-object v0, p0, LAnyDrop;->w:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget v1, p0, LAnyDrop;->mw:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    sub-float v0, v2, v0

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    const v1, 0x3fd9999a    # 1.7f

    mul-float/2addr v1, v0

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    return v2
.end method

.method rowsShown()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->closing:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_14

    const v0, 0x3db851ec    # 0.09f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3ba3d70a    # 0.005f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    :goto_12
    sub-float/2addr v1, v0

    return v1

    :cond_14
    iget v0, p0, LAnyDrop;->t:F

    const v2, 0x3cb43958    # 0.022f

    sub-float/2addr v0, v2

    const v2, 0x3e4ccccd    # 0.2f

    div-float/2addr v0, v2

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    sub-float v0, v1, v0

    mul-float/2addr v0, v0

    goto :goto_12
.end method

.method settle()V
    .registers 9

    invoke-direct {p0}, LAnyDrop;->tall()F

    move-result v0

    iget-object v1, p0, LAnyDrop;->x:LAnySpring;

    iget v2, p0, LAnyDrop;->mx:F

    const/high16 v3, 0x41980000    # 19.0f

    const v4, 0x41866666    # 16.8f

    invoke-static {v3, v4, v0}, LAnyDrop;->mix(FFF)F

    move-result v3

    const v4, 0x3f46a7f0    # 0.776f

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->w:LAnySpring;

    iget v2, p0, LAnyDrop;->mw:F

    const v3, 0x4194cccd    # 18.6f

    const v4, 0x418ccccd    # 17.6f

    invoke-static {v3, v4, v0}, LAnyDrop;->mix(FFF)F

    move-result v3

    const v6, 0x3f445a1d    # 0.767f

    invoke-virtual {v1, v2, v3, v6, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->y:LAnySpring;

    iget v2, p0, LAnyDrop;->my:F

    const v3, 0x419b3333    # 19.4f

    const v6, 0x41a1999a    # 20.2f

    invoke-static {v3, v6, v0}, LAnyDrop;->mix(FFF)F

    move-result v3

    const v6, 0x3f0e147b    # 0.555f

    const v7, 0x3f23d70a    # 0.64f

    invoke-static {v6, v7, v0}, LAnyDrop;->mix(FFF)F

    move-result v6

    invoke-virtual {v1, v2, v3, v6, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->h:LAnySpring;

    iget v2, p0, LAnyDrop;->mh:F

    const v3, 0x41c4cccd    # 24.6f

    invoke-static {v3, v4, v0}, LAnyDrop;->mix(FFF)F

    move-result v3

    const v4, 0x3f4ccccd    # 0.8f

    const v6, 0x3f358106    # 0.709f

    invoke-static {v4, v6, v0}, LAnyDrop;->mix(FFF)F

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->r:LAnySpring;

    const/high16 v2, 0x41e00000    # 28.0f

    iget v3, p0, LAnyDrop;->dp:F

    mul-float/2addr v3, v2

    iget v2, p0, LAnyDrop;->t:F

    cmpl-float v2, v2, v5

    if-nez v2, :cond_70

    const v2, 0x3d4ccccd    # 0.05f

    goto :goto_71

    :cond_70
    move v2, v5

    :goto_71
    const v4, 0x416b3333    # 14.7f

    const v6, 0x3f570a3d    # 0.84f

    invoke-virtual {v1, v3, v4, v6, v2}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->scale:LAnySpring;

    const/high16 v2, 0x41900000    # 18.0f

    const v3, 0x3f5fbe77    # 0.874f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4, v2, v3, v5}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyDrop;->rowsY:LAnySpring;

    iget v2, p0, LAnyDrop;->my:F

    const v3, 0x3f170a3d    # 0.59f

    const v4, 0x3f36c8b4    # 0.714f

    invoke-static {v3, v4, v0}, LAnyDrop;->mix(FFF)F

    move-result v0

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v1, v2, v3, v0, v5}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method spread()F
    .registers 4

    invoke-virtual {p0}, LAnyDrop;->buttonWidth()F

    move-result v0

    iget v1, p0, LAnyDrop;->gw:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v0}, LAnyDrop;->clamp(F)F

    move-result v0

    const v1, 0x3f51eb85    # 0.82f

    invoke-static {v1, v2, v0}, LAnyDrop;->mix(FFF)F

    move-result v0

    return v0
.end method

.method step(F)Z
    .registers 6

    iget v0, p0, LAnyDrop;->t:F

    add-float/2addr v0, p1

    iput v0, p0, LAnyDrop;->t:F

    const v0, 0x3d4ccccd    # 0.05f

    iget v1, p0, LAnyDrop;->dp:F

    mul-float/2addr v1, v0

    iget-object v0, p0, LAnyDrop;->x:LAnySpring;

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    iget-object v2, p0, LAnyDrop;->y:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->w:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->h:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->r:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->scale:LAnySpring;

    const v3, 0x399d4952    # 3.0E-4f

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->rowsY:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->size:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->lift:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->side:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->span:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyDrop;->mid:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, v0

    if-nez p1, :cond_6f

    iget p1, p0, LAnyDrop;->t:F

    const v0, 0x3e99999a    # 0.3f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_6d

    goto :goto_6f

    :cond_6d
    const/4 p1, 0x0

    goto :goto_70

    :cond_6f
    :goto_6f
    const/4 p1, 0x1

    :goto_70
    return p1
.end method

.method thick()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->glazed:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_7

    return v1

    :cond_7
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_19

    const v0, 0x3e851eb8    # 0.26f

    iget v2, p0, LAnyDrop;->t:F

    const v3, 0x3da3d70a    # 0.08f

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    goto :goto_25

    :cond_19
    const v0, 0x3e0f5c29    # 0.14f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3ca3d70a    # 0.02f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_25
    return v1
.end method

.method tone()F
    .registers 5

    iget-boolean v0, p0, LAnyDrop;->plain:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_7

    return v1

    :cond_7
    iget-boolean v0, p0, LAnyDrop;->closing:Z

    if-eqz v0, :cond_17

    const v0, 0x3db851ec    # 0.09f

    iget v2, p0, LAnyDrop;->t:F

    const/4 v3, 0x0

    invoke-static {v3, v0, v2}, LAnyDrop;->smooth(FFF)F

    move-result v0

    sub-float/2addr v1, v0

    goto :goto_23

    :cond_17
    const v0, 0x3e19999a    # 0.15f

    iget v1, p0, LAnyDrop;->t:F

    const v2, 0x3ca3d70a    # 0.02f

    invoke-static {v2, v0, v1}, LAnyDrop;->smooth(FFF)F

    move-result v1

    :goto_23
    return v1
.end method

.method width()F
    .registers 3

    iget-object v0, p0, LAnyDrop;->w:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method
