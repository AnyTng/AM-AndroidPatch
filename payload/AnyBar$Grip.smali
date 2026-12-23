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
.field private final clear:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final icons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyButton;",
            ">;"
        }
    .end annotation
.end field

.field private s:LAnyBar$Shape;

.field final synthetic this$0:LAnyBar;


# direct methods
.method constructor <init>(LAnyBar;LAnyBar$Shape;)V
    .registers 4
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

    move-result-object p2

    invoke-direct {p0, p2}, LAnyBar$Grip;->read(LAnyButton;)V

    iget p2, p0, LAnyBar$Grip;->x:F

    iget v0, p0, LAnyBar$Grip;->y:F

    # invokes: LAnyBar;->over(FF)Ljava/util/List;
    invoke-static {p1, p2, v0}, LAnyBar;->access$1200(LAnyBar;FF)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, LAnyBar$Grip;->clear:Ljava/util/List;

    return-void
.end method

.method private read(LAnyButton;)V
    .registers 6

    iget-object v0, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->row:Ljava/util/List;
    invoke-static {v0}, LAnyBar;->access$1300(LAnyBar;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-ne v2, v3, :cond_f

    iget-object v2, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_27
    iget-object v0, p0, LAnyBar$Grip;->icons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2d
    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    if-eqz p1, :cond_4e

    iget-object v2, p1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-ne v2, v3, :cond_4e

    iget-object v2, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->held:LAnyButton;
    invoke-static {v2}, LAnyBar;->access$000(LAnyBar;)LAnyButton;

    move-result-object v2

    if-nez v2, :cond_2d

    iget v2, v1, LAnyButton;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2d

    :cond_4e
    move-object p1, v1

    goto :goto_2d

    :cond_50
    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->x:LAnySpring;

    iget v0, v0, LAnySpring;->to:F

    if-eqz p1, :cond_62

    iget-object v1, p1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v2, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-eq v1, v2, :cond_5f

    goto :goto_62

    :cond_5f
    iget p1, p1, LAnyButton;->off:F

    goto :goto_63

    :cond_62
    :goto_62
    const/4 p1, 0x0

    :goto_63
    add-float/2addr v0, p1

    iput v0, p0, LAnyBar$Grip;->x:F

    iget-object p1, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object p1, p1, LAnyBar$Shape;->y:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->y:F

    iget-object p1, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object p1, p1, LAnyBar$Shape;->x:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->middle:F

    iget-object p1, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object p1, p1, LAnyBar$Shape;->w:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnyBar$Grip;->width:F

    return-void
.end method


# virtual methods
.method colour()I
    .registers 4

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->dark:LAnySpring;
    invoke-static {v0}, LAnyBar;->access$2200(LAnyBar;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    const v1, -0xff7701

    const v2, -0xff6e01

    invoke-static {v1, v2, v0}, LAnyGlass;->blend(IIF)I

    move-result v0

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
    invoke-static {v3}, LAnyBar;->access$1900(LAnyBar;)F

    move-result v3

    invoke-static {p1, v1, v2, p3, v3}, LAnyBar;->icon(Landroid/graphics/Canvas;LAnyButton;FFF)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method dye()F
    .registers 2

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->dye:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    return v0
.end method

.method find()Z
    .registers 5

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->back:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$800(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    if-ne v0, v1, :cond_11

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->back:LAnyBar$Shape;
    invoke-static {v0}, LAnyBar;->access$800(LAnyBar;)LAnyBar$Shape;

    move-result-object v0

    goto :goto_39

    :cond_11
    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->joined:Z
    invoke-static {v0}, LAnyBar;->access$1400(LAnyBar;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->main:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$600(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    if-ne v0, v1, :cond_2c

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->mains:I
    invoke-static {v0}, LAnyBar;->access$1500(LAnyBar;)I

    move-result v0

    if-lez v0, :cond_2c

    goto :goto_33

    :cond_2c
    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->end:LAnyBar$Shape;
    invoke-static {v0}, LAnyBar;->access$700(LAnyBar;)LAnyBar$Shape;

    move-result-object v0

    goto :goto_39

    :cond_33
    :goto_33
    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->main:LAnyBar$Shape;
    invoke-static {v0}, LAnyBar;->access$600(LAnyBar;)LAnyBar$Shape;

    move-result-object v0

    :goto_39
    iget-object v1, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-eq v0, v1, :cond_56

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$1600(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    iget-object v2, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    if-ne v1, v2, :cond_54

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->taker:LAnyBar$Grip;
    invoke-static {v1}, LAnyBar;->access$1700(LAnyBar;)LAnyBar$Grip;

    move-result-object v1

    if-ne v1, p0, :cond_54

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # setter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {v1, v0}, LAnyBar;->access$1602(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;

    :cond_54
    iput-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    :cond_56
    const/4 v0, 0x0

    invoke-direct {p0, v0}, LAnyBar$Grip;->read(LAnyButton;)V

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->seen:LAnySpring;

    iget v0, v0, LAnySpring;->to:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_79

    iget-object v0, p0, LAnyBar$Grip;->clear:Ljava/util/List;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    iget v2, p0, LAnyBar$Grip;->x:F

    iget v3, p0, LAnyBar$Grip;->y:F

    # invokes: LAnyBar;->over(FF)Ljava/util/List;
    invoke-static {v1, v2, v3}, LAnyBar;->access$1200(LAnyBar;FF)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_79

    const/4 v0, 0x1

    goto :goto_7a

    :cond_79
    const/4 v0, 0x0

    :goto_7a
    return v0
.end method

.method glow()F
    .registers 4

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pressed:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$1800(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_17

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->glow:LAnySpring;
    invoke-static {v0}, LAnyBar;->access$2100(LAnyBar;)LAnySpring;

    move-result-object v0

    iget v0, v0, LAnySpring;->x:F

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_17
    return v2
.end method

.method hide(Z)V
    .registers 4

    if-eqz p1, :cond_41

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    # setter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {p1, v0}, LAnyBar;->access$1602(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # setter for: LAnyBar;->taker:LAnyBar$Grip;
    invoke-static {p1, p0}, LAnyBar;->access$1702(LAnyBar;LAnyBar$Grip;)LAnyBar$Grip;

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    const-wide/16 v0, 0x0

    # setter for: LAnyBar;->tapped:J
    invoke-static {p1, v0, v1}, LAnyBar;->access$2302(LAnyBar;J)J

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    const/4 v0, 0x0

    # invokes: LAnyBar;->letGo(Z)V
    invoke-static {p1, v0}, LAnyBar;->access$2400(LAnyBar;Z)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->press:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$2000(LAnyBar;)LAnySpring;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->glow:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$2100(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pullX:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$2500(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pullY:LAnySpring;
    invoke-static {p1}, LAnyBar;->access$2600(LAnyBar;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    goto :goto_54

    :cond_41
    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->taker:LAnyBar$Grip;
    invoke-static {p1}, LAnyBar;->access$1700(LAnyBar;)LAnyBar$Grip;

    move-result-object p1

    if-ne p1, p0, :cond_54

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    const/4 v0, 0x0

    # setter for: LAnyBar;->away:LAnyBar$Shape;
    invoke-static {p1, v0}, LAnyBar;->access$1602(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;

    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # setter for: LAnyBar;->taker:LAnyBar$Grip;
    invoke-static {p1, v0}, LAnyBar;->access$1702(LAnyBar;LAnyBar$Grip;)LAnyBar$Grip;

    :cond_54
    :goto_54
    iget-object p1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    invoke-virtual {p1}, LAnyBar;->invalidate()V

    return-void
.end method

.method swell()F
    .registers 4

    iget-object v0, p0, LAnyBar$Grip;->s:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->pressed:LAnyBar$Shape;
    invoke-static {v1}, LAnyBar;->access$1800(LAnyBar;)LAnyBar$Shape;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_22

    iget-object v0, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->dp:F
    invoke-static {v0}, LAnyBar;->access$1900(LAnyBar;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, LAnyBar$Grip;->this$0:LAnyBar;

    # getter for: LAnyBar;->press:LAnySpring;
    invoke-static {v1}, LAnyBar;->access$2000(LAnyBar;)LAnySpring;

    move-result-object v1

    iget v1, v1, LAnySpring;->x:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v2, v0, v1

    :cond_22
    return v2
.end method
