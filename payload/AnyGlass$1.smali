.class LAnyGlass$1;
.super Landroid/view/ViewOutlineProvider;
.source "AnyGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyGlass;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:LAnyGlass;


# direct methods
.method constructor <init>(LAnyGlass;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyGlass$1;->this$0:LAnyGlass;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    iget-object v0, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v0}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gez v0, :cond_5c

    iget-object v0, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v0}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_26

    iget-object v0, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->sheetTop:I
    invoke-static {v0}, LAnyGlass;->access$100(LAnyGlass;)I

    move-result v0

    iget-object v1, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->restTop:I
    invoke-static {v1}, LAnyGlass;->access$200(LAnyGlass;)I

    move-result v1

    if-gt v0, v1, :cond_26

    goto :goto_5c

    :cond_26
    iget-object p1, p0, LAnyGlass$1;->this$0:LAnyGlass;

    iget-object v0, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->openingRect(Landroid/graphics/RectF;)V
    invoke-static {p1, v0}, LAnyGlass;->access$300(LAnyGlass;Landroid/graphics/RectF;)V

    iget-object p1, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    float-to-int v1, p1

    iget-object p1, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    float-to-int p1, p1

    iget-object v0, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->sheetTop:I
    invoke-static {v0}, LAnyGlass;->access$100(LAnyGlass;)I

    move-result v0

    sub-int v2, p1, v0

    iget-object p1, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    float-to-int v3, p1

    iget-object p1, p0, LAnyGlass$1;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-int p1, p1

    iget-object v0, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->sheetTop:I
    invoke-static {v0}, LAnyGlass;->access$100(LAnyGlass;)I

    move-result v0

    sub-int v4, p1, v0

    iget-object p1, p0, LAnyGlass$1;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->openingRadius()F
    invoke-static {p1}, LAnyGlass;->access$400(LAnyGlass;)F

    move-result v5

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void

    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v1, v0, p1}, Landroid/graphics/Outline;->setRect(IIII)V

    return-void
.end method
