.class final LAnyLyrics$Curve;
.super Ljava/lang/Object;
.source "AnyLyrics.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Curve"
.end annotation


# instance fields
.field final began:J

.field final delay:F

.field final from:F

.field final left:F

.field final length:F

.field private old:LAnyLyrics$Curve;

.field private oldPlace:F

.field private oldTime:F

.field final speed:F


# direct methods
.method constructor <init>(FFLAnyLyrics$Curve;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, LAnyLyrics$Curve;->began:J

    iput p1, p0, LAnyLyrics$Curve;->from:F

    iput p2, p0, LAnyLyrics$Curve;->delay:F

    if-eqz p3, :cond_31

    iget-wide v2, p3, LAnyLyrics$Curve;->began:J

    sub-long/2addr v0, v2

    long-to-float p1, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p1, v0

    iput p1, p0, LAnyLyrics$Curve;->oldTime:F

    iget v0, p3, LAnyLyrics$Curve;->length:F

    cmpg-float v0, p1, v0

    if-gez v0, :cond_31

    iput-object p3, p0, LAnyLyrics$Curve;->old:LAnyLyrics$Curve;

    invoke-virtual {p3, p1}, LAnyLyrics$Curve;->place(F)F

    move-result p1

    iput p1, p0, LAnyLyrics$Curve;->oldPlace:F

    iget p1, p0, LAnyLyrics$Curve;->oldTime:F

    iget v0, p3, LAnyLyrics$Curve;->delay:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_31

    const/4 p1, 0x0

    iput-object p1, p3, LAnyLyrics$Curve;->old:LAnyLyrics$Curve;

    :cond_31
    invoke-direct {p0, p2}, LAnyLyrics$Curve;->before(F)F

    move-result p1

    iput p1, p0, LAnyLyrics$Curve;->left:F

    iget-object p3, p0, LAnyLyrics$Curve;->old:LAnyLyrics$Curve;

    if-nez p3, :cond_3d

    const/4 p3, 0x0

    goto :goto_44

    :cond_3d
    iget v0, p0, LAnyLyrics$Curve;->oldTime:F

    add-float/2addr v0, p2

    invoke-virtual {p3, v0}, LAnyLyrics$Curve;->speed(F)F

    move-result p3

    :goto_44
    iput p3, p0, LAnyLyrics$Curve;->speed:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const v0, 0x4139999a    # 11.6f

    div-float/2addr p3, v0

    add-float/2addr p1, p3

    const/high16 p3, 0x40a00000    # 5.0f

    mul-float/2addr p1, p3

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    double-to-float p1, v0

    const p3, 0x41244189    # 10.266f

    div-float/2addr p1, p3

    const/high16 p3, 0x3e800000    # 0.25f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float/2addr p2, p1

    iput p2, p0, LAnyLyrics$Curve;->length:F

    return-void
.end method

.method private before(F)F
    .registers 5

    iget-object v0, p0, LAnyLyrics$Curve;->old:LAnyLyrics$Curve;

    if-nez v0, :cond_7

    iget p1, p0, LAnyLyrics$Curve;->from:F

    goto :goto_15

    :cond_7
    iget v1, p0, LAnyLyrics$Curve;->from:F

    iget v2, p0, LAnyLyrics$Curve;->oldTime:F

    add-float/2addr v2, p1

    invoke-virtual {v0, v2}, LAnyLyrics$Curve;->place(F)F

    move-result p1

    add-float/2addr v1, p1

    iget p1, p0, LAnyLyrics$Curve;->oldPlace:F

    sub-float p1, v1, p1

    :goto_15
    return p1
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_7

    goto :goto_12

    :cond_7
    iget v1, p0, LAnyLyrics$Curve;->length:F

    mul-float/2addr p1, v1

    invoke-virtual {p0, p1}, LAnyLyrics$Curve;->place(F)F

    move-result p1

    iget v1, p0, LAnyLyrics$Curve;->from:F

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    :goto_12
    return v0
.end method

.method place(F)F
    .registers 7

    iget v0, p0, LAnyLyrics$Curve;->delay:F

    cmpg-float v1, p1, v0

    if-gez v1, :cond_b

    invoke-direct {p0, p1}, LAnyLyrics$Curve;->before(F)F

    move-result p1

    return p1

    :cond_b
    sub-float/2addr p1, v0

    const v0, -0x3edbbe77    # -10.266f

    mul-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    iget v1, p0, LAnyLyrics$Curve;->left:F

    # getter for: LAnyLyrics;->WD:F
    invoke-static {}, LAnyLyrics;->access$100()F

    move-result v2

    mul-float/2addr v2, p1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    iget v2, p0, LAnyLyrics$Curve;->speed:F

    const v3, 0x41244189    # 10.266f

    iget v4, p0, LAnyLyrics$Curve;->left:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    # getter for: LAnyLyrics;->WD:F
    invoke-static {}, LAnyLyrics;->access$100()F

    move-result v3

    div-float/2addr v2, v3

    # getter for: LAnyLyrics;->WD:F
    invoke-static {}, LAnyLyrics;->access$100()F

    move-result v3

    mul-float/2addr v3, p1

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float p1, v3

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method speed(F)F
    .registers 4

    const v0, 0x3b83126f    # 0.004f

    add-float v1, p1, v0

    invoke-virtual {p0, v1}, LAnyLyrics$Curve;->place(F)F

    move-result v1

    invoke-virtual {p0, p1}, LAnyLyrics$Curve;->place(F)F

    move-result p1

    sub-float/2addr v1, p1

    div-float/2addr v1, v0

    return v1
.end method
