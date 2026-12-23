.class final LAnyHold;
.super Ljava/lang/Object;
.source "AnyHold.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyHold$Grown;
    }
.end annotation


# static fields
.field private static final LATE:J = 0x1388L

.field private static final LONG:F = 0.35f

.field private static final MORE:F = 0.085f

.field private static final PACE:F = 0.25f

.field private static final SMALLEST:F = 72.0f

.field private static final WAIT:F = 0.07f

.field private static left:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static leftAt:J

.field private static now:LAnyHold;


# instance fields
.field private alpha:F

.field private final at:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private final back:LAnySpring;

.field private going:Z

.field private grown:LAnyHold$Grown;

.field private hidden:Z

.field private host:Landroid/view/ViewGroup;

.field private last:J

.field private final on:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private over:Z

.field private size:F

.field private final startX:F

.field private final startY:F

.field private t:F

.field private taken:Z

.field final view:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LAnyHold;->left:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/view/View;FF)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LAnyHold;->on:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LAnyHold;->at:Ljava/util/List;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, LAnyHold;->alpha:F

    iput v0, p0, LAnyHold;->size:F

    new-instance v1, LAnySpring;

    invoke-direct {v1, v0}, LAnySpring;-><init>(F)V

    iput-object v1, p0, LAnyHold;->back:LAnySpring;

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->going:Z

    iput-object p1, p0, LAnyHold;->view:Landroid/view/View;

    iput p2, p0, LAnyHold;->startX:F

    iput p3, p0, LAnyHold;->startY:F

    invoke-direct {p0}, LAnyHold;->collect()V

    return-void
.end method

.method static synthetic access$000(LAnyHold;)Landroid/view/ViewGroup;
    .registers 1

    iget-object p0, p0, LAnyHold;->host:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$100(LAnyHold;)F
    .registers 1

    iget p0, p0, LAnyHold;->size:F

    return p0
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

