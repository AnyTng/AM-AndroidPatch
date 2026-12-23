.class public final LAnyBar;
.super Landroid/view/View;
.source "AnyBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyBar$Shape;,
        LAnyBar$Grip;,
        LAnyBar$Last;
    }
.end annotation


# static fields
.field private static final BUSY:J = 0x2bcL

.field private static final DONE_DARK:I = -0xff6e01

.field private static final DONE_LIGHT:I = -0xff7701

.field private static final EDGE:F = 16.0f

.field private static final EMPTY:J = 0x6eL

.field private static final FRESH:J = 0xfaL

.field private static final GAP:F = 12.0f

.field private static final HOLD:J = 0x8cL

.field private static final INSET:F = 23.0f

.field private static final SHADOW:F = 16.0f

.field static final SIZE:F = 44.0f

.field private static final STEP:F = 46.0f

.field private static final SWELL:F = 5.0f

.field private static final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyButton;",
            ">;"
        }
    .end annotation
.end field

.field static last:LAnyBar;


# instance fields
.field private final a:Landroid/graphics/RectF;

.field private away:LAnyBar$Shape;

.field private final b:Landroid/graphics/RectF;

.field private final back:LAnyBar$Shape;

.field private count:J

.field private final dark:LAnySpring;

.field private done:Z

.field private downX:F

.field private downY:F

.field private final dp:F

.field private emptyAt:J

.field private final end:LAnyBar$Shape;

.field private fingerX:F

.field private fingerY:F

.field private final flow:LAnySpring;

.field private final glass:LAnyGlass;

.field private final glow:LAnySpring;

.field private going:LAnyBar$Last;

.field private held:LAnyButton;

.field private final hold:Ljava/lang/Runnable;

.field private host:Landroid/view/View;

.field private inside:Z

.field private joined:Z

.field private final leaving:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyButton;",
            ">;"
        }
    .end annotation
.end field

.field private final left:LAnyMaterial$Pane;

.field private final lightA:LAnyMaterial$Light;

.field private final lightB:LAnyMaterial$Light;

.field private final main:LAnyBar$Shape;

.field private mains:I

.field private final material:LAnyMaterial;

.field private final press:LAnySpring;

.field private pressed:LAnyBar$Shape;

.field private final pullX:LAnySpring;

.field private final pullY:LAnySpring;

.field private final right:LAnyMaterial$Pane;

.field private row:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyButton;",
            ">;"
        }
    .end annotation
.end field

.field private taker:LAnyBar$Grip;

.field private tapped:J

.field private final tmp:Landroid/graphics/RectF;

.field private window:Landroid/view/ViewGroup;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LAnyBar;->all:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(LAnyGlass;Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, LAnyMaterial$Light;

    invoke-direct {p2}, LAnyMaterial$Light;-><init>()V

    iput-object p2, p0, LAnyBar;->lightA:LAnyMaterial$Light;

    new-instance p2, LAnyMaterial$Light;

    invoke-direct {p2}, LAnyMaterial$Light;-><init>()V

    iput-object p2, p0, LAnyBar;->lightB:LAnyMaterial$Light;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, LAnyBar;->a:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, LAnyBar;->b:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, LAnyBar;->tmp:Landroid/graphics/RectF;

    new-instance p2, LAnyBar$Shape;

    invoke-direct {p2}, LAnyBar$Shape;-><init>()V

    iput-object p2, p0, LAnyBar;->back:LAnyBar$Shape;

    new-instance p2, LAnyBar$Shape;

    invoke-direct {p2}, LAnyBar$Shape;-><init>()V

    iput-object p2, p0, LAnyBar;->main:LAnyBar$Shape;

    new-instance p2, LAnyBar$Shape;

    invoke-direct {p2}, LAnyBar$Shape;-><init>()V

    iput-object p2, p0, LAnyBar;->end:LAnyBar$Shape;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyBar;->row:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyBar;->leaving:Ljava/util/List;

    new-instance p2, LAnySpring;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->flow:LAnySpring;

    new-instance p2, LAnySpring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p2, v1}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->dark:LAnySpring;

    new-instance p2, LAnySpring;

    invoke-direct {p2, v0}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->press:LAnySpring;

    new-instance p2, LAnySpring;

    invoke-direct {p2, v0}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->glow:LAnySpring;

    new-instance p2, LAnySpring;

    invoke-direct {p2, v0}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->pullX:LAnySpring;

    new-instance p2, LAnySpring;

    invoke-direct {p2, v0}, LAnySpring;-><init>(F)V

    iput-object p2, p0, LAnyBar;->pullY:LAnySpring;

    new-instance p2, LAnyBar$1;

    invoke-direct {p2, p0}, LAnyBar$1;-><init>(LAnyBar;)V

    iput-object p2, p0, LAnyBar;->hold:Ljava/lang/Runnable;

    iput-object p1, p0, LAnyBar;->glass:LAnyGlass;

    iget p2, p1, LAnyGlass;->dp:F

    iput p2, p0, LAnyBar;->dp:F

    new-instance v0, LAnyMaterial;

    iget-object p1, p1, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    iget-object p1, p1, Leightbitlab/com/blurview/BlurTarget;->node:Landroid/graphics/RenderNode;

    invoke-direct {v0, p1, p2}, LAnyMaterial;-><init>(Landroid/graphics/RenderNode;F)V

    iput-object v0, p0, LAnyBar;->material:LAnyMaterial;

    new-instance p1, LAnyMaterial$Pane;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, v0}, LAnyMaterial$Pane;-><init>(LAnyMaterial;)V

    iput-object p1, p0, LAnyBar;->right:LAnyMaterial$Pane;

    new-instance p2, LAnyMaterial$Pane;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p2, v0}, LAnyMaterial$Pane;-><init>(LAnyMaterial;)V

    iput-object p2, p0, LAnyBar;->left:LAnyMaterial$Pane;

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {p1, v0}, LAnyMaterial$Pane;->clear(F)V

    invoke-virtual {p2, v0}, LAnyMaterial$Pane;->clear(F)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, LAnyBar;->setImportantForAccessibility(I)V

    return-void
.end method

.method static synthetic access$000(LAnyBar;)LAnyButton;
    .registers 1

    iget-object p0, p0, LAnyBar;->held:LAnyButton;

    return-object p0
.end method

.method static synthetic access$100(LAnyBar;)Z
    .registers 1

    iget-boolean p0, p0, LAnyBar;->inside:Z

    return p0
.end method

.method static synthetic access$1000(LAnyBar;)LAnyGlass;
    .registers 1

    iget-object p0, p0, LAnyBar;->glass:LAnyGlass;

    return-object p0
.end method

