.class public final LAnyLyrics;
.super Ljava/lang/Object;
.source "AnyLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyLyrics$Line;,
        LAnyLyrics$Curve;
    }
.end annotation


# static fields
.field private static final GAP:F = 0.05f

.field private static final SOFT:[F

.field private static final STEPS:I = 0x10

.field private static final W:F = 11.6f

.field private static final WD:F

.field private static final Z:F = 0.885f

.field private static final moving:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "LAnyLyrics$Curve;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private before:J

.field private final dp:F

.field private final effects:[Landroid/graphics/RenderEffect;

.field private first:I

.field private fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

.field private final fragmentTag:I

.field private free:Z

.field private last:I

.field private list:Landroidx/recyclerview/widget/RecyclerView;

.field private final listId:I

.field private looked:J

.field private song:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_20

    sput-object v0, LAnyLyrics;->SOFT:[F

    const-wide v0, 0x3fcbbf4880000000L    # 0.21677500009536743

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x4139999a    # 11.6f

    mul-float/2addr v0, v1

    sput v0, LAnyLyrics;->WD:F

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, LAnyLyrics;->moving:Ljava/util/WeakHashMap;

    return-void

    :array_20
    .array-data 4
        0x0
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x40800000    # 4.0f
    .end array-data
.end method

.method constructor <init>(Landroid/view/View;F)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x11

    new-array v0, v0, [Landroid/graphics/RenderEffect;

    iput-object v0, p0, LAnyLyrics;->effects:[Landroid/graphics/RenderEffect;

    iput p2, p0, LAnyLyrics;->dp:F

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "lyrics_main_content"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, LAnyLyrics;->listId:I

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "fragment_container_view_tag"

    invoke-virtual {p1, v0, v2, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, LAnyLyrics;->fragmentTag:I

    return-void
.end method

.method static synthetic access$100()F
    .registers 1

    sget v0, LAnyLyrics;->WD:F

    return v0
.end method

.method private effect(I)Landroid/graphics/RenderEffect;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, LAnyLyrics;->effects:[Landroid/graphics/RenderEffect;

    aget-object v0, v0, p1

    if-nez v0, :cond_31

    sget-object v0, LAnyLyrics;->SOFT:[F

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    iget v1, p0, LAnyLyrics;->dp:F

    mul-float/2addr v0, v1

    int-to-float v1, p1

    mul-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    const v1, 0x3f13cd36

    div-float/2addr v0, v1

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, LAnyLyrics;->effects:[Landroid/graphics/RenderEffect;

    sget-object v2, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    aput-object v0, v1, p1

    :cond_31
    iget-object v0, p0, LAnyLyrics;->effects:[Landroid/graphics/RenderEffect;

    aget-object p1, v0, p1

    return-object p1
.end method

.method private find(Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1}, LAnyLyrics;->shown(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    iput-object p1, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    iput-object v0, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    if-nez p1, :cond_c

    return-void

    :cond_c
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_10
    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_2b

    move-object v1, p1

    check-cast v1, Landroid/view/View;

    iget v2, p0, LAnyLyrics;->fragmentTag:I

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    if-eqz v2, :cond_26

    check-cast v1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iput-object v1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    goto :goto_2b

    :cond_26
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_10

    :cond_2b
    :goto_2b
    iget-object p1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    if-nez p1, :cond_32

    iput-object v0, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    return-void

    :cond_32
    iget-object p1, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setClipChildren(Z)V

    return-void
.end method

.method private shown(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget v2, p0, LAnyLyrics;->listId:I

    if-ne v0, v2, :cond_17

    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_17

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    return-object p1

    :cond_17
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_1c

    return-object v1

    :cond_1c
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_24
    if-ltz v0, :cond_34

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2}, LAnyLyrics;->shown(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v2

    if-eqz v2, :cond_31

    return-object v2

    :cond_31
    add-int/lit8 v0, v0, -0x1

    goto :goto_24

    :cond_34
    return-object v1
.end method

.method public static spring(Landroid/view/ViewPropertyAnimator;Lapple/ViewHolder;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewPropertyAnimator;",
            "Lapple/ViewHolder;",
            "Ljava/util/ArrayList<",
            "*>;)V"
        }
    .end annotation

    :try_start_0
    iget-object v0, p1, Lapple/ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_b

    return-void

    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Lapple/Adapter;

    move-result-object v1

    invoke-static {v1}, LAnyLyrics;->timed(Lapple/Adapter;)Z

    move-result v1

    if-nez v1, :cond_1c

    return-void

    :cond_1c
    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2b

    return-void

    :cond_2b
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_31
    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lapple/LineMove;

    iget-object v6, v6, Lapple/LineMove;->holder:Lapple/ViewHolder;

    if-ne v6, p1, :cond_31

    check-cast v5, Lapple/LineMove;

    iget v4, v5, Lapple/LineMove;->fromY:I

    goto :goto_31

    :cond_47
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4b
    :goto_4b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapple/LineMove;

    iget v2, p2, Lapple/LineMove;->fromY:I

    if-ge v2, v4, :cond_4b

    iget v2, p2, Lapple/LineMove;->fromY:I

    iget-object p2, p2, Lapple/LineMove;->holder:Lapple/ViewHolder;

    iget-object p2, p2, Lapple/ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    add-int/2addr v2, p2

    if-lez v2, :cond_4b

    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    :cond_6b
    new-instance p1, LAnyLyrics$Curve;

    const/16 p2, 0xc

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-float p2, p2

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr p2, v2

    sget-object v2, LAnyLyrics;->moving:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LAnyLyrics$Curve;

    invoke-direct {p1, v1, p2, v3}, LAnyLyrics$Curve;-><init>(FFLAnyLyrics$Curve;)V

    invoke-virtual {v2, v0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    iget p1, p1, LAnyLyrics$Curve;->length:F

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    :try_end_9b
    .catchall {:try_start_0 .. :try_end_9b} :catchall_9c

    goto :goto_a4

    :catchall_9c
    move-exception p0

    const-string p1, "AnyGlass"

    const-string p2, "lyrics"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_a4
    return-void
.end method

.method private static timed(Lapple/Adapter;)Z
    .registers 2

    instance-of v0, p0, Lapple/LineLyrics;

    if-nez v0, :cond_b

    instance-of p0, p0, Lapple/WordLyrics;

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method


# virtual methods
.method sync(Landroid/view/View;)V
    .registers 15

    iget v0, p0, LAnyLyrics;->listId:I

    if-eqz v0, :cond_162

    iget v0, p0, LAnyLyrics;->fragmentTag:I

    if-nez v0, :cond_a

    goto/16 :goto_162

    :cond_a
    iget-object v0, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->isShown()Z

    move-result v0

    if-nez v0, :cond_35

    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, LAnyLyrics;->looked:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x96

    cmp-long v2, v2, v4

    if-gez v2, :cond_2b

    return-void

    :cond_2b
    iput-wide v0, p0, LAnyLyrics;->looked:J

    invoke-direct {p0, p1}, LAnyLyrics;->find(Landroid/view/View;)V

    iget-object p1, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_35

    return-void

    :cond_35
    iget-object p1, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Lapple/Adapter;

    move-result-object p1

    invoke-static {p1}, LAnyLyrics;->timed(Lapple/Adapter;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4e

    const-string v0, "AnySharp"

    const/4 v3, 0x3

    invoke-static {v0, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_4e

    move v0, v1

    goto :goto_4f

    :cond_4e
    move v0, v2

    :goto_4f
    instance-of v3, p1, Lapple/LineLyrics;

    if-eqz v3, :cond_58

    check-cast p1, Lapple/LineLyrics;

    iget-boolean p1, p1, Lapple/LineLyrics;->following:Z

    goto :goto_65

    :cond_58
    instance-of v3, p1, Lapple/WordLyrics;

    if-eqz v3, :cond_64

    check-cast p1, Lapple/WordLyrics;

    iget-boolean p1, p1, Lapple/WordLyrics;->following:Z

    if-eqz p1, :cond_64

    move p1, v1

    goto :goto_65

    :cond_64
    move p1, v2

    :goto_65
    iget-object v3, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v3

    if-ne v3, v1, :cond_70

    iput-boolean v1, p0, LAnyLyrics;->free:Z

    goto :goto_74

    :cond_70
    if-eqz p1, :cond_74

    iput-boolean v2, p0, LAnyLyrics;->free:Z

    :cond_74
    :goto_74
    iget-object p1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iget-object p1, p1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;->song:Ljava/lang/Object;

    iget-object v3, p0, LAnyLyrics;->song:Ljava/lang/Object;

    if-eq p1, v3, :cond_88

    iget-object p1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iget-object p1, p1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;->song:Ljava/lang/Object;

    iput-object p1, p0, LAnyLyrics;->song:Ljava/lang/Object;

    iput v2, p0, LAnyLyrics;->last:I

    iput v2, p0, LAnyLyrics;->first:I

    iput-boolean v2, p0, LAnyLyrics;->free:Z

    :cond_88
    iget-object p1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iget p1, p1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;->firstLine:I

    if-ltz p1, :cond_9e

    iget-object p1, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iget p1, p1, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;->firstLine:I

    iput p1, p0, LAnyLyrics;->first:I

    iget-object v3, p0, LAnyLyrics;->fragment:Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;

    iget v3, v3, Lcom/apple/android/music/player/fragment/PlayerLyricsViewFragment;->lastLine:I

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, LAnyLyrics;->last:I

    :cond_9e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-wide v5, p0, LAnyLyrics;->before:J

    sub-long v5, v3, v5

    long-to-float p1, v5

    const v5, 0x4e6e6b28    # 1.0E9f

    div-float/2addr p1, v5

    iput-wide v3, p0, LAnyLyrics;->before:J

    const v3, 0x3dcccccd    # 0.1f

    cmpl-float v3, p1, v3

    if-lez v3, :cond_b7

    const p1, 0x3c83126f    # 0.016f

    :cond_b7
    iget-object v3, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v1

    move v4, v2

    :goto_bf
    if-ltz v3, :cond_15b

    iget-object v5, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    iget v6, p0, LAnyLyrics;->listId:I

    invoke-virtual {v5, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LAnyLyrics$Line;

    if-nez v6, :cond_dd

    iget v6, p0, LAnyLyrics;->listId:I

    new-instance v7, LAnyLyrics$Line;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, LAnyLyrics$Line;-><init>(LAnyLyrics$1;)V

    invoke-virtual {v5, v6, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move-object v6, v7

    :cond_dd
    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView;->getChildPosition(Landroid/view/View;)I

    move-result v7

    if-ltz v7, :cond_124

    iget v8, p0, LAnyLyrics;->first:I

    if-ge v7, v8, :cond_e9

    sub-int/2addr v8, v7

    goto :goto_f1

    :cond_e9
    iget v8, p0, LAnyLyrics;->last:I

    if-le v7, v8, :cond_f0

    sub-int v8, v7, v8

    goto :goto_f1

    :cond_f0
    move v8, v2

    :goto_f1
    iget-boolean v9, p0, LAnyLyrics;->free:Z

    const/4 v10, 0x0

    if-nez v9, :cond_104

    if-nez v0, :cond_f9

    goto :goto_104

    :cond_f9
    sget-object v9, LAnyLyrics;->SOFT:[F

    array-length v11, v9

    sub-int/2addr v11, v1

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    aget v8, v9, v8

    goto :goto_105

    :cond_104
    :goto_104
    move v8, v10

    :goto_105
    iget v9, v6, LAnyLyrics$Line;->at:I

    if-ltz v9, :cond_11d

    iget v9, v6, LAnyLyrics$Line;->at:I

    sub-int/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v9, v1, :cond_113

    goto :goto_11d

    :cond_113
    iget-object v9, v6, LAnyLyrics$Line;->blur:LAnySpring;

    const/high16 v11, 0x41e00000    # 28.0f

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v9, v8, v11, v12, v10}, LAnySpring;->go(FFFF)V

    goto :goto_122

    :cond_11d
    :goto_11d
    iget-object v9, v6, LAnyLyrics$Line;->blur:LAnySpring;

    invoke-virtual {v9, v8}, LAnySpring;->snap(F)V

    :goto_122
    iput v7, v6, LAnyLyrics$Line;->at:I

    :cond_124
    iget-object v7, v6, LAnyLyrics$Line;->blur:LAnySpring;

    const v8, 0x3ca3d70a    # 0.02f

    invoke-virtual {v7, p1, v8}, LAnySpring;->step(FF)Z

    move-result v7

    or-int/2addr v4, v7

    iget-object v7, v6, LAnyLyrics$Line;->blur:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    sget-object v8, LAnyLyrics;->SOFT:[F

    array-length v9, v8

    sub-int/2addr v9, v1

    aget v8, v8, v9

    div-float/2addr v7, v8

    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0x10

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v8, v6, LAnyLyrics$Line;->step:I

    if-eq v7, v8, :cond_157

    iput v7, v6, LAnyLyrics$Line;->step:I

    invoke-direct {p0, v7}, LAnyLyrics;->effect(I)Landroid/graphics/RenderEffect;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    :cond_157
    add-int/lit8 v3, v3, -0x1

    goto/16 :goto_bf

    :cond_15b
    if-eqz v4, :cond_162

    iget-object p1, p0, LAnyLyrics;->list:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->postInvalidateOnAnimation()V

    :cond_162
    :goto_162
    return-void
.end method
