.class final LAnyGlyph;
.super Landroid/graphics/drawable/Drawable;
.source "AnyGlyph.java"


# static fields
.field private static final LINE:F = 1.55f

.field private static final PERSON:F = 30.9f

.field private static final SIDE:F = 26.0f

.field private static final TEETH:I = 0x8


# instance fields
.field private final dp:F

.field private final inner:Landroid/graphics/Path;

.field private final line:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final round:Landroid/graphics/Path;

.field private final side:I

.field private final theirs:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(ZLandroid/content/res/Resources;Ljava/lang/String;)V
    .registers 8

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

    iput-object v1, p0, LAnyGlyph;->inner:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, LAnyGlyph;->dp:F

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, p0, LAnyGlyph;->side:I

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x3fc66666    # 1.55f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    if-eqz p1, :cond_4f

    const/4 p3, 0x0

    goto :goto_57

    :cond_4f
    const-string v0, "ic_person_crop_circle_regular"

    const-string v1, "drawable"

    invoke-virtual {p2, v0, v1, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    :goto_57
    const/4 v0, 0x0

    if-nez p3, :cond_5b

    goto :goto_63

    :cond_5b
    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_63
    iput-object v0, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    int-to-float p2, v2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    if-eqz p1, :cond_6f

    invoke-direct {p0, p2}, LAnyGlyph;->gear(F)V

    goto :goto_72

    :cond_6f
    invoke-direct {p0, p2}, LAnyGlyph;->person(F)V

    :goto_72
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

.method private gear(F)V
    .registers 19

    move-object/from16 v6, p0

    iget v0, v6, LAnyGlyph;->dp:F

    const v1, 0x4119999a    # 9.6f

    mul-float v7, v0, v1

    const v1, 0x40f33333    # 7.6f

    mul-float v8, v0, v1

    const/4 v9, 0x0

    move v10, v9

    :goto_10
    const/16 v0, 0x8

    if-ge v10, v0, :cond_51

    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v2, v10

    mul-double/2addr v2, v0

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    div-double/2addr v2, v0

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v11, v2, v0

    const-wide/high16 v13, 0x3fd0000000000000L    # 0.25

    sub-double v3, v11, v13

    if-nez v10, :cond_2e

    const/4 v0, 0x1

    move v5, v0

    goto :goto_2f

    :cond_2e
    move v5, v9

    :goto_2f
    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v8

    invoke-direct/range {v0 .. v5}, LAnyGlyph;->corner(FFDZ)V

    const-wide v15, 0x3fc51eb851eb851fL    # 0.165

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

    goto :goto_10

    :cond_51
    iget-object v0, v6, LAnyGlyph;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, v6, LAnyGlyph;->line:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/CornerPathEffect;

    const v2, 0x3f733333    # 0.95f

    iget v3, v6, LAnyGlyph;->dp:F

    mul-float/2addr v3, v2

    invoke-direct {v1, v3}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget-object v0, v6, LAnyGlyph;->inner:Landroid/graphics/Path;

    const v1, 0x40633333    # 3.55f

    iget v2, v6, LAnyGlyph;->dp:F

    mul-float/2addr v2, v1

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v3, p1

    invoke-virtual {v0, v3, v3, v2, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private person(F)V
    .registers 12

    const v0, 0x4113999a    # 9.225f

    iget v1, p0, LAnyGlyph;->dp:F

    mul-float/2addr v1, v0

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyGlyph;->inner:Landroid/graphics/Path;

    iget v1, p0, LAnyGlyph;->dp:F

    const v2, 0x40133333    # 2.3f

    mul-float/2addr v2, v1

    sub-float v2, p1, v2

    const v3, 0x40466666    # 3.1f

    mul-float/2addr v1, v3

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, v2, v1, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v4, p0, LAnyGlyph;->inner:Landroid/graphics/Path;

    iget v0, p0, LAnyGlyph;->dp:F

    const v1, 0x40bccccd    # 5.9f

    mul-float v2, v0, v1

    sub-float v5, p1, v2

    const v2, 0x404ccccd    # 3.2f

    mul-float/2addr v2, v0

    add-float v6, p1, v2

    mul-float/2addr v1, v0

    add-float v7, p1, v1

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v0, v1

    add-float v8, p1, v0

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Path;->addOval(FFFFLandroid/graphics/Path$Direction;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    iget-object v0, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_32

    const v0, 0x41f73333    # 30.9f

    iget v2, p0, LAnyGlyph;->dp:F

    mul-float/2addr v2, v0

    div-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    iget-object v3, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    sub-int v4, v1, v0

    sub-int v5, v2, v0

    add-int/2addr v1, v0

    add-int/2addr v2, v0

    invoke-virtual {v3, v4, v5, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_32
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, LAnyGlyph;->side:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    div-float/2addr v2, v1

    add-float/2addr v0, v2

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p0}, LAnyGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v4, p0, LAnyGlyph;->side:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_79

    iget-object v0, p0, LAnyGlyph;->path:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, LAnyGlyph;->inner:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_92

    :cond_79
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v0, p0, LAnyGlyph;->inner:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, LAnyGlyph;->round:Landroid/graphics/Path;

    iget-object v1, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_92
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

    iget-object v0, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_c
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, LAnyGlyph;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, LAnyGlyph;->theirs:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_c
    invoke-virtual {p0}, LAnyGlyph;->invalidateSelf()V

    return-void
.end method