.method static synthetic access$1100(LAnyBar;Landroid/graphics/Canvas;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyBar;->paint(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static synthetic access$1200(LAnyBar;FF)Ljava/util/List;
    .registers 3

    invoke-direct {p0, p1, p2}, LAnyBar;->over(FF)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(LAnyBar;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, LAnyBar;->row:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1400(LAnyBar;)Z
    .registers 1

    iget-boolean p0, p0, LAnyBar;->joined:Z

    return p0
.end method

.method static synthetic access$1500(LAnyBar;)I
    .registers 1

    iget p0, p0, LAnyBar;->mains:I

    return p0
.end method

.method static synthetic access$1600(LAnyBar;)LAnyBar$Shape;
    .registers 1

    iget-object p0, p0, LAnyBar;->away:LAnyBar$Shape;

    return-object p0
.end method

.method static synthetic access$1602(LAnyBar;LAnyBar$Shape;)LAnyBar$Shape;
    .registers 2

    iput-object p1, p0, LAnyBar;->away:LAnyBar$Shape;

    return-object p1
.end method

.method static synthetic access$1700(LAnyBar;)LAnyBar$Grip;
    .registers 1

    iget-object p0, p0, LAnyBar;->taker:LAnyBar$Grip;

    return-object p0
.end method

.method static synthetic access$1702(LAnyBar;LAnyBar$Grip;)LAnyBar$Grip;
    .registers 2

    iput-object p1, p0, LAnyBar;->taker:LAnyBar$Grip;

    return-object p1
.end method

.method static synthetic access$1800(LAnyBar;)LAnyBar$Shape;
    .registers 1

    iget-object p0, p0, LAnyBar;->pressed:LAnyBar$Shape;

    return-object p0
.end method

.method static synthetic access$1900(LAnyBar;)F
    .registers 1

    iget p0, p0, LAnyBar;->dp:F

    return p0
.end method

.method static synthetic access$200(LAnyBar;)Z
    .registers 1

    iget-boolean p0, p0, LAnyBar;->done:Z

    return p0
.end method

.method static synthetic access$2000(LAnyBar;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyBar;->press:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2100(LAnyBar;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyBar;->glow:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2200(LAnyBar;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyBar;->dark:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2302(LAnyBar;J)J
    .registers 3

    iput-wide p1, p0, LAnyBar;->tapped:J

    return-wide p1
.end method

.method static synthetic access$2400(LAnyBar;Z)V
    .registers 2

    invoke-direct {p0, p1}, LAnyBar;->letGo(Z)V

    return-void
.end method

.method static synthetic access$2500(LAnyBar;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyBar;->pullX:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2600(LAnyBar;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyBar;->pullY:LAnySpring;

    return-object p0
.end method

.method static synthetic access$300(LAnyBar;)V
    .registers 1

    invoke-direct {p0}, LAnyBar;->tap()V

    return-void
.end method

.method static synthetic access$400(LAnyBar;)Landroid/view/ViewGroup;
    .registers 1

    iget-object p0, p0, LAnyBar;->window:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$500(LAnyBar;F)Z
    .registers 2

    invoke-direct {p0, p1}, LAnyBar;->step(F)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(LAnyBar;)LAnyBar$Shape;
    .registers 1

    iget-object p0, p0, LAnyBar;->main:LAnyBar$Shape;

    return-object p0
.end method

.method static synthetic access$700(LAnyBar;)LAnyBar$Shape;
    .registers 1

    iget-object p0, p0, LAnyBar;->end:LAnyBar$Shape;

    return-object p0
.end method

.method static synthetic access$800(LAnyBar;)LAnyBar$Shape;
    .registers 1

    iget-object p0, p0, LAnyBar;->back:LAnyBar$Shape;

    return-object p0
.end method

.method static synthetic access$902(LAnyBar;LAnyBar$Last;)LAnyBar$Last;
    .registers 2

    iput-object p1, p0, LAnyBar;->going:LAnyBar$Last;

    return-object p1
.end method

.method static add(LAnyButton;)V
    .registers 3

    sget-object v0, LAnyBar;->all:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    invoke-static {}, LAnyBar;->stale()V

    return-void
.end method

.method private static along(LAnyBar$Shape;LAnyBar$Shape;)V
    .registers 6

    iget-object v0, p0, LAnyBar$Shape;->y:LAnySpring;

    iget v1, v0, LAnySpring;->x:F

    iget-object v2, p1, LAnyBar$Shape;->y:LAnySpring;

    iget v2, v2, LAnySpring;->to:F

    iget-object v3, p0, LAnyBar$Shape;->y:LAnySpring;

    iget v3, v3, LAnySpring;->to:F

    sub-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, v0, LAnySpring;->x:F

    iget-object p0, p0, LAnyBar$Shape;->y:LAnySpring;

    iget-object p1, p1, LAnyBar$Shape;->y:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    iput p1, p0, LAnySpring;->to:F

    return-void
.end method

.method private at(FF)LAnyButton;
    .registers 11

    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    move-object v3, v1

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LAnyButton;

    iget-object v5, v4, LAnyButton;->on:LAnyBar$Shape;

    if-eqz v5, :cond_b

    iget-object v5, v4, LAnyButton;->on:LAnyBar$Shape;

    iget-object v5, v5, LAnyBar$Shape;->seen:LAnySpring;

    iget v5, v5, LAnySpring;->to:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_b

    iget-object v5, v4, LAnyButton;->on:LAnyBar$Shape;

    iget-object v5, v5, LAnyBar$Shape;->y:LAnySpring;

    iget v5, v5, LAnySpring;->to:F

    sub-float v5, p2, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x42000000    # 32.0f

    iget v7, p0, LAnyBar;->dp:F

    mul-float/2addr v7, v6

    cmpl-float v5, v5, v7

    if-lez v5, :cond_3c

    goto :goto_b

    :cond_3c
    iget-object v5, v4, LAnyButton;->on:LAnyBar$Shape;

    iget-object v5, v5, LAnyBar$Shape;->x:LAnySpring;

    iget v5, v5, LAnySpring;->to:F

    sub-float v5, p1, v5

    iget v6, v4, LAnyButton;->off:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v6, v5, v2

    if-gez v6, :cond_b

    move-object v3, v4

    move v2, v5

    goto :goto_b

    :cond_52
    const/high16 p2, 0x41f00000    # 30.0f

    iget v0, p0, LAnyBar;->dp:F

    mul-float/2addr v0, p2

    cmpg-float p2, v2, v0

    if-ltz p2, :cond_70

    if-eqz v3, :cond_71

    iget-object p2, v3, LAnyButton;->on:LAnyBar$Shape;

    iget-object v0, p0, LAnyBar;->back:LAnyBar$Shape;

    if-eq p2, v0, :cond_71

    iget-object p2, v3, LAnyButton;->on:LAnyBar$Shape;

    iget-object p2, p2, LAnyBar$Shape;->x:LAnySpring;

    iget p2, p2, LAnySpring;->to:F

    iget v0, v3, LAnyButton;->off:F

    add-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_71

    :cond_70
    move-object v1, v3

    :cond_71
    return-object v1
.end method

.method private buried()Z
    .registers 7

    move-object v0, p0

    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4d

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FragmentContainerView"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    goto :goto_46

    :cond_20
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    :goto_26
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_46

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eq v4, v0, :cond_43

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_43

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    if-ne v4, v5, :cond_43

    return v3

    :cond_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_46
    :goto_46
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_1

    :cond_4d
    const/4 v0, 0x0

    return v0
.end method

.method private change(Ljava/util/List;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LAnyButton;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, LAnyBar;->main:LAnyBar$Shape;

    iget-object v2, v2, LAnyBar$Shape;->seen:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    const v3, 0x3eb33333    # 0.35f

    cmpg-float v2, v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-gez v2, :cond_1f

    iget-object v2, v0, LAnyBar;->end:LAnyBar$Shape;

    iget-object v2, v2, LAnyBar$Shape;->seen:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1f

    move v2, v5

    goto :goto_20

    :cond_1f
    move v2, v4

    :goto_20
    iget-object v6, v0, LAnyBar;->back:LAnyBar$Shape;

    iget-object v6, v6, LAnyBar$Shape;->seen:LAnySpring;

    iget v6, v6, LAnySpring;->x:F

    cmpg-float v3, v6, v3

    if-gez v3, :cond_2c

    move v3, v5

    goto :goto_2d

    :cond_2c
    move v3, v4

    :goto_2d
    iget-object v6, v0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_33
    :goto_33
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v7, :cond_64

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LAnyButton;

    invoke-interface {v1, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_33

    iget-object v10, v7, LAnyButton;->seen:LAnySpring;

    const/high16 v11, 0x41c80000    # 25.0f

    invoke-virtual {v10, v9, v11, v8, v9}, LAnySpring;->go(FFFF)V

    iget-object v8, v0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5c

    iget-object v8, v0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5c
    iget-object v8, v0, LAnyBar;->held:LAnyButton;

    if-ne v7, v8, :cond_33

    invoke-direct {v0, v4}, LAnyBar;->letGo(Z)V

    goto :goto_33

    :cond_64
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_68
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_95

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LAnyButton;

    iget-object v10, v0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v10, v7}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v10, v0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v10, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_86

    iget-object v10, v7, LAnyButton;->seen:LAnySpring;

    invoke-virtual {v10, v9}, LAnySpring;->snap(F)V

    :cond_86
    iget-object v7, v7, LAnyButton;->seen:LAnySpring;

    if-eqz v2, :cond_8c

    move v10, v9

    goto :goto_8f

    :cond_8c
    const v10, 0x3d23d70a    # 0.04f

    :goto_8f
    const/high16 v11, 0x41d80000    # 27.0f

    invoke-virtual {v7, v8, v11, v8, v10}, LAnySpring;->go(FFFF)V

    goto :goto_68

    :cond_95
    iput-object v1, v0, LAnyBar;->row:Ljava/util/List;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v7, 0x0

    :goto_a1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LAnyButton;

    invoke-direct {v0, v10}, LAnyBar;->leading(LAnyButton;)Z

    move-result v11

    if-eqz v11, :cond_b7

    if-nez v7, :cond_b7

    move-object v7, v10

    goto :goto_a1

    :cond_b7
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_bb
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, LAnyBar;->getWidth()I

    move-result v10

    int-to-float v10, v10

    iget v11, v0, LAnyBar;->dp:F

    const/high16 v12, 0x41800000    # 16.0f

    mul-float/2addr v12, v11

    sub-float/2addr v10, v12

    const/high16 v12, 0x42300000    # 44.0f

    mul-float/2addr v11, v12

    if-lez v1, :cond_14f

    if-le v1, v5, :cond_d5

    if-nez v7, :cond_d5

    move v12, v5

    goto :goto_d6

    :cond_d5
    move v12, v4

    :goto_d6
    iput-boolean v12, v0, LAnyBar;->joined:Z

    if-eqz v12, :cond_dc

    move v12, v1

    goto :goto_de

    :cond_dc
    add-int/lit8 v12, v1, -0x1

    :goto_de
    iput v12, v0, LAnyBar;->mains:I

    add-int/lit8 v12, v1, -0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LAnyButton;

    iget v13, v13, LAnyButton;->y:F

    iget-object v14, v0, LAnyBar;->end:LAnyBar$Shape;

    const/high16 v15, 0x40000000    # 2.0f

    div-float v16, v11, v15

    sub-float v8, v10, v16

    invoke-virtual {v14, v8, v13, v11, v2}, LAnyBar$Shape;->go(FFFZ)V

    iget-boolean v8, v0, LAnyBar;->joined:Z

    if-nez v8, :cond_103

    if-ne v1, v5, :cond_fc

    goto :goto_103

    :cond_fc
    sub-float/2addr v10, v11

    const/high16 v8, 0x41400000    # 12.0f

    iget v14, v0, LAnyBar;->dp:F

    mul-float/2addr v14, v8

    sub-float/2addr v10, v14

    :cond_103
    :goto_103
    iget v8, v0, LAnyBar;->mains:I

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/high16 v14, 0x42380000    # 46.0f

    if-ne v8, v5, :cond_10f

    move v4, v11

    goto :goto_117

    :cond_10f
    add-int/lit8 v4, v8, -0x1

    int-to-float v4, v4

    mul-float/2addr v4, v14

    add-float/2addr v4, v14

    iget v9, v0, LAnyBar;->dp:F

    mul-float/2addr v4, v9

    :goto_117
    iget-object v9, v0, LAnyBar;->main:LAnyBar$Shape;

    div-float v15, v4, v15

    sub-float/2addr v10, v15

    invoke-virtual {v9, v10, v13, v4, v2}, LAnyBar$Shape;->go(FFFZ)V

    const/4 v4, 0x0

    :goto_120
    if-ge v4, v1, :cond_14f

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LAnyButton;

    iget-boolean v10, v0, LAnyBar;->joined:Z

    if-nez v10, :cond_130

    if-ne v4, v12, :cond_130

    move v10, v5

    goto :goto_131

    :cond_130
    const/4 v10, 0x0

    :goto_131
    if-eqz v10, :cond_136

    iget-object v13, v0, LAnyBar;->end:LAnyBar$Shape;

    goto :goto_138

    :cond_136
    iget-object v13, v0, LAnyBar;->main:LAnyBar$Shape;

    :goto_138
    iput-object v13, v9, LAnyButton;->on:LAnyBar$Shape;

    if-nez v10, :cond_149

    if-ne v8, v5, :cond_13f

    goto :goto_149

    :cond_13f
    int-to-float v10, v4

    mul-float/2addr v10, v14

    const/high16 v13, 0x41b80000    # 23.0f

    add-float/2addr v10, v13

    iget v13, v0, LAnyBar;->dp:F

    mul-float/2addr v10, v13

    sub-float/2addr v10, v15

    goto :goto_14a

    :cond_149
    :goto_149
    const/4 v10, 0x0

    :goto_14a
    iput v10, v9, LAnyButton;->off:F

    add-int/lit8 v4, v4, 0x1

    goto :goto_120

    :cond_14f
    if-eqz v7, :cond_164

    iget-object v4, v0, LAnyBar;->back:LAnyBar$Shape;

    const/high16 v8, 0x42180000    # 38.0f

    iget v9, v0, LAnyBar;->dp:F

    mul-float/2addr v9, v8

    iget v8, v7, LAnyButton;->y:F

    invoke-virtual {v4, v9, v8, v11, v3}, LAnyBar$Shape;->go(FFFZ)V

    iget-object v3, v0, LAnyBar;->back:LAnyBar$Shape;

    iput-object v3, v7, LAnyButton;->on:LAnyBar$Shape;

    const/4 v3, 0x0

    iput v3, v7, LAnyButton;->off:F

    :cond_164
    if-ne v1, v5, :cond_174

    const/4 v3, 0x0

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LAnyButton;

    iget v3, v4, LAnyButton;->kind:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_174

    move v3, v5

    goto :goto_175

    :cond_174
    const/4 v3, 0x0

    :goto_175
    const/4 v4, 0x2

    new-array v6, v4, [LAnyBar$Shape;

    iget-object v8, v0, LAnyBar;->main:LAnyBar$Shape;

    const/4 v9, 0x0

    aput-object v8, v6, v9

    iget-object v8, v0, LAnyBar;->end:LAnyBar$Shape;

    aput-object v8, v6, v5

    :goto_181
    const/high16 v5, 0x41c00000    # 24.0f

    if-ge v9, v4, :cond_1ac

    aget-object v8, v6, v9

    if-eqz v2, :cond_195

    iget-object v5, v8, LAnyBar$Shape;->dye:LAnySpring;

    if-eqz v3, :cond_190

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_191

    :cond_190
    const/4 v8, 0x0

    :goto_191
    invoke-virtual {v5, v8}, LAnySpring;->snap(F)V

    goto :goto_1a6

    :cond_195
    if-lez v1, :cond_1a6

    iget-object v8, v8, LAnyBar$Shape;->dye:LAnySpring;

    if-eqz v3, :cond_19e

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_19f

    :cond_19e
    const/4 v10, 0x0

    :goto_19f
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    invoke-virtual {v8, v10, v5, v11, v12}, LAnySpring;->go(FFFF)V

    goto :goto_1a9

    :cond_1a6
    :goto_1a6
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    :goto_1a9
    add-int/lit8 v9, v9, 0x1

    goto :goto_181

    :cond_1ac
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    iget-object v3, v0, LAnyBar;->end:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->seen:LAnySpring;

    if-lez v1, :cond_1b7

    move v4, v11

    goto :goto_1b8

    :cond_1b7
    move v4, v12

    :goto_1b8
    invoke-virtual {v3, v4, v5, v11, v12}, LAnySpring;->go(FFFF)V

    iget-object v3, v0, LAnyBar;->main:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->seen:LAnySpring;

    if-lez v1, :cond_1c3

    move v4, v11

    goto :goto_1c4

    :cond_1c3
    move v4, v12

    :goto_1c4
    invoke-virtual {v3, v4, v5, v11, v12}, LAnySpring;->go(FFFF)V

    iget-object v3, v0, LAnyBar;->back:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->seen:LAnySpring;

    if-eqz v7, :cond_1cf

    move v4, v11

    goto :goto_1d0

    :cond_1cf
    move v4, v12

    :goto_1d0
    invoke-virtual {v3, v4, v5, v11, v12}, LAnySpring;->go(FFFF)V

    if-nez v2, :cond_1e3

    if-lez v1, :cond_1e3

    iget-object v1, v0, LAnyBar;->flow:LAnySpring;

    invoke-virtual {v1, v11}, LAnySpring;->snap(F)V

    iget-object v1, v0, LAnyBar;->flow:LAnySpring;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {v1, v12, v2, v11, v12}, LAnySpring;->go(FFFF)V

    :cond_1e3
    iget-object v1, v0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v1}, LAnyGlass;->kick()V

    invoke-virtual/range {p0 .. p0}, LAnyBar;->invalidate()V

    return-void
.end method

.method private find(LAnyButton;)Z
    .registers 8

    iget-object v0, p1, LAnyButton;->mark:LAnyButton$Mark;

    const/4 v1, 0x0

    if-eqz v0, :cond_96

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_96

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-eqz v2, :cond_96

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_19

    goto/16 :goto_96

    :cond_19
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    :goto_27
    iget-object v3, p0, LAnyBar;->glass:LAnyGlass;

    iget-object v3, v3, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    if-eq v0, v3, :cond_51

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v4, v3

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v3, v0, Landroid/view/View;

    if-nez v3, :cond_42

    return v1

    :cond_42
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v4, v3

    goto :goto_27

    :cond_51
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, p1, LAnyButton;->x:F

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v4, v0

    iput v4, p1, LAnyButton;->y:F

    invoke-virtual {p0}, LAnyBar;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-nez v0, :cond_6a

    sget-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    goto :goto_77

    :cond_6a
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    :goto_77
    iget v2, p1, LAnyButton;->y:F

    iget v3, v0, Landroid/graphics/Insets;->top:I

    int-to-float v3, v3

    const/high16 v4, 0x41c00000    # 24.0f

    iget v5, p0, LAnyBar;->dp:F

    mul-float/2addr v5, v4

    sub-float/2addr v3, v5

    cmpl-float v2, v2, v3

    if-lez v2, :cond_96

    iget p1, p1, LAnyButton;->y:F

    iget v0, v0, Landroid/graphics/Insets;->top:I

    int-to-float v0, v0

    const/high16 v2, 0x42900000    # 72.0f

    iget v3, p0, LAnyBar;->dp:F

    mul-float/2addr v3, v2

    add-float/2addr v0, v3

    cmpg-float p1, p1, v0

    if-gez p1, :cond_96

    const/4 v1, 0x1

    :cond_96
    :goto_96
    return v1
.end method

.method static floating(Ljava/lang/Object;Landroid/graphics/Path;F)V
    .registers 10

    if-nez p0, :cond_3

    return-void

    :cond_3
    check-cast p0, LAnyBar;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x3

    new-array v2, v1, [LAnyBar$Shape;

    iget-object v3, p0, LAnyBar;->back:LAnyBar$Shape;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, LAnyBar;->main:LAnyBar$Shape;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const/4 v3, 0x2

    iget-object v5, p0, LAnyBar;->end:LAnyBar$Shape;

    aput-object v5, v2, v3

    :goto_1c
    if-ge v4, v1, :cond_3f

    aget-object v3, v2, v4

    iget-object v5, v3, LAnyBar$Shape;->seen:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    const/high16 v6, 0x3f000000    # 0.5f

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_3c

    iget-object v5, p0, LAnyBar;->away:LAnyBar$Shape;

    if-ne v3, v5, :cond_2f

    goto :goto_3c

    :cond_2f
    invoke-direct {p0, v3, v0}, LAnyBar;->rect(LAnyBar$Shape;Landroid/graphics/RectF;)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    invoke-static {p1, v0, v3, p2}, LAnyGlass;->outline(Landroid/graphics/Path;Landroid/graphics/RectF;FF)V

    :cond_3c
    :goto_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_3f
    return-void
.end method

.method private follow()V
    .registers 6

    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    if-nez v2, :cond_17

    goto :goto_6

    :cond_17
    iget v2, v1, LAnyButton;->y:F

    iget-object v3, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->y:LAnySpring;

    iget v3, v3, LAnySpring;->to:F

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-nez v3, :cond_26

    goto :goto_6

    :cond_26
    iget-object v3, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->y:LAnySpring;

    iget v4, v3, LAnySpring;->x:F

    add-float/2addr v4, v2

    iput v4, v3, LAnySpring;->x:F

    iget-object v1, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v1, v1, LAnyBar$Shape;->y:LAnySpring;

    iget v3, v1, LAnySpring;->to:F

    add-float/2addr v3, v2

    iput v3, v1, LAnySpring;->to:F

    invoke-virtual {p0}, LAnyBar;->invalidate()V

    goto :goto_6

    :cond_3c
    iget-boolean v0, p0, LAnyBar;->joined:Z

    if-eqz v0, :cond_48

    iget-object v0, p0, LAnyBar;->end:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar;->main:LAnyBar$Shape;

    invoke-static {v0, v1}, LAnyBar;->along(LAnyBar$Shape;LAnyBar$Shape;)V

    goto :goto_53

    :cond_48
    iget v0, p0, LAnyBar;->mains:I

    if-nez v0, :cond_53

    iget-object v0, p0, LAnyBar;->main:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar;->end:LAnyBar$Shape;

    invoke-static {v0, v1}, LAnyBar;->along(LAnyBar$Shape;LAnyBar$Shape;)V

    :cond_53
    :goto_53
    return-void
.end method

.method private goOnTop()V
    .registers 2

    iget-object v0, p0, LAnyBar;->going:LAnyBar$Last;

    if-nez v0, :cond_21

    iget-object v0, p0, LAnyBar;->window:Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v0}, LAnyGlass;->covered()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_21

    :cond_17
    new-instance v0, LAnyBar$Last;

    invoke-direct {v0, p0}, LAnyBar$Last;-><init>(LAnyBar;)V

    iput-object v0, p0, LAnyBar;->going:LAnyBar$Last;

    invoke-virtual {p0}, LAnyBar;->invalidate()V

    :cond_21
    :goto_21
    return-void
.end method

.method private static host(LAnyButton;)Landroid/view/View;
    .registers 3

    iget-object p0, p0, LAnyButton;->mark:LAnyButton$Mark;

    const/4 v0, 0x0

    :goto_3
    const/4 v1, 0x3

    if-ge v0, v1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_17
    return-object p0
.end method

.method private icon(Landroid/graphics/Canvas;LAnyButton;)V
    .registers 7

    iget-object v0, p2, LAnyButton;->on:LAnyBar$Shape;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p2, LAnyButton;->on:LAnyBar$Shape;

    iget-object v1, p0, LAnyBar;->pressed:LAnyBar$Shape;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_11

    iget-object v0, p0, LAnyBar;->pullX:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    goto :goto_12

    :cond_11
    move v0, v2

    :goto_12
    iget-object v1, p2, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar;->pressed:LAnyBar$Shape;

    if-ne v1, v3, :cond_1c

    iget-object v1, p0, LAnyBar;->pullY:LAnySpring;

    iget v2, v1, LAnySpring;->x:F

    :cond_1c
    iget-object v1, p2, LAnyButton;->on:LAnyBar$Shape;

    iget-object v1, v1, LAnyBar$Shape;->x:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget v3, p2, LAnyButton;->off:F

    add-float/2addr v1, v3

    add-float/2addr v1, v0

    iget-object v0, p2, LAnyButton;->on:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->y:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    add-float/2addr v0, v2

    iget v2, p0, LAnyBar;->dp:F

    invoke-static {p1, p2, v1, v0, v2}, LAnyBar;->icon(Landroid/graphics/Canvas;LAnyButton;FFF)V

    return-void
.end method

.method static icon(Landroid/graphics/Canvas;LAnyButton;FFF)V
    .registers 12

    iget-object v0, p1, LAnyButton;->seen:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_17

    return-void

    :cond_17
    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, p4

    float-to-int v2, v2

    invoke-virtual {p1}, LAnyButton;->width()I

    move-result v3

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v2

    invoke-virtual {p1}, LAnyButton;->height()I

    move-result v4

    add-int/2addr v4, v2

    iget-object v2, p1, LAnyButton;->shown:Landroid/graphics/RenderNode;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v5

    int-to-float v3, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    int-to-float v4, v4

    div-float/2addr v4, v6

    invoke-virtual {v5, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    invoke-virtual {p1, v5, p4}, LAnyButton;->paint(Landroid/graphics/Canvas;F)V

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    const/high16 p1, 0x40d00000    # 6.5f

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    const/high16 p1, 0x3e800000    # 0.25f

    cmpl-float p1, v1, p1

    if-lez p1, :cond_50

    mul-float/2addr v1, p4

    invoke-static {v1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object p1

    goto :goto_51

    :cond_50
    const/4 p1, 0x0

    :goto_51
    invoke-virtual {v2, p1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    sub-float/2addr p2, v3

    sub-float/2addr p3, v4

    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p0, v2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private leading(LAnyButton;)Z
    .registers 4

    iget p1, p1, LAnyButton;->x:F

    invoke-virtual {p0}, LAnyBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    return p1
.end method

.method private lean(F)F
    .registers 5

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    iget v1, p0, LAnyBar;->dp:F

    mul-float/2addr v0, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    neg-float p1, p1

    const/high16 v1, 0x42b40000    # 90.0f

    iget v2, p0, LAnyBar;->dp:F

    mul-float/2addr v2, v1

    div-float/2addr p1, v2

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    return v0
.end method

.method private letGo(Z)V
    .registers 8

    iget-object v0, p0, LAnyBar;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, LAnyBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-object v0, p0, LAnyBar;->held:LAnyButton;

    iget-object v0, p0, LAnyBar;->press:LAnySpring;

    const v1, 0x3f333333    # 0.7f

    const/4 v2, 0x0

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v0, v2, v3, v1, v2}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyBar;->glow:LAnySpring;

    iget v1, v0, LAnySpring;->v:F

    iget-object v4, p0, LAnyBar;->glow:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    const/high16 v5, -0x3f000000    # -8.0f

    mul-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v0, LAnySpring;->v:F

    iget-object v0, p0, LAnyBar;->glow:LAnySpring;

    if-eqz p1, :cond_2b

    const/high16 p1, 0x40c00000    # 6.0f

    goto :goto_2d

    :cond_2b
    const/high16 p1, 0x41f00000    # 30.0f

    :goto_2d
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, p1, v1, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->pullX:LAnySpring;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v2, v3, v0, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->pullY:LAnySpring;

    invoke-virtual {p1, v2, v3, v0, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return-void
.end method

.method private lit(LAnyBar$Shape;LAnyMaterial$Light;FF)LAnyMaterial$Light;
    .registers 6

    iget v0, p0, LAnyBar;->fingerX:F

    sub-float/2addr v0, p3

    iget p3, p0, LAnyBar;->fingerY:F

    sub-float/2addr p3, p4

    invoke-virtual {p2, v0, p3}, LAnyMaterial$Light;->at(FF)LAnyMaterial$Light;

    iget-object p3, p0, LAnyBar;->pressed:LAnyBar$Shape;

    if-ne p1, p3, :cond_12

    iget-object p1, p0, LAnyBar;->glow:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    iget-object p3, p0, LAnyBar;->material:LAnyMaterial;

    iget p3, p3, LAnyMaterial;->dark:F

    invoke-static {p2, p1, p3}, LAnyBar;->shine(LAnyMaterial$Light;FF)V

    return-object p2
.end method

.method private look()V
    .registers 6

    iget-object v0, p0, LAnyBar;->material:LAnyMaterial;

    iget-object v1, p0, LAnyBar;->glass:LAnyGlass;

    iget-object v1, v1, LAnyGlass;->material:LAnyMaterial;

    iget v1, v1, LAnyMaterial;->backdrop:I

    iput v1, v0, LAnyMaterial;->backdrop:I

    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LAnyButton;

    iget-boolean v3, v2, LAnyButton;->whole:Z

    if-nez v3, :cond_11

    move-object v1, v2

    goto :goto_11

    :cond_23
    if-nez v1, :cond_26

    return-void

    :cond_26
    iget v0, v1, LAnyButton;->tint:I

    invoke-static {v0}, Landroid/graphics/Color;->luminance(I)F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    cmpl-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-lez v0, :cond_38

    move v0, v1

    goto :goto_39

    :cond_38
    move v0, v2

    :goto_39
    iget-object v3, p0, LAnyBar;->dark:LAnySpring;

    iget v3, v3, LAnySpring;->to:F

    cmpl-float v3, v3, v0

    if-nez v3, :cond_42

    return-void

    :cond_42
    iget-object v3, p0, LAnyBar;->main:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->seen:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    const v4, 0x3ca3d70a    # 0.02f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5f

    iget-object v3, p0, LAnyBar;->back:LAnyBar$Shape;

    iget-object v3, v3, LAnyBar$Shape;->seen:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5f

    iget-object v1, p0, LAnyBar;->dark:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    goto :goto_66

    :cond_5f
    iget-object v3, p0, LAnyBar;->dark:LAnySpring;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v0, v4, v1, v2}, LAnySpring;->go(FFFF)V

    :goto_66
    iget-object v0, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v0}, LAnyGlass;->kick()V

    invoke-virtual {p0}, LAnyBar;->invalidate()V

    return-void
.end method

.method static make(LAnyGlass;Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .registers 5

    new-instance v0, LAnyBar;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, LAnyBar;-><init>(LAnyGlass;Landroid/content/Context;)V

    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    sput-object v0, LAnyBar;->last:LAnyBar;

    return-object v0
.end method

.method private over(FF)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, p0

    :goto_6
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_40

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    :goto_18
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_28

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1, p2, v0}, LAnyBar;->paints(Landroid/view/View;FFLjava/util/List;)V

    goto :goto_18

    :cond_28
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLeft()I

    move-result v1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    add-float/2addr p1, v1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    add-float/2addr p2, v1

    move-object v1, v2

    goto :goto_6

    :cond_40
    return-object v0
.end method

.method private paint(Landroid/graphics/Canvas;)V
    .registers 16

    iget-object v0, p0, LAnyBar;->material:LAnyMaterial;

    iget-object v1, p0, LAnyBar;->dark:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iput v1, v0, LAnyMaterial;->dark:F

    iget-object v0, p0, LAnyBar;->back:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->seen:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3b83126f    # 0.004f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_32

    iget-object v0, p0, LAnyBar;->away:LAnyBar$Shape;

    iget-object v2, p0, LAnyBar;->back:LAnyBar$Shape;

    if-eq v0, v2, :cond_32

    iget-object v0, p0, LAnyBar;->a:Landroid/graphics/RectF;

    invoke-direct {p0, v2, v0}, LAnyBar;->rect(LAnyBar$Shape;Landroid/graphics/RectF;)V

    iget-object v5, p0, LAnyBar;->left:LAnyMaterial$Pane;

    iget-object v6, p0, LAnyBar;->a:Landroid/graphics/RectF;

    iget-object v10, p0, LAnyBar;->back:LAnyBar$Shape;

    iget-object v0, v10, LAnyBar$Shape;->seen:LAnySpring;

    iget v11, v0, LAnySpring;->x:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v9, v10

    invoke-direct/range {v3 .. v11}, LAnyBar;->pane(Landroid/graphics/Canvas;LAnyMaterial$Pane;Landroid/graphics/RectF;Landroid/graphics/RectF;FLAnyBar$Shape;LAnyBar$Shape;F)V

    :cond_32
    iget-object v0, p0, LAnyBar;->main:LAnyBar$Shape;

    iget-object v0, v0, LAnyBar$Shape;->seen:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v2, p0, LAnyBar;->end:LAnyBar$Shape;

    iget-object v2, v2, LAnyBar$Shape;->seen:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iget-object v0, p0, LAnyBar;->away:LAnyBar$Shape;

    iget-object v2, p0, LAnyBar;->end:LAnyBar$Shape;

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ne v0, v2, :cond_4c

    move v2, v12

    goto :goto_4d

    :cond_4c
    move v2, v13

    :goto_4d
    iget-object v3, p0, LAnyBar;->main:LAnyBar$Shape;

    if-eq v0, v3, :cond_5a

    if-eqz v2, :cond_58

    iget v0, p0, LAnyBar;->mains:I

    if-nez v0, :cond_58

    goto :goto_5a

    :cond_58
    move v0, v13

    goto :goto_5b

    :cond_5a
    :goto_5a
    move v0, v12

    :goto_5b
    cmpl-float v1, v11, v1

    if-lez v1, :cond_118

    if-eqz v2, :cond_63

    if-nez v0, :cond_118

    :cond_63
    if-eqz v0, :cond_6d

    iget-boolean v1, p0, LAnyBar;->joined:Z

    if-nez v1, :cond_118

    iget v1, p0, LAnyBar;->mains:I

    if-eqz v1, :cond_118

    :cond_6d
    iget-object v1, p0, LAnyBar;->a:Landroid/graphics/RectF;

    invoke-direct {p0, v3, v1}, LAnyBar;->rect(LAnyBar$Shape;Landroid/graphics/RectF;)V

    iget-object v1, p0, LAnyBar;->end:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar;->b:Landroid/graphics/RectF;

    invoke-direct {p0, v1, v3}, LAnyBar;->rect(LAnyBar$Shape;Landroid/graphics/RectF;)V

    iget-object v1, p0, LAnyBar;->b:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, LAnyBar;->a:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x41c00000    # 24.0f

    iget v4, p0, LAnyBar;->dp:F

    mul-float/2addr v4, v3

    div-float/2addr v1, v4

    iget-object v3, p0, LAnyBar;->flow:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    add-float/2addr v3, v4

    iget v4, p0, LAnyBar;->dp:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v8, v3, v4

    if-nez v2, :cond_b1

    if-nez v0, :cond_b1

    const/high16 v3, 0x3f000000    # 0.5f

    iget v4, p0, LAnyBar;->dp:F

    mul-float/2addr v4, v3

    cmpg-float v3, v8, v4

    if-gez v3, :cond_af

    goto :goto_b1

    :cond_af
    move v3, v13

    goto :goto_b2

    :cond_b1
    :goto_b1
    move v3, v12

    :goto_b2
    const v4, 0x3f666666    # 0.9f

    cmpg-float v1, v1, v4

    if-gez v1, :cond_c4

    iget-object v1, p0, LAnyBar;->pressed:LAnyBar$Shape;

    iget-object v4, p0, LAnyBar;->main:LAnyBar$Shape;

    if-eq v1, v4, :cond_c5

    iget-object v4, p0, LAnyBar;->end:LAnyBar$Shape;

    if-ne v1, v4, :cond_c4

    goto :goto_c5

    :cond_c4
    const/4 v1, 0x0

    :cond_c5
    :goto_c5
    if-nez v2, :cond_dc

    if-nez v0, :cond_da

    iget-object v0, p0, LAnyBar;->a:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v2, p0, LAnyBar;->b:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_da

    goto :goto_dc

    :cond_da
    move v0, v13

    goto :goto_dd

    :cond_dc
    :goto_dc
    move v0, v12

    :goto_dd
    if-eqz v3, :cond_ff

    iget-object v5, p0, LAnyBar;->right:LAnyMaterial$Pane;

    if-eqz v0, :cond_e6

    iget-object v2, p0, LAnyBar;->a:Landroid/graphics/RectF;

    goto :goto_e8

    :cond_e6
    iget-object v2, p0, LAnyBar;->b:Landroid/graphics/RectF;

    :goto_e8
    move-object v6, v2

    if-eqz v1, :cond_ed

    move-object v9, v1

    goto :goto_f5

    :cond_ed
    if-eqz v0, :cond_f2

    iget-object v0, p0, LAnyBar;->main:LAnyBar$Shape;

    goto :goto_f4

    :cond_f2
    iget-object v0, p0, LAnyBar;->end:LAnyBar$Shape;

    :goto_f4
    move-object v9, v0

    :goto_f5
    iget-object v10, p0, LAnyBar;->end:LAnyBar$Shape;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v11}, LAnyBar;->pane(Landroid/graphics/Canvas;LAnyMaterial$Pane;Landroid/graphics/RectF;Landroid/graphics/RectF;FLAnyBar$Shape;LAnyBar$Shape;F)V

    goto :goto_118

    :cond_ff
    iget-object v5, p0, LAnyBar;->right:LAnyMaterial$Pane;

    iget-object v6, p0, LAnyBar;->a:Landroid/graphics/RectF;

    iget-object v7, p0, LAnyBar;->b:Landroid/graphics/RectF;

    if-eqz v1, :cond_109

    move-object v9, v1

    goto :goto_10c

    :cond_109
    iget-object v0, p0, LAnyBar;->main:LAnyBar$Shape;

    move-object v9, v0

    :goto_10c
    if-eqz v1, :cond_110

    move-object v10, v1

    goto :goto_113

    :cond_110
    iget-object v0, p0, LAnyBar;->end:LAnyBar$Shape;

    move-object v10, v0

    :goto_113
    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v11}, LAnyBar;->pane(Landroid/graphics/Canvas;LAnyMaterial$Pane;Landroid/graphics/RectF;Landroid/graphics/RectF;FLAnyBar$Shape;LAnyBar$Shape;F)V

    :cond_118
    :goto_118
    iget-object v0, p0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11e
    :goto_11e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_144

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget-object v2, p0, LAnyBar;->away:LAnyBar$Shape;

    if-eqz v2, :cond_140

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar;->back:LAnyBar$Shape;

    if-ne v2, v3, :cond_136

    move v2, v12

    goto :goto_137

    :cond_136
    move v2, v13

    :goto_137
    iget-object v4, p0, LAnyBar;->away:LAnyBar$Shape;

    if-ne v4, v3, :cond_13d

    move v3, v12

    goto :goto_13e

    :cond_13d
    move v3, v13

    :goto_13e
    if-eq v2, v3, :cond_11e

    :cond_140
    invoke-direct {p0, p1, v1}, LAnyBar;->icon(Landroid/graphics/Canvas;LAnyButton;)V

    goto :goto_11e

    :cond_144
    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14a
    :goto_14a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_164

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    if-eqz v2, :cond_14a

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    iget-object v3, p0, LAnyBar;->away:LAnyBar$Shape;

    if-eq v2, v3, :cond_14a

    invoke-direct {p0, p1, v1}, LAnyBar;->icon(Landroid/graphics/Canvas;LAnyButton;)V

    goto :goto_14a

    :cond_164
    return-void
.end method

.method private static paints(Landroid/view/View;FFLjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "FF",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p2, v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_79

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_79

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_79

    cmpg-float v0, p2, v0

    if-ltz v0, :cond_79

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-gez v0, :cond_79

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_38

    goto :goto_79

    :cond_38
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_4e

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v1, 0xff

    if-eq v0, v1, :cond_5e

    :cond_4e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ComposeView"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_62

    :cond_5e
    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_79

    :cond_62
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_79

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_69
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_79

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2, p3}, LAnyBar;->paints(Landroid/view/View;FFLjava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_69

    :cond_79
    :goto_79
    return-void
.end method

.method private pane(Landroid/graphics/Canvas;LAnyMaterial$Pane;Landroid/graphics/RectF;Landroid/graphics/RectF;FLAnyBar$Shape;LAnyBar$Shape;F)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    iget-object v2, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v2, v10}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    if-eqz v11, :cond_1a

    iget-object v2, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v2, v11}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    :cond_1a
    iget-object v2, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    iget v3, v0, LAnyBar;->dp:F

    const/high16 v4, -0x3e800000    # -16.0f

    mul-float v5, v3, v4

    mul-float/2addr v3, v4

    invoke-virtual {v2, v5, v3}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v2, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v2, v4

    iget-object v4, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual/range {p0 .. p0}, LAnyBar;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    sub-int/2addr v4, v2

    invoke-virtual/range {p0 .. p0}, LAnyBar;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, LAnyBar;->tmp:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    sub-int/2addr v5, v3

    if-lez v4, :cond_db

    if-gtz v5, :cond_71

    goto/16 :goto_db

    :cond_71
    neg-int v6, v2

    int-to-float v6, v6

    neg-int v7, v3

    int-to-float v7, v7

    invoke-virtual {v10, v6, v7}, Landroid/graphics/RectF;->offset(FF)V

    if-eqz v11, :cond_7d

    invoke-virtual {v11, v6, v7}, Landroid/graphics/RectF;->offset(FF)V

    :cond_7d
    iget-object v6, v0, LAnyBar;->material:LAnyMaterial;

    iget v6, v6, LAnyMaterial;->dark:F

    const v7, -0xff7701

    const v8, -0xff6e01

    invoke-static {v7, v8, v6}, LAnyGlass;->blend(IIF)I

    move-result v6

    iget-object v7, v13, LAnyBar$Shape;->dye:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    iget-object v8, v14, LAnyBar$Shape;->dye:LAnySpring;

    iget v8, v8, LAnySpring;->x:F

    invoke-virtual {v12, v6, v7, v6, v8}, LAnyMaterial$Pane;->dye(IFIF)V

    int-to-float v15, v2

    int-to-float v9, v3

    const/4 v8, 0x0

    const/16 v16, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p2

    move v3, v4

    move v4, v5

    move v5, v15

    move v6, v9

    move v12, v9

    move/from16 v9, v16

    invoke-virtual/range {v2 .. v9}, LAnyMaterial$Pane;->record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object v2, v0, LAnyBar;->lightA:LAnyMaterial$Light;

    invoke-direct {v0, v13, v2, v15, v12}, LAnyBar;->lit(LAnyBar$Shape;LAnyMaterial$Light;FF)LAnyMaterial$Light;

    move-result-object v9

    iget-object v2, v0, LAnyBar;->lightB:LAnyMaterial$Light;

    invoke-direct {v0, v14, v2, v15, v12}, LAnyBar;->lit(LAnyBar$Shape;LAnyMaterial$Light;FF)LAnyMaterial$Light;

    move-result-object v13

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v3, p8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const v4, 0x461c3c00    # 9999.0f

    const/4 v8, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object v10, v13

    move v11, v14

    invoke-virtual/range {v2 .. v11}, LAnyMaterial$Pane;->set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v15, v12}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v2, v2, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_db
    :goto_db
    return-void
.end method

.method private rect(LAnyBar$Shape;Landroid/graphics/RectF;)V
    .registers 12

    const/high16 v0, 0x40200000    # 2.5f

    iget v1, p0, LAnyBar;->dp:F

    mul-float/2addr v1, v0

    iget-object v0, p0, LAnyBar;->flow:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    mul-float/2addr v1, v0

    iget-object v0, p0, LAnyBar;->pressed:LAnyBar$Shape;

    const/4 v2, 0x0

    if-eq p1, v0, :cond_23

    if-eqz v0, :cond_20

    iget-boolean v3, p0, LAnyBar;->joined:Z

    if-nez v3, :cond_19

    iget v3, p0, LAnyBar;->mains:I

    if-nez v3, :cond_20

    :cond_19
    iget-object v3, p0, LAnyBar;->back:LAnyBar$Shape;

    if-eq p1, v3, :cond_20

    if-eq v0, v3, :cond_20

    goto :goto_23

    :cond_20
    move v0, v2

    move v3, v0

    goto :goto_36

    :cond_23
    :goto_23
    const/high16 v0, 0x40a00000    # 5.0f

    iget v3, p0, LAnyBar;->dp:F

    mul-float/2addr v3, v0

    iget-object v0, p0, LAnyBar;->press:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    iget-object v0, p0, LAnyBar;->pullX:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v3, p0, LAnyBar;->pullY:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    :goto_36
    iget-object v4, p1, LAnyBar$Shape;->seen:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v2, v5, v2

    const v4, 0x3de147ae    # 0.11f

    mul-float/2addr v2, v4

    add-float/2addr v2, v5

    iget-object v4, p1, LAnyBar$Shape;->w:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    mul-float/2addr v4, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float/2addr v4, v1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v7, 0x42300000    # 44.0f

    iget v8, p0, LAnyBar;->dp:F

    mul-float/2addr v8, v7

    mul-float/2addr v8, v2

    div-float/2addr v8, v6

    add-float/2addr v8, v1

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float/2addr v2, v1

    add-float/2addr v4, v2

    const v1, 0x3da3d70a    # 0.08f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float/2addr v2, v1

    sub-float/2addr v8, v2

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p1, LAnyBar$Shape;->x:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    add-float/2addr v2, v0

    sub-float/2addr v2, v4

    iget-object v5, p1, LAnyBar$Shape;->y:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    add-float/2addr v5, v3

    sub-float/2addr v5, v1

    iget-object v6, p1, LAnyBar$Shape;->x:LAnySpring;

    iget v6, v6, LAnySpring;->x:F

    add-float/2addr v6, v0

    add-float/2addr v6, v4

    iget-object p1, p1, LAnyBar$Shape;->y:LAnySpring;

    iget p1, p1, LAnySpring;->x:F

    add-float/2addr p1, v3

    add-float/2addr p1, v1

    invoke-virtual {p2, v2, v5, v6, p1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method static remove(LAnyButton;)V
    .registers 3

    sget-object v0, LAnyBar;->all:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LAnyButton;->since:J

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LAnyButton;->take(Z)V

    invoke-static {}, LAnyBar;->stale()V

    return-void
.end method

.method private settle(LAnyButton;)Z
    .registers 8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, LAnyButton;->born:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_e

    iput-wide v0, p1, LAnyButton;->born:J

    :cond_e
    iget-object v2, p1, LAnyButton;->mark:LAnyButton$Mark;

    if-eqz v2, :cond_2e

    iget-object v2, p1, LAnyButton;->mark:LAnyButton$Mark;

    invoke-virtual {v2}, LAnyButton$Mark;->getWidth()I

    move-result v2

    if-lez v2, :cond_2e

    iget-object v2, p1, LAnyButton;->mark:LAnyButton$Mark;

    invoke-virtual {v2}, LAnyButton$Mark;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2e

    iget v2, p1, LAnyButton;->y:F

    const/high16 v3, 0x43200000    # 160.0f

    iget v4, p0, LAnyBar;->dp:F

    mul-float/2addr v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2e

    goto :goto_39

    :cond_2e
    iget-wide v2, p1, LAnyButton;->born:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v0, v0, v2

    if-gez v0, :cond_39

    const/4 p1, 0x1

    return p1

    :cond_39
    :goto_39
    const/4 v0, 0x0

    iput-boolean v0, p1, LAnyButton;->fresh:Z

    invoke-virtual {p1}, LAnyButton;->show()V

    return v0
.end method

.method static shine(LAnyMaterial$Light;FF)V
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3dcccccd    # 0.1f

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, v1, p2}, LAnyMaterial;->mix(FFF)F

    move-result v0

    mul-float/2addr v0, p1

    iput v0, p0, LAnyMaterial$Light;->all:F

    const v0, 0x3eb33333    # 0.35f

    const v1, 0x40466666    # 3.1f

    invoke-static {v0, v1, p2}, LAnyMaterial;->mix(FFF)F

    move-result p2

    mul-float/2addr p1, p2

    iput p1, p0, LAnyMaterial$Light;->spot:F

    const/high16 p1, 0x42180000    # 38.0f

    iput p1, p0, LAnyMaterial$Light;->reach:F

    return-void
.end method

.method static stale()V
    .registers 1

    sget-object v0, LAnyBar;->last:LAnyBar;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, LAnyBar;->invalidate()V

    :cond_7
    return-void
.end method

.method private step(F)Z
    .registers 7

    const v0, 0x3d4ccccd    # 0.05f

    iget v1, p0, LAnyBar;->dp:F

    mul-float/2addr v1, v0

    iget-object v0, p0, LAnyBar;->back:LAnyBar$Shape;

    invoke-virtual {v0, p1, v1}, LAnyBar$Shape;->step(FF)Z

    move-result v0

    iget-object v2, p0, LAnyBar;->main:LAnyBar$Shape;

    invoke-virtual {v2, p1, v1}, LAnyBar$Shape;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyBar;->end:LAnyBar$Shape;

    invoke-virtual {v2, p1, v1}, LAnyBar$Shape;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyBar;->flow:LAnySpring;

    const v3, 0x3b83126f    # 0.004f

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyBar;->dark:LAnySpring;

    const v4, 0x3c23d70a    # 0.01f

    invoke-virtual {v2, p1, v4}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    iget-object v2, p0, LAnyBar;->press:LAnySpring;

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    iget-object v4, p0, LAnyBar;->glow:LAnySpring;

    invoke-virtual {v4, p1, v3}, LAnySpring;->step(FF)Z

    move-result v4

    or-int/2addr v2, v4

    iget-object v4, p0, LAnyBar;->pullX:LAnySpring;

    invoke-virtual {v4, p1, v1}, LAnySpring;->step(FF)Z

    move-result v4

    or-int/2addr v2, v4

    iget-object v4, p0, LAnyBar;->pullY:LAnySpring;

    invoke-virtual {v4, p1, v1}, LAnySpring;->step(FF)Z

    move-result v1

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    iget-object v1, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_50
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LAnyButton;

    iget-object v2, v2, LAnyButton;->seen:LAnySpring;

    invoke-virtual {v2, p1, v3}, LAnySpring;->step(FF)Z

    move-result v2

    or-int/2addr v0, v2

    goto :goto_50

    :cond_64
    iget-object v1, p0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_6c
    if-ltz v1, :cond_95

    iget-object v4, p0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LAnyButton;

    iget-object v4, v4, LAnyButton;->seen:LAnySpring;

    invoke-virtual {v4, p1, v3}, LAnySpring;->step(FF)Z

    move-result v4

    or-int/2addr v0, v4

    iget-object v4, p0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LAnyButton;

    iget-object v4, v4, LAnyButton;->seen:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    cmpg-float v4, v4, v3

    if-gtz v4, :cond_92

    iget-object v4, p0, LAnyBar;->leaving:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_92
    add-int/lit8 v1, v1, -0x1

    goto :goto_6c

    :cond_95
    if-eqz v0, :cond_9a

    invoke-virtual {p0}, LAnyBar;->invalidate()V

    :cond_9a
    if-nez v0, :cond_ae

    iget-wide v0, p0, LAnyBar;->emptyAt:J

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-eqz p1, :cond_ad

    iget-object p1, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ad

    goto :goto_ae

    :cond_ad
    const/4 v2, 0x0

    :cond_ae
    :goto_ae
    return v2
.end method

.method static step(Ljava/lang/Object;F)Z
    .registers 3

    if-eqz p0, :cond_10

    check-cast p0, LAnyBar;

    iget-object v0, p0, LAnyBar;->going:LAnyBar$Last;

    if-nez v0, :cond_10

    invoke-direct {p0, p1}, LAnyBar;->step(F)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private sync()V
    .registers 11

    invoke-virtual {p0}, LAnyBar;->getWidth()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, LAnyBar;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LAnyButton;

    invoke-direct {p0, v2}, LAnyBar;->find(LAnyButton;)Z

    move-result v5

    if-nez v5, :cond_31

    iget-boolean v6, v2, LAnyButton;->fresh:Z

    if-eqz v6, :cond_31

    invoke-direct {p0, v2}, LAnyBar;->settle(LAnyButton;)Z

    move-result v6

    if-eqz v6, :cond_31

    iget-object v6, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v6}, LAnyGlass;->kick()V

    :cond_31
    if-nez v5, :cond_36

    iput-wide v3, v2, LAnyButton;->since:J

    goto :goto_45

    :cond_36
    iget-wide v6, v2, LAnyButton;->since:J

    cmp-long v3, v6, v3

    if-nez v3, :cond_45

    iget-wide v3, p0, LAnyBar;->count:J

    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    iput-wide v3, p0, LAnyBar;->count:J

    iput-wide v3, v2, LAnyButton;->since:J

    :cond_45
    :goto_45
    invoke-virtual {v2, v5}, LAnyButton;->take(Z)V

    if-eqz v5, :cond_e

    if-eqz v1, :cond_54

    iget-wide v3, v2, LAnyButton;->since:J

    iget-wide v5, v1, LAnyButton;->since:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_e

    :cond_54
    move-object v1, v2

    goto :goto_e

    :cond_56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, LAnyBar;->buried()Z

    move-result v2

    if-eqz v2, :cond_6f

    iget-object v1, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6c

    invoke-direct {p0}, LAnyBar;->goOnTop()V

    :cond_6c
    iput-wide v3, p0, LAnyBar;->emptyAt:J

    goto :goto_d7

    :cond_6f
    if-eqz v1, :cond_b4

    invoke-static {v1}, LAnyBar;->host(LAnyButton;)Landroid/view/View;

    move-result-object v2

    sget-object v5, LAnyBar;->all:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7b
    :goto_7b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LAnyButton;

    iget-wide v7, v6, LAnyButton;->since:J

    cmp-long v7, v7, v3

    if-eqz v7, :cond_7b

    invoke-static {v6}, LAnyBar;->host(LAnyButton;)Landroid/view/View;

    move-result-object v7

    if-ne v7, v2, :cond_7b

    iget v7, v6, LAnyButton;->y:F

    iget v8, v1, LAnyButton;->y:F

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    iget v9, p0, LAnyBar;->dp:F

    mul-float/2addr v9, v8

    cmpg-float v7, v7, v9

    if-gez v7, :cond_7b

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7b

    :cond_a9
    new-instance v1, LAnyBar$2;

    invoke-direct {v1, p0}, LAnyBar$2;-><init>(LAnyBar;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iput-wide v3, p0, LAnyBar;->emptyAt:J

    goto :goto_d7

    :cond_b4
    iget-object v1, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v5, p0, LAnyBar;->emptyAt:J

    cmp-long v3, v5, v3

    if-nez v3, :cond_c8

    iput-wide v1, p0, LAnyBar;->emptyAt:J

    :cond_c8
    iget-wide v3, p0, LAnyBar;->emptyAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x6e

    cmp-long v1, v1, v3

    if-gez v1, :cond_d7

    iget-object v0, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v0}, LAnyGlass;->kick()V

    return-void

    :cond_d7
    :goto_d7
    iget-object v1, p0, LAnyBar;->row:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e3

    invoke-direct {p0, v0}, LAnyBar;->change(Ljava/util/List;)V

    goto :goto_ee

    :cond_e3
    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ee

    invoke-direct {p0}, LAnyBar;->follow()V

    :cond_ee
    :goto_ee
    invoke-direct {p0}, LAnyBar;->look()V

    return-void
.end method

.method static sync(Ljava/lang/Object;)V
    .registers 1

    if-eqz p0, :cond_7

    check-cast p0, LAnyBar;

    invoke-direct {p0}, LAnyBar;->sync()V

    :cond_7
    return-void
.end method

.method private tap()V
    .registers 8

    iget-object v0, p0, LAnyBar;->held:LAnyButton;

    const/4 v1, 0x1

    iput-boolean v1, p0, LAnyBar;->done:Z

    iget-object v2, p0, LAnyBar;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, LAnyBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-eqz v0, :cond_31

    invoke-static {}, LAnyMenu;->leaving()Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_31

    :cond_13
    iget v2, v0, LAnyButton;->kind:I

    if-ne v2, v1, :cond_2e

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, LAnyBar;->tapped:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-eqz v5, :cond_2c

    sub-long v3, v1, v3

    const-wide/16 v5, 0x2bc

    cmp-long v3, v3, v5

    if-gez v3, :cond_2c

    return-void

    :cond_2c
    iput-wide v1, p0, LAnyBar;->tapped:J

    :cond_2e
    invoke-virtual {v0}, LAnyButton;->invoke()Ljava/lang/Object;

    :cond_31
    :goto_31
    return-void
.end method


# virtual methods
.method more()LAnyMenu$Anchor;
    .registers 5

    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyButton;

    iget v2, v1, LAnyButton;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_6

    iget-object v2, v1, LAnyButton;->on:LAnyBar$Shape;

    if-eqz v2, :cond_6

    new-instance v0, LAnyBar$Grip;

    iget-object v1, v1, LAnyButton;->on:LAnyBar$Shape;

    invoke-direct {v0, p0, v1}, LAnyBar$Grip;-><init>(LAnyBar;LAnyBar$Shape;)V

    return-object v0

    :cond_23
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, LAnyBar;->getRootView()Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_e

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    iput-object v0, p0, LAnyBar;->window:Landroid/view/ViewGroup;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, LAnyBar;->row:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, LAnyBar;->going:LAnyBar$Last;

    if-nez v0, :cond_1a

    invoke-direct {p0}, LAnyBar;->goOnTop()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, LAnyBar;->change(Ljava/util/List;)V

    :cond_1a
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {v0}, LAnyGlass;->covered()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, LAnyBar;->going:LAnyBar$Last;

    if-nez v0, :cond_15

    invoke-direct {p0, p1}, LAnyBar;->paint(Landroid/graphics/Canvas;)V

    :cond_15
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-eqz p1, :cond_b8

    if-eq p1, v5, :cond_a5

    const/4 v6, 0x2

    if-eq p1, v6, :cond_20

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1c

    return v5

    :cond_1c
    invoke-direct {p0, v5}, LAnyBar;->letGo(Z)V

    return v5

    :cond_20
    iget-object p1, p0, LAnyBar;->held:LAnyButton;

    if-nez p1, :cond_25

    return v5

    :cond_25
    iput v0, p0, LAnyBar;->fingerX:F

    iput v1, p0, LAnyBar;->fingerY:F

    iget-object p1, p0, LAnyBar;->pullX:LAnySpring;

    iget v6, p0, LAnyBar;->downX:F

    sub-float v6, v0, v6

    invoke-direct {p0, v6}, LAnyBar;->lean(F)F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    invoke-virtual {p1, v6, v7, v4, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->pullY:LAnySpring;

    iget v6, p0, LAnyBar;->downY:F

    sub-float v6, v1, v6

    invoke-direct {p0, v6}, LAnyBar;->lean(F)F

    move-result v6

    invoke-virtual {p1, v6, v7, v4, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->held:LAnyButton;

    iget-object p1, p1, LAnyButton;->on:LAnyBar$Shape;

    iget-object p1, p1, LAnyBar$Shape;->w:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr p1, v6

    const/high16 v6, 0x41c00000    # 24.0f

    iget v7, p0, LAnyBar;->dp:F

    mul-float/2addr v7, v6

    add-float/2addr p1, v7

    iget-object v6, p0, LAnyBar;->held:LAnyButton;

    iget-object v6, v6, LAnyButton;->on:LAnyBar$Shape;

    iget-object v6, v6, LAnyBar$Shape;->x:LAnySpring;

    iget v6, v6, LAnySpring;->to:F

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_7e

    iget-object p1, p0, LAnyBar;->held:LAnyButton;

    iget-object p1, p1, LAnyButton;->on:LAnyBar$Shape;

    iget-object p1, p1, LAnyBar$Shape;->y:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x42480000    # 50.0f

    iget v1, p0, LAnyBar;->dp:F

    mul-float/2addr v1, v0

    cmpg-float p1, p1, v1

    if-gez p1, :cond_7e

    move v2, v5

    :cond_7e
    iget-boolean p1, p0, LAnyBar;->inside:Z

    if-eq v2, p1, :cond_9c

    iput-boolean v2, p0, LAnyBar;->inside:Z

    iget-object p1, p0, LAnyBar;->press:LAnySpring;

    if-eqz v2, :cond_8a

    move v0, v4

    goto :goto_8b

    :cond_8a
    move v0, v3

    :goto_8b
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {p1, v0, v1, v4, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar;->glow:LAnySpring;

    if-eqz v2, :cond_96

    move v0, v4

    goto :goto_97

    :cond_96
    move v0, v3

    :goto_97
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p1, v0, v1, v4, v3}, LAnySpring;->go(FFFF)V

    :cond_9c
    iget-object p1, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    invoke-virtual {p0}, LAnyBar;->invalidate()V

    return v5

    :cond_a5
    iget-object p1, p0, LAnyBar;->held:LAnyButton;

    if-eqz p1, :cond_b4

    iget-boolean p1, p0, LAnyBar;->inside:Z

    if-eqz p1, :cond_b4

    iget-boolean p1, p0, LAnyBar;->done:Z

    if-nez p1, :cond_b4

    invoke-direct {p0}, LAnyBar;->tap()V

    :cond_b4
    invoke-direct {p0, v5}, LAnyBar;->letGo(Z)V

    return v5

    :cond_b8
    invoke-direct {p0, v0, v1}, LAnyBar;->at(FF)LAnyButton;

    move-result-object p1

    if-nez p1, :cond_bf

    return v2

    :cond_bf
    iput-object p1, p0, LAnyBar;->held:LAnyButton;

    iget-object v6, p1, LAnyButton;->on:LAnyBar$Shape;

    iput-object v6, p0, LAnyBar;->pressed:LAnyBar$Shape;

    iput-boolean v5, p0, LAnyBar;->inside:Z

    iput-boolean v2, p0, LAnyBar;->done:Z

    iput v0, p0, LAnyBar;->fingerX:F

    iput v0, p0, LAnyBar;->downX:F

    iput v1, p0, LAnyBar;->fingerY:F

    iput v1, p0, LAnyBar;->downY:F

    iget-object v0, p0, LAnyBar;->press:LAnySpring;

    const/high16 v1, 0x42280000    # 42.0f

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v4, v1, v2, v3}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyBar;->glow:LAnySpring;

    const/high16 v1, 0x42380000    # 46.0f

    invoke-virtual {v0, v4, v1, v4, v3}, LAnySpring;->go(FFFF)V

    new-instance v0, LAnyBar$Grip;

    iget-object v1, p1, LAnyButton;->on:LAnyBar$Shape;

    invoke-direct {v0, p0, v1}, LAnyBar$Grip;-><init>(LAnyBar;LAnyBar$Shape;)V

    invoke-static {v0}, LAnyMenu;->anchor(LAnyMenu$Anchor;)V

    iget p1, p1, LAnyButton;->kind:I

    if-ne p1, v5, :cond_f7

    iget-object p1, p0, LAnyBar;->hold:Ljava/lang/Runnable;

    const-wide/16 v0, 0x8c

    invoke-virtual {p0, p1, v0, v1}, LAnyBar;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_f7
    iget-object p1, p0, LAnyBar;->glass:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v5
.end method
