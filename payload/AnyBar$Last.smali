.class final LAnyBar$Last;
.super Landroid/graphics/drawable/Drawable;
.source "AnyBar.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Last"
.end annotation


# instance fields
.field private final at:[I

.field private before:J

.field private t:F

.field final synthetic this$0:LAnyBar;


# direct methods
.method constructor <init>(LAnyBar;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, LAnyBar$Last;->at:[I

    invoke-virtual {p1, v0}, LAnyBar;->getLocationInWindow([I)V

    # getter for: LAnyBar;->window:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyBar;->access$400(LAnyBar;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    # getter for: LAnyBar;->window:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyBar;->access$400(LAnyBar;)Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v0, v1}, LAnyBar$Last;->setBounds(IIII)V

    # getter for: LAnyBar;->window:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyBar;->access$400(LAnyBar;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 7

    iget-wide v0, p0, LAnyBar$Last;->before:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_c

    const v0, 0x3c088889

    goto :goto_1f

    :cond_c
    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const v1, 0x3d088889

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_1f
    iput-wide p1, p0, LAnyBar$Last;->before:J

    iget p1, p0, LAnyBar$Last;->t:F

    add-float/2addr p1, v0

    iput p1, p0, LAnyBar$Last;->t:F

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # invokes: LAnyBar;->step(F)Z
    invoke-static {p1, v0}, LAnyBar;->access$500(LAnyBar;F)Z

    invoke-virtual {p0}, LAnyBar$Last;->invalidateSelf()V

    iget p1, p0, LAnyBar$Last;->t:F

    const p2, 0x3ecccccd    # 0.4f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_6c

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # getter for: LAnyBar;->main:LAnyBar$Shape;
    invoke-static {p1}, LAnyBar;->access$600(LAnyBar;)LAnyBar$Shape;

    move-result-object p1

    iget-object p1, p1, LAnyBar$Shape;->seen:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    const p2, 0x3b83126f    # 0.004f

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_64

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # getter for: LAnyBar;->end:LAnyBar$Shape;
    invoke-static {p1}, LAnyBar;->access$700(LAnyBar;)LAnyBar$Shape;

    move-result-object p1

    iget-object p1, p1, LAnyBar$Shape;->seen:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_64

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # getter for: LAnyBar;->back:LAnyBar$Shape;
    invoke-static {p1}, LAnyBar;->access$800(LAnyBar;)LAnyBar$Shape;

    move-result-object p1

    iget-object p1, p1, LAnyBar$Shape;->seen:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    cmpl-float p1, p1, p2

    if-lez p1, :cond_6c

    :cond_64
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void

    :cond_6c
    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # getter for: LAnyBar;->window:Landroid/view/ViewGroup;
    invoke-static {p1}, LAnyBar;->access$400(LAnyBar;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    const/4 p2, 0x0

    # setter for: LAnyBar;->going:LAnyBar$Last;
    invoke-static {p1, p2}, LAnyBar;->access$902(LAnyBar;LAnyBar$Last;)LAnyBar$Last;

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    invoke-virtual {p1}, LAnyBar;->invalidate()V

    iget-object p1, p0, LAnyBar$Last;->this$0:LAnyBar;

    # getter for: LAnyBar;->glass:LAnyGlass;
    invoke-static {p1}, LAnyBar;->access$1000(LAnyBar;)LAnyGlass;

    move-result-object p1

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, LAnyBar$Last;->at:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, LAnyBar$Last;->this$0:LAnyBar;

    # invokes: LAnyBar;->paint(Landroid/graphics/Canvas;)V
    invoke-static {v0, p1}, LAnyBar;->access$1100(LAnyBar;Landroid/graphics/Canvas;)V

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
