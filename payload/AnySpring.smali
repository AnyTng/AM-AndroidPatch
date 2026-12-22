.class final LAnySpring;
.super Ljava/lang/Object;
.source "AnySpring.java"


# instance fields
.field to:F

.field v:F

.field private w:F

.field private wait:F

.field x:F

.field private z:F


# direct methods
.method constructor <init>(F)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, LAnySpring;->w:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, LAnySpring;->z:F

    iput p1, p0, LAnySpring;->x:F

    iput p1, p0, LAnySpring;->to:F

    return-void
.end method


# virtual methods
.method go(FFFF)V
    .registers 6

    iget v0, p0, LAnySpring;->to:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_8

    iput p4, p0, LAnySpring;->wait:F

    :cond_8
    iput p1, p0, LAnySpring;->to:F

    iput p2, p0, LAnySpring;->w:F

    iput p3, p0, LAnySpring;->z:F

    return-void
.end method

.method idle()Z
    .registers 3

    iget v0, p0, LAnySpring;->x:F

    iget v1, p0, LAnySpring;->to:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    iget v0, p0, LAnySpring;->v:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0
.end method

.method snap(F)V
    .registers 2

    iput p1, p0, LAnySpring;->x:F

    iput p1, p0, LAnySpring;->to:F

    const/4 p1, 0x0

    iput p1, p0, LAnySpring;->v:F

    iput p1, p0, LAnySpring;->wait:F

    return-void
.end method

.method step(FF)Z
    .registers 15

    invoke-virtual {p0}, LAnySpring;->idle()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget v0, p0, LAnySpring;->wait:F

    const/4 v2, 0x0

    cmpl-float v3, v0, v2

    const/4 v4, 0x1

    if-lez v3, :cond_1b

    sub-float/2addr v0, p1

    iput v0, p0, LAnySpring;->wait:F

    cmpl-float p1, v0, v2

    if-lez p1, :cond_18

    return v4

    :cond_18
    neg-float p1, v0

    iput v2, p0, LAnySpring;->wait:F

    :cond_1b
    iget v0, p0, LAnySpring;->x:F

    iget v3, p0, LAnySpring;->to:F

    sub-float/2addr v0, v3

    iget v3, p0, LAnySpring;->z:F

    neg-float v3, v3

    iget v5, p0, LAnySpring;->w:F

    mul-float/2addr v3, v5

    mul-float/2addr v3, p1

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v3, v5

    iget v5, p0, LAnySpring;->z:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v7, v5, v6

    if-ltz v7, :cond_4b

    iget v5, p0, LAnySpring;->v:F

    iget v6, p0, LAnySpring;->w:F

    mul-float v7, v6, v0

    add-float/2addr v5, v7

    iget v7, p0, LAnySpring;->to:F

    mul-float/2addr p1, v5

    add-float/2addr v0, p1

    mul-float p1, v0, v3

    add-float/2addr v7, p1

    iput v7, p0, LAnySpring;->x:F

    mul-float/2addr v6, v0

    sub-float/2addr v5, v6

    mul-float/2addr v5, v3

    iput v5, p0, LAnySpring;->v:F

    goto :goto_8b

    :cond_4b
    iget v7, p0, LAnySpring;->w:F

    mul-float/2addr v5, v5

    sub-float/2addr v6, v5

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v7, v5

    iget v5, p0, LAnySpring;->v:F

    iget v6, p0, LAnySpring;->z:F

    iget v8, p0, LAnySpring;->w:F

    mul-float/2addr v6, v8

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    div-float/2addr v5, v7

    mul-float/2addr p1, v7

    float-to-double v8, p1

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float p1, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v6, v8

    iget v8, p0, LAnySpring;->to:F

    mul-float v9, v0, p1

    mul-float v10, v5, v6

    add-float/2addr v9, v10

    mul-float/2addr v9, v3

    add-float/2addr v8, v9

    iput v8, p0, LAnySpring;->x:F

    mul-float v8, v5, v7

    iget v9, p0, LAnySpring;->z:F

    iget v10, p0, LAnySpring;->w:F

    mul-float v11, v9, v10

    mul-float/2addr v11, v0

    sub-float/2addr v8, v11

    mul-float/2addr v8, p1

    mul-float/2addr v0, v7

    mul-float/2addr v9, v10

    mul-float/2addr v9, v5

    add-float/2addr v0, v9

    mul-float/2addr v0, v6

    sub-float/2addr v8, v0

    mul-float/2addr v3, v8

    iput v3, p0, LAnySpring;->v:F

    :goto_8b
    iget p1, p0, LAnySpring;->x:F

    iget v0, p0, LAnySpring;->to:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, p2

    if-gez p1, :cond_ac

    iget p1, p0, LAnySpring;->v:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_ac

    iget p1, p0, LAnySpring;->to:F

    iput p1, p0, LAnySpring;->x:F

    iput v2, p0, LAnySpring;->v:F

    return v1

    :cond_ac
    return v4
.end method
