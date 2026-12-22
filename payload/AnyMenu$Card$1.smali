.class LAnyMenu$Card$1;
.super Landroid/view/View;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Card;-><init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LAnyMenu$Card;

.field final synthetic val$picture:Landroid/view/View;

.field final synthetic val$this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu$Card;Landroid/content/Context;LAnyMenu;Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    iput-object p3, p0, LAnyMenu$Card$1;->val$this$0:LAnyMenu;

    iput-object p4, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    iget-object v0, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_9a

    iget-object v0, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_9a

    :cond_12
    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$2500(LAnyMenu$Card;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$2500(LAnyMenu$Card;)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, LAnyMenu$Card$1;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    iget-object v0, v0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v0

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v6, v0, v2

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    iget-object v0, v0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v0

    mul-float v7, v0, v2

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$2500(LAnyMenu$Card;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, LAnyMenu$Card$1;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, LAnyMenu$Card$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, LAnyMenu$Card$1;->val$picture:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_9a
    :goto_9a
    return-void
.end method
