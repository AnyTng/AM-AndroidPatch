.class final LAnyGlyph;
.super Landroid/graphics/drawable/Drawable;
.source "AnyGlyph.java"


# static fields
.field private static final SIDE:F = 26.0f

.field private static final TEETH:I = 0x8


# instance fields
.field private final line:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final round:Landroid/graphics/Path;

.field private final side:I


# direct methods
.method constructor <init>(ZF)V
    .registers 6

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p0, LAnyGlyph;->side:I

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    int-to-float v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    if-eqz p1, :cond_46

    invoke-direct {p0, v0, p2}, LAnyGlyph;->gear(FF)V

    goto :goto_49

    :cond_46
    invoke-direct {p0, v0, p2}, LAnyGlyph;->person(FF)V

    :goto_49
    return-void
.end method

.method private corner(FFDZ)V
    .registers 8

    invoke-static {p3, p4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p2

    add-float/2addr v0, p1

    invoke-static {p3, p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide p3

    double-to-float p3, p3

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    if-eqz p5, :cond_16

    iget-object p2, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1b

    :cond_16
    iget-object p2, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1b
    return-void
.end method

.method private gear(FF)V
    .registers 20

    move-object/from16 v6, p0

    const v0, 0x4129999a    # 10.6f

    mul-float v7, p2, v0

    const v0, 0x4104cccd    # 8.3f

    mul-float v8, p2, v0

    const/4 v9, 0x0

    move v10, v9

    :goto_e
    const/16 v0, 0x8

    if-ge v10, v0, :cond_52

    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v2, v10

    mul-double/2addr v2, v0

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    div-double/2addr v2, v0

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v11, v2, v0

    const-wide v13, 0x3fd28f5c28f5c28fL    # 0.29

    sub-double v3, v11, v13

    if-nez v10, :cond_2f

    const/4 v0, 0x1

    move v5, v0

    goto :goto_30

    :cond_2f
    move v5, v9

    :goto_30
    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v8

    invoke-direct/range {v0 .. v5}, LAnyGlyph;->corner(FFDZ)V

    const-wide v15, 0x3fc5c28f5c28f5c3L    # 0.17

    sub-double v3, v11, v15

    const/4 v5, 0x0

    move v2, v7

    invoke-direct/range {v0 .. v5}, LAnyGlyph;->corner(FFDZ)V

    add-double v3, v11, v15

    invoke-direct/range {v0 .. v5}, LAnyGlyph;->corner(FFDZ)V

    add-double v3, v11, v13

    move v2, v8

    invoke-direct/range {v0 .. v5}, LAnyGlyph;->corner(FFDZ)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_e

    :cond_52
    iget-object v0, v6, LAnyGlyph;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, v6, LAnyGlyph;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40600000    # 3.5f

    mul-float v1, v1, p2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v3, p1

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private person(FF)V
    .registers 13

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, p2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    const v1, 0x40266666    # 2.6f

    mul-float/2addr v1, p2

    sub-float v1, p1, v1

    const v2, 0x4059999a    # 3.4f

    mul-float/2addr v2, p2

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v4, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    const v0, 0x40cccccd    # 6.4f

    mul-float/2addr v0, p2

    sub-float v5, p1, v0

    add-float v6, p1, v2

    add-float v7, p1, v0

    const/high16 v0, 0x41600000    # 14.0f

    mul-float/2addr p2, v0

    add-float v8, p1, p2

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Path;->addOval(FFFFLandroid/graphics/Path$Direction;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, LAnyGlyph;->side:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, LAnyGlyph;->side:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_54

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v0, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_5b

    :cond_54
    iget-object v0, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_5b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    iget v0, p0, LAnyGlyph;->side:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    iget v0, p0, LAnyGlyph;->side:I

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    iget-object v0, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, LAnyGlyph;->invalidateSelf()V

    return-void
.end method
