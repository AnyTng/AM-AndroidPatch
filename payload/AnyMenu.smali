.class public final LAnyMenu;
.super Landroid/app/Dialog;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyMenu$Below;,
        LAnyMenu$Anchor;,
        LAnyMenu$Stage;,
        LAnyMenu$Choice;,
        LAnyMenu$Rows;,
        LAnyMenu$Tick;,
        LAnyMenu$Card;,
        LAnyMenu$Item;,
        LAnyMenu$Stroke;,
        LAnyMenu$Arrow;
    }
.end annotation


# static fields
.field private static final ALBUM:Ljava/lang/String; = "ANY_ALBUM"

.field private static final BUTTONS:[Ljava/lang/String;

.field private static final BUTTON_WORDS:[Ljava/lang/String;

.field private static final CARD_GAP:F = 18.0f

.field private static final EDGE:F = 12.0f

.field private static final FOLD:J = 0xf0L

.field private static final GIVEN:I = 0x4

.field private static final GROUPS:[[Ljava/lang/String;

.field private static final LARGEST_BUTTON:F = 72.0f

.field private static final LATEST:F = 0.06f

.field private static final NEAR:F = 8.0f

.field private static final NESTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PATIENCE:J = 0x4b0L

.field private static final RED:[Ljava/lang/String;

.field private static final ROW:F = 44.0f

.field private static final SHADOW:F = 48.0f

.field private static final SHORT:[[Ljava/lang/String;

.field private static final STALE:J = 0x1388L

.field private static final TAG:Ljava/lang/String; = "AnyMenu"

.field private static final TOP:[[Ljava/lang/String;

.field private static final WIDTH:F = 254.0f

.field private static down:Z

.field private static downAt:J

.field private static downX:F

.field private static downY:F

.field private static heldLong:Z

.field private static leaving:J

.field private static open:LAnyMenu;

.field private static under:LAnyMenu$Anchor;

.field private static upAt:J

.field private static window:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final above:LAnyMenu;

.field private final anchor:LAnyMenu$Anchor;

.field private back:Z

.field private below:LAnyMenu$Below;

.field private final button:Landroid/view/View;

.field private final choreographer:Landroid/view/Choreographer;

.field private chosen:Landroid/view/View;

.field private closing:Z

.field private final dp:F

.field private final drop:LAnyDrop;

.field private final flash:F

.field private given:I

.field private gone:Z

.field private held:Z

.field private final hold:LAnyHold;

.field private final icon:Landroid/graphics/Picture;

.field private final iconAlpha:F

.field private final iconX:F

.field private final iconY:F

.field private inner:LAnyMenu;

.field private last:J

.field private lift:LAnyLift;

.field private final lifts:Z

.field private final look:Ljava/lang/Runnable;

.field private final material:LAnyMaterial;

.field private moves:Z

.field private nest:LAnyNest;

.field private nests:Z

.field private final night:Z

.field private old:LAnyMenu;

.field private final page:Landroid/graphics/RenderNode;

.field private paused:Z

.field private final root:Landroid/view/View;

.field private running:Z

.field private sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

.field private volatile shows:Z

.field private final stage:LAnyMenu$Stage;

.field private started:Z

.field private waited:F

.field private final watch:Landroid/view/ViewTreeObserver$OnPreDrawListener;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "action_overflow_image"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "menu_action_button"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "list_menu_icon"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "more"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, LAnyMenu;->BUTTONS:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "more_button"

    aput-object v2, v1, v3

    const-string v2, "more_options"

    aput-object v2, v1, v4

    const-string v2, "sort_options"

    aput-object v2, v1, v5

    const-string v2, "abc_action_menu_overflow_description"

    aput-object v2, v1, v6

    sput-object v1, LAnyMenu;->BUTTON_WORDS:[Ljava/lang/String;

    new-array v1, v6, [[Ljava/lang/String;

    new-array v2, v0, [Ljava/lang/String;

    const-string v7, "ADD_TO_LIBRARY"

    aput-object v7, v2, v3

    const-string v8, "DOWNLOAD"

    aput-object v8, v2, v4

    const-string v9, "REMOVE_DOWNLOAD"

    aput-object v9, v2, v5

    const-string v10, "PLAY_MORE_LIKE_THIS"

    aput-object v10, v2, v6

    aput-object v2, v1, v3

    new-array v2, v0, [Ljava/lang/String;

    const-string v11, "FAVORITE_ITEM"

    aput-object v11, v2, v3

    const-string v12, "UNDO_FAVORITE_ITEM"

    aput-object v12, v2, v4

    const-string v13, "LOVE"

    aput-object v13, v2, v5

    const-string v14, "PLAY_LESS_LIKE_THIS"

    aput-object v14, v2, v6

    aput-object v2, v1, v4

    const/16 v2, 0xf

    new-array v2, v2, [Ljava/lang/String;

    const-string v15, "SHARE_SONG"

    aput-object v15, v2, v3

    const-string v15, "SHARE_ALBUM"

    aput-object v15, v2, v4

    const-string v15, "SHARE_PLAYLIST"

    aput-object v15, v2, v5

    const-string v15, "SHARE_ARTIST"

    aput-object v15, v2, v6

    const-string v15, "SHARE_VIDEO"

    aput-object v15, v2, v0

    const-string v15, "SHARE_STATION"

    const/4 v0, 0x5

    aput-object v15, v2, v0

    const-string v15, "SHARE_CURATOR"

    const/16 v16, 0x6

    aput-object v15, v2, v16

    const-string v15, "SHARE_EDITOR"

    const/4 v0, 0x7

    aput-object v15, v2, v0

    const-string v15, "SHARE_EPISODE"

    const/16 v0, 0x8

    aput-object v15, v2, v0

    const-string v15, "SHARE_MOVIE"

    const/16 v6, 0x9

    aput-object v15, v2, v6

    const/16 v15, 0xa

    const-string v17, "SHARE_SHOW"

    aput-object v17, v2, v15

    const/16 v15, 0xb

    const-string v17, "SHARE_SEASON"

    aput-object v17, v2, v15

    const/16 v15, 0xc

    const-string v17, "SHARE_PROFILE"

    aput-object v17, v2, v15

    const/16 v15, 0xd

    const-string v17, "SHARE_RECORDL_LABEL"

    aput-object v17, v2, v15

    const/16 v15, 0xe

    const-string v17, "SHARE_CONCERT"

    aput-object v17, v2, v15

    aput-object v2, v1, v5

    sput-object v1, LAnyMenu;->TOP:[[Ljava/lang/String;

    new-array v1, v0, [[Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/String;

    const-string v6, "PIN_*"

    aput-object v6, v2, v3

    const-string v6, "UNPIN_*"

    aput-object v6, v2, v4

    const-string v6, "ADD_TO_PLAYLIST"

    aput-object v6, v2, v5

    const/4 v6, 0x3

    aput-object v7, v2, v6

    const/4 v6, 0x4

    aput-object v8, v2, v6

    const/4 v8, 0x5

    aput-object v9, v2, v8

    aput-object v11, v2, v16

    const/4 v8, 0x7

    aput-object v12, v2, v8

    aput-object v13, v2, v0

    aput-object v2, v1, v3

    new-array v2, v6, [Ljava/lang/String;

    const-string v6, "EDIT_*"

    aput-object v6, v2, v3

    const-string v6, "START_COLLABORATION"

    aput-object v6, v2, v4

    const-string v6, "MANAGE_COLLABORATION"

    aput-object v6, v2, v5

    const-string v6, "SORT_PLAYLIST"

    const/4 v8, 0x3

    aput-object v6, v2, v8

    aput-object v2, v1, v4

    new-array v2, v5, [Ljava/lang/String;

    const-string v8, "PLAY_NEXT"

    aput-object v8, v2, v3

    const-string v8, "ADD_TO_QUEUE"

    aput-object v8, v2, v4

    aput-object v2, v1, v5

    new-array v2, v5, [Ljava/lang/String;

    const-string v8, "CREATE_STATION"

    aput-object v8, v2, v3

    const-string v8, "PLAY_ARTIST_STATION_CONCERT"

    aput-object v8, v2, v4

    const/4 v8, 0x3

    aput-object v2, v1, v8

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "ANY_ALBUM"

    aput-object v2, v0, v3

    const-string v2, "SHOW_ARTIST"

    aput-object v2, v0, v4

    const-string v2, "GO_TO_ARTIST_CONCERT"

    aput-object v2, v0, v5

    const-string v2, "VIEW_SONG_CREDITS"

    aput-object v2, v0, v8

    const-string v2, "SHARE_LYRICS"

    const/4 v8, 0x4

    aput-object v2, v0, v8

    const-string v2, "LOAD_AND_SHARE_LYRICS"

    const/4 v11, 0x5

    aput-object v2, v0, v11

    const-string v2, "OPEN_IN_CLASSICAL_ROOM"

    aput-object v2, v0, v16

    const-string v2, "LIVE_STATION_VIEW_SCHEDULE"

    const/4 v11, 0x7

    aput-object v2, v0, v11

    aput-object v0, v1, v8

    new-array v0, v11, [Ljava/lang/String;

    const-string v2, "SHOW_TRANSLATION"

    aput-object v2, v0, v3

    const-string v2, "HIDE_TRANSLATION"

    aput-object v2, v0, v4

    const-string v2, "SHOW_PRONUNCIATION"

    aput-object v2, v0, v5

    const-string v2, "HIDE_PRONUNCIATION"

    const/4 v11, 0x3

    aput-object v2, v0, v11

    const-string v2, "SHOW_ORIGINAL"

    aput-object v2, v0, v8

    const-string v2, "HIDE_ORIGINAL"

    const/4 v8, 0x5

    aput-object v2, v0, v8

    const-string v2, "SLEEP_TIMER"

    aput-object v2, v0, v16

    aput-object v0, v1, v8

    const/4 v0, 0x7

    new-array v11, v0, [Ljava/lang/String;

    const-string v0, "SUGGEST_LESS"

    aput-object v0, v11, v3

    const-string v0, "UNDO_SUGGEST_LESS"

    aput-object v0, v11, v4

    const-string v0, "DISLIKE"

    aput-object v0, v11, v5

    const/4 v0, 0x3

    aput-object v10, v11, v0

    const/4 v0, 0x4

    aput-object v14, v11, v0

    const-string v10, "REPORT_*"

    aput-object v10, v11, v8

    const-string v8, "QUERY_CONTEXT_REPORT_A_CONCERN"

    aput-object v8, v11, v16

    aput-object v11, v1, v16

    new-array v8, v0, [Ljava/lang/String;

    const-string v0, "UNFOLLOW_PROFILE"

    aput-object v0, v8, v3

    const-string v0, "REMOVE*"

    aput-object v0, v8, v4

    const-string v0, "BLOCK"

    aput-object v0, v8, v5

    const-string v10, "DELETE_FROM_LIBRARY"

    const/4 v11, 0x3

    aput-object v10, v8, v11

    const/4 v13, 0x7

    aput-object v8, v1, v13

    sput-object v1, LAnyMenu;->GROUPS:[[Ljava/lang/String;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    aput-object v10, v1, v3

    const-string v8, "REMOVE"

    aput-object v8, v1, v4

    const-string v8, "REMOVE_FROM_PLAYLIST"

    aput-object v8, v1, v5

    const-string v8, "REMOVE_USER"

    aput-object v8, v1, v11

    const/4 v8, 0x4

    aput-object v0, v1, v8

    sput-object v1, LAnyMenu;->RED:[Ljava/lang/String;

    new-array v0, v8, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    aput-object v12, v1, v3

    const-string v8, "undo"

    aput-object v8, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    aput-object v7, v1, v3

    const-string v7, "headers_add"

    aput-object v7, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    aput-object v9, v1, v3

    const-string v7, "remove_from_this_playlist"

    aput-object v7, v1, v4

    aput-object v1, v0, v5

    new-array v1, v5, [Ljava/lang/String;

    const-string v7, "SHARE_*"

    aput-object v7, v1, v3

    const-string v7, "share"

    aput-object v7, v1, v4

    const/4 v7, 0x3

    aput-object v1, v0, v7

    sput-object v0, LAnyMenu;->SHORT:[[Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/String;

    aput-object v2, v0, v3

    aput-object v6, v0, v4

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LAnyMenu;->NESTS:Ljava/util/List;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;LAnyMenu$Anchor;LAnyMenu;)V
    .registers 16

    if-nez p2, :cond_5

    const p2, 0x1030010

    :cond_5
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance p2, Landroid/graphics/RenderNode;

    const-string v0, "menu page"

    invoke-direct {p2, v0}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, LAnyMenu;->page:Landroid/graphics/RenderNode;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, LAnyMenu;->choreographer:Landroid/view/Choreographer;

    new-instance v0, LAnyMenu$1;

    invoke-direct {v0, p0}, LAnyMenu$1;-><init>(LAnyMenu;)V

    iput-object v0, p0, LAnyMenu;->watch:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    new-instance v0, LAnyMenu$2;

    invoke-direct {v0, p0}, LAnyMenu$2;-><init>(LAnyMenu;)V

    iput-object v0, p0, LAnyMenu;->look:Ljava/lang/Runnable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object p3, p0, LAnyMenu;->root:Landroid/view/View;

    iput-object p6, p0, LAnyMenu;->above:LAnyMenu;

    const/4 v1, 0x0

    if-nez p6, :cond_32

    move-object v2, v1

    goto :goto_37

    :cond_32
    new-instance v2, LAnyNest;

    invoke-direct {v2}, LAnyNest;-><init>()V

    :goto_37
    iput-object v2, p0, LAnyMenu;->nest:LAnyNest;

    iput-object p5, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-nez p6, :cond_4a

    sget-object v2, LAnyMenu;->open:LAnyMenu;

    if-eqz v2, :cond_4a

    iget-boolean v3, v2, LAnyMenu;->closing:Z

    if-eqz v3, :cond_4a

    iget-boolean v3, v2, LAnyMenu;->gone:Z

    if-nez v3, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v2, v1

    :goto_4b
    iput-object v2, p0, LAnyMenu;->old:LAnyMenu;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    iput v2, p0, LAnyMenu;->dp:F

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p6, :cond_60

    iget-boolean v0, p6, LAnyMenu;->night:Z

    goto :goto_89

    :cond_60
    if-eqz p5, :cond_67

    invoke-virtual {p5}, LAnyMenu$Anchor;->night()Z

    move-result v0

    goto :goto_89

    :cond_67
    if-eqz v3, :cond_7a

    iget-object v6, v3, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {p3}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v7

    if-ne v6, v7, :cond_7a

    invoke-virtual {v3}, LAnyGlass;->night()Z

    move-result v0

    goto :goto_89

    :cond_7a
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v3, 0x20

    if-ne v0, v3, :cond_88

    move v0, v4

    goto :goto_89

    :cond_88
    move v0, v5

    :goto_89
    iput-boolean v0, p0, LAnyMenu;->night:Z

    new-instance v3, LAnyDrop;

    invoke-direct {v3, v2}, LAnyDrop;-><init>(F)V

    iput-object v3, p0, LAnyMenu;->drop:LAnyDrop;

    new-instance v6, LAnyMaterial;

    invoke-direct {v6, p2, v2}, LAnyMaterial;-><init>(Landroid/graphics/RenderNode;F)V

    iput-object v6, p0, LAnyMenu;->material:LAnyMaterial;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-eqz v0, :cond_a0

    move v8, p2

    goto :goto_a1

    :cond_a0
    move v8, v7

    :goto_a1
    iput v8, v6, LAnyMaterial;->dark:F

    if-eqz v0, :cond_a8

    const/high16 v0, -0x1000000

    goto :goto_a9

    :cond_a8
    const/4 v0, -0x1

    :goto_a9
    iput v0, v6, LAnyMaterial;->backdrop:I

    if-nez p5, :cond_ae

    goto :goto_b2

    :cond_ae
    invoke-virtual {p5}, LAnyMenu$Anchor;->glow()F

    move-result v7

    :goto_b2
    iput v7, p0, LAnyMenu;->flash:F

    if-nez p5, :cond_c6

    if-eqz p6, :cond_b9

    goto :goto_c6

    :cond_b9
    if-eqz p4, :cond_bd

    move-object p3, p4

    goto :goto_c7

    :cond_bd
    sget v0, LAnyMenu;->downX:F

    sget v6, LAnyMenu;->downY:F

    invoke-static {p3, v0, v6}, LAnyMenu;->under(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p3

    goto :goto_c7

    :cond_c6
    :goto_c6
    move-object p3, v1

    :goto_c7
    const/high16 v0, 0x42900000    # 72.0f

    mul-float/2addr v2, v0

    if-eqz p3, :cond_e5

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_e4

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_e4

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v0

    if-nez v0, :cond_e5

    :cond_e4
    move-object p3, v1

    :cond_e5
    iput-object p3, p0, LAnyMenu;->button:Landroid/view/View;

    if-nez p3, :cond_101

    if-eqz p5, :cond_ee

    iget v0, p5, LAnyMenu$Anchor;->x:F

    goto :goto_f0

    :cond_ee
    sget v0, LAnyMenu;->downX:F

    :goto_f0
    iput v0, p0, LAnyMenu;->iconX:F

    if-eqz p5, :cond_f7

    iget v0, p5, LAnyMenu$Anchor;->y:F

    goto :goto_f9

    :cond_f7
    sget v0, LAnyMenu;->downY:F

    :goto_f9
    iput v0, p0, LAnyMenu;->iconY:F

    iput-object v1, p0, LAnyMenu;->icon:Landroid/graphics/Picture;

    iput p2, p0, LAnyMenu;->iconAlpha:F

    goto/16 :goto_183

    :cond_101
    const/4 p2, 0x2

    new-array p2, p2, [I

    invoke-virtual {p3, p2}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, p2, v5

    invoke-virtual {p3}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p3}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    sub-int/2addr v2, v6

    invoke-virtual {p3}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    sub-int/2addr v2, v6

    int-to-float v2, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v2, v6

    add-float/2addr v0, v2

    iput v0, p0, LAnyMenu;->iconX:F

    aget v0, p2, v4

    invoke-virtual {p3}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {p3}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    sub-int/2addr v2, v7

    invoke-virtual {p3}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    sub-int/2addr v2, v7

    int-to-float v2, v2

    div-float/2addr v2, v6

    add-float/2addr v0, v2

    iput v0, p0, LAnyMenu;->iconY:F

    iget-object v0, p0, LAnyMenu;->old:LAnyMenu;

    if-eqz v0, :cond_14a

    iget-object v2, v0, LAnyMenu;->button:Landroid/view/View;

    if-ne v2, p3, :cond_14a

    iget v0, v0, LAnyMenu;->iconAlpha:F

    goto :goto_14e

    :cond_14a
    invoke-virtual {p3}, Landroid/view/View;->getAlpha()F

    move-result v0

    :goto_14e
    iput v0, p0, LAnyMenu;->iconAlpha:F

    invoke-static {p3}, LAnyMenu;->hush(Landroid/view/View;)V

    invoke-virtual {p3}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    new-instance v0, Landroid/graphics/Picture;

    invoke-direct {v0}, Landroid/graphics/Picture;-><init>()V

    iput-object v0, p0, LAnyMenu;->icon:Landroid/graphics/Picture;

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v2

    aget v6, p2, v5

    neg-int v6, v6

    int-to-float v6, v6

    aget v7, p2, v4

    neg-int v7, v7

    int-to-float v7, v7

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    aget v6, p2, v5

    int-to-float v6, v6

    aget p2, p2, v4

    int-to-float p2, p2

    invoke-virtual {v2, v6, p2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p3, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/graphics/Picture;->endRecording()V

    :goto_183
    if-nez p5, :cond_18f

    if-nez p4, :cond_18f

    invoke-static {p3}, LAnyMenu;->inBar(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_18f

    move p2, v4

    goto :goto_190

    :cond_18f
    move p2, v5

    :goto_190
    iput-boolean p2, v3, LAnyDrop;->plain:Z

    if-eqz p5, :cond_196

    move p2, v4

    goto :goto_197

    :cond_196
    move p2, v5

    :goto_197
    iput-boolean p2, v3, LAnyDrop;->glazed:Z

    if-nez p6, :cond_1b6

    if-nez p5, :cond_1b6

    if-nez p3, :cond_1b6

    sget-boolean p2, LAnyMenu;->down:Z

    if-nez p2, :cond_1b4

    sget-boolean p2, LAnyMenu;->heldLong:Z

    if-eqz p2, :cond_1b6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    sget-wide v2, LAnyMenu;->upAt:J

    sub-long/2addr p2, v2

    const-wide/16 v2, 0x1388

    cmp-long p2, p2, v2

    if-gez p2, :cond_1b6

    :cond_1b4
    move p2, v4

    goto :goto_1b7

    :cond_1b6
    move p2, v5

    :goto_1b7
    iput-boolean p2, p0, LAnyMenu;->lifts:Z

    if-eqz p2, :cond_1bf

    invoke-direct {p0}, LAnyMenu;->taken()LAnyHold;

    move-result-object v1

    :cond_1bf
    iput-object v1, p0, LAnyMenu;->hold:LAnyHold;

    new-instance p2, LAnyMenu$Stage;

    invoke-direct {p2, p0, p1}, LAnyMenu$Stage;-><init>(LAnyMenu;Landroid/content/Context;)V

    iput-object p2, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    if-nez p6, :cond_1d1

    sget-boolean p1, LAnyMenu;->down:Z

    if-eqz p1, :cond_1d1

    if-nez p4, :cond_1d1

    goto :goto_1d2

    :cond_1d1
    move v4, v5

    :goto_1d2
    iput-boolean v4, p0, LAnyMenu;->held:Z

    if-nez p6, :cond_1d8

    sput-object p0, LAnyMenu;->open:LAnyMenu;

    :cond_1d8
    return-void
.end method

.method private static able()Z
    .registers 5

    sget-object v0, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_39

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-virtual {v0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, LAnyMenu;->downAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-gez v1, :cond_39

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v1, 0x258

    if-ge v0, v1, :cond_39

    const/4 v0, 0x1

    goto :goto_3a

    :cond_39
    const/4 v0, 0x0

    :goto_3a
    return v0
.end method

.method static synthetic access$000(LAnyMenu;)LAnyMenu$Stage;
    .registers 1

    iget-object p0, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    return-object p0
.end method

.method static synthetic access$100(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->closing:Z

    return p0
.end method

.method static synthetic access$1100(LAnyMenu;)LAnyMaterial;
    .registers 1

    iget-object p0, p0, LAnyMenu;->material:LAnyMaterial;

    return-object p0
.end method

.method static synthetic access$1200(LAnyMenu;)I
    .registers 1

    invoke-direct {p0}, LAnyMenu;->ink()I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->night:Z

    return p0
.end method

.method static synthetic access$1400(LAnyMenu;)F
    .registers 1

    iget p0, p0, LAnyMenu;->dp:F

    return p0
.end method

.method static synthetic access$1500(LAnyMenu;)LAnyNest;
    .registers 1

    iget-object p0, p0, LAnyMenu;->nest:LAnyNest;

    return-object p0
.end method

.method static synthetic access$1600(LAnyMenu;)LAnyMenu;
    .registers 1

    iget-object p0, p0, LAnyMenu;->above:LAnyMenu;

    return-object p0
.end method

.method static synthetic access$1700(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->lifts:Z

    return p0
.end method

.method static synthetic access$1800(LAnyMenu;)LAnyLift;
    .registers 1

    iget-object p0, p0, LAnyMenu;->lift:LAnyLift;

    return-object p0
.end method

.method static synthetic access$1802(LAnyMenu;LAnyLift;)LAnyLift;
    .registers 2

    iput-object p1, p0, LAnyMenu;->lift:LAnyLift;

    return-object p1
.end method

.method static synthetic access$1900(LAnyMenu;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, LAnyMenu;->chosen:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1902(LAnyMenu;Landroid/view/View;)Landroid/view/View;
    .registers 2

    iput-object p1, p0, LAnyMenu;->chosen:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$200(LAnyMenu;)V
    .registers 1

    invoke-direct {p0}, LAnyMenu;->kick()V

    return-void
.end method

.method static synthetic access$2000(LAnyMenu;)LAnyDrop;
    .registers 1

    iget-object p0, p0, LAnyMenu;->drop:LAnyDrop;

    return-object p0
.end method

.method static synthetic access$2100(LAnyMenu;)LAnyHold;
    .registers 1

    iget-object p0, p0, LAnyMenu;->hold:LAnyHold;

    return-object p0
.end method

.method static synthetic access$2200()F
    .registers 1

    sget v0, LAnyMenu;->downX:F

    return v0
.end method

.method static synthetic access$2300()F
    .registers 1

    sget v0, LAnyMenu;->downY:F

    return v0
.end method

.method static synthetic access$2400(LAnyMenu;Landroid/view/ViewGroup;)Ljava/util/List;
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->read(Landroid/view/ViewGroup;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(LAnyMenu;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->fill(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$2600(LAnyMenu;)V
    .registers 1

    invoke-direct {p0}, LAnyMenu;->start()V

    return-void
.end method

.method static synthetic access$2700(LAnyMenu;)F
    .registers 1

    iget p0, p0, LAnyMenu;->iconX:F

    return p0
.end method

.method static synthetic access$2800(LAnyMenu;)F
    .registers 1

    iget p0, p0, LAnyMenu;->iconY:F

    return p0
.end method

.method static synthetic access$2900(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->moves:Z

    return p0
.end method

.method static synthetic access$300(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->started:Z

    return p0
.end method

.method static synthetic access$3000(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->gone:Z

    return p0
.end method

.method static synthetic access$3100(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->paused:Z

    return p0
.end method

.method static synthetic access$3102(LAnyMenu;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyMenu;->paused:Z

    return p1
.end method

.method static synthetic access$3200(LAnyMenu;)Landroid/graphics/RenderNode;
    .registers 1

    iget-object p0, p0, LAnyMenu;->page:Landroid/graphics/RenderNode;

    return-object p0
.end method

.method static synthetic access$3300(LAnyMenu;)V
    .registers 1

    invoke-direct {p0}, LAnyMenu;->picturePage()V

    return-void
.end method

.method static synthetic access$3400(LAnyMenu;)F
    .registers 1

    iget p0, p0, LAnyMenu;->flash:F

    return p0
.end method

.method static synthetic access$3600(LAnyMenu;)LAnyMenu$Below;
    .registers 1

    iget-object p0, p0, LAnyMenu;->below:LAnyMenu$Below;

    return-object p0
.end method

.method static synthetic access$3700(LAnyMenu;)F
    .registers 1

    iget p0, p0, LAnyMenu;->iconAlpha:F

    return p0
.end method

.method static synthetic access$3800(LAnyMenu;)Landroid/graphics/Picture;
    .registers 1

    iget-object p0, p0, LAnyMenu;->icon:Landroid/graphics/Picture;

    return-object p0
.end method

.method static synthetic access$3900(LAnyMenu;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, LAnyMenu;->button:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$4002(LAnyMenu;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyMenu;->back:Z

    return p1
.end method

.method static synthetic access$4100(Landroid/view/View;)Landroid/view/View;
    .registers 1

    invoke-static {p0}, LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4200(LAnyMenu;)Z
    .registers 1

    iget-boolean p0, p0, LAnyMenu;->nests:Z

    return p0
.end method

.method static synthetic access$4202(LAnyMenu;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyMenu;->nests:Z

    return p1
.end method

.method static synthetic access$4300()Ljava/util/List;
    .registers 1

    sget-object v0, LAnyMenu;->NESTS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4400(LAnyMenu;)LAnyMenu;
    .registers 1

    iget-object p0, p0, LAnyMenu;->inner:LAnyMenu;

    return-object p0
.end method

.method static synthetic access$4500(LAnyMenu;Z)V
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->release(Z)V

    return-void
.end method

.method static synthetic access$4800(Landroid/widget/ImageView;)Z
    .registers 1

    invoke-static {p0}, LAnyMenu;->loaded(Landroid/widget/ImageView;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4900(LAnyMenu;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, LAnyMenu;->font(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(LAnyMenu;)LAnyMenu$Anchor;
    .registers 1

    iget-object p0, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    return-object p0
.end method

.method static synthetic access$5100(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    .registers 1

    iget-object p0, p0, LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    return-object p0
.end method

.method static synthetic access$5200()[[Ljava/lang/String;
    .registers 1

    sget-object v0, LAnyMenu;->TOP:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5300()[[Ljava/lang/String;
    .registers 1

    sget-object v0, LAnyMenu;->GROUPS:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5400(LAnyMenu;Ljava/lang/String;)I
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$5600(Landroid/view/View;)Z
    .registers 1

    invoke-static {p0}, LAnyMenu;->inBar(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5700(LAnyMenu;Landroid/view/View;)Landroid/widget/ImageView;
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->picture(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5800(LAnyMenu;Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu;->font(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$5900()[Ljava/lang/String;
    .registers 1

    sget-object v0, LAnyMenu;->RED:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6000()[[Ljava/lang/String;
    .registers 1

    sget-object v0, LAnyMenu;->SHORT:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(J)J
    .registers 2

    sput-wide p0, LAnyMenu;->leaving:J

    return-wide p0
.end method

.method static synthetic access$700(LAnyMenu;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, LAnyMenu;->root:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$902(LAnyMenu;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyMenu;->shows:Z

    return p1
.end method

.method private alone()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, LAnyMenu;->inner:LAnyMenu;

    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v1, v1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v1, v0}, LAnyMenu$Rows;->lend(Landroid/view/View;)V

    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    const/4 v2, 0x0

    # invokes: LAnyMenu$Stage;->light(Landroid/view/View;Z)V
    invoke-static {v1, v0, v2}, LAnyMenu$Stage;->access$800(LAnyMenu$Stage;Landroid/view/View;Z)V

    iget-object v0, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v0}, LAnyMenu$Stage;->invalidate()V

    return-void
.end method

.method static anchor(LAnyMenu$Anchor;)V
    .registers 1

    sput-object p0, LAnyMenu;->under:LAnyMenu$Anchor;

    return-void
.end method

.method private back()Z
    .registers 5

    iget-object v0, p0, LAnyMenu;->nest:LAnyNest;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1d

    iget-boolean v0, v0, LAnyNest;->both:Z

    if-eqz v0, :cond_b

    return v1

    :cond_b
    iget-object v0, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v0, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v0, v0, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LAnyMenu$Rows;->lend(Landroid/view/View;)V

    iget-object v0, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v0, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v0}, LAnyMenu$Stage;->invalidate()V

    return v2

    :cond_1d
    iget-object v0, p0, LAnyMenu;->hold:LAnyHold;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, LAnyHold;->show()V

    :cond_24
    iget-object v0, p0, LAnyMenu;->button:Landroid/view/View;

    if-eqz v0, :cond_2d

    iget v3, p0, LAnyMenu;->iconAlpha:F

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_2d
    iget-object v0, p0, LAnyMenu;->hold:LAnyHold;

    if-nez v0, :cond_35

    iget-object v0, p0, LAnyMenu;->button:Landroid/view/View;

    if-eqz v0, :cond_36

    :cond_35
    move v1, v2

    :cond_36
    return v1
.end method

.method static before(Landroid/view/MotionEvent;Landroid/view/View;)Z
    .registers 9

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2d

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sput v3, LAnyMenu;->downX:F

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sput v3, LAnyMenu;->downY:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, LAnyMenu;->downAt:J

    sput-boolean v2, LAnyMenu;->down:Z

    const/4 v3, 0x0

    sput-object v3, LAnyMenu;->under:LAnyMenu$Anchor;

    invoke-static {p1}, LAnyMenu;->calm(Landroid/view/View;)V

    invoke-static {p0, p1}, LAnyHold;->touch(Landroid/view/MotionEvent;Landroid/view/View;)V

    goto :goto_4d

    :cond_2d
    if-eq v0, v2, :cond_32

    const/4 v3, 0x3

    if-ne v0, v3, :cond_4d

    :cond_32
    sput-boolean v1, LAnyMenu;->down:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, LAnyMenu;->upAt:J

    sget-wide v5, LAnyMenu;->downAt:J

    sub-long/2addr v3, v5

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v5

    add-int/lit8 v5, v5, -0x28

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-ltz v3, :cond_4a

    move v3, v2

    goto :goto_4b

    :cond_4a
    move v3, v1

    :goto_4b
    sput-boolean v3, LAnyMenu;->heldLong:Z

    :cond_4d
    :goto_4d
    if-eqz v0, :cond_52

    invoke-static {p0, p1}, LAnyHold;->touch(Landroid/view/MotionEvent;Landroid/view/View;)V

    :cond_52
    sget-object p1, LAnyMenu;->open:LAnyMenu;

    if-eqz p1, :cond_81

    iget-boolean v3, p1, LAnyMenu;->held:Z

    if-eqz v3, :cond_81

    iget-boolean v3, p1, LAnyMenu;->started:Z

    if-eqz v3, :cond_81

    iget-boolean v3, p1, LAnyMenu;->closing:Z

    if-eqz v3, :cond_63

    goto :goto_81

    :cond_63
    iget-object v3, p1, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget-object v5, p1, LAnyMenu;->stage:LAnyMenu$Stage;

    iget v5, v5, LAnyMenu$Stage;->offX:F

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    iget-object v5, p1, LAnyMenu;->stage:LAnyMenu$Stage;

    iget v5, v5, LAnyMenu$Stage;->offY:F

    sub-float/2addr p0, v5

    invoke-virtual {v3, v0, v4, p0, v2}, LAnyMenu$Stage;->follow(IFFZ)V

    sget-boolean p0, LAnyMenu;->down:Z

    if-nez p0, :cond_80

    iput-boolean v1, p1, LAnyMenu;->held:Z

    :cond_80
    return v2

    :cond_81
    :goto_81
    return v1
.end method

.method private static calm(Landroid/view/View;)V
    .registers 9

    sget v0, LAnyMenu;->downX:F

    sget v1, LAnyMenu;->downY:F

    invoke-static {p0, v0, v1}, LAnyMenu;->under(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_b

    return-void

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0}, LAnyMenu;->nameOf(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, LAnyMenu;->BUTTONS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_18
    if-ge v5, v3, :cond_29

    aget-object v6, v2, v5

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-static {p0}, LAnyMenu;->hush(Landroid/view/View;)V

    return-void

    :cond_26
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    :cond_29
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_30

    return-void

    :cond_30
    sget-object v2, LAnyMenu;->BUTTON_WORDS:[Ljava/lang/String;

    array-length v3, v2

    :goto_33
    if-ge v4, v3, :cond_58

    aget-object v5, v2, v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "string"

    invoke-static {v6, v5, v7}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_55

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_55

    invoke-static {p0}, LAnyMenu;->hush(Landroid/view/View;)V

    return-void

    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_33

    :cond_58
    return-void
.end method

.method static choose(Landroid/view/View;Ljava/util/List;LAnyMenu$Anchor;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;",
            "LAnyMenu$Anchor;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    sget-object v0, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    :cond_13
    new-instance v7, LAnyMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    sget-object p0, LAnyMenu;->under:LAnyMenu$Anchor;

    if-eqz p0, :cond_23

    move-object v5, p0

    goto :goto_24

    :cond_23
    move-object v5, p2

    :goto_24
    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LAnyMenu;-><init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;LAnyMenu$Anchor;LAnyMenu;)V

    invoke-direct {v7, p1}, LAnyMenu;->fill(Ljava/util/List;)V

    invoke-virtual {v7}, LAnyMenu;->show()V

    return-void
.end method

.method private static copy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 2

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_16

    :cond_9
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 p0, 0x0

    :goto_17
    return-object p0
.end method

.method private fill(Ljava/util/List;)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, LAnyMenu$8;

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v0, v2}, LAnyMenu$8;-><init>(LAnyMenu;Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_15
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LAnyMenu$Choice;

    iget v7, v6, LAnyMenu$Choice;->icon:I

    if-nez v7, :cond_2c

    iget-object v6, v6, LAnyMenu$Choice;->drawn:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_2a

    goto :goto_2c

    :cond_2a
    move v6, v4

    goto :goto_2d

    :cond_2c
    :goto_2c
    move v6, v2

    :goto_2d
    or-int/2addr v5, v6

    goto :goto_15

    :cond_2f
    iget-object v3, v0, LAnyMenu;->nest:LAnyNest;

    const/high16 v6, 0x41600000    # 14.0f

    if-eqz v3, :cond_37

    move v7, v6

    goto :goto_39

    :cond_37
    const/high16 v7, 0x41d00000    # 26.0f

    :goto_39
    if-eqz v3, :cond_3e

    const/high16 v8, 0x40e00000    # 7.0f

    goto :goto_40

    :cond_3e
    const/high16 v8, 0x41500000    # 13.0f

    :goto_40
    const/high16 v9, 0x41a00000    # 20.0f

    if-eqz v3, :cond_47

    if-eqz v5, :cond_47

    goto :goto_48

    :cond_47
    move v6, v9

    :goto_48
    const/4 v10, -0x1

    const/4 v11, -0x2

    if-eqz v3, :cond_6b

    iget-object v3, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-direct/range {p0 .. p0}, LAnyMenu;->title()Landroid/view/View;

    move-result-object v12

    iput-object v12, v3, LAnyMenu$Stage;->title:Landroid/view/View;

    iget-object v3, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v3, v3, LAnyMenu$Stage;->title:Landroid/view/View;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v3, p1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LAnyMenu$Choice;

    iput-boolean v2, v12, LAnyMenu$Choice;->line:Z

    goto :goto_6d

    :cond_6b
    move-object/from16 v3, p1

    :goto_6d
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_71
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_177

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LAnyMenu$Choice;

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x42300000    # 44.0f

    iget v15, v0, LAnyMenu;->dp:F

    mul-float/2addr v15, v14

    float-to-int v14, v15

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget v14, v0, LAnyMenu;->dp:F

    mul-float v15, v6, v14

    float-to-int v15, v15

    mul-float/2addr v14, v9

    float-to-int v14, v14

    invoke-virtual {v13, v15, v4, v14, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v5, :cond_df

    new-instance v14, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget v15, v12, LAnyMenu$Choice;->icon:I

    if-eqz v15, :cond_bd

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v15

    iget v9, v12, LAnyMenu$Choice;->icon:I

    invoke-virtual {v15, v9}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    goto :goto_bf

    :cond_bd
    iget-object v9, v12, LAnyMenu$Choice;->drawn:Landroid/graphics/drawable/Drawable;

    :goto_bf
    invoke-virtual {v14, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-direct/range {p0 .. p0}, LAnyMenu;->ink()I

    move-result v9

    invoke-virtual {v14, v9}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget v15, v0, LAnyMenu;->dp:F

    mul-float v2, v7, v15

    float-to-int v2, v2

    mul-float/2addr v15, v7

    float-to-int v15, v15

    invoke-direct {v9, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget v2, v0, LAnyMenu;->dp:F

    mul-float/2addr v2, v8

    float-to-int v2, v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v13, v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_df
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, v12, LAnyMenu$Choice;->words:Ljava/lang/String;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct/range {p0 .. p0}, LAnyMenu;->ink()I

    move-result v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v9, 0x2

    const/high16 v14, 0x41880000    # 17.0f

    invoke-virtual {v2, v9, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget v9, v0, LAnyMenu;->dp:F

    const/high16 v14, 0x41300000    # 11.0f

    mul-float v15, v9, v14

    float-to-int v15, v15

    mul-float/2addr v9, v14

    float-to-int v9, v9

    invoke-virtual {v2, v4, v15, v4, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-direct {v0, v2}, LAnyMenu;->font(Landroid/widget/TextView;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v12, LAnyMenu$Choice;->end:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_14e

    new-instance v2, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v9, v12, LAnyMenu$Choice;->end:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-direct/range {p0 .. p0}, LAnyMenu;->ink()I

    move-result v9

    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget v14, v0, LAnyMenu;->dp:F

    const/high16 v15, 0x41900000    # 18.0f

    mul-float v4, v14, v15

    float-to-int v4, v4

    mul-float/2addr v14, v15

    float-to-int v14, v14

    invoke-direct {v9, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    iget v14, v0, LAnyMenu;->dp:F

    mul-float/2addr v14, v4

    float-to-int v4, v14

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {v13, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_14e
    new-instance v2, LAnyMenu$9;

    invoke-direct {v2, v0, v12}, LAnyMenu$9;-><init>(LAnyMenu;LAnyMenu$Choice;)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-boolean v4, v12, LAnyMenu$Choice;->line:Z

    if-eqz v4, :cond_16e

    iget-object v4, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v4, v4, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {v4, v13}, LAnyMenu$Rows;->line(Landroid/view/View;)V

    const/high16 v4, 0x41980000    # 19.0f

    iget v9, v0, LAnyMenu;->dp:F

    mul-float/2addr v9, v4

    float-to-int v4, v9

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :cond_16e
    invoke-virtual {v1, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/high16 v9, 0x41a00000    # 20.0f

    goto/16 :goto_71

    :cond_177
    iget-object v2, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v2, v2, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    const/4 v3, 0x1

    iput-boolean v3, v2, LAnyMenu$Rows;->simple:Z

    iget-object v2, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v2, v2, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, LAnyMenu$Rows;->fill(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    iget-object v1, v0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-super {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private finish()V
    .registers 4

    iget-boolean v0, p0, LAnyMenu;->gone:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->gone:Z

    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v1}, LAnyMenu$Stage;->free()V

    iget-object v1, p0, LAnyMenu;->above:LAnyMenu;

    if-eqz v1, :cond_18

    iget-boolean v2, p0, LAnyMenu;->closing:Z

    if-nez v2, :cond_18

    invoke-direct {v1, v0}, LAnyMenu;->release(Z)V

    :cond_18
    iget-object v1, p0, LAnyMenu;->above:LAnyMenu;

    if-eqz v1, :cond_1f

    invoke-direct {v1}, LAnyMenu;->alone()V

    :cond_1f
    iput-boolean v0, p0, LAnyMenu;->closing:Z

    sget-object v0, LAnyMenu;->open:LAnyMenu;

    if-ne v0, p0, :cond_28

    const/4 v0, 0x0

    sput-object v0, LAnyMenu;->open:LAnyMenu;

    :cond_28
    iget-object v0, p0, LAnyMenu;->button:Landroid/view/View;

    if-eqz v0, :cond_31

    iget v1, p0, LAnyMenu;->iconAlpha:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_31
    iget-object v0, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz v0, :cond_39

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LAnyMenu$Anchor;->hide(Z)V

    :cond_39
    iget-object v0, p0, LAnyMenu;->below:LAnyMenu$Below;

    if-eqz v0, :cond_40

    invoke-virtual {v0}, LAnyMenu$Below;->go()V

    :cond_40
    iget-object v0, p0, LAnyMenu;->hold:LAnyHold;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, LAnyHold;->show()V

    iget-object v0, p0, LAnyMenu;->hold:LAnyHold;

    invoke-virtual {v0}, LAnyHold;->end()V

    :cond_4c
    iget-object v0, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object v0, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, LAnyMenu;->watch:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_63
    :try_start_63
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_66
    .catch Ljava/lang/IllegalArgumentException; {:try_start_63 .. :try_end_66} :catch_67

    goto :goto_6f

    :catch_67
    move-exception v0

    const-string v1, "AnyMenu"

    const-string v2, "the window went first"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6f
    return-void
.end method

.method private font(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "regular"

    invoke-direct {p0, p1, v0}, LAnyMenu;->font(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method private font(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "font"

    invoke-static {v0, p2, v1}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_24

    :try_start_c
    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_1b
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_c .. :try_end_1b} :catch_1c

    goto :goto_24

    :catch_1c
    move-exception p1

    const-string p2, "AnyMenu"

    const-string v0, "no font"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_24
    :goto_24
    return-void
.end method

.method private go()V
    .registers 6

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->moves:Z

    iget-object v1, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz v1, :cond_f

    iget-object v2, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {v1}, LAnyMenu$Anchor;->swell()F

    move-result v1

    iput v1, v2, LAnyDrop;->swell:F

    :cond_f
    iget-object v1, p0, LAnyMenu;->old:LAnyMenu;

    if-eqz v1, :cond_2a

    iget-boolean v2, v1, LAnyMenu;->gone:Z

    if-nez v2, :cond_2a

    iget-object v2, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz v2, :cond_20

    iget-object v2, v1, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz v2, :cond_2a

    goto :goto_28

    :cond_20
    iget-object v2, p0, LAnyMenu;->button:Landroid/view/View;

    if-eqz v2, :cond_2a

    iget-object v3, v1, LAnyMenu;->button:Landroid/view/View;

    if-ne v3, v2, :cond_2a

    :goto_28
    move v2, v0

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    :goto_2b
    if-eqz v1, :cond_30

    invoke-direct {v1}, LAnyMenu;->finish()V

    :cond_30
    iget-object v1, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz v1, :cond_37

    invoke-virtual {v1, v0}, LAnyMenu$Anchor;->hide(Z)V

    :cond_37
    iget-object v1, p0, LAnyMenu;->hold:LAnyHold;

    if-eqz v1, :cond_62

    iget-object v3, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz v3, :cond_5f

    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v1}, LAnyMenu$Stage;->takeCover()V

    iget-object v1, p0, LAnyMenu;->hold:LAnyHold;

    iget-object v1, v1, LAnyHold;->view:Landroid/view/View;

    invoke-static {v1}, LAnyHold;->page(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v1

    if-eqz v1, :cond_59

    new-instance v3, LAnyMenu$Below;

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v4

    invoke-direct {v3, p0, v4, v1}, LAnyMenu$Below;-><init>(LAnyMenu;LAnyGlass;Landroid/view/ViewGroup;)V

    iput-object v3, p0, LAnyMenu;->below:LAnyMenu$Below;

    :cond_59
    iget-object v1, p0, LAnyMenu;->hold:LAnyHold;

    invoke-virtual {v1}, LAnyHold;->give()V

    goto :goto_62

    :cond_5f
    invoke-virtual {v1}, LAnyHold;->end()V

    :cond_62
    :goto_62
    invoke-direct {p0}, LAnyMenu;->picturePage()V

    iget-object v1, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iget-object v3, p0, LAnyMenu;->watch:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v1, v3}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget-object v1, p0, LAnyMenu;->button:Landroid/view/View;

    if-eqz v1, :cond_78

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_78
    iget-object v1, p0, LAnyMenu;->nest:LAnyNest;

    if-eqz v1, :cond_94

    invoke-virtual {v1}, LAnyNest;->open()V

    iget-object v1, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v1, v1, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v1, v1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    iget-object v3, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v3, v3, LAnyMenu;->chosen:Landroid/view/View;

    invoke-virtual {v1, v3}, LAnyMenu$Rows;->lend(Landroid/view/View;)V

    iget-object v1, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v1, v1, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v1, v0}, LAnyMenu$Stage;->recede(Z)V

    goto :goto_a1

    :cond_94
    iget-object v0, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz v0, :cond_9c

    invoke-virtual {v0}, LAnyLift;->open()V

    goto :goto_a1

    :cond_9c
    iget-object v0, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {v0}, LAnyDrop;->open()V

    :goto_a1
    if-eqz v2, :cond_ac

    iget-object v0, p0, LAnyMenu;->drop:LAnyDrop;

    iget-object v1, p0, LAnyMenu;->old:LAnyMenu;

    iget-object v1, v1, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {v0, v1}, LAnyDrop;->from(LAnyDrop;)V

    :cond_ac
    const/4 v0, 0x0

    iput-object v0, p0, LAnyMenu;->old:LAnyMenu;

    return-void
.end method

.method private static hush(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    instance-of v0, p0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/RippleDrawable;

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    :cond_12
    return-void
.end method

.method private static hush(Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, LAnyMenu;->hush(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-static {p0}, LAnyMenu;->hush(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private id(Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "id"

    invoke-static {v0, p1, v1}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private static inBar(Landroid/view/View;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :goto_8
    instance-of v2, v1, Landroid/view/View;

    const/4 v3, 0x1

    if-eqz v2, :cond_17

    instance-of v2, v1, Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_12

    return v3

    :cond_12
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_8

    :cond_17
    invoke-static {p0}, LAnyMenu;->nameOf(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "action_overflow_image"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string v1, "more"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    :cond_2b
    move v0, v3

    :cond_2c
    return v0
.end method

.method private ink()I
    .registers 2

    iget-boolean v0, p0, LAnyMenu;->night:Z

    if-eqz v0, :cond_6

    const/4 v0, -0x1

    goto :goto_8

    :cond_6
    const/high16 v0, -0x1000000

    :goto_8
    return v0
.end method

.method private kick()V
    .registers 3

    iget-boolean v0, p0, LAnyMenu;->running:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LAnyMenu;->last:J

    iget-object v0, p0, LAnyMenu;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private static leave(Landroid/view/View;)V
    .registers 2

    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_13
    return-void
.end method

.method static leaving()Z
    .registers 4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, LAnyMenu;->leaving:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static loaded(Landroid/widget/ImageView;)Z
    .registers 4

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_26

    goto :goto_27

    :cond_13
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-class v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-eq p0, v0, :cond_26

    goto :goto_27

    :cond_26
    move v1, v2

    :goto_27
    return v1
.end method

.method private static nameOf(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    :try_start_2
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    ushr-int/lit8 v1, v1, 0x18

    if-nez v1, :cond_12

    goto :goto_1e

    :cond_12
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_1e} :catch_1e

    :catch_1e
    :cond_1e
    :goto_1e
    return-object v0
.end method

.method public static overflow(Landroid/view/View;)Z
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_dc

    invoke-static {}, LAnyMenu;->able()Z

    move-result v2

    if-nez v2, :cond_11

    goto/16 :goto_dc

    :cond_11
    move-object v2, v1

    check-cast v2, Landroidx/appcompat/widget/ActionMenuView;

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionMenuView;->getMenu()Landroid/view/Menu;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v4, v0

    :goto_1e
    invoke-interface {v2}, Landroid/view/Menu;->size()I

    move-result v5

    if-ge v4, v5, :cond_59

    invoke-interface {v2, v4}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/MenuItem;->isVisible()Z

    move-result v6

    if-nez v6, :cond_2f

    goto :goto_55

    :cond_2f
    invoke-interface {v5}, Landroid/view/MenuItem;->getItemId()I

    move-result v6

    if-nez v6, :cond_37

    const/4 v6, 0x0

    goto :goto_42

    :cond_37
    move-object v6, v1

    check-cast v6, Landroid/view/View;

    invoke-interface {v5}, Landroid/view/MenuItem;->getItemId()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    :goto_42
    if-eqz v6, :cond_45

    goto :goto_55

    :cond_45
    invoke-interface {v5}, Landroid/view/MenuItem;->hasSubMenu()Z

    move-result v6

    if-nez v6, :cond_58

    invoke-interface {v5}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_52

    goto :goto_58

    :cond_52
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_58
    :goto_58
    return v0

    :cond_59
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_60

    return v0

    :cond_60
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_69
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/MenuItem;

    invoke-interface {v4}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v5

    if-nez v5, :cond_7c

    goto :goto_69

    :cond_7c
    new-instance v5, LAnyMenu$Choice;

    invoke-interface {v4}, Landroid/view/MenuItem;->isCheckable()Z

    move-result v6

    if-eqz v6, :cond_a2

    invoke-interface {v4}, Landroid/view/MenuItem;->isChecked()Z

    move-result v6

    if-eqz v6, :cond_a2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u2713  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    :goto_9d
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_b6

    :cond_a2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    goto :goto_9d

    :goto_b6
    new-instance v7, LAnyMenu$3;

    invoke-direct {v7, v2, v4}, LAnyMenu$3;-><init>(Landroid/view/Menu;Landroid/view/MenuItem;)V

    invoke-direct {v5, v6, v0, v7}, LAnyMenu$Choice;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_c2
    new-instance v9, LAnyMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    move-object v2, v9

    move-object v6, p0

    invoke-direct/range {v2 .. v8}, LAnyMenu;-><init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;LAnyMenu$Anchor;LAnyMenu;)V

    invoke-direct {v9, v1}, LAnyMenu;->fill(Ljava/util/List;)V

    invoke-virtual {v9}, LAnyMenu;->show()V
    :try_end_da
    .catchall {:try_start_1 .. :try_end_da} :catchall_dd

    const/4 p0, 0x1

    return p0

    :cond_dc
    :goto_dc
    return v0

    :catchall_dd
    move-exception p0

    const-string v1, "AnyMenu"

    const-string v2, "Android\'s menu stays"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private picture(Landroid/view/View;)Landroid/widget/ImageView;
    .registers 8

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_36

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v3, v0

    const/high16 v4, 0x42200000    # 40.0f

    iget v5, p0, LAnyMenu;->dp:F

    mul-float/2addr v5, v4

    cmpl-float v4, v3, v5

    if-ltz v4, :cond_35

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v2

    cmpg-float v0, v0, v3

    if-gez v0, :cond_35

    check-cast p1, Landroid/widget/ImageView;

    invoke-static {p1}, LAnyMenu;->loaded(Landroid/widget/ImageView;)Z

    move-result v0

    if-eqz v0, :cond_35

    move-object v1, p1

    :cond_35
    return-object v1

    :cond_36
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5e

    const/4 v0, 0x0

    :goto_3b
    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_5e

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2}, LAnyMenu;->picture(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_5b

    if-eqz v1, :cond_5a

    invoke-virtual {v2}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v4

    if-le v3, v4, :cond_5b

    :cond_5a
    move-object v1, v2

    :cond_5b
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_5e
    return-object v1
.end method

.method private pictureAt(Landroid/view/View;FF)Landroid/widget/ImageView;
    .registers 10

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5a

    const/4 v0, 0x0

    cmpg-float v2, p2, v0

    if-ltz v2, :cond_5a

    cmpg-float v0, p3, v0

    if-ltz v0, :cond_5a

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-gez v0, :cond_5a

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p3, v0

    if-ltz v0, :cond_23

    goto :goto_5a

    :cond_23
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_2c

    invoke-direct {p0, p1}, LAnyMenu;->picture(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object p1

    return-object p1

    :cond_2c
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_34
    if-ltz v0, :cond_5a

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, p2

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, p3

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-direct {p0, v2, v3, v4}, LAnyMenu;->pictureAt(Landroid/view/View;FF)Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_57

    return-object v2

    :cond_57
    add-int/lit8 v0, v0, -0x1

    goto :goto_34

    :cond_5a
    :goto_5a
    return-object v1
.end method

.method private picturePage()V
    .registers 5

    iget-object v0, p0, LAnyMenu;->page:Landroid/graphics/RenderNode;

    iget-object v1, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, LAnyMenu;->page:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-object v1, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, LAnyMenu;->page:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v0, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private read(Landroid/view/ViewGroup;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_17

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_17
    new-instance p1, LAnyMenu$6;

    invoke-direct {p1, p0}, LAnyMenu$6;-><init>(LAnyMenu;)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const-string v3, "list_title"

    invoke-direct {p0, v3}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-nez v3, :cond_44

    const/4 v4, 0x0

    goto :goto_48

    :cond_44
    invoke-static {v2}, LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    :goto_48
    if-nez v4, :cond_4b

    goto :goto_28

    :cond_4b
    new-instance v5, LAnyMenu$Choice;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, LAnyMenu$7;

    invoke-direct {v6, p0, v4}, LAnyMenu$7;-><init>(LAnyMenu;Landroid/view/View;)V

    invoke-direct {v5, v3, v1, v6}, LAnyMenu$Choice;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    const-string v3, "checkmark"

    invoke-direct {p0, v3}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "sort_direction"

    invoke-direct {p0, v4}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v3, :cond_80

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_80

    new-instance v3, LAnyMenu$Tick;

    invoke-direct {v3, p0}, LAnyMenu$Tick;-><init>(LAnyMenu;)V

    iput-object v3, v5, LAnyMenu$Choice;->drawn:Landroid/graphics/drawable/Drawable;

    :cond_80
    instance-of v3, v2, Landroid/widget/ImageView;

    if-eqz v3, :cond_96

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_96

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2}, LAnyMenu;->copy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, v5, LAnyMenu$Choice;->end:Landroid/graphics/drawable/Drawable;

    :cond_96
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_9a
    return-object p1
.end method

.method private release(Z)V
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyMenu;->nests:Z

    iget-boolean v1, p0, LAnyMenu;->closing:Z

    if-nez v1, :cond_22

    iget-boolean v1, p0, LAnyMenu;->gone:Z

    if-eqz v1, :cond_c

    goto :goto_22

    :cond_c
    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v1, v0}, LAnyMenu$Stage;->recede(Z)V

    if-nez p1, :cond_1f

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object p1, p1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LAnyMenu$Rows;->lend(Landroid/view/View;)V

    invoke-virtual {p0}, LAnyMenu;->cancel()V

    return-void

    :cond_1f
    invoke-direct {p0}, LAnyMenu;->kick()V

    :cond_22
    :goto_22
    return-void
.end method

.method public static sheet(Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;)Landroid/app/Dialog;
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    sget-object v8, LAnyMenu;->open:LAnyMenu;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    if-eq v1, v2, :cond_3b

    if-eqz v8, :cond_3a

    iget-boolean v1, v8, LAnyMenu;->nests:Z

    if-eqz v1, :cond_3a

    iget-boolean v1, v8, LAnyMenu;->moves:Z

    if-eqz v1, :cond_3a

    iget-boolean v1, v8, LAnyMenu;->closing:Z

    if-eqz v1, :cond_1a

    goto :goto_3a

    :cond_1a
    iget-object v1, v8, LAnyMenu;->inner:LAnyMenu;

    if-eqz v1, :cond_21

    invoke-direct {v1}, LAnyMenu;->finish()V

    :cond_21
    const/4 v1, 0x1

    iput-boolean v1, v8, LAnyMenu;->nests:Z

    new-instance v9, LAnyMenu;

    invoke-virtual {p0}, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;->getTheme()I

    move-result v3

    iget-object v4, v8, LAnyMenu;->root:Landroid/view/View;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v9

    move-object v7, v8

    invoke-direct/range {v1 .. v7}, LAnyMenu;-><init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;LAnyMenu$Anchor;LAnyMenu;)V

    iput-object v9, v8, LAnyMenu;->inner:LAnyMenu;

    return-object v9

    :cond_3a
    :goto_3a
    return-object v0

    :cond_3b
    invoke-static {}, LAnyMenu;->able()Z

    move-result v1

    if-nez v1, :cond_42

    return-object v0

    :cond_42
    new-instance v1, LAnyMenu;

    invoke-virtual {p0}, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;->getTheme()I

    move-result v4

    sget-object v2, LAnyMenu;->window:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/view/View;

    sget-object v7, LAnyMenu;->under:LAnyMenu$Anchor;

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, LAnyMenu;-><init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;LAnyMenu$Anchor;LAnyMenu;)V

    iput-object p0, v1, LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    :try_end_5f
    .catchall {:try_start_1 .. :try_end_5f} :catchall_60

    return-object v1

    :catchall_60
    move-exception p0

    const-string v1, "AnyMenu"

    const-string v2, "the sheet stays"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private start()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->started:Z

    iget-object v0, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v0}, LAnyMenu$Stage;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, LAnyMenu$10;

    invoke-direct {v1, p0}, LAnyMenu$10;-><init>(LAnyMenu;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->registerFrameCommitCallback(Ljava/lang/Runnable;)V

    invoke-direct {p0}, LAnyMenu;->kick()V

    return-void
.end method

.method public static stays(Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;)Z
    .registers 3

    sget-object v0, LAnyMenu;->open:LAnyMenu;

    if-eqz v0, :cond_12

    iget-object v1, v0, LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    if-ne v1, p0, :cond_12

    iget-boolean p0, v0, LAnyMenu;->nests:Z

    if-eqz p0, :cond_12

    iget-boolean p0, v0, LAnyMenu;->closing:Z

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private taken()LAnyHold;
    .registers 4

    invoke-static {}, LAnyHold;->take()LAnyHold;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    iget-object v0, p0, LAnyMenu;->root:Landroid/view/View;

    sget v1, LAnyMenu;->downX:F

    sget v2, LAnyMenu;->downY:F

    invoke-direct {p0, v0, v1, v2}, LAnyMenu;->pictureAt(Landroid/view/View;FF)Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, 0x0

    goto :goto_19

    :cond_15
    invoke-static {v0}, LAnyHold;->of(Landroid/view/View;)LAnyHold;

    move-result-object v0

    :goto_19
    return-object v0
.end method

.method private static tappable(Landroid/view/View;)Landroid/view/View;
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_22

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_22

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1f

    return-object v1

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_22
    const/4 p0, 0x0

    return-object p0
.end method

.method static tapped()LAnyMenu$Anchor;
    .registers 1

    invoke-static {}, LAnyMenu;->able()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, LAnyMenu;->under:LAnyMenu$Anchor;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method private title()Landroid/view/View;
    .registers 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x42300000    # 44.0f

    iget v2, p0, LAnyMenu;->dp:F

    mul-float/2addr v2, v1

    float-to-int v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget v1, p0, LAnyMenu;->dp:F

    const/high16 v2, 0x41980000    # 19.0f

    mul-float/2addr v2, v1

    float-to-int v2, v2

    const/high16 v3, 0x42180000    # 38.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v2, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v2, v2, LAnyMenu;->chosen:Landroid/view/View;

    instance-of v4, v2, Landroid/view/ViewGroup;

    if-eqz v4, :cond_42

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_43

    :cond_42
    const/4 v2, 0x0

    :goto_43
    instance-of v4, v2, Landroid/widget/ImageView;

    if-eqz v4, :cond_54

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2}, LAnyMenu;->copy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_54
    invoke-direct {p0}, LAnyMenu;->ink()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, LAnyMenu;->dp:F

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float v6, v4, v5

    float-to-int v6, v6

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41700000    # 15.0f

    iget v5, p0, LAnyMenu;->dp:F

    mul-float/2addr v5, v4

    float-to-int v4, v5

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v1, v1, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object v1, v1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    iget-object v2, p0, LAnyMenu;->above:LAnyMenu;

    iget-object v2, v2, LAnyMenu;->chosen:Landroid/view/View;

    # invokes: LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;
    invoke-static {v1, v2}, LAnyMenu$Rows;->access$400(LAnyMenu$Rows;Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-nez v1, :cond_91

    const-string v1, ""

    goto :goto_95

    :cond_91
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    :goto_95
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, LAnyMenu;->ink()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v2, v1, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v1, 0x3

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    iget v1, p0, LAnyMenu;->dp:F

    const/high16 v4, 0x41300000    # 11.0f

    mul-float v5, v1, v4

    float-to-int v5, v5

    mul-float/2addr v1, v4

    float-to-int v1, v1

    invoke-virtual {v2, v3, v5, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const-string v1, "semibold"

    invoke-direct {p0, v2, v1}, LAnyMenu;->font(Landroid/widget/TextView;Ljava/lang/String;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, LAnyMenu$5;

    invoke-direct {v1, p0}, LAnyMenu$5;-><init>(LAnyMenu;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static under(Landroid/view/View;FF)Landroid/view/View;
    .registers 12

    const/4 v0, 0x0

    if-eqz p0, :cond_92

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_92

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_92

    cmpg-float v1, p2, v1

    if-ltz v1, :cond_92

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-gez v1, :cond_92

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_25

    goto :goto_92

    :cond_25
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_83

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_32
    if-ltz v2, :cond_83

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, p1

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, p2

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v6, v7

    const/4 v7, 0x2

    new-array v7, v7, [F

    const/4 v8, 0x0

    aput v5, v7, v8

    aput v6, v7, v3

    invoke-virtual {v4}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v5

    if-nez v5, :cond_75

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v4}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v6

    if-nez v6, :cond_72

    goto :goto_80

    :cond_72
    invoke-virtual {v5, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    :cond_75
    aget v5, v7, v8

    aget v6, v7, v3

    invoke-static {v4, v5, v6}, LAnyMenu;->under(Landroid/view/View;FF)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_80

    return-object v4

    :cond_80
    :goto_80
    add-int/lit8 v2, v2, -0x1

    goto :goto_32

    :cond_83
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result p1

    if-eqz p1, :cond_90

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_90

    goto :goto_91

    :cond_90
    move-object p0, v0

    :goto_91
    return-object p0

    :cond_92
    :goto_92
    return-object v0
.end method


# virtual methods
.method public dismiss()V
    .registers 5

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_b4

    iget-boolean v0, p0, LAnyMenu;->moves:Z

    if-eqz v0, :cond_b4

    iget-boolean v0, p0, LAnyMenu;->gone:Z

    if-eqz v0, :cond_14

    goto/16 :goto_b4

    :cond_14
    iget-boolean v0, p0, LAnyMenu;->closing:Z

    if-eqz v0, :cond_19

    return-void

    :cond_19
    invoke-virtual {p0}, LAnyMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_b0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_b0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_b0

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_b0

    iget-object v0, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_3f

    goto/16 :goto_b0

    :cond_3f
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->closing:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, LAnyMenu;->held:Z

    invoke-virtual {p0}, LAnyMenu;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_52

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_52
    invoke-virtual {p0}, LAnyMenu;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x18

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    iget-object v2, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v2}, LAnyMenu$Stage;->keepRows()V

    iget-object v2, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v2}, LAnyMenu$Stage;->letGo()V

    iget-object v2, p0, LAnyMenu;->inner:LAnyMenu;

    if-eqz v2, :cond_70

    iget-boolean v3, v2, LAnyMenu;->closing:Z

    if-nez v3, :cond_70

    invoke-virtual {v2}, LAnyMenu;->dismiss()V

    :cond_70
    iget-object v2, p0, LAnyMenu;->nest:LAnyNest;

    if-eqz v2, :cond_82

    iget-boolean v1, p0, LAnyMenu;->back:Z

    xor-int/2addr v0, v1

    invoke-virtual {v2, v0}, LAnyNest;->close(Z)V

    iget-object v0, p0, LAnyMenu;->above:LAnyMenu;

    iget-boolean v1, p0, LAnyMenu;->back:Z

    invoke-direct {v0, v1}, LAnyMenu;->release(Z)V

    goto :goto_ac

    :cond_82
    iget-object v2, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz v2, :cond_a7

    iget-object v3, p0, LAnyMenu;->hold:LAnyHold;

    if-eqz v3, :cond_93

    iget-object v3, v3, LAnyHold;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_93

    goto :goto_94

    :cond_93
    move v0, v1

    :goto_94
    iput-boolean v0, v2, LAnyLift;->cover:Z

    iget-object v0, p0, LAnyMenu;->lift:LAnyLift;

    iget-boolean v0, v0, LAnyLift;->cover:Z

    if-eqz v0, :cond_a1

    iget-object v0, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v0}, LAnyMenu$Stage;->whereCover()V

    :cond_a1
    iget-object v0, p0, LAnyMenu;->lift:LAnyLift;

    invoke-virtual {v0}, LAnyLift;->close()V

    goto :goto_ac

    :cond_a7
    iget-object v0, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {v0}, LAnyDrop;->close()V

    :goto_ac
    invoke-direct {p0}, LAnyMenu;->kick()V

    return-void

    :cond_b0
    :goto_b0
    invoke-direct {p0}, LAnyMenu;->finish()V

    return-void

    :cond_b4
    :goto_b4
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c2

    invoke-direct {p0}, LAnyMenu;->finish()V

    goto :goto_c5

    :cond_c2
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    :goto_c5
    return-void
.end method

.method public doFrame(J)V
    .registers 10

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyMenu;->running:Z

    iget-boolean v1, p0, LAnyMenu;->gone:Z

    if-eqz v1, :cond_8

    return-void

    :cond_8
    iget-boolean v1, p0, LAnyMenu;->moves:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_20

    iget-object v1, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowVisibility()I

    move-result v1

    if-eqz v1, :cond_20

    iget-boolean p1, p0, LAnyMenu;->closing:Z

    if-eqz p1, :cond_1d

    invoke-direct {p0}, LAnyMenu;->finish()V

    goto :goto_1f

    :cond_1d
    iput-boolean v2, p0, LAnyMenu;->paused:Z

    :goto_1f
    return-void

    :cond_20
    iget-wide v3, p0, LAnyMenu;->last:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v5, 0x0

    if-nez v1, :cond_2d

    const v1, 0x3c088889

    goto :goto_3f

    :cond_2d
    sub-long v3, p1, v3

    long-to-float v1, v3

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v3

    const v3, 0x3d088889

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :goto_3f
    iput-wide p1, p0, LAnyMenu;->last:J

    iget-boolean p1, p0, LAnyMenu;->moves:Z

    if-nez p1, :cond_62

    iget p1, p0, LAnyMenu;->waited:F

    add-float/2addr p1, v1

    iput p1, p0, LAnyMenu;->waited:F

    iget-boolean p1, p0, LAnyMenu;->shows:Z

    if-nez p1, :cond_5f

    iget p1, p0, LAnyMenu;->waited:F

    const p2, 0x3d75c28f    # 0.06f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_5f

    iput-boolean v2, p0, LAnyMenu;->running:Z

    iget-object p1, p0, LAnyMenu;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void

    :cond_5f
    invoke-direct {p0}, LAnyMenu;->go()V

    :cond_62
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_6a

    const/high16 v1, 0x41200000    # 10.0f

    :cond_6a
    iget-boolean p1, p0, LAnyMenu;->closing:Z

    if-eqz p1, :cond_b8

    iget-object p1, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    if-eqz p1, :cond_b8

    invoke-virtual {p1}, LAnyMenu$Anchor;->find()Z

    move-result p1

    if-nez p1, :cond_94

    iget-object p1, p0, LAnyMenu;->drop:LAnyDrop;

    iget p1, p1, LAnyDrop;->t:F

    const p2, 0x3e3851ec    # 0.18f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_8f

    iget-object p1, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {p1}, LAnyDrop;->lost()Z

    move-result p1

    if-nez p1, :cond_8f

    invoke-direct {p0}, LAnyMenu;->finish()V

    return-void

    :cond_8f
    iget-object p1, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {p1}, LAnyDrop;->lose()V

    :cond_94
    iget-object p1, p0, LAnyMenu;->drop:LAnyDrop;

    iget-object p2, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    iget p2, p2, LAnyMenu$Anchor;->x:F

    iget-object v3, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget v3, v3, LAnyMenu$Stage;->offX:F

    sub-float/2addr p2, v3

    iget-object v3, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    iget v3, v3, LAnyMenu$Anchor;->y:F

    iget-object v4, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget v4, v4, LAnyMenu$Stage;->offY:F

    sub-float/2addr v3, v4

    iget-object v4, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    iget v4, v4, LAnyMenu$Anchor;->middle:F

    iget-object v6, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget v6, v6, LAnyMenu$Stage;->offX:F

    sub-float/2addr v4, v6

    iget-object v6, p0, LAnyMenu;->anchor:LAnyMenu$Anchor;

    iget v6, v6, LAnyMenu$Anchor;->width:F

    invoke-virtual {p1, p2, v3, v4, v6}, LAnyDrop;->aim(FFFF)V

    :cond_b8
    iget-object p1, p0, LAnyMenu;->nest:LAnyNest;

    if-eqz p1, :cond_c1

    invoke-virtual {p1, v1}, LAnyNest;->step(F)Z

    move-result p1

    goto :goto_d0

    :cond_c1
    iget-object p1, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz p1, :cond_ca

    invoke-virtual {p1, v1}, LAnyLift;->step(F)Z

    move-result p1

    goto :goto_d0

    :cond_ca
    iget-object p1, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {p1, v1}, LAnyDrop;->step(F)Z

    move-result p1

    :goto_d0
    iget-object p2, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {p2, v1}, LAnyMenu$Stage;->step(F)Z

    move-result p2

    or-int/2addr p1, p2

    iget-object p2, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz p2, :cond_eb

    iget-boolean v1, p0, LAnyMenu;->closing:Z

    if-nez v1, :cond_eb

    iget p2, p2, LAnyLift;->t:F

    const/high16 v1, 0x3fc00000    # 1.5f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_e9

    move p2, v2

    goto :goto_ea

    :cond_e9
    move p2, v0

    :goto_ea
    or-int/2addr p1, p2

    :cond_eb
    iget-object p2, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {p2}, LAnyMenu$Stage;->invalidate()V

    iget-object p2, p0, LAnyMenu;->inner:LAnyMenu;

    if-eqz p2, :cond_f9

    iget-object p2, p2, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {p2}, LAnyMenu$Stage;->invalidate()V

    :cond_f9
    iget-object p2, p0, LAnyMenu;->below:LAnyMenu$Below;

    if-eqz p2, :cond_100

    invoke-virtual {p2}, LAnyMenu$Below;->invalidateSelf()V

    :cond_100
    iget-object p2, p0, LAnyMenu;->nest:LAnyNest;

    if-eqz p2, :cond_109

    invoke-virtual {p2}, LAnyNest;->most()F

    move-result p2

    goto :goto_127

    :cond_109
    iget-object p2, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz p2, :cond_111

    const p2, 0x3ee66666    # 0.45f

    goto :goto_127

    :cond_111
    iget-object p2, p0, LAnyMenu;->drop:LAnyDrop;

    iget-boolean p2, p2, LAnyDrop;->plain:Z

    if-eqz p2, :cond_11b

    const p2, 0x3ed70a3d    # 0.42f

    goto :goto_127

    :cond_11b
    iget-object p2, p0, LAnyMenu;->drop:LAnyDrop;

    iget-boolean p2, p2, LAnyDrop;->glazed:Z

    if-eqz p2, :cond_124

    const/high16 p2, 0x3f400000    # 0.75f

    goto :goto_127

    :cond_124
    const p2, 0x3f19999a    # 0.6f

    :goto_127
    iget-object v1, p0, LAnyMenu;->nest:LAnyNest;

    if-eqz v1, :cond_12e

    iget v1, v1, LAnyNest;->t:F

    goto :goto_139

    :cond_12e
    iget-object v1, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz v1, :cond_135

    iget v1, v1, LAnyLift;->t:F

    goto :goto_139

    :cond_135
    iget-object v1, p0, LAnyMenu;->drop:LAnyDrop;

    iget v1, v1, LAnyDrop;->t:F

    :goto_139
    iget-boolean v3, p0, LAnyMenu;->closing:Z

    if-eqz v3, :cond_159

    if-eqz p1, :cond_148

    const v3, 0x3d4ccccd    # 0.05f

    sub-float v3, p2, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_159

    :cond_148
    invoke-direct {p0}, LAnyMenu;->back()Z

    move-result v3

    if-eqz v3, :cond_159

    iget p1, p0, LAnyMenu;->given:I

    add-int/2addr p1, v2

    iput p1, p0, LAnyMenu;->given:I

    const/4 v1, 0x4

    if-ge p1, v1, :cond_157

    move v0, v2

    :cond_157
    move p1, v0

    move v1, v5

    :cond_159
    iget-boolean v0, p0, LAnyMenu;->closing:Z

    if-eqz v0, :cond_181

    if-eqz p1, :cond_17d

    cmpl-float p2, v1, p2

    if-gtz p2, :cond_17d

    iget-object p2, p0, LAnyMenu;->nest:LAnyNest;

    if-nez p2, :cond_181

    iget-object p2, p0, LAnyMenu;->lift:LAnyLift;

    if-nez p2, :cond_181

    iget-object p2, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {p2}, LAnyDrop;->lost()Z

    move-result p2

    if-eqz p2, :cond_181

    iget-object p2, p0, LAnyMenu;->drop:LAnyDrop;

    invoke-virtual {p2}, LAnyDrop;->glass()F

    move-result p2

    cmpg-float p2, p2, v5

    if-gtz p2, :cond_181

    :cond_17d
    invoke-direct {p0}, LAnyMenu;->finish()V

    goto :goto_1b2

    :cond_181
    if-eqz p1, :cond_18b

    iput-boolean v2, p0, LAnyMenu;->running:Z

    iget-object p1, p0, LAnyMenu;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_1b2

    :cond_18b
    iget-object p1, p0, LAnyMenu;->lift:LAnyLift;

    if-eqz p1, :cond_1b2

    iget-boolean p1, p0, LAnyMenu;->closing:Z

    if-nez p1, :cond_1b2

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {p1}, LAnyMenu$Stage;->access$1000(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object p1

    invoke-virtual {p1}, LAnyMenu$Card;->waits()Z

    move-result p1

    if-eqz p1, :cond_1b2

    iget-object p1, p0, LAnyMenu;->lift:LAnyLift;

    iget p1, p1, LAnyLift;->t:F

    const/high16 p2, 0x40800000    # 4.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1b2

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object p2, p0, LAnyMenu;->look:Ljava/lang/Runnable;

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, LAnyMenu$Stage;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1b2
    :goto_1b2
    return-void
.end method

.method public hide()V
    .registers 2

    iget-boolean v0, p0, LAnyMenu;->closing:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, LAnyMenu;->gone:Z

    if-eqz v0, :cond_b

    :cond_8
    invoke-super {p0}, Landroid/app/Dialog;->hide()V

    :cond_b
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMenu;->back:Z

    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, LAnyMenu;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    const v0, -0x7efffd00

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    const/16 v0, 0x30

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x77

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method protected onStart()V
    .registers 4

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    invoke-virtual {p0}, LAnyMenu;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    iget-object v1, p0, LAnyMenu;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v1, :cond_22

    if-eqz v0, :cond_22

    invoke-interface {v1}, Landroid/view/WindowInsetsController;->getSystemBarsAppearance()I

    move-result v1

    const/16 v2, 0x18

    invoke-interface {v0, v1, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_22
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .registers 6

    const-string v0, "action_sheet_list"

    invoke-direct {p0, v0}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const-string v1, "action_sheet_bottom_items"

    invoke-direct {p0, v1}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const-string v2, "action_sheet_bottom"

    invoke-direct {p0, v2}, LAnyMenu;->id(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v0, :cond_28

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void

    :cond_28
    if-eqz v1, :cond_39

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v3

    if-nez v3, :cond_38

    if-eqz v2, :cond_39

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_39

    :cond_38
    const/4 v1, 0x0

    :cond_39
    iget-object v2, p0, LAnyMenu;->above:LAnyMenu;

    if-eqz v2, :cond_54

    iget-object v1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-virtual {v1, p1, v0}, LAnyMenu$Stage;->source(Landroid/view/View;Landroid/view/ViewGroup;)V

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    new-instance v0, LAnyMenu$4;

    invoke-direct {v0, p0}, LAnyMenu$4;-><init>(LAnyMenu;)V

    const-wide/16 v1, 0x4b0

    invoke-virtual {p1, v0, v1, v2}, LAnyMenu$Stage;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_54
    invoke-static {v0}, LAnyMenu;->leave(Landroid/view/View;)V

    invoke-static {v1}, LAnyMenu;->leave(Landroid/view/View;)V

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    iget-object p1, p1, LAnyMenu$Stage;->rows:LAnyMenu$Rows;

    invoke-virtual {p1, v0, v1}, LAnyMenu$Rows;->fill(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    iget-object p1, p0, LAnyMenu;->stage:LAnyMenu$Stage;

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method
