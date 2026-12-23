.class final LAnyGlass$Mini;
.super Landroid/view/View;
.source "AnyGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Mini"
.end annotation


# instance fields
.field private final clip:Landroid/graphics/Path;

.field private final dim:LAnyMaterial$Light;

.field private final frost:LAnyMaterial$Soft;

.field private final light:LAnyMaterial$Light;

.field private final pane:LAnyMaterial$Pane;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:LAnyGlass;


# direct methods
.method constructor <init>(LAnyGlass;Landroid/content/Context;)V
    .registers 4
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

    iput-object p1, p0, LAnyGlass$Mini;->this$0:LAnyGlass;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, LAnyMaterial$Pane;

    iget-object v0, p1, LAnyGlass;->material:LAnyMaterial;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p2, v0}, LAnyMaterial$Pane;-><init>(LAnyMaterial;)V

    iput-object p2, p0, LAnyGlass$Mini;->pane:LAnyMaterial$Pane;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, LAnyGlass$Mini;->clip:Landroid/graphics/Path;

    new-instance p2, LAnyMaterial$Soft;

    iget-object p1, p1, LAnyGlass;->material:LAnyMaterial;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p2, p1}, LAnyMaterial$Soft;-><init>(LAnyMaterial;)V

    iput-object p2, p0, LAnyGlass$Mini;->frost:LAnyMaterial$Soft;

    new-instance p1, LAnyMaterial$Light;

    invoke-direct {p1}, LAnyMaterial$Light;-><init>()V

    iput-object p1, p0, LAnyGlass$Mini;->light:LAnyMaterial$Light;

    new-instance p1, LAnyMaterial$Light;

    invoke-direct {p1}, LAnyMaterial$Light;-><init>()V

    iput-object p1, p0, LAnyGlass$Mini;->dim:LAnyMaterial$Light;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, LAnyGlass$Mini;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v2}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v2

    if-eqz v2, :cond_217

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-nez v2, :cond_14

    goto/16 :goto_217

    :cond_14
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_21

    return-void

    :cond_21
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v2, :cond_3f

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->solid:LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$600(LAnyGlass;)LAnySpring;

    move-result-object v2

    iget v2, v2, LAnySpring;->x:F

    const v6, 0x3f7c28f6    # 0.985f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_3f

    move v2, v4

    goto :goto_40

    :cond_3f
    move v2, v5

    :goto_40
    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v6}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v6

    cmpl-float v6, v6, v3

    if-gtz v6, :cond_7a

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->sheetTop:I
    invoke-static {v6}, LAnyGlass;->access$100(LAnyGlass;)I

    move-result v6

    iget-object v7, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->restTop:I
    invoke-static {v7}, LAnyGlass;->access$200(LAnyGlass;)I

    move-result v7

    if-gt v6, v7, :cond_7a

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->miniY:LAnySpring;
    invoke-static {v6}, LAnyGlass;->access$700(LAnyGlass;)LAnySpring;

    move-result-object v6

    invoke-virtual {v6}, LAnySpring;->idle()Z

    move-result v6

    if-eqz v6, :cond_7a

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v6, v6, LAnyGlass;->sag:LAnySpring;

    invoke-virtual {v6}, LAnySpring;->idle()Z

    move-result v6

    if-eqz v6, :cond_7a

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v6, v6, LAnyGlass;->sag:LAnySpring;

    iget v6, v6, LAnySpring;->x:F

    cmpl-float v6, v6, v3

    if-eqz v6, :cond_79

    goto :goto_7a

    :cond_79
    move v4, v5

    :cond_7a
    :goto_7a
    const v6, 0x3ef5c28f    # 0.48f

    const v7, 0x3e3851ec    # 0.18f

    const/high16 v8, 0x437f0000    # 255.0f

    if-eqz v2, :cond_a1

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    mul-float/2addr v2, v8

    iget-object v3, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dark:LAnySpring;
    invoke-static {v3}, LAnyGlass;->access$800(LAnyGlass;)LAnySpring;

    move-result-object v3

    iget v3, v3, LAnySpring;->x:F

    invoke-static {v7, v6, v3}, LAnyMaterial;->mix(FFF)F

    move-result v3

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v2, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void

    :cond_a1
    if-eqz v4, :cond_ca

    iget-object v2, v0, LAnyGlass$Mini;->frost:LAnyMaterial$Soft;

    iget-object v9, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v9}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v9

    iget-object v10, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->frostTop()I
    invoke-static {v10}, LAnyGlass;->access$900(LAnyGlass;)I

    move-result v10

    iget-object v11, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->height:I
    invoke-static {v11}, LAnyGlass;->access$1000(LAnyGlass;)I

    move-result v11

    iget-object v12, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->frostTop()I
    invoke-static {v12}, LAnyGlass;->access$900(LAnyGlass;)I

    move-result v12

    sub-int/2addr v11, v12

    iget-object v12, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bar:LAnyGlass$Bar;
    invoke-static {v12}, LAnyGlass;->access$1100(LAnyGlass;)LAnyGlass$Bar;

    move-result-object v12

    iget-object v12, v12, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v9, v10, v11, v12}, LAnyMaterial$Soft;->record(IIILandroid/graphics/RenderNode;)V

    goto :goto_cf

    :cond_ca
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->soften()V
    invoke-static {v2}, LAnyGlass;->access$1200(LAnyGlass;)V

    :goto_cf
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    iget-object v9, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dark:LAnySpring;
    invoke-static {v9}, LAnyGlass;->access$800(LAnyGlass;)LAnySpring;

    move-result-object v9

    iget v9, v9, LAnySpring;->x:F

    invoke-static {v7, v6, v9}, LAnyMaterial;->mix(FFF)F

    move-result v6

    mul-float/2addr v2, v6

    cmpl-float v6, v2, v3

    if-lez v6, :cond_ef

    mul-float/2addr v2, v8

    float-to-int v2, v2

    invoke-static {v2, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_ef
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v5, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->openingRect(Landroid/graphics/RectF;)V
    invoke-static {v2, v5}, LAnyGlass;->access$300(LAnyGlass;Landroid/graphics/RectF;)V

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_107

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->frostTop()I
    invoke-static {v2}, LAnyGlass;->access$900(LAnyGlass;)I

    move-result v2

    goto :goto_11d

    :cond_107
    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v2}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v2

    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v5}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v5

    sub-float/2addr v2, v5

    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget v5, v5, LAnyGlass;->dp:F

    const/high16 v6, 0x42900000    # 72.0f

    mul-float/2addr v5, v6

    sub-float/2addr v2, v5

    float-to-int v2, v2

    :goto_11d
    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->height:I
    invoke-static {v5}, LAnyGlass;->access$1000(LAnyGlass;)I

    move-result v5

    sub-int v8, v5, v2

    iget-object v5, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    neg-int v6, v2

    int-to-float v6, v6

    invoke-virtual {v5, v3, v6}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v6, v0, LAnyGlass$Mini;->pane:LAnyMaterial$Pane;

    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v5}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v7

    int-to-float v2, v2

    if-eqz v4, :cond_13a

    iget-object v5, v0, LAnyGlass$Mini;->frost:LAnyMaterial$Soft;

    goto :goto_140

    :cond_13a
    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v5, v5, LAnyGlass;->material:LAnyMaterial;

    iget-object v5, v5, LAnyMaterial;->soft:LAnyMaterial$Soft;

    :goto_140
    move-object v11, v5

    if-eqz v4, :cond_14c

    iget-object v4, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bar:LAnyGlass$Bar;
    invoke-static {v4}, LAnyGlass;->access$1100(LAnyGlass;)LAnyGlass$Bar;

    move-result-object v4

    iget-object v4, v4, LAnyGlass$Bar;->layer:Landroid/graphics/RenderNode;

    goto :goto_14d

    :cond_14c
    const/4 v4, 0x0

    :goto_14d
    move-object v12, v4

    iget-object v4, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v4, v4, LAnyGlass;->material:LAnyMaterial;

    invoke-virtual {v4}, LAnyMaterial;->haze()F

    move-result v4

    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v5}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v5

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v5, v9

    # invokes: LAnyGlass;->clamp(F)F
    invoke-static {v5}, LAnyGlass;->access$1500(F)F

    move-result v5

    const v9, 0x3f7851ec    # 0.97f

    invoke-static {v4, v9, v5}, LAnyMaterial;->mix(FFF)F

    move-result v13

    const/4 v9, 0x0

    move v10, v2

    invoke-virtual/range {v6 .. v13}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v14, v0, LAnyGlass$Mini;->pane:LAnyMaterial$Pane;

    iget-object v15, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    iget-object v4, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v4}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_184

    iget-object v4, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->openingRadius()F
    invoke-static {v4}, LAnyGlass;->access$400(LAnyGlass;)F

    move-result v4

    goto :goto_187

    :cond_184
    const v4, 0x461c3c00    # 9999.0f

    :goto_187
    move/from16 v16, v4

    iget-object v4, v0, LAnyGlass$Mini;->light:LAnyMaterial$Light;

    iget-object v5, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget v6, v6, LAnyGlass;->pressX:F

    add-float/2addr v5, v6

    iget-object v6, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v4, v5, v6}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    move-result-object v4

    iget-object v5, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v5, v5, LAnyGlass;->press:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    iget-object v6, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v6, v6, LAnyGlass;->lamp:LAnyGlow;

    iget-object v7, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    iget-object v7, v7, LAnyGlass;->material:LAnyMaterial;

    iget v7, v7, LAnyMaterial;->dark:F

    invoke-virtual {v4, v5, v6, v7}, LAnyMaterial$Light;->pressed(FLAnyGlow;F)LAnyMaterial$Light;

    move-result-object v21

    iget-object v4, v0, LAnyGlass$Mini;->dim:LAnyMaterial$Light;

    const/high16 v23, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v22, v4

    invoke-virtual/range {v14 .. v23}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v2, v0, LAnyGlass$Mini;->pane:LAnyMaterial$Pane;

    iget-object v2, v2, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v2, v0, LAnyGlass$Mini;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_214

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->sheetTop:I
    invoke-static {v2}, LAnyGlass;->access$100(LAnyGlass;)I

    move-result v2

    iget-object v3, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->restTop:I
    invoke-static {v3}, LAnyGlass;->access$200(LAnyGlass;)I

    move-result v3

    if-gt v2, v3, :cond_214

    iget-object v2, v0, LAnyGlass$Mini;->clip:Landroid/graphics/Path;

    iget-object v3, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iget-object v6, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v6, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v2, v0, LAnyGlass$Mini;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v2, v0, LAnyGlass$Mini;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->touch:LAnyMiniTouch;
    invoke-static {v2}, LAnyGlass;->access$1600(LAnyGlass;)LAnyMiniTouch;

    move-result-object v2

    iget-object v3, v0, LAnyGlass$Mini;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v3}, LAnyMiniTouch;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    :cond_214
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_217
    :goto_217
    return-void
.end method
