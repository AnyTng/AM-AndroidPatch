.class final LAnyButton$Look;
.super Ljava/lang/Object;
.source "AnyButton.java"

# interfaces
.implements Lapple/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Look"
.end annotation


# instance fields
.field final synthetic this$0:LAnyButton;


# direct methods
.method private constructor <init>(LAnyButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyButton$Look;->this$0:LAnyButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(LAnyButton;LAnyButton$1;)V
    .registers 3

    invoke-direct {p0, p1}, LAnyButton$Look;-><init>(LAnyButton;)V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Lapple/DrawScope;

    invoke-virtual {p1}, Lapple/DrawScope;->getDrawContext()Lapple/DrawContext;

    move-result-object v0

    invoke-virtual {v0}, Lapple/DrawContext;->getCanvas()Lapple/ComposeCanvas;

    move-result-object v0

    check-cast v0, Lapple/AndroidCanvas;

    iget-object v1, v0, Lapple/AndroidCanvas;->canvas:Landroid/graphics/Canvas;

    iget-object v2, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v2, v2, LAnyButton;->mark:LAnyButton$Mark;

    const/4 v3, 0x0

    if-nez v2, :cond_17

    move v2, v3

    goto :goto_1f

    :cond_17
    iget-object v2, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v2, v2, LAnyButton;->mark:LAnyButton$Mark;

    invoke-virtual {v2}, LAnyButton$Mark;->getWidth()I

    move-result v2

    :goto_1f
    iget-object v4, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v4, v4, LAnyButton;->mark:LAnyButton$Mark;

    if-nez v4, :cond_27

    move v4, v3

    goto :goto_2f

    :cond_27
    iget-object v4, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v4, v4, LAnyButton;->mark:LAnyButton$Mark;

    invoke-virtual {v4}, LAnyButton$Mark;->getHeight()I

    move-result v4

    :goto_2f
    const/4 v5, 0x0

    if-eqz v2, :cond_7b

    if-eqz v4, :cond_7b

    invoke-virtual {v1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v6

    if-nez v6, :cond_3b

    goto :goto_7b

    :cond_3b
    iget-object v6, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v6, v6, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v3, v3, v2, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v6, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v6, v6, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v2, v4}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v6

    iput-object v6, v0, Lapple/AndroidCanvas;->canvas:Landroid/graphics/Canvas;

    :try_start_4c
    invoke-virtual {p1}, Lapple/DrawScope;->drawContent()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_70

    iput-object v1, v0, Lapple/AndroidCanvas;->canvas:Landroid/graphics/Canvas;

    iget-object p1, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object p1, p1, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object p1, p0, LAnyButton$Look;->this$0:LAnyButton;

    # getter for: LAnyButton;->place:Landroid/graphics/RenderNode;
    invoke-static {p1}, LAnyButton;->access$200(LAnyButton;)Landroid/graphics/RenderNode;

    move-result-object p1

    invoke-virtual {p1, v3, v3, v2, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object p1, p0, LAnyButton$Look;->this$0:LAnyButton;

    # invokes: LAnyButton;->picture()V
    invoke-static {p1}, LAnyButton;->access$300(LAnyButton;)V

    iget-object p1, p0, LAnyButton$Look;->this$0:LAnyButton;

    # getter for: LAnyButton;->place:Landroid/graphics/RenderNode;
    invoke-static {p1}, LAnyButton;->access$200(LAnyButton;)Landroid/graphics/RenderNode;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    return-object v5

    :catchall_70
    move-exception p1

    iput-object v1, v0, Lapple/AndroidCanvas;->canvas:Landroid/graphics/Canvas;

    iget-object v0, p0, LAnyButton$Look;->this$0:LAnyButton;

    iget-object v0, v0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    throw p1

    :cond_7b
    :goto_7b
    iget-object v0, p0, LAnyButton$Look;->this$0:LAnyButton;

    # invokes: LAnyButton;->circle(Landroid/graphics/Canvas;II)V
    invoke-static {v0, v1, v2, v4}, LAnyButton;->access$100(LAnyButton;Landroid/graphics/Canvas;II)V

    invoke-virtual {p1}, Lapple/DrawScope;->drawContent()V

    return-object v5
.end method
