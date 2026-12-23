.class LAnyMenu$Card$1;
.super Landroid/view/View;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Card;-><init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LAnyMenu$Card;

.field final synthetic val$area:Landroid/view/View;

.field final synthetic val$own:Landroid/widget/ImageView;

.field final synthetic val$this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu$Card;Landroid/content/Context;LAnyMenu;Landroid/widget/ImageView;Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    iput-object p3, p0, LAnyMenu$Card$1;->val$this$0:LAnyMenu;

    iput-object p4, p0, LAnyMenu$Card$1;->val$own:Landroid/widget/ImageView;

    iput-object p5, p0, LAnyMenu$Card$1;->val$area:Landroid/view/View;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private fit(Landroid/graphics/Canvas;Landroid/view/View;Landroid/view/View;)V
    .registers 9

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_86

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_86

    :cond_e
    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, LAnyMenu$Card$1;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, LAnyMenu$Card$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    if-nez p3, :cond_53

    invoke-virtual {p2, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_83

    :cond_53
    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p3

    :goto_59
    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p3, v0, :cond_83

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_6c

    goto :goto_59

    :cond_6c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_59

    :cond_83
    :goto_83
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_86
    :goto_86
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$4600(LAnyMenu$Card;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$4600(LAnyMenu$Card;)Landroid/graphics/Path;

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
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v6, v0, v2

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    iget-object v0, v0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    mul-float v7, v0, v2

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->round:Landroid/graphics/Path;
    invoke-static {v0}, LAnyMenu$Card;->access$4600(LAnyMenu$Card;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v0, p0, LAnyMenu$Card$1;->val$own:Landroid/widget/ImageView;

    if-eqz v0, :cond_6d

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->theirs:Landroid/widget/ImageView;
    invoke-static {v0}, LAnyMenu$Card;->access$4700(LAnyMenu$Card;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_6b

    iget-object v0, p0, LAnyMenu$Card$1;->val$own:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, LAnyMenu$Card$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gez v0, :cond_6b

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->theirs:Landroid/widget/ImageView;
    invoke-static {v0}, LAnyMenu$Card;->access$4700(LAnyMenu$Card;)Landroid/widget/ImageView;

    move-result-object v0

    # invokes: LAnyMenu;->loaded(Landroid/widget/ImageView;)Z
    invoke-static {v0}, LAnyMenu;->access$4800(Landroid/widget/ImageView;)Z

    move-result v0

    if-nez v0, :cond_6d

    :cond_6b
    const/4 v0, 0x1

    goto :goto_6e

    :cond_6d
    const/4 v0, 0x0

    :goto_6e
    const/4 v1, 0x0

    if-eqz v0, :cond_76

    iget-object v2, p0, LAnyMenu$Card$1;->val$own:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v2, v1}, LAnyMenu$Card$1;->fit(Landroid/graphics/Canvas;Landroid/view/View;Landroid/view/View;)V

    :cond_76
    iget-object v2, p0, LAnyMenu$Card$1;->val$area:Landroid/view/View;

    if-eqz v2, :cond_85

    if-eqz v0, :cond_82

    iget-object v0, p0, LAnyMenu$Card$1;->this$1:LAnyMenu$Card;

    # getter for: LAnyMenu$Card;->theirs:Landroid/widget/ImageView;
    invoke-static {v0}, LAnyMenu$Card;->access$4700(LAnyMenu$Card;)Landroid/widget/ImageView;

    move-result-object v1

    :cond_82
    invoke-direct {p0, p1, v2, v1}, LAnyMenu$Card$1;->fit(Landroid/graphics/Canvas;Landroid/view/View;Landroid/view/View;)V

    :cond_85
    return-void
.end method
