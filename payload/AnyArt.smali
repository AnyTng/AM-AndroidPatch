.class public final LAnyArt;
.super Ljava/lang/Object;
.source "AnyArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyArt$Change;
    }
.end annotation


# static fields
.field private static running:Landroid/animation/Animator;

.field private static final waiting:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "LAnyArt$Change;",
            ">;"
        }
    .end annotation
.end field

.field private static wasX:F

.field private static wasY:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, LAnyArt;->waiting:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static moved(Landroid/view/View;F)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v1

    sget v2, LAnyArt;->wasX:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v0

    sget v1, LAnyArt;->wasY:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPivotY()F

    move-result v1

    mul-float/2addr v0, v1

    mul-float/2addr v0, v2

    add-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public static moving(Landroid/view/View;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    sput v0, LAnyArt;->wasX:F

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    sput p0, LAnyArt;->wasY:F

    return-void
.end method

.method static rest()V
    .registers 5

    sget-object v0, LAnyArt;->waiting:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyArt$Change;

    if-eqz v2, :cond_19

    iget-object v3, v1, LAnyArt$Change;->by:Lapple/CoverSize;

    iget v4, v1, LAnyArt$Change;->state:I

    iget-boolean v1, v1, LAnyArt$Change;->seeking:Z

    invoke-virtual {v3, v2, v4, v1}, Lapple/CoverSize;->set(Landroid/view/View;IZ)V

    goto :goto_19

    :cond_3d
    return-void
.end method

.method static settle()V
    .registers 2

    sget-object v0, LAnyArt;->running:Landroid/animation/Animator;

    const/4 v1, 0x0

    sput-object v1, LAnyArt;->running:Landroid/animation/Animator;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0}, Landroid/animation/Animator;->end()V

    :cond_10
    return-void
.end method

.method public static settle(Landroid/view/View;)V
    .registers 1

    invoke-static {}, LAnyArt;->settle()V

    invoke-static {p0}, LAnyArt;->moving(Landroid/view/View;)V

    return-void
.end method

.method public static start(Landroid/animation/AnimatorSet;)V
    .registers 1

    sput-object p0, LAnyArt;->running:Landroid/animation/Animator;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public static waits(Lapple/CoverSize;Landroid/view/View;IZ)Z
    .registers 6

    invoke-static {}, LAnyGlass;->travels()Z

    move-result v0

    if-nez v0, :cond_d

    sget-object p0, LAnyArt;->waiting:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return p0

    :cond_d
    new-instance v0, LAnyArt$Change;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnyArt$Change;-><init>(LAnyArt$1;)V

    iput-object p0, v0, LAnyArt$Change;->by:Lapple/CoverSize;

    iput p2, v0, LAnyArt$Change;->state:I

    iput-boolean p3, v0, LAnyArt$Change;->seeking:Z

    sget-object p0, LAnyArt;->waiting:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method
