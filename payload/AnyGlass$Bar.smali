.class final LAnyGlass$Bar;
.super Landroid/view/View;
.source "AnyGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bar"
.end annotation


# instance fields
.field private final a:Landroid/graphics/RectF;

.field private final b:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field drawn:Z

.field private final glass:LAnyMaterial$Lens;

.field private final l:Landroid/graphics/RectF;

.field final layer:Landroid/graphics/RenderNode;

.field private final light:LAnyMaterial$Light;

.field private final others:Landroid/graphics/RenderNode;

.field private final paint:Landroid/graphics/Paint;

.field private final pane:LAnyMaterial$Pane;

.field private final pill:Landroid/graphics/RectF;

.field private final searchLight:LAnyMaterial$Light;

.field private final t:Landroid/graphics/RectF;

.field final synthetic this$0:LAnyGlass;


# direct methods
.method constructor <init>(LAnyGlass;Landroid/content/Context;)V
    .registers 7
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

    iput-object p1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "glass bar"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    new-instance v0, LAnyMaterial$Pane;

    iget-object v1, p1, LAnyGlass;->material:LAnyMaterial;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, LAnyMaterial$Pane;-><init>(LAnyMaterial;)V

    iput-object v0, p0, LAnyGlass$Bar;->pane:LAnyMaterial$Pane;

    new-instance v0, LAnyMaterial$Lens;

    iget-object v1, p1, LAnyGlass;->material:LAnyMaterial;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, LAnyMaterial$Lens;-><init>(LAnyMaterial;)V

    iput-object v0, p0, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    new-instance v0, LAnyMaterial$Light;

    invoke-direct {v0}, LAnyMaterial$Light;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    new-instance v0, LAnyMaterial$Light;

    invoke-direct {v0}, LAnyMaterial$Light;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->searchLight:LAnyMaterial$Light;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "glass tabs"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->t:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Paint;

    const/16 v1, 0x81

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "font"

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "semibold"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_89

    goto :goto_9b

    :cond_89
    :try_start_89
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_91
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_89 .. :try_end_91} :catch_93

    move-object v1, v0

    goto :goto_9b

    :catch_93
    move-exception v0

    const-string v2, "AnyGlass"

    const-string v3, "no font"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_9b
    iget-object v0, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    if-eqz v1, :cond_a0

    goto :goto_a7

    :cond_a0
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    :goto_a7
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    iget p1, p1, LAnyGlass;->dp:F

    mul-float/2addr p1, v1

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const v1, 0x3f933333    # 1.15f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method private barLight(Landroid/graphics/RectF;F)LAnyMaterial$Light;
    .registers 7

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shine:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$1800(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3b03126f    # 0.002f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_3d

    iget-object v0, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    invoke-virtual {v0, p1, p2}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    move-result-object p1

    iget-object p2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {p2}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object p2

    const/4 v0, 0x0

    aget-object p2, p2, v0

    iget p2, p2, LAnySpring;->x:F

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    mul-float/2addr p2, v0

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->material:LAnyMaterial;

    iget v0, v0, LAnyMaterial;->dark:F

    invoke-virtual {p1, p2, v0}, LAnyMaterial$Light;->pressed(FF)LAnyMaterial$Light;

    move-result-object p1

    return-object p1

    :cond_3d
    iget-object p1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->settled:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2100(LAnyGlass;)LAnySpring;

    move-result-object p1

    iget p1, p1, LAnySpring;->x:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v1, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shineX:LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$2200(LAnyGlass;)LAnySpring;

    move-result-object v2

    iget v2, v2, LAnySpring;->x:F

    invoke-virtual {v1, v2, p2}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    iget-object p2, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3e0f5c29    # 0.14f

    invoke-static {v1, v2, p1}, LAnyMaterial;->mix(FFF)F

    move-result v1

    const v2, 0x3ed70a3d    # 0.42f

    const v3, 0x3e6147ae    # 0.22f

    invoke-static {v2, v3, p1}, LAnyMaterial;->mix(FFF)F

    move-result v2

    iget-object v3, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v3, v3, LAnyGlass;->material:LAnyMaterial;

    iget v3, v3, LAnyMaterial;->dark:F

    invoke-virtual {p2, v0, v1, v2, v3}, LAnyMaterial$Light;->shine(FFFF)LAnyMaterial$Light;

    iget-object p2, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->beam:LAnyGlow;
    invoke-static {v0}, LAnyGlass;->access$2300(LAnyGlass;)LAnyGlow;

    move-result-object v0

    const/high16 v1, 0x42c80000    # 100.0f

    const/high16 v2, 0x43160000    # 150.0f

    invoke-static {v1, v2, p1}, LAnyMaterial;->mix(FFF)F

    move-result p1

    invoke-virtual {v0, p1}, LAnyGlow;->reach(F)F

    move-result p1

    iput p1, p2, LAnyMaterial$Light;->reach:F

    iget-object p1, p0, LAnyGlass$Bar;->light:LAnyMaterial$Light;

    return-object p1
.end method

.method private icon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFIFF)V
    .registers 13

    if-eqz p2, :cond_40

    const/4 v0, 0x0

    cmpg-float v0, p6, v0

    if-gtz v0, :cond_8

    goto :goto_40

    :cond_8
    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v0, v0, LAnyGlass;->dp:F

    const/high16 v1, -0x3e900000    # -15.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v2, v2, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    float-to-int v1, v2

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v2, v2, LAnyGlass;->dp:F

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iget-object v4, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v4, v4, LAnyGlass;->dp:F

    mul-float/2addr v4, v3

    float-to-int v3, v4

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p2, p5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const/high16 p5, 0x437f0000    # 255.0f

    mul-float/2addr p6, p5

    float-to-int p5, p6

    invoke-virtual {p2, p5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, p7, p7}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_40
    :goto_40
    return-void
