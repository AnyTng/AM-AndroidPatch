.class final LAnyPlace;
.super Ljava/lang/Object;
.source "AnyPlace.java"

# interfaces
.implements LAnyGround;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/Choreographer$FrameCallback;
.implements Landroid/view/View$OnAttachStateChangeListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "AnyPlace"

.field private static final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyPlace;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final at:[I

.field private final bar:LAnyBar;

.field private final choreographer:Landroid/view/Choreographer;

.field private frames:Landroid/view/ViewTreeObserver;

.field private last:J

.field private final over:Landroid/widget/FrameLayout;

.field private final own:[I

.field private final page:Landroid/view/View;

.field private final picture:Landroid/graphics/RenderNode;

.field private running:Z

.field private final sheet:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LAnyPlace;->all:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "page of its own"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyPlace;->picture:Landroid/graphics/RenderNode;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, LAnyPlace;->choreographer:Landroid/view/Choreographer;

    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, LAnyPlace;->at:[I

    new-array v0, v0, [I

    iput-object v0, p0, LAnyPlace;->own:[I

    iput-object p1, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    iput-object p2, p0, LAnyPlace;->page:Landroid/view/View;

    iput-boolean p3, p0, LAnyPlace;->sheet:Z

    new-instance p2, LAnyBar;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {p2, p0, p3, v0}, LAnyBar;-><init>(LAnyGround;Landroid/content/Context;F)V

    iput-object p2, p0, LAnyPlace;->bar:LAnyBar;

    sget-object p2, LAnyPlace;->all:Ljava/util/List;

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance p2, LAnyPlace$1;

    invoke-direct {p2, p0}, LAnyPlace$1;-><init>(LAnyPlace;)V

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic access$000(LAnyPlace;)Landroid/widget/FrameLayout;
    .registers 1

    iget-object p0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$100(LAnyPlace;)V
    .registers 1

    invoke-direct {p0}, LAnyPlace;->start()V

    return-void
.end method

.method static synthetic access$200(LAnyPlace;)LAnyBar;
    .registers 1

    iget-object p0, p0, LAnyPlace;->bar:LAnyBar;

    return-object p0
.end method

.method private static fragments(Ljava/lang/Object;)Z
    .registers 2

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentContainerView"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static main(Landroid/view/View;)Z
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    if-ne v0, p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method private start()V
    .registers 5

    iget-object v0, p0, LAnyPlace;->bar:LAnyBar;

    invoke-virtual {v0}, LAnyBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_15

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    iget-object v1, p0, LAnyPlace;->bar:LAnyBar;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_15
    iget-object v0, p0, LAnyPlace;->frames:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_1a

    return-void

    :cond_1a
    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, LAnyPlace;->frames:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->invalidate()V

    return-void
.end method

.method static take(Landroid/view/View;)V
    .registers 6

    :try_start_0
    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0, p0}, LAnyGlass;->holds(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    sget-object v0, LAnyPlace;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyPlace;

    invoke-virtual {v1, p0}, LAnyPlace;->holds(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-void

    :cond_26
    const/4 v0, 0x0

    move-object v1, p0

    move-object v2, v0

    :goto_29
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ComposeView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    move-object v2, v1

    :cond_3c
    invoke-static {v1}, LAnyPlace;->up(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    goto :goto_29

    :cond_41
    if-nez v2, :cond_44

    return-void

    :cond_44
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_6b

    invoke-static {v1}, LAnyPlace;->fragments(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v3

    if-eqz v3, :cond_6b

    invoke-static {p0}, LAnyPlace;->main(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_6b

    new-instance p0, LAnyPlace;

    check-cast v1, Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    invoke-direct {p0, v1, v2, v0}, LAnyPlace;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Z)V

    return-void

    :cond_6b
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_76
    if-eqz v2, :cond_8f

    if-eq v2, p0, :cond_8f

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-static {v1}, LAnyPlace;->fragments(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8a

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :cond_8a
    invoke-static {v2}, LAnyPlace;->up(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    goto :goto_76

    :cond_8f
    if-eqz v0, :cond_a6

    instance-of v1, p0, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_a6

    new-instance v1, LAnyPlace;

    check-cast p0, Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, LAnyPlace;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Z)V
    :try_end_9d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_9d} :catch_9e

    goto :goto_a6

    :catch_9e
    move-exception p0

    const-string v0, "AnyPlace"

    const-string v1, "the app\'s own buttons stay"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a6
    :goto_a6
    return-void
.end method

.method private static up(Landroid/view/View;)Landroid/view/View;
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return-object p0
.end method


# virtual methods
.method public backdrop()I
    .registers 5

    iget-object v0, p0, LAnyPlace;->page:Landroid/view/View;

    :goto_2
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v2, :cond_1f

    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_1f

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    return v0

    :cond_1f
    iget-boolean v1, p0, LAnyPlace;->sheet:Z

    if-eqz v1, :cond_28

    iget-object v1, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_28

    goto :goto_2d

    :cond_28
    invoke-static {v0}, LAnyPlace;->up(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    goto :goto_2

    :cond_2d
    :goto_2d
    iget-boolean v0, p0, LAnyPlace;->sheet:Z

    if-eqz v0, :cond_40

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "background_color_layer1"

    const-string v2, "color"

    invoke-static {v0, v1, v2}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    :goto_41
    const/high16 v1, -0x1000000

    if-eqz v0, :cond_51

    iget-object v2, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    or-int/2addr v0, v1

    return v0

    :cond_51
    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v2, 0x20

    if-ne v0, v2, :cond_64

    goto :goto_65

    :cond_64
    const/4 v1, -0x1

    :goto_65
    return v1
.end method

.method public covered()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public doFrame(J)V
    .registers 7

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyPlace;->running:Z

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWindowVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_49

    :cond_14
    iget-wide v0, p0, LAnyPlace;->last:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_20

    const v0, 0x3c088889

    goto :goto_2e

    :cond_20
    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const v1, 0x3c888889

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_2e
    iput-wide p1, p0, LAnyPlace;->last:J

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_38

    const/high16 v0, 0x41200000    # 10.0f

    :cond_38
    iget-object p1, p0, LAnyPlace;->bar:LAnyBar;

    invoke-virtual {p1, v0}, LAnyBar;->step(F)Z

    move-result p1

    if-nez p1, :cond_41

    return-void

    :cond_41
    const/4 p1, 0x1

    iput-boolean p1, p0, LAnyPlace;->running:Z

    iget-object p1, p0, LAnyPlace;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_49
    :goto_49
    return-void
.end method

.method draw()V
    .registers 6

    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    iget-object v1, p0, LAnyPlace;->at:[I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    iget-object v0, p0, LAnyPlace;->page:Landroid/view/View;

    iget-object v1, p0, LAnyPlace;->own:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    iget-object v0, p0, LAnyPlace;->picture:Landroid/graphics/RenderNode;

    iget-object v1, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    iget-object v2, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyPlace;->picture:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, p0, LAnyPlace;->own:[I

    aget v2, v1, v3

    iget-object v4, p0, LAnyPlace;->at:[I

    aget v3, v4, v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    aget v3, v4, v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    iget-object v1, p0, LAnyPlace;->page:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, LAnyPlace;->picture:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method

.method public holds(Landroid/view/View;)Z
    .registers 4

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, LAnyGlass;->holds(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_e

    return v1

    :cond_e
    :goto_e
    if-eqz p1, :cond_1b

    iget-object v0, p0, LAnyPlace;->page:Landroid/view/View;

    if-ne p1, v0, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    invoke-static {p1}, LAnyPlace;->up(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    goto :goto_e

    :cond_1b
    return v1
.end method

.method public kick()V
    .registers 3

    iget-boolean v0, p0, LAnyPlace;->running:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyPlace;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LAnyPlace;->last:J

    iget-object v0, p0, LAnyPlace;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method public onPreDraw()Z
    .registers 4

    :try_start_0
    iget-object v0, p0, LAnyPlace;->bar:LAnyBar;

    invoke-virtual {v0}, LAnyBar;->sync()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_e

    :catch_6
    move-exception v0

    const-string v1, "AnyPlace"

    const-string v2, "sync"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_e
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, LAnyPlace;->bar:LAnyBar;

    invoke-virtual {p1}, LAnyBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-direct {p0}, LAnyPlace;->start()V

    :cond_b
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, LAnyPlace;->frames:Landroid/view/ViewTreeObserver;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, LAnyPlace;->frames:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_f
    const/4 p1, 0x0

    iput-object p1, p0, LAnyPlace;->frames:Landroid/view/ViewTreeObserver;

    iget-object p1, p0, LAnyPlace;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, LAnyPlace;->running:Z

    sget-object p1, LAnyPlace;->all:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    new-instance v0, LAnyPlace$2;

    invoke-direct {v0, p0, p1}, LAnyPlace$2;-><init>(LAnyPlace;Landroid/widget/FrameLayout;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public picture()Landroid/graphics/RenderNode;
    .registers 2

    iget-object v0, p0, LAnyPlace;->picture:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method public top()F
    .registers 4

    iget-boolean v0, p0, LAnyPlace;->sheet:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, LAnyPlace;->over:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    :goto_c
    if-nez v0, :cond_11

    sget-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    goto :goto_1e

    :cond_11
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    :goto_1e
    iget v0, v0, Landroid/graphics/Insets;->top:I

    int-to-float v0, v0

    return v0
.end method
