.class final LAnyMenu$Card$Arrow;
.super Landroid/graphics/drawable/Drawable;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu$Card;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Arrow"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic this$1:LAnyMenu$Card;


# direct methods
.method private constructor <init>(LAnyMenu$Card;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(LAnyMenu$Card;LAnyMenu$1;)V
    .registers 3

    invoke-direct {p0, p1}, LAnyMenu$Card$Arrow;-><init>(LAnyMenu$Card;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    iget-object v0, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    iget-object v1, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v1, v1, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->night:Z
    invoke-static {v1}, LAnyMenu;->access$300(LAnyMenu;)Z

    move-result v1

    if-eqz v1, :cond_10

    const v1, 0x4debebf5    # 4.9476368E8f

    goto :goto_13

    :cond_10
    const v1, 0x4d3c3c43    # 1.9737912E8f

    :goto_13
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    iget-object v1, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v1, v1, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, LAnyMenu$Card$Arrow;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    invoke-virtual {p0}, LAnyMenu$Card$Arrow;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    iget-object v2, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v2, v2, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v2

    const v8, 0x40266666    # 2.6f

    mul-float/2addr v2, v8

    sub-float v3, v0, v2

    iget-object v2, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v2, v2, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v2

    const v9, 0x40accccd    # 5.4f

    mul-float/2addr v2, v9

    sub-float v4, v1, v2

    iget-object v2, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v2, v2, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v2

    mul-float/2addr v2, v8

    add-float v5, v0, v2

    iget-object v7, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move v6, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v2, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v2, v2, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v2

    mul-float/2addr v2, v8

    add-float v3, v0, v2

    iget-object v2, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v2, v2, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v2}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v2

    mul-float/2addr v2, v8

    sub-float v5, v0, v2

    iget-object v0, p0, LAnyMenu$Card$Arrow;->this$1:LAnyMenu$Card;

    iget-object v0, v0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v0

    mul-float/2addr v0, v9

    add-float v6, v1, v0

    iget-object v7, p0, LAnyMenu$Card$Arrow;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move v4, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
