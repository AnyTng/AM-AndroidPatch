.class final LAnyHold$Grown;
.super Landroid/graphics/drawable/Drawable;
.source "AnyHold.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyHold;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Grown"
.end annotation


# instance fields
.field private final a:[I

.field private final r:Landroid/graphics/RectF;

.field private final shape:Landroid/graphics/Path;

.field final synthetic this$0:LAnyHold;


# direct methods
.method constructor <init>(LAnyHold;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyHold$Grown;->this$0:LAnyHold;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, LAnyHold$Grown;->r:Landroid/graphics/RectF;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, LAnyHold$Grown;->a:[I

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyHold$Grown;->shape:Landroid/graphics/Path;

    # getter for: LAnyHold;->host:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyHold;->access$000(LAnyHold;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    # getter for: LAnyHold;->host:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyHold;->access$000(LAnyHold;)Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v0, v1}, LAnyHold$Grown;->setBounds(IIII)V

    # getter for: LAnyHold;->host:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyHold;->access$000(LAnyHold;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    iget-object v1, p0, LAnyHold$Grown;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, LAnyHold;->where(Landroid/graphics/RectF;)V

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    # getter for: LAnyHold;->host:Landroid/view/ViewGroup;
    invoke-static {v0}, LAnyHold;->access$000(LAnyHold;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, LAnyHold$Grown;->a:[I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyHold$Grown;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, LAnyHold$Grown;->a:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, p0, LAnyHold$Grown;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, LAnyHold$Grown;->a:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    # getter for: LAnyHold;->size:F
    invoke-static {v0}, LAnyHold;->access$100(LAnyHold;)F

    move-result v0

    iget-object v1, p0, LAnyHold$Grown;->this$0:LAnyHold;

    # getter for: LAnyHold;->size:F
    invoke-static {v1}, LAnyHold;->access$100(LAnyHold;)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v8, v0, v1

    iget-object v0, p0, LAnyHold$Grown;->shape:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    iget-object v2, p0, LAnyHold$Grown;->shape:Landroid/graphics/Path;

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v6, v0

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v7, v8

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, LAnyHold$Grown;->shape:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v0, p0, LAnyHold$Grown;->this$0:LAnyHold;

    invoke-virtual {v0, p1}, LAnyHold;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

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
