.class final LAnyHold;
.super Ljava/lang/Object;
.source "AnyHold.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# static fields
.field private static final MORE:F = 0.085f

.field private static final PACE:F = 0.25f

.field private static final SMALLEST:F = 72.0f

.field private static final WAIT:F = 0.07f

.field private static now:LAnyHold;


# instance fields
.field private final back:LAnySpring;

.field private going:Z

.field private last:J

.field private over:Z

.field private final startX:F

.field private final startY:F

.field private t:F

.field final view:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/view/View;FF)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnySpring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyHold;->back:LAnySpring;

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->going:Z

    iput-object p1, p0, LAnyHold;->view:Landroid/view/View;

    iput p2, p0, LAnyHold;->startX:F

    iput p3, p0, LAnyHold;->startY:F

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private static at(Landroid/view/View;FF)Landroid/view/View;
    .registers 6

    invoke-static {p0, p1, p2}, LAnyMenu;->under(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    :goto_e
    const/4 v0, 0x0

    if-eqz p1, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42900000    # 72.0f

    mul-float/2addr v2, p2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_27

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_27

    return-object v0

    :cond_27
    invoke-virtual {p1}, Landroid/view/View;->isLongClickable()Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_33

    :cond_2e
    invoke-static {p1}, LAnyHold;->parent(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    goto :goto_e

    :cond_33
    :goto_33
    if-eqz p1, :cond_51

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr p0, v1

    cmpl-float p0, p2, p0

    if-gtz p0, :cond_51

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p0

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p0, p0, p2

    if-eqz p0, :cond_52

    :cond_51
    move-object p1, v0

    :cond_52
    return-object p1
.end method

.method private letGo()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyHold;->going:Z

    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    iget-object v1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v1

    invoke-virtual {v0, v1}, LAnySpring;->snap(F)V

    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    const/high16 v1, 0x41c80000    # 25.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v1, v3, v2}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method private static parent(Landroid/view/View;)Landroid/view/View;
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/view/View;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method static take()LAnyHold;
    .registers 2

    sget-object v0, LAnyHold;->now:LAnyHold;

    if-eqz v0, :cond_18

    iget-boolean v1, v0, LAnyHold;->going:Z

    if-eqz v1, :cond_18

    iget-object v1, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_18

    :cond_11
    const/4 v1, 0x0

    iput-boolean v1, v0, LAnyHold;->going:Z

    const/4 v1, 0x1

    iput-boolean v1, v0, LAnyHold;->over:Z

    return-object v0

    :cond_18
    :goto_18
    const/4 v0, 0x0

    return-object v0
.end method

.method static touch(Landroid/view/MotionEvent;Landroid/view/View;)V
    .registers 6

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_34

    sget-object v0, LAnyHold;->now:LAnyHold;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, LAnyHold;->end()V

    :cond_d
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {p1, v0, v1}, LAnyHold;->at(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_30

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_30

    :cond_22
    new-instance v0, LAnyHold;

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-direct {v0, p1, v1, p0}, LAnyHold;-><init>(Landroid/view/View;FF)V

    goto :goto_31

    :cond_30
    :goto_30
    const/4 v0, 0x0

    :goto_31
    sput-object v0, LAnyHold;->now:LAnyHold;

    goto :goto_71

    :cond_34
    sget-object v1, LAnyHold;->now:LAnyHold;

    if-eqz v1, :cond_71

    iget-boolean v1, v1, LAnyHold;->going:Z

    if-eqz v1, :cond_71

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6c

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sget-object v1, LAnyHold;->now:LAnyHold;

    iget v1, v1, LAnyHold;->startX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    sget-object v2, LAnyHold;->now:LAnyHold;

    iget v2, v2, LAnyHold;->startY:F

    sub-float/2addr p0, v2

    float-to-double v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    float-to-double p0, p1

    cmpl-double p0, v0, p0

    if-lez p0, :cond_71

    :cond_6c
    sget-object p0, LAnyHold;->now:LAnyHold;

    invoke-direct {p0}, LAnyHold;->letGo()V

    :cond_71
    :goto_71
    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 7

    iget-boolean v0, p0, LAnyHold;->over:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-wide v0, p0, LAnyHold;->last:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    const/4 v0, 0x0

    goto :goto_1d

    :cond_f
    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const v1, 0x3d4ccccd    # 0.05f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_1d
    iput-wide p1, p0, LAnyHold;->last:J

    iget-boolean p1, p0, LAnyHold;->going:Z

    if-eqz p1, :cond_4f

    iget p1, p0, LAnyHold;->t:F

    add-float/2addr p1, v0

    iput p1, p0, LAnyHold;->t:F

    const p2, 0x3d8f5c29    # 0.07f

    cmpg-float v0, p1, p2

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez v0, :cond_32

    goto :goto_44

    :cond_32
    sub-float/2addr p1, p2

    neg-float p1, p1

    const/high16 p2, 0x3e800000    # 0.25f

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    double-to-float p1, p1

    sub-float p1, v1, p1

    const p2, 0x3dae147b    # 0.085f

    mul-float/2addr p1, p2

    add-float/2addr v1, p1

    :goto_44
    iget-object p1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object p1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    goto :goto_70

    :cond_4f
    iget-object p1, p0, LAnyHold;->back:LAnySpring;

    const p2, 0x3a03126f    # 5.0E-4f

    invoke-virtual {p1, v0, p2}, LAnySpring;->step(FF)Z

    move-result p1

    iget-object p2, p0, LAnyHold;->view:Landroid/view/View;

    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleX(F)V

    iget-object p2, p0, LAnyHold;->view:Landroid/view/View;

    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleY(F)V

    if-nez p1, :cond_70

    invoke-virtual {p0}, LAnyHold;->end()V

    return-void

    :cond_70
    :goto_70
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method end()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyHold;->going:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->over:Z

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    sget-object v0, LAnyHold;->now:LAnyHold;

    if-ne v0, p0, :cond_19

    const/4 v0, 0x0

    sput-object v0, LAnyHold;->now:LAnyHold;

    :cond_19
    return-void
.end method
