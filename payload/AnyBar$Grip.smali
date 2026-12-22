.class final LAnyBar$Grip;
.super LAnyMenu$Anchor;
.source "AnyBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Grip"
.end annotation


# instance fields
.field private dropped:Z

.field private final icons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyButton;",
            ">;"
        }
    .end annotation
.end field

.field private final s:LAnyBar$Shape;

.field final synthetic this$0:LAnyBar;


# direct methods
.method constructor <init>(LAnyBar;LAnyBar$Shape;)V
    .registers 7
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

    iput-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    invoke-direct {p0}, LAnyMenu$Anchor;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    iput-object p2, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    # getter for: LAnyBar;->held:LAnyButton;
    invoke-static {p1}, LAnyBar;->access$000(LAnyBar;)LAnyButton;

    move-result-object v0

    if-eqz v0, :cond_19

    # getter for: LAnyBar;->held:LAnyButton;
    invoke-static {p1}, LAnyBar;->access$000(LAnyBar;)LAnyButton;

    move-result-object v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    # getter for: LAnyBar;->row:Ljava/util/List;
    invoke-static {p1}, LAnyBar;->access$400(LAnyBar;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    if-ne v2, p2, :cond_22

    iget-object v2, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_22

    iget v2, v1, LAnyButton;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_22

    move-object v0, v1

    goto :goto_22

    :cond_40
    iget-object p1, p2, LAnyBar$Shape;->x:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    if-eqz v0, :cond_4e

    iget-object v1, v0, LAnyButton;->on:LAnyBar$Shape;

    if-eq v1, p2, :cond_4b

    goto :goto_4e

    :cond_4b
    iget v0, v0, LAnyButton;->off:F

    goto :goto_4f

    :cond_4e
    :goto_4e
    const/4 v0, 0x0

    :goto_4f
    add-float/2addr p1, v0

    iput p1, p0, LAnyBar$Grip;->x:F

    iget-object p1, p2, LAnyBar$Shape;->y:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->y:F

    iget-object p1, p2, LAnyBar$Shape;->x:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->middle:F

    iget-object p1, p2, LAnyBar$Shape;->w:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->width:F

    return-void
.end method


# virtual methods
.method dark()F
    .registers 2

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->dark:LAnySpring;
    invoke-static {v0}, LAnyBar;->access$900(LAnyBar;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    return v0
.end method

.method draw(Landroid/graphics/Canvas;FFF)V
    .registers 9

    iget-object v0, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget v2, v1, LAnyButton;->off:F

    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    iget-object v3, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->dp:F
    invoke-static {v3}, LAnyBar;->access$600(LAnyBar;)F

    move-result v3

    invoke-static {p1, v1, v2, p3, v3}, LAnyBar;->icon(Landroid/graphics/Canvas;LAnyButton;FFF)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method glow()F
    .registers 4

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pressed:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$500(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_17

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->glow:LAnySpring;
    invoke-static {v0}, LAnyBar;->access$800(LAnyBar;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_17
    return v2
.end method

.method hide(Z)V
    .registers 3

    if-eqz p1, :cond_35

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    # setter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {p1, v0}, LAnyBar;->access$1002(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    const/4 v0, 0x0

    # invokes: LAnyBar;->letGo(Z)V
    invoke-static {p1, v0}, LAnyBar;->access$1100(LAnyBar;Z)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->press:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$700(LAnyBar;)LAnySpring;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->glow:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$800(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pullX:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$1200(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pullY:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$1300(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    goto :goto_4c

    :cond_35
    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {p1}, LAnyBar;->access$1000(LAnyBar;)LAnyBar$Shape;

    move-result-object p1

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-ne p1, v0, :cond_4c

    iget-boolean p1, p0, LAnyBar$Grip;->dropped:Z

    if-nez p1, :cond_4c

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    const/4 v0, 0x0

    # setter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {p1, v0}, LAnyBar;->access$1002(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;

    const/4 p1, 0x1

    iput-boolean p1, p0, LAnyBar$Grip;->dropped:Z

    :cond_4c
    :goto_4c
    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    invoke-virtual {p1}, LAnyBar;->invalidate()V

    return-void
.end method

.method swell()F
    .registers 4

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pressed:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$500(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_22

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->dp:F
    invoke-static {v0}, LAnyBar;->access$600(LAnyBar;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->press:LAnySpring;
    invoke-static {v1}, LAnyBar;->access$700(LAnyBar;)LAnySpring;

    move-result-object v1

    iget v1, v1, LAnySpring;->x:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v2, v0, v1

    :cond_22
    return v2
.end method