.method private collect()V
    .registers 14

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, LAnyHold;->view:Landroid/view/View;

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    const/4 v5, 0x3

    if-ge v4, v5, :cond_a9

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/ViewGroup;

    if-eqz v6, :cond_a9

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    const/4 v7, 0x1

    add-int/2addr v2, v7

    :goto_29
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-ge v2, v8, :cond_98

    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-nez v9, :cond_95

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v9

    if-eqz v9, :cond_95

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v9

    if-nez v9, :cond_46

    goto :goto_95

    :cond_46
    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v0

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v1

    const/4 v11, 0x0

    cmpg-float v12, v9, v11

    if-ltz v12, :cond_95

    cmpg-float v11, v10, v11

    if-ltz v11, :cond_95

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v9

    iget-object v12, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    cmpl-float v11, v11, v12

    if-gtz v11, :cond_95

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    iget-object v12, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v12

    int-to-float v12, v12

    cmpl-float v11, v11, v12

    if-lez v11, :cond_7e

    goto :goto_95

    :cond_7e
    iget-object v11, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v11, p0, LAnyHold;->at:Ljava/util/List;

    invoke-virtual {v8}, Landroid/view/View;->getAlpha()F

    move-result v8

    new-array v12, v5, [F

    aput v9, v12, v3

    aput v10, v12, v7

    const/4 v9, 0x2

    aput v8, v12, v9

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_95
    :goto_95
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_98
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getTop()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    add-int/lit8 v4, v4, 0x1

    move-object v2, v6

    goto/16 :goto_12

    :cond_a9
    return-void
.end method

.method private letGo()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyHold;->going:Z

    iget v0, p0, LAnyHold;->t:F

    const v1, 0x3eb33333    # 0.35f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1b

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LAnyHold;->left:Ljava/lang/ref/WeakReference;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, LAnyHold;->leftAt:J

    :cond_1b
    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    iget v1, p0, LAnyHold;->size:F

    invoke-virtual {v0, v1}, LAnySpring;->snap(F)V

    iget-object v0, p0, LAnyHold;->back:LAnySpring;

    const/high16 v1, 0x41c80000    # 25.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v1, v3, v2}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method static of(Landroid/view/View;)LAnyHold;
    .registers 3

    new-instance v0, LAnyHold;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, LAnyHold;-><init>(Landroid/view/View;FF)V

    const/4 p0, 0x0

    iput-boolean p0, v0, LAnyHold;->going:Z

    const/4 p0, 0x1

    iput-boolean p0, v0, LAnyHold;->over:Z

    return-object v0
.end method

.method static page(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 5

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    invoke-virtual {v0, p0}, LAnyGlass;->holds(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_24

    :cond_e
    :goto_e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v3, v0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    if-eq v2, v3, :cond_1d

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_e

    :cond_1d
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_24

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    :cond_24
    :goto_24
    return-object v1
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

.method private size(F)V
    .registers 8

    iput p1, p0, LAnyHold;->size:F

    iget-object v0, p0, LAnyHold;->grown:LAnyHold$Grown;

    if-nez v0, :cond_24

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_24

    iget-boolean v0, p0, LAnyHold;->hidden:Z

    if-nez v0, :cond_24

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-static {v0}, LAnyHold;->page(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    iput-object v0, p0, LAnyHold;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_24

    new-instance v0, LAnyHold$Grown;

    invoke-direct {v0, p0}, LAnyHold$Grown;-><init>(LAnyHold;)V

    iput-object v0, p0, LAnyHold;->grown:LAnyHold$Grown;

    invoke-virtual {p0}, LAnyHold;->hide()V

    :cond_24
    iget-object v0, p0, LAnyHold;->grown:LAnyHold$Grown;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, LAnyHold$Grown;->invalidateSelf()V

    return-void

    :cond_2c
    iget-object v0, p0, LAnyHold;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_31

    return-void

    :cond_31
    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    const/4 v0, 0x0

    move v1, v0

    :goto_3d
    iget-object v2, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_85

    iget-object v2, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, p0, LAnyHold;->at:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    aget v5, v5, v0

    sub-float/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/view/View;->setPivotX(F)V

    iget-object v3, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    iget-object v4, p0, LAnyHold;->at:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    const/4 v5, 0x1

    aget v4, v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/view/View;->setPivotY(F)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setScaleY(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_85
    return-void
.end method

.method static take()LAnyHold;
    .registers 6

    sget-object v0, LAnyHold;->now:LAnyHold;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    iget-boolean v2, v0, LAnyHold;->going:Z

    if-nez v2, :cond_13

    iget v2, v0, LAnyHold;->t:F

    const v3, 0x3eb33333    # 0.35f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_13

    goto :goto_23

    :cond_13
    iget-object v2, v0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_1c

    return-object v1

    :cond_1c
    const/4 v1, 0x0

    iput-boolean v1, v0, LAnyHold;->going:Z

    const/4 v1, 0x1

    iput-boolean v1, v0, LAnyHold;->over:Z

    return-object v0

    :cond_23
    :goto_23
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, LAnyHold;->leftAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v0, v2, v4

    if-gez v0, :cond_39

    sget-object v0, LAnyHold;->left:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_3a

    :cond_39
    move-object v0, v1

    :goto_3a
    if-eqz v0, :cond_47

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_43

    goto :goto_47

    :cond_43
    invoke-static {v0}, LAnyHold;->of(Landroid/view/View;)LAnyHold;

    move-result-object v1

    :cond_47
    :goto_47
    return-object v1
.end method

.method static touch(Landroid/view/MotionEvent;Landroid/view/View;)V
    .registers 6

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_3f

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

    if-eqz v0, :cond_7c

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p0

    sget-object p1, LAnyHold;->now:LAnyHold;

    invoke-virtual {p0, p1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_7c

    :cond_3f
    sget-object v1, LAnyHold;->now:LAnyHold;

    if-eqz v1, :cond_7c

    iget-boolean v1, v1, LAnyHold;->going:Z

    if-eqz v1, :cond_7c

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_77

    const/4 v1, 0x3

    if-eq v0, v1, :cond_77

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

    if-lez p0, :cond_7c

    :cond_77
    sget-object p0, LAnyHold;->now:LAnyHold;

    invoke-direct {p0}, LAnyHold;->letGo()V

    :cond_7c
    :goto_7c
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

    if-eqz p1, :cond_48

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
    invoke-direct {p0, v1}, LAnyHold;->size(F)V

    goto :goto_5e

    :cond_48
    iget-object p1, p0, LAnyHold;->back:LAnySpring;

    const p2, 0x3a03126f    # 5.0E-4f

    invoke-virtual {p1, v0, p2}, LAnySpring;->step(FF)Z

    move-result p1

    iget-object p2, p0, LAnyHold;->back:LAnySpring;

    iget p2, p2, LAnySpring;->x:F

    invoke-direct {p0, p2}, LAnyHold;->size(F)V

    if-nez p1, :cond_5e

    invoke-virtual {p0}, LAnyHold;->end()V

    return-void

    :cond_5e
    :goto_5e
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method draw(Landroid/graphics/Canvas;)V
    .registers 7

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    iget-object v2, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3b

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, p0, LAnyHold;->at:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    aget v2, v2, v0

    iget-object v3, p0, LAnyHold;->at:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v2, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_3b
    return-void
.end method

.method end()V
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyHold;->going:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->over:Z

    iget-object v0, p0, LAnyHold;->grown:LAnyHold$Grown;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    iget-object v0, p0, LAnyHold;->host:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v2, p0, LAnyHold;->grown:LAnyHold$Grown;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    iput-object v1, p0, LAnyHold;->grown:LAnyHold$Grown;

    iget-boolean v0, p0, LAnyHold;->taken:Z

    if-nez v0, :cond_1f

    invoke-virtual {p0}, LAnyHold;->show()V

    :cond_1f
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, LAnyHold;->size(F)V

    iget-object v0, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->resetPivot()V

    goto :goto_2a

    :cond_3a
    sget-object v0, LAnyHold;->now:LAnyHold;

    if-ne v0, p0, :cond_40

    sput-object v1, LAnyHold;->now:LAnyHold;

    :cond_40
    return-void
.end method

.method give()V
    .registers 2

    invoke-virtual {p0}, LAnyHold;->hide()V

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->taken:Z

    invoke-virtual {p0}, LAnyHold;->end()V

    return-void
.end method

.method hide()V
    .registers 4

    iget-boolean v0, p0, LAnyHold;->hidden:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyHold;->hidden:Z

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    iput v0, p0, LAnyHold;->alpha:F

    iget-object v0, p0, LAnyHold;->view:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1c

    :cond_2c
    return-void
.end method

.method show()V
    .registers 5

    iget-boolean v0, p0, LAnyHold;->hidden:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyHold;->hidden:Z

    iget-object v1, p0, LAnyHold;->view:Landroid/view/View;

    iget v2, p0, LAnyHold;->alpha:F

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    :goto_f
    iget-object v1, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_30

    iget-object v1, p0, LAnyHold;->on:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, LAnyHold;->at:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v3, 0x2

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_30
    return-void
.end method

.method where(Landroid/graphics/RectF;)V
    .registers 9

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v2, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    int-to-float v4, v4

    int-to-float v1, v1

    iget-object v5, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getScaleX()F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v1, v5

    aget v0, v0, v3

    int-to-float v0, v0

    iget-object v3, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getScaleY()F

    move-result v5

    mul-float/2addr v3, v5

    add-float/2addr v0, v3

    invoke-virtual {p1, v2, v4, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, LAnyHold;->grown:LAnyHold$Grown;

    if-eqz v0, :cond_59

    iget v0, p0, LAnyHold;->size:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    iget-object v2, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget v3, p0, LAnyHold;->size:F

    sub-float/2addr v1, v3

    iget-object v3, p0, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->inset(FF)V

    :cond_59
    return-void
.end method