.end method

.method private label(Landroid/graphics/Canvas;IIFFF)V
    .registers 10

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    invoke-direct {p0, p2, p5, v0}, LAnyGlass$Bar;->squeeze(IFF)F

    move-result v0

    iget-object v1, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p4, v1

    float-to-int p4, p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p3, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    iget-object p4, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->labels:[Ljava/lang/String;
    invoke-static {p4}, LAnyGlass;->access$4000(LAnyGlass;)[Ljava/lang/String;

    move-result-object p4

    aget-object p4, p4, p2

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p3

    iget-object p4, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {p4}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result p4

    int-to-float p4, p4

    iget-object v1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->side:F
    invoke-static {v1}, LAnyGlass;->access$2800(LAnyGlass;)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    sub-float/2addr p4, v1

    iget-object v1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v1

    array-length v1, v1

    int-to-float v1, v1

    div-float/2addr p4, v1

    iget-object v1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v1, v2

    add-float/2addr p4, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    div-float/2addr p4, p3

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, p5

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    mul-float/2addr p3, p5

    iget-object p4, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget p4, p4, LAnyGlass;->dp:F

    const/high16 v2, 0x41580000    # 13.5f

    mul-float/2addr p4, v2

    mul-float/2addr p4, p5

    add-float/2addr p4, p6

    invoke-virtual {p1, v1, p3, v0, p4}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object p3, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->labels:[Ljava/lang/String;
    invoke-static {p3}, LAnyGlass;->access$4000(LAnyGlass;)[Ljava/lang/String;

    move-result-object p3

    aget-object p2, p3, p2

    iget-object p3, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget p3, p3, LAnyGlass;->dp:F

    mul-float/2addr p3, v2

    mul-float/2addr p3, p5

    add-float/2addr p6, p3

    iget-object p3, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget p3, p3, LAnyGlass;->dp:F

    const p4, 0x40666666    # 3.6f

    mul-float/2addr p3, p4

    add-float/2addr p6, p3

    iget-object p3, p0, LAnyGlass$Bar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, p6, p3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private lens(Landroid/graphics/Canvas;IFFFI)V
    .registers 26

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p3

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v0, v0, LAnyGlass;->dp:F

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v0, v1

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    const v2, 0x3faccccd    # 1.35f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    iget-object v3, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v3, v3, LAnyGlass;->dp:F

    const/high16 v4, 0x42a00000    # 80.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float/2addr v3, v4

    add-float/2addr v3, v0

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v0, v3

    iget-object v3, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    int-to-float v4, v1

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v7, v3

    iget-object v3, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    int-to-float v4, v0

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    float-to-int v2, v3

    int-to-float v6, v2

    iget-object v2, v8, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    iget-object v2, v2, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v1, v0}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, v8, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    iget-object v0, v0, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v5

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v11, v0, LAnyGlass;->material:LAnyMaterial;

    move/from16 v0, p6

    int-to-float v0, v0

    add-float v14, v6, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-object v12, v5

    move v13, v7

    invoke-virtual/range {v11 .. v17}, LAnyMaterial;->behind(Landroid/graphics/Canvas;FFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    neg-float v11, v7

    neg-float v12, v6

    invoke-virtual {v5, v11, v12}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->pane:LAnyMaterial$Pane;

    iget-object v0, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v5, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    const v0, 0x3df5c28f    # 0.12f

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v0

    add-float/2addr v1, v13

    iget-object v0, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v2, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v5, v1, v1, v0, v2}, Landroid/graphics/RecordingCanvas;->scale(FFFF)V

    move v14, v3

    :goto_93
    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v0}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v0

    array-length v0, v0

    if-ge v14, v0, :cond_bb

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object v1, v5

    move v2, v14

    move/from16 v3, p2

    move-object/from16 v16, v5

    move v5, v15

    move v15, v6

    move/from16 v6, p4

    move/from16 v18, v7

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->tab(Landroid/graphics/Canvas;IIFFFF)V

    add-int/lit8 v14, v14, 0x1

    move v6, v15

    move-object/from16 v5, v16

    move/from16 v7, v18

    goto :goto_93

    :cond_bb
    move v15, v6

    move/from16 v18, v7

    iget-object v0, v8, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    iget-object v0, v0, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, v8, LAnyGlass$Bar;->t:Landroid/graphics/RectF;

    iget-object v1, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, v8, LAnyGlass$Bar;->t:Landroid/graphics/RectF;

    invoke-virtual {v0, v11, v12}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    iget-object v1, v8, LAnyGlass$Bar;->t:Landroid/graphics/RectF;

    invoke-static {v13, v10}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v0, v1, v2, v13}, LAnyMaterial$Lens;->set(Landroid/graphics/RectF;FF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move/from16 v0, v18

    invoke-virtual {v9, v0, v15}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->glass:LAnyMaterial$Lens;

    iget-object v0, v0, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private paint(Landroid/graphics/Canvas;)V
    .registers 32

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->soften()V
    invoke-static {v0}, LAnyGlass;->access$1200(LAnyGlass;)V

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v0, v0, LAnyGlass;->dp:F

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr v0, v1

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v1}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v1

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v2}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v2

    sub-float/2addr v1, v2

    sub-float/2addr v1, v0

    float-to-int v10, v1

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v1}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    float-to-int v13, v1

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v1, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->barRect(Landroid/graphics/RectF;)V
    invoke-static {v0, v1}, LAnyGlass;->access$2400(LAnyGlass;Landroid/graphics/RectF;)V

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v1, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->searchRect(Landroid/graphics/RectF;)V
    invoke-static {v0, v1}, LAnyGlass;->access$2500(LAnyGlass;Landroid/graphics/RectF;)V

    iget-object v0, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    neg-int v1, v10

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    invoke-virtual {v0, v3, v1}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->scale()F
    invoke-static {v0}, LAnyGlass;->access$2600(LAnyGlass;)F

    move-result v19

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lens:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2700(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3f933333    # 1.15f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v0, 0x3fcccccd    # 1.6f

    mul-float/2addr v0, v7

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v4, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->side:F
    invoke-static {v4}, LAnyGlass;->access$2800(LAnyGlass;)F

    move-result v4

    iget-object v5, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensX:LAnySpring;
    invoke-static {v5}, LAnyGlass;->access$2900(LAnyGlass;)LAnySpring;

    move-result-object v5

    iget v5, v5, LAnySpring;->x:F

    iget-object v6, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->side:F
    invoke-static {v6}, LAnyGlass;->access$2800(LAnyGlass;)F

    move-result v6

    sub-float/2addr v5, v6

    add-float/2addr v4, v5

    iget-object v5, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v5}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v2

    iget-object v6, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v6}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v2

    sub-float/2addr v4, v6

    mul-float v4, v4, v19

    add-float/2addr v5, v4

    iget-object v4, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v4}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v4

    iget-object v6, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v6}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v6

    div-float/2addr v6, v2

    sub-float/2addr v4, v6

    int-to-float v6, v10

    sub-float/2addr v4, v6

    iget-object v11, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->pillWidth()F
    invoke-static {v11}, LAnyGlass;->access$3000(LAnyGlass;)F

    move-result v11

    iget-object v12, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v12}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v12

    iget-object v14, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v14, v14, LAnyGlass;->dp:F

    const/high16 v15, 0x40e00000    # 7.0f

    mul-float/2addr v14, v15

    sub-float/2addr v12, v14

    iget-object v14, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensStretch:LAnySpring;
    invoke-static {v14}, LAnyGlass;->access$3100(LAnyGlass;)LAnySpring;

    move-result-object v14

    iget v14, v14, LAnySpring;->x:F

    iget-object v15, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v15, v15, LAnyGlass;->dp:F

    const/high16 v16, 0x42c80000    # 100.0f

    mul-float v15, v15, v16

    const v16, 0x3e23d70a    # 0.16f

    mul-float v16, v16, v14

    add-float v16, v16, v1

    mul-float v15, v15, v16

    invoke-static {v11, v15, v7}, LAnyMaterial;->mix(FFF)F

    move-result v11

    mul-float v11, v11, v19

    iget-object v15, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v15, v15, LAnyGlass;->dp:F

    const/high16 v16, 0x42a00000    # 80.0f

    mul-float v15, v15, v16

    const v16, 0x3e6147ae    # 0.22f

    mul-float v14, v14, v16

    sub-float v14, v1, v14

    mul-float/2addr v15, v14

    invoke-static {v12, v15, v7}, LAnyMaterial;->mix(FFF)F

    move-result v12

    mul-float v12, v12, v19

    iget-object v14, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    div-float/2addr v11, v2

    sub-float v15, v5, v11

    div-float/2addr v12, v2

    sub-float v2, v4, v12

    add-float/2addr v5, v11

    add-float/2addr v12, v4

    invoke-virtual {v14, v15, v2, v5, v12}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    iget-object v5, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    invoke-virtual {v2, v5}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v2

    iget v2, v2, LAnySpring;->x:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_14b

    iget-object v2, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v1

    iget-object v11, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->right:F

    iget-object v12, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v12, v12, LAnyGlass;->dp:F

    const/high16 v14, 0x40600000    # 3.5f

    mul-float/2addr v12, v14

    sub-float/2addr v11, v12

    iget-object v12, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->right:F

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget-object v5, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v11, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v11, v11, LAnyGlass;->dp:F

    mul-float/2addr v11, v14

    add-float/2addr v5, v11

    iget-object v11, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->right:F

    sub-float/2addr v11, v1

    iget-object v12, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v2, Landroid/graphics/RectF;->left:F

    :cond_14b
    iget-object v11, v8, LAnyGlass$Bar;->pane:LAnyMaterial$Pane;

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v2}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v12

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v2, v2, LAnyGlass;->material:LAnyMaterial;

    iget-object v2, v2, LAnyMaterial;->soft:LAnyMaterial$Soft;

    iget-object v5, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v5, v5, LAnyGlass;->material:LAnyMaterial;

    invoke-virtual {v5}, LAnyMaterial;->haze()F

    move-result v18

    const/4 v14, 0x0

    const/16 v17, 0x0

    move v15, v6

    move-object/from16 v16, v2

    invoke-virtual/range {v11 .. v18}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v2, v8, LAnyGlass$Bar;->pane:LAnyMaterial$Pane;

    iget-object v5, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget-object v11, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v11}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v11

    iget v11, v11, LAnySpring;->x:F

    cmpl-float v11, v11, v3

    if-lez v11, :cond_17d

    iget-object v11, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    goto :goto_17e

    :cond_17d
    const/4 v11, 0x0

    :goto_17e
    move-object/from16 v23, v11

    iget-object v11, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v11, v11, LAnyGlass;->dp:F

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v11, v12

    iget-object v12, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v12}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v12

    iget v12, v12, LAnySpring;->x:F

    const/high16 v13, 0x3f000000    # 0.5f

    div-float/2addr v12, v13

    # invokes: LAnyGlass;->ease(F)F
    invoke-static {v12}, LAnyGlass;->access$3200(F)F

    move-result v12

    mul-float v24, v11, v12

    iget-object v11, v8, LAnyGlass$Bar;->pill:Landroid/graphics/RectF;

    iget-object v12, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v12}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v12

    iget v12, v12, LAnySpring;->x:F

    iget-object v13, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v13}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v13

    iget-object v14, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v14}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v14

    if-ne v13, v14, :cond_1b3

    const/high16 v13, 0x40c00000    # 6.0f

    goto :goto_1b5

    :cond_1b3
    const/high16 v13, 0x40000000    # 2.0f

    :goto_1b5
    mul-float/2addr v12, v13

    sub-float/2addr v1, v12

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v26, v0, v1

    iget-object v0, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    invoke-direct {v8, v0, v4}, LAnyGlass$Bar;->barLight(Landroid/graphics/RectF;F)LAnyMaterial$Light;

    move-result-object v27

    iget-object v0, v8, LAnyGlass$Bar;->searchLight:LAnyMaterial$Light;

    iget-object v1, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0, v1, v4}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    move-result-object v0

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object v1

    const/4 v12, 0x1

    aget-object v1, v1, v12

    iget v1, v1, LAnySpring;->x:F

    iget-object v13, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v13}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v13

    iget v13, v13, LAnySpring;->x:F

    mul-float/2addr v1, v13

    iget-object v13, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget-object v13, v13, LAnyGlass;->material:LAnyMaterial;

    iget v13, v13, LAnyMaterial;->dark:F

    invoke-virtual {v0, v1, v13}, LAnyMaterial$Light;->pressed(FF)LAnyMaterial$Light;

    move-result-object v28

    const/high16 v29, 0x3f800000    # 1.0f

    const v22, 0x461c3c00    # 9999.0f

    move-object/from16 v20, v2

    move-object/from16 v21, v5

    move-object/from16 v25, v11

    invoke-virtual/range {v20 .. v29}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v9, v3, v6}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, v8, LAnyGlass$Bar;->pane:LAnyMaterial$Pane;

    iget-object v0, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    # invokes: LAnyGlass;->colour(II)I
    invoke-static {v0, v1, v2}, LAnyGlass;->access$3500(LAnyGlass;II)I

    move-result v11

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    const v1, -0xf58008

    const v2, -0xca5601

    # invokes: LAnyGlass;->colour(II)I
    invoke-static {v0, v1, v2}, LAnyGlass;->access$3500(LAnyGlass;II)I

    move-result v13

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_238

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v13

    move v14, v4

    move/from16 v4, v19

    move v5, v14

    invoke-direct/range {v0 .. v5}, LAnyGlass$Bar;->shrinking(Landroid/graphics/Canvas;IIFF)V

    goto/16 :goto_2ab

    :cond_238
    move v14, v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const v0, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v7, v0

    const/4 v1, 0x0

    if-lez v0, :cond_245

    goto :goto_246

    :cond_245
    move v12, v1

    :goto_246
    if-eqz v12, :cond_269

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    iget-object v2, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, v8, LAnyGlass$Bar;->l:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    :cond_269
    move v15, v1

    :goto_26a
    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v0}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v0

    array-length v0, v0

    if-ge v15, v0, :cond_296

    if-nez v12, :cond_27f

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-ne v15, v0, :cond_27f

    move v3, v13

    goto :goto_280

    :cond_27f
    move v3, v11

    :goto_280
    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move/from16 v6, v19

    move/from16 v16, v7

    move v7, v14

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->tab(Landroid/graphics/Canvas;IIFFFF)V

    add-int/lit8 v15, v15, 0x1

    move/from16 v7, v16

    goto :goto_26a

    :cond_296
    move/from16 v16, v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v12, :cond_2ab

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move/from16 v3, v16

    move/from16 v4, v19

    move v5, v14

    move v6, v10

    invoke-direct/range {v0 .. v6}, LAnyGlass$Bar;->lens(Landroid/graphics/Canvas;IFFFI)V

    :cond_2ab
    :goto_2ab
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private shrinking(Landroid/graphics/Canvas;IIFF)V
    .registers 26

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p4

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v11, v0, LAnySpring;->x:F

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v1}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v1

    const/4 v12, 0x0

    if-ne v0, v1, :cond_3c

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->before:I
    invoke-static {v0}, LAnyGlass;->access$3600(LAnyGlass;)I

    move-result v0

    if-ltz v0, :cond_3a

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->before:I
    invoke-static {v0}, LAnyGlass;->access$3600(LAnyGlass;)I

    move-result v0

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v1}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v1

    if-eq v0, v1, :cond_3a

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->before:I
    invoke-static {v0}, LAnyGlass;->access$3600(LAnyGlass;)I

    move-result v0

    goto :goto_46

    :cond_3a
    move v13, v12

    goto :goto_47

    :cond_3c
    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_46
    move v13, v0

    :goto_47
    const/4 v0, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v1, v14, v11

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x4002666666666666L    # 2.3

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v15, v0

    iget-object v0, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    invoke-static {v10, v14, v11}, LAnyMaterial;->mix(FFF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float v7, v0, v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    iget-object v1, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v16, 0x40000000    # 2.0f

    div-float v2, v2, v16

    iget-object v3, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float v3, v3, v16

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v0, v8, LAnyGlass$Bar;->clip:Landroid/graphics/Path;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v15, v0

    const/high16 v17, 0x40e00000    # 7.0f

    if-lez v0, :cond_132

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v1}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v1

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v2}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v2

    iget-object v3, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v3, v3, LAnyGlass;->dp:F

    const/high16 v4, 0x42400000    # 48.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v0, v12, v12, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v18

    move v6, v12

    :goto_bd
    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v0}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v0

    array-length v0, v0

    if-ge v6, v0, :cond_10d

    if-ne v6, v13, :cond_e7

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-ne v6, v0, :cond_d3

    move/from16 v3, p3

    goto :goto_d5

    :cond_d3
    move/from16 v3, p2

    :goto_d5
    const/high16 v4, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move v2, v6

    move/from16 v5, p4

    move v12, v6

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, LAnyGlass$Bar;->label(Landroid/graphics/Canvas;IIFFF)V

    move/from16 v19, v7

    goto :goto_107

    :cond_e7
    move v12, v6

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-ne v12, v0, :cond_f3

    move/from16 v3, p3

    goto :goto_f5

    :cond_f3
    move/from16 v3, p2

    :goto_f5
    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move v2, v12

    move/from16 v6, p4

    move/from16 v19, v7

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->tab(Landroid/graphics/Canvas;IIFFFF)V

    :goto_107
    add-int/lit8 v6, v12, 0x1

    move/from16 v7, v19

    const/4 v12, 0x0

    goto :goto_bd

    :cond_10d
    move/from16 v19, v7

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    mul-float v1, v1, v17

    mul-float/2addr v1, v11

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    invoke-static {v1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v15}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v0, v8, LAnyGlass$Bar;->others:Landroid/graphics/RenderNode;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_134

    :cond_132
    move/from16 v19, v7

    :goto_134
    invoke-direct {v8, v13, v10, v11}, LAnyGlass$Bar;->squeeze(IFF)F

    move-result v0

    iget-object v1, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v2, v2, v16

    add-float/2addr v1, v2

    const v2, 0x3f851eb8    # 1.04f

    mul-float/2addr v2, v11

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v1, v2}, LAnyMaterial;->mix(FFF)F

    move-result v3

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;
    invoke-static {v0}, LAnyGlass;->access$3700(LAnyGlass;)[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v2, v0, v13

    iget-object v0, v8, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    move/from16 v1, v19

    invoke-static {v1, v0, v11}, LAnyMaterial;->mix(FFF)F

    move-result v4

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-ne v13, v0, :cond_170

    move/from16 v5, p3

    goto :goto_172

    :cond_170
    move/from16 v5, p2

    :goto_172
    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v0, v0, LAnySpring;->x:F

    const v12, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v12

    add-float v7, v0, v14

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->icon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFIFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const v0, 0x3ee66666    # 0.45f

    div-float v0, v11, v0

    # invokes: LAnyGlass;->ease(F)F
    invoke-static {v0}, LAnyGlass;->access$3200(F)F

    move-result v0

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;
    invoke-static {v1}, LAnyGlass;->access$3700(LAnyGlass;)[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v2}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v2

    aget-object v2, v1, v2

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v1}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v1

    invoke-direct {v8, v1, v10, v11}, LAnyGlass$Bar;->squeeze(IFF)F

    move-result v1

    iget-object v3, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-static {v1, v3, v0}, LAnyMaterial;->mix(FFF)F

    move-result v3

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    mul-float v1, v1, v17

    mul-float/2addr v1, v10

    sub-float v1, p5, v1

    iget-object v4, v8, LAnyGlass$Bar;->b:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-static {v1, v4, v0}, LAnyMaterial;->mix(FFF)F

    move-result v4

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {v0}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result v0

    iget-object v1, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v1}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v1

    if-ne v0, v1, :cond_1de

    move/from16 v5, p3

    goto :goto_1e0

    :cond_1de
    move/from16 v5, p2

    :goto_1e0
    const/high16 v0, 0x41100000    # 9.0f

    mul-float/2addr v11, v0

    # invokes: LAnyGlass;->clamp(F)F
    invoke-static {v11}, LAnyGlass;->access$1500(F)F

    move-result v6

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v0, v0, LAnySpring;->x:F

    mul-float/2addr v0, v12

    add-float v7, v0, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->icon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFIFF)V

    return-void
