.class final LAnyStar$Icon;
.super Landroid/graphics/drawable/Drawable;
.source "AnyStar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyStar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Icon"
.end annotation


# static fields
.field static final DOTS:I = 0x2

.field static final EMPTY:I = 0x0

.field static final FILLED:I = 0x1

.field private static final LINE:F = 2.0f

.field private static final SIDE:F = 28.0f


# instance fields
.field private final dp:F

.field final kind:I

.field private final paint:Landroid/graphics/Paint;

.field private final star:Landroid/graphics/Path;

.field private tint:Landroid/content/res/ColorStateList;


# direct methods
.method constructor <init>(IF)V
    .registers 11

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyStar$Icon;->star:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    iput p1, p0, LAnyStar$Icon;->kind:I

    iput p2, p0, LAnyStar$Icon;->dp:F

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/4 v2, 0x2

    if-ne p1, v2, :cond_29

    return-void

    :cond_29
    if-ne p1, v1, :cond_2e

    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    goto :goto_30

    :cond_2e
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_30
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-ne p1, v1, :cond_38

    const/high16 v0, 0x41240000    # 10.25f

    goto :goto_3b

    :cond_38
    const v0, 0x412c7ae1    # 10.78f

    :goto_3b
    mul-float/2addr v0, p2

    const/4 v2, 0x0

    :goto_3d
    const/16 v3, 0xa

    if-ge v2, v3, :cond_74

    int-to-double v3, v2

    const-wide/high16 v5, 0x4014000000000000L    # 5.0

    div-double/2addr v3, v5

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v3, v5

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    rem-int/lit8 v5, v2, 0x2

    if-nez v5, :cond_54

    move v5, v0

    goto :goto_58

    :cond_54
    const v5, 0x3ec39581    # 0.382f

    mul-float/2addr v5, v0

    :goto_58
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v5, v3

    if-nez v2, :cond_6c

    iget-object v3, p0, LAnyStar$Icon;->star:Landroid/graphics/Path;

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_71

    :cond_6c
    iget-object v3, p0, LAnyStar$Icon;->star:Landroid/graphics/Path;

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_71
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    :cond_74
    iget-object v0, p0, LAnyStar$Icon;->star:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    if-ne p1, v1, :cond_87

    iget-object p1, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr p2, v0

    const v0, 0x22ffffff

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :cond_87
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-virtual {p0}, LAnyStar$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    invoke-virtual {p0}, LAnyStar$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    iget v2, p0, LAnyStar$Icon;->kind:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2f

    const/4 v2, -0x1

    :goto_16
    const/4 v3, 0x1

    if-gt v2, v3, :cond_2e

    iget v3, p0, LAnyStar$Icon;->dp:F

    const v4, 0x40eb3333    # 7.35f

    mul-float/2addr v4, v3

    int-to-float v5, v2

    mul-float/2addr v4, v5

    add-float/2addr v4, v0

    const v5, 0x40066666    # 2.1f

    mul-float/2addr v3, v5

    iget-object v5, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2e
    return-void

    :cond_2f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyStar$Icon;->star:Landroid/graphics/Path;

    iget-object v1, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 3

    const/high16 v0, 0x41e00000    # 28.0f

    iget v1, p0, LAnyStar$Icon;->dp:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 3

    const/high16 v0, 0x41e00000    # 28.0f

    iget v1, p0, LAnyStar$Icon;->dp:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .registers 2

    iget-object v0, p0, LAnyStar$Icon;->tint:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method protected onStateChange([I)Z
    .registers 5

    iget-object v0, p0, LAnyStar$Icon;->tint:Landroid/content/res/ColorStateList;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    goto :goto_e

    :cond_6
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    :goto_e
    iget-object v0, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, LAnyStar$Icon;->tint:Landroid/content/res/ColorStateList;

    if-nez v1, :cond_16

    const/4 p1, 0x0

    goto :goto_1e

    :cond_16
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    move-object p1, v1

    :goto_1e
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, LAnyStar$Icon;->invalidateSelf()V

    const/4 p1, 0x1

    return p1
.end method

.method public setAlpha(I)V
    .registers 3

    iget-object v0, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, LAnyStar$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    iput-object p1, p0, LAnyStar$Icon;->tint:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, LAnyStar$Icon;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, LAnyStar$Icon;->onStateChange([I)Z

    return-void
.end method
