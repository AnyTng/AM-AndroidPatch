.class final LAnyMaterial$Soft;
.super Ljava/lang/Object;
.source "AnyMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Soft"
.end annotation


# instance fields
.field private height:I

.field final node:Landroid/graphics/RenderNode;

.field final synthetic this$0:LAnyMaterial;

.field private top:I

.field private width:I


# direct methods
.method constructor <init>(LAnyMaterial;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMaterial$Soft;->this$0:LAnyMaterial;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "glass soft"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    const/high16 v1, -0x80000000

    iput v1, p0, LAnyMaterial$Soft;->top:I

    const/high16 v1, 0x41700000    # 15.0f

    iget p1, p1, LAnyMaterial;->dp:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    return-void
.end method

.method static synthetic access$100(LAnyMaterial$Soft;)I
    .registers 1

    iget p0, p0, LAnyMaterial$Soft;->top:I

    return p0
.end method

.method static synthetic access$102(LAnyMaterial$Soft;I)I
    .registers 2

    iput p1, p0, LAnyMaterial$Soft;->top:I

    return p1
.end method


# virtual methods
.method record(IIILandroid/graphics/RenderNode;)V
    .registers 7

    if-nez p4, :cond_17

    iget v0, p0, LAnyMaterial$Soft;->top:I

    if-ne v0, p2, :cond_17

    iget v0, p0, LAnyMaterial$Soft;->height:I

    if-ne v0, p3, :cond_17

    iget v0, p0, LAnyMaterial$Soft;->width:I

    if-ne v0, p1, :cond_17

    iget-object v0, p0, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v0

    if-eqz v0, :cond_17

    return-void

    :cond_17
    iput p2, p0, LAnyMaterial$Soft;->top:I

    iput p3, p0, LAnyMaterial$Soft;->height:I

    iput p1, p0, LAnyMaterial$Soft;->width:I

    iget-object v0, p0, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object p1, p0, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object p1

    iget-object p3, p0, LAnyMaterial$Soft;->this$0:LAnyMaterial;

    iget p3, p3, LAnyMaterial;->backdrop:I

    invoke-virtual {p1, p3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    neg-int p2, p2

    int-to-float p2, p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object p2, p0, LAnyMaterial$Soft;->this$0:LAnyMaterial;

    # getter for: LAnyMaterial;->page:Landroid/graphics/RenderNode;
    invoke-static {p2}, LAnyMaterial;->access$000(LAnyMaterial;)Landroid/graphics/RenderNode;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    if-eqz p4, :cond_44

    invoke-virtual {p1, p4}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_44
    iget-object p1, p0, LAnyMaterial$Soft;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method