.end method

.method private squeeze(IFF)F
    .registers 7

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v0}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v2, p1}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result p1

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v2}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    sub-float/2addr p1, v2

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    iget-object p1, p0, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, LAnyGlass$Bar;->a:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p2

    const p2, 0x3e3851ec    # 0.18f

    mul-float/2addr p3, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p3

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    return p1
.end method

.method private tab(Landroid/graphics/Canvas;IIFFFF)V
    .registers 19

    move-object v8, p0

    move v9, p2

    move/from16 v10, p6

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    invoke-direct {p0, p2, v10, v0}, LAnyGlass$Bar;->squeeze(IFF)F

    move-result v3

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;
    invoke-static {v0}, LAnyGlass;->access$3900(LAnyGlass;)[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v2, v0, v9

    iget-object v0, v8, LAnyGlass$Bar;->this$0:LAnyGlass;

    iget v0, v0, LAnyGlass;->dp:F

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float/2addr v0, v1

    mul-float/2addr v0, v10

    sub-float v4, p7, v0

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    move v6, p4

    move/from16 v7, p6

    invoke-direct/range {v0 .. v7}, LAnyGlass$Bar;->icon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFIFF)V

    move v2, p2

    move v3, p3

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-direct/range {v0 .. v6}, LAnyGlass$Bar;->label(Landroid/graphics/Canvas;IIFFF)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v0}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v0}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_4c

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_4c

    :cond_18
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyGlass$Bar;->drawn:Z

    iget-object v0, p0, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    iget-object v1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v1}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v1

    iget-object v2, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->height:I
    invoke-static {v2}, LAnyGlass;->access$1000(LAnyGlass;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, p0, LAnyGlass$Bar;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v1}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_42

    invoke-direct {p0, v0}, LAnyGlass$Bar;->paint(Landroid/graphics/Canvas;)V

    :cond_42
    iget-object v0, p0, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, p0, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_4c
    :goto_4c
    return-void
.end method
