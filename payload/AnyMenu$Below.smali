.class final LAnyMenu$Below;
.super Landroid/graphics/drawable/Drawable;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Below"
.end annotation


# instance fields
.field private final at:[I

.field private final glass:LAnyGlass;

.field private final host:Landroid/view/ViewGroup;

.field private final r:Landroid/graphics/RectF;

.field private final round:Landroid/graphics/Path;

.field final synthetic this$0:LAnyMenu;

.field private final wide:Landroid/graphics/Path;


# direct methods
.method constructor <init>(LAnyMenu;LAnyGlass;Landroid/view/ViewGroup;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, LAnyMenu$Below;->wide:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, LAnyMenu$Below;->round:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    const/4 p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, LAnyMenu$Below;->at:[I

    iput-object p2, p0, LAnyMenu$Below;->glass:LAnyGlass;

    iput-object p3, p0, LAnyMenu$Below;->host:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, p1, p2}, LAnyMenu$Below;->setBounds(IIII)V

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method bars(Landroid/graphics/Path;FF)V
    .registers 6

    invoke-virtual {p1}, Landroid/graphics/Path;->rewind()V

    iget-object v0, p0, LAnyMenu$Below;->glass:LAnyGlass;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, LAnyGlass;->floating(Landroid/graphics/Path;F)V

    iget-object v0, p0, LAnyMenu$Below;->glass:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyMenu$Below;->at:[I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    iget-object v0, p0, LAnyMenu$Below;->at:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    add-float/2addr v1, p2

    const/4 p2, 0x1

    aget p2, v0, p2

    int-to-float p2, p2

    add-float/2addr p2, p3

    invoke-virtual {p1, v1, p2}, Landroid/graphics/Path;->offset(FF)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v0

    if-eqz v0, :cond_121

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v0}, LAnyMenu;->access$300(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_121

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->gone:Z
    invoke-static {v0}, LAnyMenu;->access$2800(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_121

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v0

    iget-boolean v0, v0, LAnyLift;->cover:Z

    if-eqz v0, :cond_121

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->still()Z

    move-result v0

    if-eqz v0, :cond_30

    goto/16 :goto_121

    :cond_30
    iget-object v0, p0, LAnyMenu$Below;->host:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyMenu$Below;->at:[I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    iget-object v0, p0, LAnyMenu$Below;->at:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    iget-object v4, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v4}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v4

    iget-object v5, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    invoke-virtual {v4, v5}, LAnyLift;->cardAt(Landroid/graphics/RectF;)V

    iget-object v4, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    iget-object v5, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v5}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v5

    iget v5, v5, LAnyMenu$Stage;->offX:F

    int-to-float v6, v2

    sub-float/2addr v5, v6

    iget-object v6, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v6}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v6

    iget v6, v6, LAnyMenu$Stage;->offY:F

    int-to-float v7, v0

    sub-float/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v4, p0, LAnyMenu$Below;->glass:LAnyGlass;

    iget-object v4, v4, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v5, p0, LAnyMenu$Below;->at:[I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    iget-object v4, p0, LAnyMenu$Below;->wide:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->rewind()V

    iget-object v4, p0, LAnyMenu$Below;->glass:LAnyGlass;

    iget-object v5, p0, LAnyMenu$Below;->wide:Landroid/graphics/Path;

    iget-object v6, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v6}, LAnyMenu;->access$1300(LAnyMenu;)F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    mul-float/2addr v6, v7

    invoke-virtual {v4, v5, v6}, LAnyGlass;->floating(Landroid/graphics/Path;F)V

    iget-object v4, p0, LAnyMenu$Below;->wide:Landroid/graphics/Path;

    iget-object v5, p0, LAnyMenu$Below;->at:[I

    aget v1, v5, v1

    sub-int/2addr v1, v2

    int-to-float v1, v1

    aget v2, v5, v3

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-virtual {v4, v1, v0}, Landroid/graphics/Path;->offset(FF)V

    iget-object v0, p0, LAnyMenu$Below;->round:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    iget-object v0, p0, LAnyMenu$Below;->round:Landroid/graphics/Path;

    iget-object v1, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    iget-object v2, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v2}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v2

    invoke-virtual {v2}, LAnyLift;->cardCorner()F

    move-result v2

    iget-object v4, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v4}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v4

    invoke-virtual {v4}, LAnyLift;->cardCorner()F

    move-result v4

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lift:LAnyLift;
    invoke-static {v0}, LAnyMenu;->access$1700(LAnyMenu;)LAnyLift;

    move-result-object v0

    invoke-virtual {v0}, LAnyLift;->isCover()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    iget-object v2, p0, LAnyMenu$Below;->wide:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v2, p0, LAnyMenu$Below;->round:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_df

    iget-object v4, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v4}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v4

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {v4}, LAnyMenu$Stage;->access$900(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object v4

    iget v4, v4, LAnyMenu$Card;->ground:I

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_df
    const/4 v4, 0x0

    cmpl-float v4, v0, v4

    if-lez v4, :cond_11e

    iget-object v4, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v5}, LAnyMenu;->access$2000(LAnyMenu;)LAnyHold;

    move-result-object v5

    iget-object v5, v5, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v4, v3

    if-gez v2, :cond_107

    iget-object v2, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    :cond_107
    iget-object v0, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, LAnyMenu$Below;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, LAnyMenu$Below;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2000(LAnyMenu;)LAnyHold;

    move-result-object v0

    invoke-virtual {v0, p1}, LAnyHold;->draw(Landroid/graphics/Canvas;)V

    :cond_11e
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_121
    :goto_121
    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method go()V
    .registers 2

    iget-object v0, p0, LAnyMenu$Below;->host:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
