.class public final LAnyGlass;
.super Ljava/lang/Object;
.source "AnyGlass.java"

# interfaces
.implements LAnyGround;
.implements Landroid/view/Choreographer$FrameCallback;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyGlass$Bar;,
        LAnyGlass$Mini;,
        LAnyGlass$Fingers;
    }
.end annotation


# static fields
.field private static final ACCENT_DARK:I = -0xca5601

.field private static final ACCENT_LIGHT:I = -0xf58008

.field private static final GAP:F = 13.0f

.field private static final LENS_HEIGHT:F = 80.0f

.field private static final LENS_WIDTH:F = 100.0f

.field private static final PILL_INSET:F = 3.5f

.field private static final SMALL:F = 48.0f

.field private static final TAG:Ljava/lang/String; = "AnyGlass"

.field private static alive:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "LAnyGlass;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private appPeek:I

.field private art:Landroid/view/View;

.field artist:Landroid/widget/TextView;

.field private backdrop:Landroid/view/View;

.field private final bar:LAnyGlass$Bar;

.field private final beam:LAnyGlow;

.field private before:I

.field private final body:LAnySpring;

.field private bottom:F

.field private buttons:Landroid/view/View;

.field private final choreographer:Landroid/view/Choreographer;

.field private content:Landroid/view/View;

.field private final coordinator:Landroid/view/ViewGroup;

.field private final dark:LAnySpring;

.field private final dots:[LAnySpring;

.field private downX:F

.field private downY:F

.field final dp:F

.field private dragging:Z

.field private fingerDown:Z

.field private final fingers:LAnyGlass$Fingers;

.field private final fly:LAnySpring;

.field private flyTo:I

.field private flying:Z

.field private final follow:LAnyFollow;

.field final fragment:Ljava/lang/Object;

.field private full:F

.field private final gradients:Landroid/view/View;

.field private height:I

.field private icons:[Landroid/graphics/drawable/Drawable;

.field private ids:[I

.field private judged:Z

.field private final label:LAnySpring;

.field private labels:[Ljava/lang/String;

.field final lamp:LAnyGlow;

.field private landing:I

.field private last:J

.field private lastY:F

.field private late:I

.field private final lens:LAnySpring;

.field private lensHeld:Z

.field private final lensStretch:LAnySpring;

.field private final lensX:LAnySpring;

.field private letGoSpeed:F

.field private lone:[Landroid/graphics/drawable/Drawable;

.field private low:Z

.field private final lyrics:LAnyLyrics;

.field final material:LAnyMaterial;

.field private menuStamp:I

.field private final mini:LAnyGlass$Mini;

.field private final miniBlur:Landroid/view/View;

.field private miniHeld:Z

.field private final miniX:LAnySpring;

.field private final miniY:LAnySpring;

.field private final nav:Lapple/NavigationBar;

.field private final navBlur:Landroid/view/View;

.field private next:Landroid/view/View;

.field private open:F

.field private ownPeek:I

.field final page:Leightbitlab/com/blurview/BlurTarget;

.field private panel:Landroid/view/View;

.field private paused:Z

.field private placing:Z

.field private play:Landroid/view/View;

.field private final playZone:Landroid/graphics/Rect;

.field private final pre:LAnySpring;

.field final press:LAnySpring;

.field pressX:F

.field final pull:LAnySpring;

.field private pullingDown:Z

.field private restTop:I

.field final root:Landroid/view/ViewGroup;

.field private running:Z

.field final sag:LAnySpring;

.field private scroller:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private search:I

.field private selected:I

.field private final settled:LAnySpring;

.field private final sheet:Landroid/view/ViewGroup;

.field private sheetTop:I

.field private final shine:LAnySpring;

.field private final shineX:LAnySpring;

.field private side:F

.field private small:Z

.field private final solid:LAnySpring;

.field private speed:Landroid/view/VelocityTracker;

.field private final split:LAnySpring;

.field private final star:LAnyStar;

.field private final swell:LAnySpring;

.field private final tall:LAnySpring;

.field final text:LAnySpring;

.field title:Landroid/widget/TextView;

.field private top:Ljava/lang/Object;

.field private touch:LAnyMiniTouch;

.field private travelled:F

.field private wasOpen:Z

.field private width:I

.field private words:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LAnyGlass;->alive:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnyStar;

    invoke-direct {v0}, LAnyStar;-><init>()V

    iput-object v0, p0, LAnyGlass;->star:LAnyStar;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, LAnyGlass;->choreographer:Landroid/view/Choreographer;

    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, LAnyGlass;->ids:[I

    new-array v1, v0, [Landroid/graphics/drawable/Drawable;

    iput-object v1, p0, LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;

    new-array v1, v0, [Landroid/graphics/drawable/Drawable;

    iput-object v1, p0, LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, LAnyGlass;->labels:[Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, p0, LAnyGlass;->selected:I

    iput v1, p0, LAnyGlass;->before:I

    iput v1, p0, LAnyGlass;->search:I

    iput v1, p0, LAnyGlass;->sheetTop:I

    new-instance v2, LAnySpring;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->solid:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->body:LAnySpring;

    new-instance v2, LAnySpring;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v4}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->label:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->fly:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->sag:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->split:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->tall:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->miniX:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->miniY:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->pre:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->lens:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->lensX:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->lensStretch:LAnySpring;

    new-instance v2, LAnySpring;

    invoke-direct {v2, v3}, LAnySpring;-><init>(F)V

    iput-object v2, p0, LAnyGlass;->swell:LAnySpring;

    const/4 v2, 0x2

    new-array v2, v2, [LAnySpring;

    new-instance v5, LAnySpring;

    invoke-direct {v5, v3}, LAnySpring;-><init>(F)V

    aput-object v5, v2, v0

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    const/4 v5, 0x1

    aput-object v0, v2, v5

    iput-object v2, p0, LAnyGlass;->dots:[LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->press:LAnySpring;

    new-instance v0, LAnyGlow;

    invoke-direct {v0}, LAnyGlow;-><init>()V

    iput-object v0, p0, LAnyGlass;->lamp:LAnyGlow;

    new-instance v0, LAnyGlow;

    invoke-direct {v0}, LAnyGlow;-><init>()V

    iput-object v0, p0, LAnyGlass;->beam:LAnyGlow;

    iget-object v0, v0, LAnyGlow;->on:LAnySpring;

    iput-object v0, p0, LAnyGlass;->shine:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v4}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->settled:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->shineX:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->pull:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->text:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v3}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlass;->dark:LAnySpring;

    iput v1, p0, LAnyGlass;->landing:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    iput v1, p0, LAnyGlass;->appPeek:I

    iput v1, p0, LAnyGlass;->ownPeek:I

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, LAnyGlass;->scroller:Ljava/lang/ref/WeakReference;

    iput-object p1, p0, LAnyGlass;->fragment:Ljava/lang/Object;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, LAnyGlass;->dp:F

    const-string v1, "blur_target"

    invoke-static {p2, v1}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Leightbitlab/com/blurview/BlurTarget;

    iput-object v1, p0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    invoke-virtual {v1}, Leightbitlab/com/blurview/BlurTarget;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    const-string v3, "bottom_nav_view"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lapple/NavigationBar;

    iput-object v3, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    const-string v3, "bottom_nav_blur"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, LAnyGlass;->navBlur:Landroid/view/View;

    const-string v3, "mini_player_blur"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    const-string v3, "top_and_bottom_gradients"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, LAnyGlass;->gradients:Landroid/view/View;

    const-string v3, "player_coordinator"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    iput-object v3, p0, LAnyGlass;->coordinator:Landroid/view/ViewGroup;

    const-string v3, "player_sheet_container"

    invoke-static {p2, v3}, LAnyGlass;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    iput-object v3, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    new-instance v4, LAnyMaterial;

    iget-object v1, v1, Leightbitlab/com/blurview/BlurTarget;->node:Landroid/graphics/RenderNode;

    invoke-direct {v4, v1, v0}, LAnyMaterial;-><init>(Landroid/graphics/RenderNode;F)V

    iput-object v4, p0, LAnyGlass;->material:LAnyMaterial;

    new-instance v1, LAnyLyrics;

    invoke-direct {v1, v3, v0}, LAnyLyrics;-><init>(Landroid/view/View;F)V

    iput-object v1, p0, LAnyGlass;->lyrics:LAnyLyrics;

    new-instance v0, LAnyFollow;

    invoke-direct {v0, p1, v2}, LAnyFollow;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    iput-object v0, p0, LAnyGlass;->follow:LAnyFollow;

    new-instance p1, LAnyGlass$Bar;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, LAnyGlass$Bar;-><init>(LAnyGlass;Landroid/content/Context;)V

    iput-object p1, p0, LAnyGlass;->bar:LAnyGlass$Bar;

    new-instance p1, LAnyGlass$Mini;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, LAnyGlass$Mini;-><init>(LAnyGlass;Landroid/content/Context;)V

    iput-object p1, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    new-instance p1, LAnyGlass$Fingers;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p0, p2}, LAnyGlass$Fingers;-><init>(LAnyGlass;Landroid/content/Context;)V

    iput-object p1, p0, LAnyGlass;->fingers:LAnyGlass$Fingers;

    return-void
.end method

.method static synthetic access$000(LAnyGlass;)F
    .registers 1

    iget p0, p0, LAnyGlass;->open:F

    return p0
.end method

.method static synthetic access$100(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->sheetTop:I

    return p0
.end method

.method static synthetic access$1000(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->height:I

    return p0
.end method

.method static synthetic access$1100(LAnyGlass;)LAnyGlass$Bar;
    .registers 1

    iget-object p0, p0, LAnyGlass;->bar:LAnyGlass$Bar;

    return-object p0
.end method

.method static synthetic access$1200(LAnyGlass;)V
    .registers 1

    invoke-direct {p0}, LAnyGlass;->soften()V

    return-void
.end method

.method static synthetic access$1300(LAnyGlass;)F
    .registers 1

    iget p0, p0, LAnyGlass;->bottom:F

    return p0
.end method

.method static synthetic access$1400(LAnyGlass;)F
    .registers 1

    iget p0, p0, LAnyGlass;->full:F

    return p0
.end method

.method static synthetic access$1500(F)F
    .registers 1

    invoke-static {p0}, LAnyGlass;->clamp(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$1600(LAnyGlass;)LAnyMiniTouch;
    .registers 1

    iget-object p0, p0, LAnyGlass;->touch:LAnyMiniTouch;

    return-object p0
.end method

.method static synthetic access$1700(LAnyGlass;)[I
    .registers 1

    iget-object p0, p0, LAnyGlass;->ids:[I

    return-object p0
.end method

.method static synthetic access$1800(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->shine:LAnySpring;

    return-object p0
.end method

.method static synthetic access$1900(LAnyGlass;)[LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->dots:[LAnySpring;

    return-object p0
.end method

.method static synthetic access$200(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->restTop:I

    return p0
.end method

.method static synthetic access$2000(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->split:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2100(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->settled:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2200(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->shineX:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2300(LAnyGlass;)LAnyGlow;
    .registers 1

    iget-object p0, p0, LAnyGlass;->beam:LAnyGlow;

    return-object p0
.end method

.method static synthetic access$2400(LAnyGlass;Landroid/graphics/RectF;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyGlass;->barRect(Landroid/graphics/RectF;)V

    return-void
.end method

.method static synthetic access$2500(LAnyGlass;Landroid/graphics/RectF;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyGlass;->searchRect(Landroid/graphics/RectF;)V

    return-void
.end method

.method static synthetic access$2600(LAnyGlass;)F
    .registers 1

    invoke-direct {p0}, LAnyGlass;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$2700(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->lens:LAnySpring;

    return-object p0
.end method

.method static synthetic access$2800(LAnyGlass;)F
    .registers 1

    iget p0, p0, LAnyGlass;->side:F

    return p0
.end method

.method static synthetic access$2900(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->lensX:LAnySpring;

    return-object p0
.end method

.method static synthetic access$300(LAnyGlass;Landroid/graphics/RectF;)V
    .registers 2

    invoke-direct {p0, p1}, LAnyGlass;->openingRect(Landroid/graphics/RectF;)V

    return-void
.end method

.method static synthetic access$3000(LAnyGlass;)F
    .registers 1

    invoke-direct {p0}, LAnyGlass;->pillWidth()F

    move-result p0

    return p0
.end method

.method static synthetic access$3100(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->lensStretch:LAnySpring;

    return-object p0
.end method

.method static synthetic access$3200(F)F
    .registers 1

    invoke-static {p0}, LAnyGlass;->ease(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$3300(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->selected:I

    return p0
.end method

.method static synthetic access$3302(LAnyGlass;I)I
    .registers 2

    iput p1, p0, LAnyGlass;->selected:I

    return p1
.end method

.method static synthetic access$3400(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->search:I

    return p0
.end method

.method static synthetic access$3500(LAnyGlass;II)I
    .registers 3

    invoke-direct {p0, p1, p2}, LAnyGlass;->colour(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$3600(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->before:I

    return p0
.end method

.method static synthetic access$3602(LAnyGlass;I)I
    .registers 2

    iput p1, p0, LAnyGlass;->before:I

    return p1
.end method

.method static synthetic access$3700(LAnyGlass;)[Landroid/graphics/drawable/Drawable;
    .registers 1

    iget-object p0, p0, LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$3800(LAnyGlass;I)F
    .registers 2

    invoke-direct {p0, p1}, LAnyGlass;->center(I)F

    move-result p0

    return p0
.end method

.method static synthetic access$3900(LAnyGlass;)[Landroid/graphics/drawable/Drawable;
    .registers 1

    iget-object p0, p0, LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$400(LAnyGlass;)F
    .registers 1

    invoke-direct {p0}, LAnyGlass;->openingRadius()F

    move-result p0

    return p0
.end method

.method static synthetic access$4000(LAnyGlass;)[Ljava/lang/String;
    .registers 1

    iget-object p0, p0, LAnyGlass;->labels:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4200(LAnyGlass;)Z
    .registers 1

    iget-boolean p0, p0, LAnyGlass;->flying:Z

    return p0
.end method

.method static synthetic access$4300(LAnyGlass;)Z
    .registers 1

    iget-boolean p0, p0, LAnyGlass;->small:Z

    return p0
.end method

.method static synthetic access$4400(LAnyGlass;)Z
    .registers 1

    iget-boolean p0, p0, LAnyGlass;->lensHeld:Z

    return p0
.end method

.method static synthetic access$4402(LAnyGlass;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyGlass;->lensHeld:Z

    return p1
.end method

.method static synthetic access$4502(LAnyGlass;I)I
    .registers 2

    iput p1, p0, LAnyGlass;->landing:I

    return p1
.end method

.method static synthetic access$4600(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->swell:LAnySpring;

    return-object p0
.end method

.method static synthetic access$4700(LAnyGlass;)Lapple/NavigationBar;
    .registers 1

    iget-object p0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    return-object p0
.end method

.method static synthetic access$500(LAnyGlass;)I
    .registers 1

    iget p0, p0, LAnyGlass;->width:I

    return p0
.end method

.method static synthetic access$600(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->solid:LAnySpring;

    return-object p0
.end method

.method static synthetic access$700(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->miniY:LAnySpring;

    return-object p0
.end method

.method static synthetic access$800(LAnyGlass;)LAnySpring;
    .registers 1

    iget-object p0, p0, LAnyGlass;->dark:LAnySpring;

    return-object p0
.end method

.method static synthetic access$900(LAnyGlass;)I
    .registers 1

    invoke-direct {p0}, LAnyGlass;->frostTop()I

    move-result p0

    return p0
.end method

.method static activity()Landroid/app/Activity;
    .registers 3

    sget-object v0, LAnyGlass;->alive:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LAnyGlass;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    move-object v0, v1

    goto :goto_17

    :cond_d
    iget-object v0, v0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    :goto_17
    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_21

    :cond_20
    move-object v1, v0

    :cond_21
    :goto_21
    return-object v1
.end method

.method static activity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_12

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_b
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private at(I)I
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, LAnyGlass;->ids:[I

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget v1, v1, v0

    if-ne v1, p1, :cond_b

    return v0

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    const/4 p1, -0x1

    return p1
.end method

.method public static attach(Ljava/lang/Object;Landroid/view/View;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    :try_start_7
    new-instance v0, LAnyGlass;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-direct {v0, p0, p1}, LAnyGlass;-><init>(Ljava/lang/Object;Landroid/view/ViewGroup;)V

    invoke-direct {v0}, LAnyGlass;->install()V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_12

    goto :goto_1a

    :catchall_12
    move-exception p0

    const-string p1, "AnyGlass"

    const-string v0, "the app keeps its own tab bar"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1a
    return-void
.end method

.method private barRect(Landroid/graphics/RectF;)V
    .registers 8

    iget v0, p0, LAnyGlass;->full:F

    iget v1, p0, LAnyGlass;->dp:F

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v1, v2

    iget-object v3, p0, LAnyGlass;->tall:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    invoke-static {v0, v1, v3}, LAnyMaterial;->mix(FFF)F

    move-result v0

    iget v1, p0, LAnyGlass;->side:F

    iget v3, p0, LAnyGlass;->bottom:F

    sub-float/2addr v3, v0

    iget v4, p0, LAnyGlass;->width:I

    int-to-float v4, v4

    sub-float/2addr v4, v1

    iget v5, p0, LAnyGlass;->dp:F

    mul-float/2addr v5, v2

    add-float/2addr v5, v1

    iget-object v2, p0, LAnyGlass;->split:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    invoke-static {v4, v5, v2}, LAnyMaterial;->mix(FFF)F

    move-result v2

    iget v4, p0, LAnyGlass;->bottom:F

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    cmpg-float v1, v1, v0

    if-gez v1, :cond_36

    iget v1, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v0

    iput v1, p1, Landroid/graphics/RectF;->right:F

    :cond_36
    invoke-direct {p0}, LAnyGlass;->scale()F

    move-result v0

    iget v1, p0, LAnyGlass;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, p0, LAnyGlass;->bottom:F

    iget v4, p0, LAnyGlass;->full:F

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    invoke-static {p1, v0, v1, v3}, LAnyGlass;->grow(Landroid/graphics/RectF;FFF)V

    iget-object v0, p0, LAnyGlass;->dots:[LAnySpring;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v0, v0, LAnySpring;->x:F

    invoke-direct {p0, p1, v0}, LAnyGlass;->circle(Landroid/graphics/RectF;F)V

    return-void
.end method

.method private behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-static {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    return-object v0
.end method

.method static blend(IIF)I
    .registers 7

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_d

    return p1

    :cond_d
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1, p2}, LAnyMaterial;->mix(FFF)F

    move-result v0

    float-to-int v0, v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, p2}, LAnyMaterial;->mix(FFF)F

    move-result v1

    float-to-int v1, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3, p2}, LAnyMaterial;->mix(FFF)F

    move-result v2

    float-to-int v2, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p0, p1, p2}, LAnyMaterial;->mix(FFF)F

    move-result p0

    float-to-int p0, p0

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private blendPlayer()V
    .registers 6

    iget-object v0, p0, LAnyGlass;->panel:Landroid/view/View;

    if-nez v0, :cond_e

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    const-string v1, "mini_player"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, LAnyGlass;->panel:Landroid/view/View;

    :cond_e
    iget-object v0, p0, LAnyGlass;->backdrop:Landroid/view/View;

    if-nez v0, :cond_1c

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    const-string v1, "background_layers"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, LAnyGlass;->backdrop:Landroid/view/View;

    :cond_1c
    iget v0, p0, LAnyGlass;->open:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    const/high16 v3, 0x3f800000    # 1.0f

    if-lez v2, :cond_2b

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    iget-object v2, p0, LAnyGlass;->backdrop:Landroid/view/View;

    if-eqz v2, :cond_37

    iget-object v4, p0, LAnyGlass;->solid:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    :cond_37
    iget-object v2, p0, LAnyGlass;->panel:Landroid/view/View;

    if-eqz v2, :cond_42

    iget-object v4, p0, LAnyGlass;->label:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    :cond_42
    iget-object v2, p0, LAnyGlass;->art:Landroid/view/View;

    if-eqz v2, :cond_4d

    if-eqz v0, :cond_49

    goto :goto_4a

    :cond_49
    move v1, v3

    :goto_4a
    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_4d
    if-eqz v0, :cond_6b

    invoke-direct {p0}, LAnyGlass;->playerViews()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_57
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, LAnyGlass;->body:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_57

    :cond_6b
    return-void
.end method

.method private catchSheet(F)V
    .registers 9

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-eqz v1, :cond_6a

    if-nez v0, :cond_b

    goto :goto_6a

    :cond_b
    iget v1, p0, LAnyGlass;->flyTo:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_13

    move v1, v3

    goto :goto_15

    :cond_13
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    :goto_15
    iget-object v2, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTop()I

    move-result v2

    sub-int v4, v2, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41c00000    # 24.0f

    iget v6, p0, LAnyGlass;->dp:F

    mul-float/2addr v6, v5

    cmpg-float v4, v4, v6

    if-gez v4, :cond_54

    iget-object v4, p0, LAnyGlass;->fly:LAnySpring;

    iget v4, v4, LAnySpring;->v:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x442f0000    # 700.0f

    iget v6, p0, LAnyGlass;->dp:F

    mul-float/2addr v6, v5

    cmpg-float v4, v4, v6

    if-gez v4, :cond_54

    iput-boolean v3, p0, LAnyGlass;->flying:Z

    iget-object p1, p0, LAnyGlass;->fly:LAnySpring;

    int-to-float v3, v1

    invoke-virtual {p1, v3}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    sub-int v2, v1, v2

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->offsetTopAndBottom(I)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dispatchOnSlide(I)V

    iget p1, p0, LAnyGlass;->flyTo:I

    invoke-virtual {v0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V

    goto :goto_6a

    :cond_54
    int-to-float v1, v2

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_6a

    iput-boolean v3, p0, LAnyGlass;->flying:Z

    const/4 p1, 0x2

    iput p1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    iget p1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    if-le v2, p1, :cond_6a

    iget-object p1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->offsetTopAndBottom(I)V

    :cond_6a
    :goto_6a
    return-void
.end method

.method private center(I)F
    .registers 10

    iget-object v0, p0, LAnyGlass;->ids:[I

    array-length v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, LAnyGlass;->width:I

    int-to-float v2, v2

    iget v3, p0, LAnyGlass;->side:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-direct {p0}, LAnyGlass;->pillWidth()F

    move-result v3

    if-ne v0, v1, :cond_1c

    iget p1, p0, LAnyGlass;->width:I

    int-to-float p1, p1

    div-float/2addr p1, v4

    return p1

    :cond_1c
    iget v5, p0, LAnyGlass;->side:F

    iget v6, p0, LAnyGlass;->dp:F

    const/high16 v7, 0x40600000    # 3.5f

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    div-float v4, v3, v4

    add-float/2addr v5, v4

    int-to-float p1, p1

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float/2addr v6, v4

    sub-float/2addr v2, v6

    sub-float/2addr v2, v3

    mul-float/2addr p1, v2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    add-float/2addr v5, p1

    return v5
.end method

.method private circle(Landroid/graphics/RectF;F)V
    .registers 6

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_1c

    iget v0, p0, LAnyGlass;->dp:F

    const/high16 v1, -0x3f800000    # -4.0f

    mul-float/2addr v0, v1

    mul-float/2addr v0, p2

    iget-object v2, p0, LAnyGlass;->split:LAnySpring;

    iget v2, v2, LAnySpring;->x:F

    mul-float/2addr v0, v2

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    mul-float/2addr v2, p2

    iget-object p2, p0, LAnyGlass;->split:LAnySpring;

    iget p2, p2, LAnySpring;->x:F

    mul-float/2addr v2, p2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->inset(FF)V

    :cond_1c
    return-void
.end method

.method private static clamp(F)F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private colour(II)I
    .registers 4

    iget-object v0, p0, LAnyGlass;->dark:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-static {p1, p2, v0}, LAnyGlass;->blend(IIF)I

    move-result p1

    return p1
.end method

.method private drop()F
    .registers 4

    iget v0, p0, LAnyGlass;->full:F

    const/high16 v1, 0x41000000    # 8.0f

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    return v0
.end method

.method private static ease(F)F
    .registers 3

    invoke-static {p0}, LAnyGlass;->clamp(F)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private fade(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v1

    const/4 v3, 0x0

    if-ltz v2, :cond_1a

    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    invoke-virtual {p1, v1}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {p1, v1}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {p1, v3}, LAnySpring;->snap(F)V

    goto/16 :goto_b5

    :cond_1a
    cmpg-float v0, v0, v3

    const/4 v2, 0x4

    if-gtz v0, :cond_34

    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    if-ne p1, v2, :cond_34

    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    invoke-virtual {p1, v3}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {p1, v3}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {p1, v1}, LAnySpring;->snap(F)V

    goto/16 :goto_b5

    :cond_34
    iget-boolean p1, p0, LAnyGlass;->wasOpen:Z

    if-nez p1, :cond_7f

    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    iget v0, p0, LAnyGlass;->open:F

    const v2, 0x3eb33333    # 0.35f

    sub-float/2addr v0, v2

    const v2, 0x3f266666    # 0.65f

    div-float/2addr v0, v2

    invoke-static {v0}, LAnyGlass;->clamp(F)F

    move-result v0

    float-to-double v4, v0

    const-wide v6, 0x3ff999999999999aL    # 1.6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v0, v4

    const/high16 v2, 0x428c0000    # 70.0f

    invoke-virtual {p1, v0, v2, v1, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v4, 0x3e800000    # 0.25f

    sub-float/2addr v0, v4

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, LAnyGlass;->clamp(F)F

    move-result v0

    invoke-virtual {p1, v0, v2, v1, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    iget v0, p0, LAnyGlass;->open:F

    const v4, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v4

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v0, v4

    invoke-static {v0}, LAnyGlass;->clamp(F)F

    move-result v0

    sub-float v0, v1, v0

    invoke-virtual {p1, v0, v2, v1, v3}, LAnySpring;->go(FFFF)V

    goto :goto_b5

    :cond_7f
    iget-boolean p1, p0, LAnyGlass;->flying:Z

    if-eqz p1, :cond_a4

    iget p1, p0, LAnyGlass;->flyTo:I

    if-ne p1, v2, :cond_a4

    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {p1, v3, v2, v1, v0}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    const/high16 v0, 0x41d00000    # 26.0f

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {p1, v3, v0, v1, v4}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    const v0, 0x3d23d70a    # 0.04f

    invoke-virtual {p1, v1, v2, v1, v0}, LAnySpring;->go(FFFF)V

    goto :goto_b5

    :cond_a4
    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p1, v1, v0, v1, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {p1, v1, v0, v1, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {p1, v3, v0, v1, v3}, LAnySpring;->go(FFFF)V

    :goto_b5
    iget-object p1, p0, LAnyGlass;->solid:LAnySpring;

    invoke-virtual {p1}, LAnySpring;->idle()Z

    move-result p1

    if-eqz p1, :cond_cd

    iget-object p1, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {p1}, LAnySpring;->idle()Z

    move-result p1

    if-eqz p1, :cond_cd

    iget-object p1, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {p1}, LAnySpring;->idle()Z

    move-result p1

    if-nez p1, :cond_d0

    :cond_cd
    invoke-virtual {p0}, LAnyGlass;->kick()V

    :cond_d0
    invoke-direct {p0}, LAnyGlass;->blendPlayer()V

    return-void
.end method

.method private static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_16

    const/4 p0, 0x0

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_1a
    if-eqz p0, :cond_1d

    return-object p0

    :cond_1d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private findMini()V
    .registers 4

    iget-object v0, p0, LAnyGlass;->content:Landroid/view/View;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    const-string v1, "mini_player_content"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_16

    return-void

    :cond_16
    iput-object v0, p0, LAnyGlass;->content:Landroid/view/View;

    iget-object v1, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    const-string v1, "video_surface_container"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->art:Landroid/view/View;

    const-string v1, "miniplayer_text_container"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->words:Landroid/view/View;

    const-string v1, "buttons_container"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->buttons:Landroid/view/View;

    const-string v1, "mini_player_play_btn"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->play:Landroid/view/View;

    const-string v1, "mini_player_next_btn"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->next:Landroid/view/View;

    const-string v1, "mini_player_title"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, LAnyGlass;->title:Landroid/widget/TextView;

    const-string v1, "mini_player_artist"

    invoke-static {v0, v1}, LAnyGlass;->look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, LAnyGlass;->artist:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, LAnyGlass;->play:Landroid/view/View;

    if-eqz v2, :cond_64

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_64
    iget-object v2, p0, LAnyGlass;->next:Landroid/view/View;

    if-eqz v2, :cond_6b

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_6b
    iget-object v1, p0, LAnyGlass;->title:Landroid/widget/TextView;

    invoke-direct {p0, v1}, LAnyGlass;->soften(Landroid/widget/TextView;)V

    iget-object v1, p0, LAnyGlass;->artist:Landroid/widget/TextView;

    invoke-direct {p0, v1}, LAnyGlass;->soften(Landroid/widget/TextView;)V

    iget-object v1, p0, LAnyGlass;->touch:LAnyMiniTouch;

    invoke-virtual {v1, v0}, LAnyMiniTouch;->on(Landroid/view/View;)V

    new-instance v1, LAnyGlass$2;

    invoke-direct {v1, p0}, LAnyGlass$2;-><init>(LAnyGlass;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {p0}, LAnyGlass;->place()V

    return-void
.end method

.method private flight()V
    .registers 5

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-eqz v1, :cond_52

    if-nez v0, :cond_b

    goto :goto_52

    :cond_b
    iget v1, p0, LAnyGlass;->flyTo:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_17

    iget-object v1, p0, LAnyGlass;->fly:LAnySpring;

    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    int-to-float v2, v2

    iput v2, v1, LAnySpring;->to:F

    :cond_17
    iget v1, p0, LAnyGlass;->flyTo:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_26

    iget-object v1, p0, LAnyGlass;->fly:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_2a

    :cond_26
    iget-object v1, p0, LAnyGlass;->fly:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    :goto_2a
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v2, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTop()I

    move-result v3

    sub-int v3, v1, v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->offsetTopAndBottom(I)V

    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dispatchOnSlide(I)V

    iget-object v1, p0, LAnyGlass;->fly:LAnySpring;

    invoke-virtual {v1}, LAnySpring;->idle()Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x0

    iput-boolean v1, p0, LAnyGlass;->flying:Z

    iget v1, p0, LAnyGlass;->flyTo:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V

    :cond_52
    :goto_52
    return-void
.end method

.method private followSheet()V
    .registers 12

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_18

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-nez v1, :cond_18

    iget-boolean v1, p0, LAnyGlass;->fingerDown:Z

    if-nez v1, :cond_18

    invoke-direct {p0, v0, v3}, LAnyGlass;->launch(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V

    :cond_18
    iget-object v1, p0, LAnyGlass;->coordinator:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v2, :cond_2f

    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    if-eqz v1, :cond_2f

    iget-object v1, p0, LAnyGlass;->coordinator:Landroid/view/ViewGroup;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    :cond_2f
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    iput v1, p0, LAnyGlass;->restTop:I

    iget-object v1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    iget-object v2, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v2, :cond_5b

    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v6, 0x5

    if-eq v2, v6, :cond_5b

    iget v2, p0, LAnyGlass;->restTop:I

    if-lez v2, :cond_5b

    int-to-float v6, v1

    int-to-float v2, v2

    div-float/2addr v6, v2

    sub-float v2, v5, v6

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_5c

    :cond_5b
    move v2, v4

    :goto_5c
    const v6, 0x3ac49ba6    # 0.0015f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_64

    move v2, v4

    :cond_64
    const v6, 0x3f7f9db2    # 0.9985f

    cmpl-float v6, v2, v6

    if-lez v6, :cond_6c

    move v2, v5

    :cond_6c
    cmpl-float v6, v2, v5

    const/4 v7, 0x1

    if-ltz v6, :cond_73

    iput-boolean v7, p0, LAnyGlass;->wasOpen:Z

    :cond_73
    iget v8, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v9, 0x4

    if-ne v8, v9, :cond_7a

    iput-boolean v3, p0, LAnyGlass;->wasOpen:Z

    :cond_7a
    iget v8, p0, LAnyGlass;->open:F

    cmpl-float v10, v2, v8

    if-nez v10, :cond_87

    iget v10, p0, LAnyGlass;->sheetTop:I

    if-eq v1, v10, :cond_85

    goto :goto_87

    :cond_85
    move v10, v3

    goto :goto_88

    :cond_87
    :goto_87
    move v10, v7

    :goto_88
    if-ltz v6, :cond_8c

    move v6, v7

    goto :goto_8d

    :cond_8c
    move v6, v3

    :goto_8d
    cmpl-float v8, v8, v5

    if-ltz v8, :cond_93

    move v8, v7

    goto :goto_94

    :cond_93
    move v8, v3

    :goto_94
    if-eq v6, v8, :cond_99

    invoke-static {}, LAnyBar;->stale()V

    :cond_99
    cmpg-float v6, v2, v5

    if-gez v6, :cond_a6

    iget v8, p0, LAnyGlass;->open:F

    cmpl-float v5, v8, v5

    if-ltz v5, :cond_a6

    invoke-static {}, LAnyArt;->settle()V

    :cond_a6
    invoke-direct {p0, v0}, LAnyGlass;->moves(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z

    move-result v5

    if-nez v5, :cond_af

    invoke-static {}, LAnyArt;->rest()V

    :cond_af
    iput v2, p0, LAnyGlass;->open:F

    iput v1, p0, LAnyGlass;->sheetTop:I

    invoke-direct {p0, v0}, LAnyGlass;->fade(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V

    if-nez v10, :cond_b9

    return-void

    :cond_b9
    iget-object v0, p0, LAnyGlass;->fingers:LAnyGlass$Fingers;

    cmpl-float v2, v2, v4

    if-lez v2, :cond_c0

    goto :goto_c1

    :cond_c0
    move v9, v3

    :goto_c1
    invoke-virtual {v0, v9}, LAnyGlass$Fingers;->setImportantForAccessibility(I)V

    if-lez v2, :cond_c8

    if-ltz v6, :cond_d0

    :cond_c8
    iget-boolean v0, p0, LAnyGlass;->flying:Z

    if-eqz v0, :cond_d1

    iget v0, p0, LAnyGlass;->restTop:I

    if-le v1, v0, :cond_d1

    :cond_d0
    move v3, v7

    :cond_d1
    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getClipToOutline()Z

    move-result v0

    if-eq v0, v3, :cond_de

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setClipToOutline(Z)V

    :cond_de
    if-eqz v3, :cond_e5

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidateOutline()V

    :cond_e5
    invoke-virtual {p0}, LAnyGlass;->redraw()V

    return-void
.end method

.method private frostTop()I
    .registers 6

    iget v0, p0, LAnyGlass;->bottom:F

    iget v1, p0, LAnyGlass;->full:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x42c00000    # 96.0f

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget v1, p0, LAnyGlass;->open:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_14

    return v0

    :cond_14
    iget v1, p0, LAnyGlass;->height:I

    div-int/lit8 v1, v1, 0x8

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, LAnyGlass;->sheetTop:I

    int-to-float v2, v2

    const/high16 v3, 0x42200000    # 40.0f

    iget v4, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    div-int/2addr v0, v1

    mul-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static grow(Landroid/graphics/RectF;FFF)V
    .registers 7

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget v0, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p2

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    iget v1, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p3

    mul-float/2addr v1, p1

    add-float/2addr v1, p3

    iget v2, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, p2

    mul-float/2addr v2, p1

    add-float/2addr p2, v2

    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, p3

    mul-float/2addr v2, p1

    add-float/2addr p3, v2

    invoke-virtual {p0, v0, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private holdMini()V
    .registers 4

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v1, p0, LAnyGlass;->content:Landroid/view/View;

    if-nez v1, :cond_b

    goto :goto_29

    :cond_b
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1e

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-nez v1, :cond_1e

    iget-object v1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    sub-int/2addr v1, v0

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    iget v0, p0, LAnyGlass;->late:I

    if-ne v1, v0, :cond_24

    return-void

    :cond_24
    iput v1, p0, LAnyGlass;->late:I

    invoke-virtual {p0}, LAnyGlass;->place()V

    :cond_29
    :goto_29
    return-void
.end method

.method private inset()F
    .registers 5

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    iget v2, p0, LAnyGlass;->appPeek:I

    if-gtz v2, :cond_c

    goto :goto_20

    :cond_c
    invoke-direct {p0}, LAnyGlass;->drop()F

    move-result v2

    iget-object v3, p0, LAnyGlass;->miniY:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    mul-float/2addr v2, v3

    iget v3, p0, LAnyGlass;->appPeek:I

    iget v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I

    sub-int/2addr v3, v0

    int-to-float v0, v3

    sub-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_20
    :goto_20
    return v1
.end method

.method private install()V
    .registers 7

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v2, p0, LAnyGlass;->bar:LAnyGlass$Bar;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v2, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    add-int/lit8 v3, v0, 0x1

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-static {p0, v1, v0}, LAnyBar;->make(LAnyGlass;Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, LAnyGlass;->top:Ljava/lang/Object;

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyGlass;->fingers:LAnyGlass$Fingers;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    iget-object v1, p0, LAnyGlass;->navBlur:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lapple/NavigationBar;->setVisibility(I)V

    new-instance v0, LAnyMiniTouch;

    invoke-direct {v0, p0}, LAnyMiniTouch;-><init>(LAnyGlass;)V

    iput-object v0, p0, LAnyGlass;->touch:LAnyMiniTouch;

    iget-object v0, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    new-instance v1, LAnyGlass$1;

    invoke-direct {v1, p0}, LAnyGlass$1;-><init>(LAnyGlass;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, LAnyGlass;->onViewAttachedToWindow(Landroid/view/View;)V

    :cond_6e
    return-void
.end method

.method private keepPeek()V
    .registers 5

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I

    iget v2, p0, LAnyGlass;->ownPeek:I

    if-eq v1, v2, :cond_11

    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I

    iput v1, p0, LAnyGlass;->appPeek:I

    :cond_11
    iget v1, p0, LAnyGlass;->appPeek:I

    if-lez v1, :cond_6b

    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1b

    goto :goto_6b

    :cond_1b
    iget v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3f

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-nez v1, :cond_3f

    iget-boolean v1, p0, LAnyGlass;->small:Z

    if-eqz v1, :cond_3b

    iget-object v1, p0, LAnyGlass;->miniY:LAnySpring;

    invoke-virtual {v1}, LAnySpring;->idle()Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3b

    const/4 v1, 0x1

    goto :goto_3c

    :cond_3b
    move v1, v3

    :goto_3c
    iput-boolean v1, p0, LAnyGlass;->low:Z

    goto :goto_53

    :cond_3f
    iget v1, p0, LAnyGlass;->open:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_4c

    iget-boolean v1, p0, LAnyGlass;->small:Z

    iput-boolean v1, p0, LAnyGlass;->low:Z

    goto :goto_53

    :cond_4c
    iget-boolean v1, p0, LAnyGlass;->low:Z

    iget-boolean v2, p0, LAnyGlass;->small:Z

    and-int/2addr v1, v2

    iput-boolean v1, p0, LAnyGlass;->low:Z

    :goto_53
    iget-boolean v1, p0, LAnyGlass;->low:Z

    if-eqz v1, :cond_60

    iget v1, p0, LAnyGlass;->appPeek:I

    invoke-direct {p0}, LAnyGlass;->drop()F

    move-result v2

    float-to-int v2, v2

    sub-int/2addr v1, v2

    goto :goto_62

    :cond_60
    iget v1, p0, LAnyGlass;->appPeek:I

    :goto_62
    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I

    if-eq v1, v2, :cond_6b

    iput v1, p0, LAnyGlass;->ownPeek:I

    invoke-virtual {v0, v1, v3}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setPeekHeight(IZ)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method private launch(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
            "Landroid/view/View;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_18

    iget v1, p0, LAnyGlass;->dp:F

    const v2, -0x39f36000    # -9000.0f

    mul-float/2addr v2, v1

    const v3, 0x460ca000    # 9000.0f

    mul-float/2addr v1, v3

    iget v3, p0, LAnyGlass;->letGoSpeed:F

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_19

    :cond_18
    move v1, v0

    :goto_19
    iget-object v2, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTop()I

    move-result v2

    iget-object v3, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->settling:Lapple/SettleRunnable;

    iget v3, v3, Lapple/SettleRunnable;->target:I

    const/4 v4, 0x4

    const/4 v5, 0x3

    if-eq v3, v5, :cond_30

    iget-object v3, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->settling:Lapple/SettleRunnable;

    iget v3, v3, Lapple/SettleRunnable;->target:I

    if-ne v3, v4, :cond_2e

    goto :goto_30

    :cond_2e
    move v3, v4

    goto :goto_34

    :cond_30
    :goto_30
    iget-object v3, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->settling:Lapple/SettleRunnable;

    iget v3, v3, Lapple/SettleRunnable;->target:I

    :goto_34
    if-eqz p2, :cond_5b

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v3, 0x438c0000    # 280.0f

    iget v6, p0, LAnyGlass;->dp:F

    mul-float/2addr v6, v3

    cmpl-float p2, p2, v6

    if-lez p2, :cond_48

    cmpg-float p2, v1, v0

    if-gez p2, :cond_5a

    goto :goto_59

    :cond_48
    int-to-float p2, v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v1

    add-float/2addr p2, v3

    iget v3, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    int-to-float v3, v3

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v3, v6

    cmpl-float p2, p2, v3

    if-lez p2, :cond_59

    goto :goto_5a

    :cond_59
    :goto_59
    move v4, v5

    :cond_5a
    :goto_5a
    move v3, v4

    :cond_5b
    iget-object p2, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragHelper:Lapple/DragHelper;

    if-eqz p2, :cond_66

    invoke-virtual {p2}, Lapple/DragHelper;->cancel()V

    const/4 v4, 0x0

    invoke-virtual {p2, v4}, Lapple/DragHelper;->setDragState(I)V

    :cond_66
    const/4 p2, 0x1

    iput p2, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    iput-boolean p2, p0, LAnyGlass;->flying:Z

    iput v3, p0, LAnyGlass;->flyTo:I

    iget-object p2, p0, LAnyGlass;->fly:LAnySpring;

    int-to-float v2, v2

    invoke-virtual {p2, v2}, LAnySpring;->snap(F)V

    iget-object p2, p0, LAnyGlass;->fly:LAnySpring;

    if-ne v3, v5, :cond_79

    move p1, v0

    goto :goto_7c

    :cond_79
    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I

    int-to-float p1, p1

    :goto_7c
    if-ne v3, v5, :cond_81

    const/high16 v2, 0x41940000    # 18.5f

    goto :goto_83

    :cond_81
    const/high16 v2, 0x41780000    # 15.5f

    :goto_83
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p2, p1, v2, v3, v0}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->fly:LAnySpring;

    iput v1, p1, LAnySpring;->v:F

    invoke-virtual {p0}, LAnyGlass;->kick()V

    return-void
.end method

.method static live()LAnyGlass;
    .registers 2

    sget-object v0, LAnyGlass;->alive:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LAnyGlass;

    if-eqz v0, :cond_13

    iget-object v1, v0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return-object v0
.end method

.method private static look(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_16

    const/4 p0, 0x0

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_1a
    return-object p0
.end method

.method private miniRect(Landroid/graphics/RectF;)V
    .registers 7

    iget v0, p0, LAnyGlass;->side:F

    const/high16 v1, 0x42740000    # 61.0f

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    iget-object v1, p0, LAnyGlass;->miniX:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    iget v1, p0, LAnyGlass;->bottom:F

    iget v2, p0, LAnyGlass;->full:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x42600000    # 56.0f

    iget v3, p0, LAnyGlass;->dp:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    invoke-direct {p0}, LAnyGlass;->drop()F

    move-result v2

    iget-object v3, p0, LAnyGlass;->miniY:LAnySpring;

    iget v3, v3, LAnySpring;->x:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, LAnyGlass;->width:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    const/high16 v3, 0x42400000    # 48.0f

    iget v4, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v3

    add-float/2addr v4, v1

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, LAnyGlass;->pre:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iget v0, p0, LAnyGlass;->width:I

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget v3, p0, LAnyGlass;->bottom:F

    iget v4, p0, LAnyGlass;->full:F

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    invoke-static {p1, v1, v0, v3}, LAnyGlass;->grow(Landroid/graphics/RectF;FFF)V

    iget-object v0, p0, LAnyGlass;->press:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget v1, p0, LAnyGlass;->dp:F

    const/high16 v2, -0x3f200000    # -7.0f

    mul-float/2addr v2, v1

    mul-float/2addr v2, v0

    const/high16 v3, -0x40400000    # -1.5f

    mul-float/2addr v1, v3

    mul-float/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, p0, LAnyGlass;->pull:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v1, p0, LAnyGlass;->sag:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

.method private moves(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
            "Landroid/view/View;",
            ">;)Z"
        }
    .end annotation

    iget-boolean v0, p0, LAnyGlass;->flying:Z

    const/4 v1, 0x1

    if-nez v0, :cond_10

    iget v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    if-eq v0, v1, :cond_10

    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :cond_10
    :goto_10
    return v1
.end method

.method private openingRadius()F
    .registers 4

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, LAnyGlass;->clamp(F)F

    move-result v0

    const/high16 v1, 0x41c00000    # 24.0f

    const/high16 v2, 0x42280000    # 42.0f

    invoke-static {v1, v2, v0}, LAnyMaterial;->mix(FFF)F

    move-result v0

    iget v1, p0, LAnyGlass;->dp:F

    mul-float/2addr v0, v1

    return v0
.end method

.method private openingRect(Landroid/graphics/RectF;)V
    .registers 8

    invoke-direct {p0, p1}, LAnyGlass;->miniRect(Landroid/graphics/RectF;)V

    iget v0, p0, LAnyGlass;->sheetTop:I

    iget v1, p0, LAnyGlass;->restTop:I

    const/4 v2, 0x0

    if-le v0, v1, :cond_11

    if-lez v1, :cond_11

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/RectF;->offset(FF)V

    :cond_11
    iget v0, p0, LAnyGlass;->open:F

    cmpg-float v1, v0, v2

    if-gtz v1, :cond_18

    return-void

    :cond_18
    iget-boolean v1, p0, LAnyGlass;->wasOpen:Z

    const/high16 v3, 0x40a00000    # 5.0f

    if-eqz v1, :cond_20

    move v1, v3

    goto :goto_23

    :cond_20
    const v1, 0x3f933333    # 1.15f

    :goto_23
    mul-float/2addr v0, v1

    invoke-static {v0}, LAnyGlass;->clamp(F)F

    move-result v0

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v1, v2, v0}, LAnyMaterial;->mix(FFF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->right:F

    iget v2, p0, LAnyGlass;->width:I

    int-to-float v2, v2

    invoke-static {v1, v2, v0}, LAnyMaterial;->mix(FFF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->right:F

    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, LAnyGlass;->height:I

    int-to-float v2, v2

    const/high16 v4, 0x42480000    # 50.0f

    iget v5, p0, LAnyGlass;->dp:F

    mul-float/2addr v5, v4

    add-float/2addr v2, v5

    iget v4, p0, LAnyGlass;->open:F

    iget-boolean v5, p0, LAnyGlass;->wasOpen:Z

    if-eqz v5, :cond_4d

    goto :goto_50

    :cond_4d
    const v3, 0x3f99999a    # 1.2f

    :goto_50
    mul-float/2addr v4, v3

    invoke-static {v4}, LAnyGlass;->clamp(F)F

    move-result v3

    invoke-static {v1, v2, v3}, LAnyMaterial;->mix(FFF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, LAnyGlass;->sheetTop:I

    int-to-float v1, v1

    invoke-direct {p0}, LAnyGlass;->inset()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v0

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/RectF;->top:F

    return-void
.end method

.method static outline(Landroid/graphics/Path;Landroid/graphics/RectF;FF)V
    .registers 5

    neg-float v0, p3

    invoke-virtual {p1, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    add-float/2addr p2, p3

    sget-object p3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p0, p1, p2, p2, p3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private pillWidth()F
    .registers 5

    iget v0, p0, LAnyGlass;->width:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    iget v2, p0, LAnyGlass;->side:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    iget-object v1, p0, LAnyGlass;->ids:[I

    array-length v2, v1

    const/4 v3, 0x5

    if-ne v2, v3, :cond_13

    const v1, 0x3e75c28f    # 0.24f

    goto :goto_1f

    :cond_13
    const/4 v2, 0x1

    array-length v1, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f970a3d    # 1.18f

    div-float v1, v2, v1

    :goto_1f
    mul-float/2addr v0, v1

    return v0
.end method

.method private placeButtons()V
    .registers 10

    iget-object v0, p0, LAnyGlass;->next:Landroid/view/View;

    if-eqz v0, :cond_14e

    iget-object v0, p0, LAnyGlass;->play:Landroid/view/View;

    if-eqz v0, :cond_14e

    iget-object v0, p0, LAnyGlass;->words:Landroid/view/View;

    if-nez v0, :cond_e

    goto/16 :goto_14e

    :cond_e
    iget-object v0, p0, LAnyGlass;->artist:Landroid/widget/TextView;

    if-eqz v0, :cond_2d

    iget-object v1, p0, LAnyGlass;->title:Landroid/widget/TextView;

    if-eqz v1, :cond_2d

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    iget-object v1, p0, LAnyGlass;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-eq v0, v1, :cond_2d

    iget-object v0, p0, LAnyGlass;->artist:Landroid/widget/TextView;

    iget-object v1, p0, LAnyGlass;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2d
    iget-object v0, p0, LAnyGlass;->next:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_39

    move v0, v1

    goto :goto_3a

    :cond_39
    move v0, v2

    :goto_3a
    const/4 v3, 0x0

    if-eqz v0, :cond_42

    iget-object v4, p0, LAnyGlass;->miniX:LAnySpring;

    iget v4, v4, LAnySpring;->x:F

    goto :goto_43

    :cond_42
    move v4, v3

    :goto_43
    if-eqz v0, :cond_54

    iget-object v0, p0, LAnyGlass;->next:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v5, p0, LAnyGlass;->play:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v5

    sub-int/2addr v0, v5

    int-to-float v0, v0

    goto :goto_55

    :cond_54
    move v0, v3

    :goto_55
    iget-object v5, p0, LAnyGlass;->play:Landroid/view/View;

    mul-float/2addr v0, v4

    invoke-virtual {v5, v0}, Landroid/view/View;->setTranslationX(F)V

    iget-object v5, p0, LAnyGlass;->next:Landroid/view/View;

    const/high16 v6, 0x3f000000    # 0.5f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_68

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v0

    goto :goto_6f

    :cond_68
    iget-object v7, p0, LAnyGlass;->content:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    :goto_6f
    invoke-virtual {v5, v7}, Landroid/view/View;->setTranslationX(F)V

    iget-object v5, p0, LAnyGlass;->next:Landroid/view/View;

    const v7, 0x400ccccd    # 2.2f

    mul-float/2addr v7, v4

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v7

    invoke-static {v3, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/view/View;->setAlpha(F)V

    iget-object v5, p0, LAnyGlass;->next:Landroid/view/View;

    cmpl-float v7, v4, v3

    const/4 v8, 0x0

    if-lez v7, :cond_96

    if-gez v6, :cond_96

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v4, v7

    iget v7, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v7

    invoke-static {v4}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object v4

    goto :goto_97

    :cond_96
    move-object v4, v8

    :goto_97
    invoke-virtual {v5, v4}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    iget-object v4, p0, LAnyGlass;->next:Landroid/view/View;

    if-gez v6, :cond_9f

    goto :goto_a0

    :cond_9f
    move v1, v2

    :goto_a0
    invoke-virtual {v4, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, LAnyGlass;->buttons:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v4, p0, LAnyGlass;->play:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v1, v4

    int-to-float v1, v1

    add-float/2addr v1, v0

    const/high16 v4, 0x40800000    # 4.0f

    iget v5, p0, LAnyGlass;->dp:F

    mul-float/2addr v5, v4

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v4, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    if-eq v4, v1, :cond_fc

    iget-object v4, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    if-le v1, v4, :cond_fc

    iget-object v4, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    sub-int v5, v1, v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    iget-object v7, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-static {v7, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/view/View;->measure(II)V

    iget-object v4, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    iget-object v6, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    iget-object v7, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    invoke-virtual {v4, v5, v6, v1, v7}, Landroid/view/View;->layout(IIII)V

    :cond_fc
    iget-object v1, p0, LAnyGlass;->buttons:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v4, p0, LAnyGlass;->play:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v1, v4

    int-to-float v1, v1

    add-float/2addr v1, v0

    const/high16 v0, 0x41000000    # 8.0f

    iget v4, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v0

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, LAnyGlass;->widenPlay(I)V

    iget-object v0, p0, LAnyGlass;->text:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v1, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    cmpl-float v1, v0, v3

    if-nez v1, :cond_12b

    iget-object v0, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    goto :goto_14e

    :cond_12b
    iget-object v1, p0, LAnyGlass;->words:Landroid/view/View;

    new-instance v4, Landroid/graphics/Rect;

    neg-float v5, v0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-int v5, v5

    iget-object v6, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float/2addr v6, v0

    float-to-int v0, v6

    iget-object v3, p0, LAnyGlass;->words:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-direct {v4, v5, v2, v0, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    :cond_14e
    :goto_14e
    return-void
.end method

.method private player()Lapple/Player;
    .registers 2

    :try_start_0
    iget-object v0, p0, LAnyGlass;->fragment:Ljava/lang/Object;

    check-cast v0, Lapple/MediaBrowserOwner;

    invoke-interface {v0}, Lapple/MediaBrowserOwner;->getMediaBrowser()Lapple/MediaBrowser;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    :catchall_9
    const/4 v0, 0x0

    return-object v0
.end method

.method private playerViews()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, LAnyGlass;->fragment:Ljava/lang/Object;

    check-cast v0, Lcom/apple/android/music/common/fragment/MusicContentFragment;

    invoke-virtual {v0}, Lcom/apple/android/music/common/fragment/MusicContentFragment;->getPlayer()Lcom/apple/android/music/player/fragment/PlayerMainFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->getScreen()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lapple/PlayerScreen;

    if-eqz v1, :cond_1f

    check-cast v0, Lapple/PlayerScreen;

    invoke-interface {v0}, Lapple/PlayerScreen;->getViews()Ljava/util/List;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-object v0

    :catchall_17
    move-exception v0

    const-string v1, "AnyGlass"

    const-string v2, "player"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1f
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private readLook()V
    .registers 6

    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v0}, Lapple/NavigationBar;->getItemTextColor()Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const v1, 0x101009e

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    const/high16 v1, -0x1000000

    or-int/2addr v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->luminance(I)F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    cmpl-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-lez v0, :cond_2b

    move v0, v1

    goto :goto_2c

    :cond_2b
    move v0, v2

    :goto_2c
    iget-object v3, p0, LAnyGlass;->dark:LAnySpring;

    iget v3, v3, LAnySpring;->to:F

    cmpl-float v3, v3, v0

    if-nez v3, :cond_35

    return-void

    :cond_35
    iget v3, p0, LAnyGlass;->width:I

    if-eqz v3, :cond_48

    iget-object v3, p0, LAnyGlass;->bar:LAnyGlass$Bar;

    iget-boolean v3, v3, LAnyGlass$Bar;->drawn:Z

    if-nez v3, :cond_40

    goto :goto_48

    :cond_40
    iget-object v3, p0, LAnyGlass;->dark:LAnySpring;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v0, v4, v1, v2}, LAnySpring;->go(FFFF)V

    goto :goto_4d

    :cond_48
    :goto_48
    iget-object v1, p0, LAnyGlass;->dark:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    :goto_4d
    invoke-virtual {p0}, LAnyGlass;->kick()V

    return-void
.end method

.method private readMenu()V
    .registers 12

    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v0}, Lapple/NavigationBar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v1

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    :goto_d
    if-ge v3, v1, :cond_2f

    invoke-interface {v0, v3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    mul-int/lit8 v4, v4, 0x1f

    invoke-interface {v5}, Landroid/view/MenuItem;->getItemId()I

    move-result v6

    add-int/2addr v4, v6

    invoke-interface {v5}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    add-int/2addr v4, v6

    invoke-interface {v5}, Landroid/view/MenuItem;->isVisible()Z

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_2f
    iget v3, p0, LAnyGlass;->menuStamp:I

    const/4 v5, 0x1

    if-eq v4, v3, :cond_d2

    iput v4, p0, LAnyGlass;->menuStamp:I

    move v3, v2

    move v4, v3

    :goto_38
    if-ge v3, v1, :cond_49

    invoke-interface {v0, v3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/MenuItem;->isVisible()Z

    move-result v6

    if-eqz v6, :cond_46

    add-int/lit8 v4, v4, 0x1

    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    :cond_49
    new-array v3, v4, [I

    iput-object v3, p0, LAnyGlass;->ids:[I

    new-array v3, v4, [Landroid/graphics/drawable/Drawable;

    iput-object v3, p0, LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;

    new-array v3, v4, [Landroid/graphics/drawable/Drawable;

    iput-object v3, p0, LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;

    new-array v3, v4, [Ljava/lang/String;

    iput-object v3, p0, LAnyGlass;->labels:[Ljava/lang/String;

    sub-int/2addr v4, v5

    iput v4, p0, LAnyGlass;->search:I

    move v3, v2

    move v4, v3

    :goto_5e
    if-ge v3, v1, :cond_c7

    invoke-interface {v0, v3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/MenuItem;->isVisible()Z

    move-result v7

    if-nez v7, :cond_6b

    goto :goto_c4

    :cond_6b
    iget-object v7, p0, LAnyGlass;->ids:[I

    invoke-interface {v6}, Landroid/view/MenuItem;->getItemId()I

    move-result v8

    aput v8, v7, v4

    iget-object v7, p0, LAnyGlass;->labels:[Ljava/lang/String;

    invoke-interface {v6}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-interface {v6}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iget-object v7, p0, LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;

    const/4 v8, 0x0

    if-eqz v6, :cond_a2

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v9

    if-nez v9, :cond_8f

    goto :goto_a2

    :cond_8f
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v9

    iget-object v10, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    goto :goto_a3

    :cond_a2
    :goto_a2
    move-object v9, v8

    :goto_a3
    aput-object v9, v7, v4

    iget-object v7, p0, LAnyGlass;->lone:[Landroid/graphics/drawable/Drawable;

    iget-object v9, p0, LAnyGlass;->icons:[Landroid/graphics/drawable/Drawable;

    aget-object v9, v9, v4

    if-nez v9, :cond_ae

    goto :goto_c0

    :cond_ae
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    iget-object v8, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    :goto_c0
    aput-object v8, v7, v4

    add-int/lit8 v4, v4, 0x1

    :goto_c4
    add-int/lit8 v3, v3, 0x1

    goto :goto_5e

    :cond_c7
    const/4 v0, -0x1

    iput v0, p0, LAnyGlass;->selected:I

    iget-object v0, p0, LAnyGlass;->fingers:LAnyGlass$Fingers;

    invoke-virtual {v0}, LAnyGlass$Fingers;->tabs()V

    invoke-virtual {p0}, LAnyGlass;->redraw()V

    :cond_d2
    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v0}, Lapple/NavigationBar;->getSelectedItemId()I

    move-result v0

    invoke-direct {p0, v0}, LAnyGlass;->at(I)I

    move-result v0

    if-ltz v0, :cond_115

    iget v1, p0, LAnyGlass;->selected:I

    if-eq v0, v1, :cond_115

    if-gez v1, :cond_e5

    move v2, v5

    :cond_e5
    if-ltz v1, :cond_e9

    iput v1, p0, LAnyGlass;->before:I

    :cond_e9
    iput v0, p0, LAnyGlass;->selected:I

    iget-object v1, p0, LAnyGlass;->fingers:LAnyGlass$Fingers;

    invoke-virtual {v1}, LAnyGlass$Fingers;->tabs()V

    if-nez v2, :cond_108

    iget-object v1, p0, LAnyGlass;->lens:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_100

    iget-boolean v1, p0, LAnyGlass;->small:Z

    if-eqz v1, :cond_100

    goto :goto_108

    :cond_100
    iget-boolean v1, p0, LAnyGlass;->lensHeld:Z

    if-nez v1, :cond_111

    invoke-direct {p0, v0}, LAnyGlass;->travel(I)V

    goto :goto_111

    :cond_108
    :goto_108
    iget-object v1, p0, LAnyGlass;->lensX:LAnySpring;

    invoke-direct {p0, v0}, LAnyGlass;->center(I)F

    move-result v0

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    :cond_111
    :goto_111
    invoke-virtual {p0}, LAnyGlass;->redraw()V

    goto :goto_143

    :cond_115
    if-ltz v0, :cond_143

    iget-boolean v1, p0, LAnyGlass;->lensHeld:Z

    if-nez v1, :cond_143

    iget-object v1, p0, LAnyGlass;->lens:LAnySpring;

    invoke-virtual {v1}, LAnySpring;->idle()Z

    move-result v1

    if-eqz v1, :cond_143

    iget-object v1, p0, LAnyGlass;->lensX:LAnySpring;

    invoke-virtual {v1}, LAnySpring;->idle()Z

    move-result v1

    if-eqz v1, :cond_143

    iget-object v1, p0, LAnyGlass;->lensX:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-direct {p0, v0}, LAnyGlass;->center(I)F

    move-result v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_143

    iget-object v1, p0, LAnyGlass;->lensX:LAnySpring;

    invoke-direct {p0, v0}, LAnyGlass;->center(I)F

    move-result v0

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    invoke-virtual {p0}, LAnyGlass;->redraw()V

    :cond_143
    :goto_143
    return-void
.end method

.method private readPage(Landroid/view/MotionEvent;)V
    .registers 9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_f2

    const/high16 v4, 0x3f800000    # 1.0f

    if-eq v0, v2, :cond_c2

    const/4 v5, 0x2

    if-eq v0, v5, :cond_15

    const/4 p1, 0x3

    if-eq v0, p1, :cond_c2

    goto/16 :goto_14c

    :cond_15
    iget-boolean v0, p0, LAnyGlass;->dragging:Z

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v5, p0, LAnyGlass;->lastY:F

    sub-float v5, v0, v5

    iput v0, p0, LAnyGlass;->lastY:F

    iget-boolean v6, p0, LAnyGlass;->judged:Z

    if-nez v6, :cond_71

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v3, p0, LAnyGlass;->downX:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v3, p0, LAnyGlass;->downY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v3, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v4, p1, v3

    if-gez v4, :cond_52

    cmpg-float v3, v0, v3

    if-gez v3, :cond_52

    return-void

    :cond_52
    iput-boolean v2, p0, LAnyGlass;->judged:Z

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5a

    const/4 p1, 0x0

    goto :goto_64

    :cond_5a
    iget-object p1, p0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    iget v0, p0, LAnyGlass;->downX:F

    iget v2, p0, LAnyGlass;->downY:F

    invoke-static {p1, v0, v2}, LAnyGlass;->scrollable(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p1

    :goto_64
    if-nez p1, :cond_69

    iput-boolean v1, p0, LAnyGlass;->dragging:Z

    return-void

    :cond_69
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, LAnyGlass;->scroller:Ljava/lang/ref/WeakReference;

    return-void

    :cond_71
    cmpl-float p1, v5, v3

    if-nez p1, :cond_76

    return-void

    :cond_76
    if-lez p1, :cond_79

    move v1, v2

    :cond_79
    iput-boolean v1, p0, LAnyGlass;->pullingDown:Z

    iget-boolean p1, p0, LAnyGlass;->small:Z

    if-eqz p1, :cond_87

    if-eqz v1, :cond_86

    iget-object p1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    :cond_86
    return-void

    :cond_87
    iget-object p1, p0, LAnyGlass;->scroller:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    cmpg-float v0, v5, v3

    if-gez v0, :cond_9c

    if-eqz p1, :cond_9b

    invoke-virtual {p1, v2}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_9c

    :cond_9b
    return-void

    :cond_9c
    iget p1, p0, LAnyGlass;->travelled:F

    sub-float/2addr p1, v5

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, LAnyGlass;->travelled:F

    const/high16 v0, 0x42100000    # 36.0f

    iget v1, p0, LAnyGlass;->dp:F

    mul-float/2addr v1, v0

    div-float/2addr p1, v1

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v0, p0, LAnyGlass;->pre:LAnySpring;

    const/high16 v1, 0x42700000    # 60.0f

    invoke-virtual {v0, p1, v1, v4, v3}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    cmpl-float p1, p1, v4

    if-ltz p1, :cond_14c

    invoke-virtual {p0, v2}, LAnyGlass;->shrink(Z)V

    goto/16 :goto_14c

    :cond_c2
    iget-boolean p1, p0, LAnyGlass;->dragging:Z

    if-eqz p1, :cond_ef

    iget-boolean p1, p0, LAnyGlass;->small:Z

    if-nez p1, :cond_ef

    iget p1, p0, LAnyGlass;->travelled:F

    const/high16 v0, 0x41600000    # 14.0f

    iget v5, p0, LAnyGlass;->dp:F

    mul-float/2addr v5, v0

    cmpl-float p1, p1, v5

    if-lez p1, :cond_dd

    iget-boolean p1, p0, LAnyGlass;->pullingDown:Z

    if-nez p1, :cond_dd

    invoke-virtual {p0, v2}, LAnyGlass;->shrink(Z)V

    goto :goto_ef

    :cond_dd
    iget-object p1, p0, LAnyGlass;->pre:LAnySpring;

    iget p1, p1, LAnySpring;->to:F

    cmpl-float p1, p1, v3

    if-eqz p1, :cond_ef

    iget-object p1, p0, LAnyGlass;->pre:LAnySpring;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v3, v0, v4, v3}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    :cond_ef
    :goto_ef
    iput-boolean v1, p0, LAnyGlass;->dragging:Z

    goto :goto_14c

    :cond_f2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, LAnyGlass;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, LAnyGlass;->lastY:F

    iput p1, p0, LAnyGlass;->downY:F

    iput-boolean v1, p0, LAnyGlass;->judged:Z

    iput v3, p0, LAnyGlass;->travelled:F

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object p1

    if-eqz p1, :cond_11f

    iget v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v4, 0x4

    if-eq v0, v4, :cond_11f

    iget p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_11f

    iget-boolean p1, p0, LAnyGlass;->flying:Z

    if-eqz p1, :cond_11d

    iget p1, p0, LAnyGlass;->flyTo:I

    if-ne p1, v4, :cond_11d

    goto :goto_11f

    :cond_11d
    move p1, v1

    goto :goto_120

    :cond_11f
    :goto_11f
    move p1, v2

    :goto_120
    iget v0, p0, LAnyGlass;->bottom:F

    iget-boolean v4, p0, LAnyGlass;->small:Z

    if-eqz v4, :cond_12c

    const/high16 v3, 0x42400000    # 48.0f

    iget v4, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v3

    goto :goto_13c

    :cond_12c
    iget v4, p0, LAnyGlass;->full:F

    iget-object v5, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    invoke-virtual {v5}, LAnyGlass$Mini;->getVisibility()I

    move-result v5

    if-nez v5, :cond_13b

    const/high16 v3, 0x42600000    # 56.0f

    iget v5, p0, LAnyGlass;->dp:F

    mul-float/2addr v3, v5

    :cond_13b
    add-float/2addr v4, v3

    :goto_13c
    sub-float/2addr v0, v4

    if-eqz p1, :cond_14a

    iget p1, p0, LAnyGlass;->width:I

    if-lez p1, :cond_14a

    iget p1, p0, LAnyGlass;->downY:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_14a

    move v1, v2

    :cond_14a
    iput-boolean v1, p0, LAnyGlass;->dragging:Z

    :cond_14c
    :goto_14c
    return-void
.end method

.method private readPull(Landroid/view/MotionEvent;)V
    .registers 13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_13

    iget-object v1, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_d
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    :cond_13
    iget-object v1, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_1a

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_1a
    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-ne v0, v1, :cond_92

    iget-boolean v4, p0, LAnyGlass;->miniHeld:Z

    if-eqz v4, :cond_92

    iget v4, p0, LAnyGlass;->open:F

    const v5, 0x3c23d70a    # 0.01f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_44

    iget-object p1, p0, LAnyGlass;->press:LAnySpring;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v3, v0, v2, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->sag:LAnySpring;

    const/high16 v0, 0x41c00000    # 24.0f

    invoke-virtual {p1, v3, v0, v2, v3}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->pull:LAnySpring;

    invoke-virtual {p1, v3, v0, v2, v3}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    return-void

    :cond_44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, LAnyGlass;->downY:F

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v5, p0, LAnyGlass;->sag:LAnySpring;

    iget v6, p0, LAnyGlass;->dp:F

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v6

    neg-float v4, v4

    const/high16 v8, 0x42b40000    # 90.0f

    mul-float/2addr v6, v8

    div-float/2addr v4, v6

    float-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    double-to-float v4, v9

    sub-float v4, v2, v4

    mul-float/2addr v7, v4

    invoke-virtual {v5, v7}, LAnySpring;->snap(F)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v4, p0, LAnyGlass;->downX:F

    sub-float/2addr p1, v4

    iget-object v4, p0, LAnyGlass;->pull:LAnySpring;

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    mul-float/2addr v5, v6

    iget v6, p0, LAnyGlass;->dp:F

    mul-float/2addr v5, v6

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    neg-float p1, p1

    iget v6, p0, LAnyGlass;->dp:F

    mul-float/2addr v6, v8

    div-float/2addr p1, v6

    float-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float p1, v6

    sub-float p1, v2, p1

    mul-float/2addr v5, p1

    invoke-virtual {v4, v5}, LAnySpring;->snap(F)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    :cond_92
    const/4 p1, 0x1

    if-eq v0, p1, :cond_98

    const/4 v4, 0x3

    if-ne v0, v4, :cond_f1

    :cond_98
    const/4 v4, 0x0

    iput-boolean v4, p0, LAnyGlass;->fingerDown:Z

    iput v3, p0, LAnyGlass;->letGoSpeed:F

    iget-object v5, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    if-eqz v5, :cond_ba

    const/16 v6, 0x3e8

    invoke-virtual {v5, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    if-ne v0, p1, :cond_af

    iget-object v0, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    goto :goto_b0

    :cond_af
    move v0, v3

    :goto_b0
    iput v0, p0, LAnyGlass;->letGoSpeed:F

    iget-object v0, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, LAnyGlass;->speed:Landroid/view/VelocityTracker;

    :cond_ba
    iget-boolean v0, p0, LAnyGlass;->miniHeld:Z

    if-eqz v0, :cond_de

    iget-object v0, p0, LAnyGlass;->press:LAnySpring;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v0, v3, v5, v2, v3}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlass;->lamp:LAnyGlow;

    invoke-virtual {v0}, LAnyGlow;->run()V

    iget-object v0, p0, LAnyGlass;->sag:LAnySpring;

    const v2, 0x3ee66666    # 0.45f

    const/high16 v5, 0x41a80000    # 21.0f

    invoke-virtual {v0, v3, v5, v2, v3}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlass;->pull:LAnySpring;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v0, v3, v5, v2, v3}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    :cond_de
    iput-boolean v4, p0, LAnyGlass;->miniHeld:Z

    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    if-eqz v0, :cond_f1

    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I

    if-ne v2, v1, :cond_f1

    iget-boolean v1, p0, LAnyGlass;->flying:Z

    if-nez v1, :cond_f1

    invoke-direct {p0, v0, p1}, LAnyGlass;->launch(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V

    :cond_f1
    return-void
.end method

.method private scale()F
    .registers 4

    iget-object v0, p0, LAnyGlass;->pre:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iget-object v0, p0, LAnyGlass;->swell:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    return v1
.end method

.method private static scrollable(Landroid/view/View;FF)Landroid/view/View;
    .registers 12

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    if-eqz v0, :cond_63

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_15
    if-ltz v3, :cond_63

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, p1

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, p2

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v6, v7

    invoke-virtual {v4}, Landroid/view/View;->getTranslationY()F

    move-result v7

    sub-float/2addr v6, v7

    const/4 v7, 0x0

    cmpg-float v8, v5, v7

    if-ltz v8, :cond_60

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_60

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    cmpl-float v7, v5, v7

    if-gez v7, :cond_60

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    cmpl-float v7, v6, v7

    if-ltz v7, :cond_59

    goto :goto_60

    :cond_59
    invoke-static {v4, v5, v6}, LAnyGlass;->scrollable(Landroid/view/View;FF)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_60

    return-object v4

    :cond_60
    :goto_60
    add-int/lit8 v3, v3, -0x1

    goto :goto_15

    :cond_63
    invoke-virtual {p0, v2}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_72

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    if-eqz p1, :cond_71

    goto :goto_72

    :cond_71
    move-object p0, v1

    :cond_72
    :goto_72
    return-object p0
.end method

.method private searchRect(Landroid/graphics/RectF;)V
    .registers 7

    iget v0, p0, LAnyGlass;->full:F

    const/high16 v1, 0x42400000    # 48.0f

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    iget-object v1, p0, LAnyGlass;->tall:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-static {v0, v2, v1}, LAnyMaterial;->mix(FFF)F

    move-result v0

    iget v1, p0, LAnyGlass;->width:I

    int-to-float v2, v1

    iget v3, p0, LAnyGlass;->side:F

    sub-float/2addr v2, v3

    sub-float/2addr v2, v0

    iget v4, p0, LAnyGlass;->bottom:F

    sub-float v0, v4, v0

    int-to-float v1, v1

    sub-float/2addr v1, v3

    invoke-virtual {p1, v2, v0, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-direct {p0}, LAnyGlass;->scale()F

    move-result v0

    iget v1, p0, LAnyGlass;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, p0, LAnyGlass;->bottom:F

    iget v4, p0, LAnyGlass;->full:F

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    invoke-static {p1, v0, v1, v3}, LAnyGlass;->grow(Landroid/graphics/RectF;FFF)V

    iget-object v0, p0, LAnyGlass;->dots:[LAnySpring;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v0, v0, LAnySpring;->x:F

    invoke-direct {p0, p1, v0}, LAnyGlass;->circle(Landroid/graphics/RectF;F)V

    return-void
.end method

.method private soften()V
    .registers 6

    iget v0, p0, LAnyGlass;->bottom:F

    iget v1, p0, LAnyGlass;->full:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x42c00000    # 96.0f

    iget v2, p0, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget-object v1, p0, LAnyGlass;->material:LAnyMaterial;

    iget-object v1, v1, LAnyMaterial;->soft:LAnyMaterial$Soft;

    iget v2, p0, LAnyGlass;->width:I

    iget v3, p0, LAnyGlass;->height:I

    sub-int/2addr v3, v0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, LAnyMaterial$Soft;->record(IIILandroid/graphics/RenderNode;)V

    return-void
.end method

.method private soften(Landroid/widget/TextView;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V

    const/high16 v0, 0x41900000    # 18.0f

    iget v1, p0, LAnyGlass;->dp:F

    mul-float/2addr v1, v0

    float-to-int v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFadingEdgeLength(I)V

    return-void
.end method

.method private sync()V
    .registers 6

    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v0}, Lapple/NavigationBar;->getHeight()I

    move-result v0

    if-eqz v0, :cond_102

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_102

    :cond_12
    iget-object v0, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v0}, Lapple/NavigationBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, p0, LAnyGlass;->width:I

    iget-object v2, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_49

    iget v1, p0, LAnyGlass;->height:I

    iget-object v2, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_49

    iget v1, p0, LAnyGlass;->bottom:F

    iget-object v2, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v2}, Lapple/NavigationBar;->getBottom()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-nez v1, :cond_49

    iget v1, p0, LAnyGlass;->full:F

    iget-object v2, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v2}, Lapple/NavigationBar;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_94

    :cond_49
    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    iput v1, p0, LAnyGlass;->width:I

    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    iput v1, p0, LAnyGlass;->height:I

    iget-object v1, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v1}, Lapple/NavigationBar;->getBottom()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, LAnyGlass;->bottom:F

    iget-object v1, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v1}, Lapple/NavigationBar;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, LAnyGlass;->full:F

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v0

    iget-object v1, p0, LAnyGlass;->nav:Lapple/NavigationBar;

    invoke-virtual {v1}, Lapple/NavigationBar;->getLeft()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, LAnyGlass;->side:F

    iget-object v0, p0, LAnyGlass;->material:LAnyMaterial;

    invoke-virtual {v0}, LAnyMaterial;->stale()V

    iget-object v0, p0, LAnyGlass;->gradients:Landroid/view/View;

    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, LAnyGlass;->width:I

    iget v4, p0, LAnyGlass;->height:I

    div-int/lit8 v4, v4, 0x2

    invoke-direct {v1, v3, v3, v2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, LAnyGlass;->redraw()V

    :cond_94
    invoke-direct {p0}, LAnyGlass;->readMenu()V

    iget v0, p0, LAnyGlass;->open:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a1

    invoke-direct {p0}, LAnyGlass;->keepPeek()V

    :cond_a1
    invoke-direct {p0}, LAnyGlass;->followSheet()V

    iget-object v0, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    invoke-virtual {v0}, LAnyGlass$Mini;->getVisibility()I

    move-result v0

    iget-object v2, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v0, v2, :cond_c0

    iget-object v0, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    iget-object v2, p0, LAnyGlass;->miniBlur:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    invoke-virtual {v0, v2}, LAnyGlass$Mini;->setVisibility(I)V

    invoke-virtual {p0}, LAnyGlass;->redraw()V

    :cond_c0
    invoke-direct {p0}, LAnyGlass;->findMini()V

    invoke-direct {p0}, LAnyGlass;->readLook()V

    invoke-direct {p0}, LAnyGlass;->keepPeek()V

    invoke-direct {p0}, LAnyGlass;->holdMini()V

    iget v0, p0, LAnyGlass;->open:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e0

    iget-object v0, p0, LAnyGlass;->lyrics:LAnyLyrics;

    iget-object v1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, LAnyLyrics;->sync(Landroid/view/View;)V

    iget-object v0, p0, LAnyGlass;->star:LAnyStar;

    iget-object v1, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, LAnyStar;->sync(Landroid/view/View;)V

    :cond_e0
    iget-boolean v0, p0, LAnyGlass;->small:Z

    if-eqz v0, :cond_102

    iget-boolean v0, p0, LAnyGlass;->pullingDown:Z

    if-eqz v0, :cond_102

    iget-object v0, p0, LAnyGlass;->scroller:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_ff

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_ff

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v0

    if-nez v0, :cond_102

    :cond_ff
    invoke-virtual {p0, v3}, LAnyGlass;->shrink(Z)V

    :cond_102
    :goto_102
    return-void
.end method

.method private travel(I)V
    .registers 7

    iget-object v0, p0, LAnyGlass;->lens:LAnySpring;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x41f00000    # 30.0f

    const v3, 0x3f4ccccd    # 0.8f

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlass;->swell:LAnySpring;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1, v2, v3, v4}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlass;->lensX:LAnySpring;

    invoke-direct {p0, p1}, LAnyGlass;->center(I)F

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    const v3, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v1, v2, v3, v4}, LAnySpring;->go(FFFF)V

    iput p1, p0, LAnyGlass;->landing:I

    invoke-virtual {p0}, LAnyGlass;->kick()V

    return-void
.end method

.method static travels()Z
    .registers 2

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v1, 0x0

    goto :goto_c

    :cond_8
    invoke-direct {v0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v1

    :goto_c
    if-eqz v1, :cond_16

    invoke-direct {v0, v1}, LAnyGlass;->moves(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method private widenPlay(I)V
    .registers 7

    iget-boolean v0, p0, LAnyGlass;->small:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p0, LAnyGlass;->miniX:LAnySpring;

    invoke-virtual {v0}, LAnySpring;->idle()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    if-eqz v0, :cond_19

    iget-object v2, p0, LAnyGlass;->content:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_1a

    :cond_19
    move v2, v1

    :goto_1a
    if-eqz v0, :cond_23

    iget-object v3, p0, LAnyGlass;->content:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    goto :goto_24

    :cond_23
    move v3, v1

    :goto_24
    if-nez v0, :cond_27

    move p1, v1

    :cond_27
    iget-object v4, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    if-ne v4, p1, :cond_3a

    iget-object v4, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    if-ne v4, v2, :cond_3a

    iget-object v4, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    if-ne v4, v3, :cond_3a

    return-void

    :cond_3a
    iget-object v4, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    invoke-virtual {v4, p1, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p1, p0, LAnyGlass;->content:Landroid/view/View;

    if-eqz v0, :cond_4d

    new-instance v0, Landroid/view/TouchDelegate;

    iget-object v1, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    iget-object v2, p0, LAnyGlass;->play:Landroid/view/View;

    invoke-direct {v0, v1, v2}, Landroid/view/TouchDelegate;-><init>(Landroid/graphics/Rect;Landroid/view/View;)V

    goto :goto_4e

    :cond_4d
    const/4 v0, 0x0

    :goto_4e
    invoke-virtual {p1, v0}, Landroid/view/View;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    return-void
.end method


# virtual methods
.method public backdrop()I
    .registers 2

    iget-object v0, p0, LAnyGlass;->material:LAnyMaterial;

    iget v0, v0, LAnyMaterial;->backdrop:I

    return v0
.end method

.method beforeTouch(Landroid/view/MotionEvent;)V
    .registers 8

    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyGlass;->fingerDown:Z

    iget v1, p0, LAnyGlass;->open:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_20

    iget-object v1, p0, LAnyGlass;->star:LAnyStar;

    iget-object v3, p0, LAnyGlass;->sheet:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v1, v3, v4, v5}, LAnyStar;->touch(Landroid/view/View;FF)V

    :cond_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v1}, LAnyGlass;->catchSheet(F)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    invoke-direct {p0, v1}, LAnyGlass;->miniRect(Landroid/graphics/RectF;)V

    iget v3, p0, LAnyGlass;->open:F

    cmpl-float v2, v3, v2

    if-nez v2, :cond_4c

    iget-object v2, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    invoke-virtual {v2}, LAnyGlass$Mini;->getVisibility()I

    move-result v2

    if-nez v2, :cond_4c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 v0, 0x0

    :goto_4d
    iput-boolean v0, p0, LAnyGlass;->miniHeld:Z
    :try_end_4f
    .catchall {:try_start_0 .. :try_end_4f} :catchall_50

    goto :goto_58

    :catchall_50
    move-exception p1

    const-string v0, "AnyGlass"

    const-string v1, "touch"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_58
    return-void
.end method

.method public covered()Z
    .registers 3

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public doFrame(J)V
    .registers 12

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyGlass;->running:Z

    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_c

    return-void

    :cond_c
    iget-object v1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWindowVisibility()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    iput-boolean v2, p0, LAnyGlass;->paused:Z

    return-void

    :cond_18
    iget-wide v3, p0, LAnyGlass;->last:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_24

    const v1, 0x3c088889

    goto :goto_32

    :cond_24
    sub-long v3, p1, v3

    long-to-float v1, v3

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v3

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :goto_32
    iput-wide p1, p0, LAnyGlass;->last:J

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_3c

    const/high16 v1, 0x41200000    # 10.0f

    :cond_3c
    iget-boolean p1, p0, LAnyGlass;->flying:Z

    const p2, 0x3ecccccd    # 0.4f

    if-eqz p1, :cond_4d

    iget-object p1, p0, LAnyGlass;->fly:LAnySpring;

    invoke-virtual {p1, v1, p2}, LAnySpring;->step(FF)Z

    move-result p1

    if-eqz p1, :cond_4d

    move p1, v2

    goto :goto_4e

    :cond_4d
    move p1, v0

    :goto_4e
    invoke-direct {p0}, LAnyGlass;->flight()V

    iget-object v3, p0, LAnyGlass;->split:LAnySpring;

    const v4, 0x3b03126f    # 0.002f

    invoke-virtual {v3, v1, v4}, LAnySpring;->step(FF)Z

    move-result v3

    iget-object v5, p0, LAnyGlass;->tall:LAnySpring;

    invoke-virtual {v5, v1, v4}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->miniX:LAnySpring;

    invoke-virtual {v5, v1, v4}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->miniY:LAnySpring;

    invoke-virtual {v5, v1, v4}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->pre:LAnySpring;

    invoke-virtual {v5, v1, v4}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->solid:LAnySpring;

    const v6, 0x3b83126f    # 0.004f

    invoke-virtual {v5, v1, v6}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr p1, v5

    iget-object v5, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {v5, v1, v6}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr p1, v5

    iget-object v5, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {v5, v1, v6}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr p1, v5

    iget-object v5, p0, LAnyGlass;->sag:LAnySpring;

    const v7, 0x3e4ccccd    # 0.2f

    invoke-virtual {v5, v1, v7}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr p1, v5

    or-int/2addr p1, v3

    iget-object v3, p0, LAnyGlass;->fly:LAnySpring;

    invoke-virtual {v3}, LAnySpring;->idle()Z

    move-result v3

    if-eqz v3, :cond_b9

    iget-object v3, p0, LAnyGlass;->solid:LAnySpring;

    invoke-virtual {v3}, LAnySpring;->idle()Z

    move-result v3

    if-eqz v3, :cond_b9

    iget-object v3, p0, LAnyGlass;->body:LAnySpring;

    invoke-virtual {v3}, LAnySpring;->idle()Z

    move-result v3

    if-eqz v3, :cond_b9

    iget-object v3, p0, LAnyGlass;->label:LAnySpring;

    invoke-virtual {v3}, LAnySpring;->idle()Z

    move-result v3

    if-nez v3, :cond_bc

    :cond_b9
    invoke-direct {p0}, LAnyGlass;->blendPlayer()V

    :cond_bc
    iget-object v3, p0, LAnyGlass;->press:LAnySpring;

    invoke-virtual {v3, v1, v4}, LAnySpring;->step(FF)Z

    move-result v3

    iget-object v5, p0, LAnyGlass;->pull:LAnySpring;

    invoke-virtual {v5, v1, v7}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->text:LAnySpring;

    const v8, 0x3e99999a    # 0.3f

    invoke-virtual {v5, v1, v8}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->dark:LAnySpring;

    const v8, 0x3c23d70a    # 0.01f

    invoke-virtual {v5, v1, v8}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    or-int/2addr p1, v3

    iget-object v3, p0, LAnyGlass;->beam:LAnyGlow;

    invoke-virtual {v3, v1}, LAnyGlow;->step(F)Z

    move-result v3

    iget-object v5, p0, LAnyGlass;->lamp:LAnyGlow;

    invoke-virtual {v5, v1}, LAnyGlow;->step(F)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->settled:LAnySpring;

    invoke-virtual {v5, v1, v4}, LAnySpring;->step(FF)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, p0, LAnyGlass;->shineX:LAnySpring;

    invoke-virtual {v5, v1, p2}, LAnySpring;->step(FF)Z

    move-result p2

    or-int/2addr p2, v3

    or-int/2addr p1, p2

    iget-object p2, p0, LAnyGlass;->dots:[LAnySpring;

    aget-object p2, p2, v0

    invoke-virtual {p2, v1, v4}, LAnySpring;->step(FF)Z

    move-result p2

    iget-object v0, p0, LAnyGlass;->dots:[LAnySpring;

    aget-object v0, v0, v2

    invoke-virtual {v0, v1, v4}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr p2, v0

    iget-object v0, p0, LAnyGlass;->swell:LAnySpring;

    invoke-virtual {v0, v1, v4}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr p2, v0

    iget-object v0, p0, LAnyGlass;->lensX:LAnySpring;

    invoke-virtual {v0, v1, v7}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr p2, v0

    or-int/2addr p1, p2

    iget-object p2, p0, LAnyGlass;->lensStretch:LAnySpring;

    iget-object v0, p0, LAnyGlass;->lensX:LAnySpring;

    iget v0, v0, LAnySpring;->v:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x44610000    # 900.0f

    iget v4, p0, LAnyGlass;->dp:F

    mul-float/2addr v4, v3

    div-float/2addr v0, v4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v4, 0x41c00000    # 24.0f

    const/4 v5, 0x0

    invoke-virtual {p2, v0, v4, v3, v5}, LAnySpring;->go(FFFF)V

    iget-object p2, p0, LAnyGlass;->lensStretch:LAnySpring;

    invoke-virtual {p2, v1, v8}, LAnySpring;->step(FF)Z

    move-result p2

    or-int/2addr p1, p2

    iget p2, p0, LAnyGlass;->landing:I

    if-ltz p2, :cond_16e

    iget-object p2, p0, LAnyGlass;->lensX:LAnySpring;

    iget p2, p2, LAnySpring;->x:F

    iget-object v0, p0, LAnyGlass;->lensX:LAnySpring;

    iget v0, v0, LAnySpring;->to:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x41600000    # 14.0f

    iget v3, p0, LAnyGlass;->dp:F

    mul-float/2addr v3, v0

    cmpg-float p2, p2, v3

    if-gez p2, :cond_16e

    const/4 p2, -0x1

    iput p2, p0, LAnyGlass;->landing:I

    iget-object p2, p0, LAnyGlass;->lens:LAnySpring;

    const/high16 v0, 0x41a80000    # 21.0f

    const v3, 0x3f3851ec    # 0.72f

    invoke-virtual {p2, v5, v0, v3, v5}, LAnySpring;->go(FFFF)V

    iget-object p2, p0, LAnyGlass;->swell:LAnySpring;

    const/high16 v0, 0x41900000    # 18.0f

    const v3, 0x3f4ccccd    # 0.8f

    invoke-virtual {p2, v5, v0, v3, v5}, LAnySpring;->go(FFFF)V

    :cond_16e
    iget-object p2, p0, LAnyGlass;->lens:LAnySpring;

    invoke-virtual {p2, v1, v6}, LAnySpring;->step(FF)Z

    move-result p2

    or-int/2addr p1, p2

    iget-object p2, p0, LAnyGlass;->top:Ljava/lang/Object;

    const v0, 0x3c888889

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p2, v0}, LAnyBar;->step(Ljava/lang/Object;F)Z

    move-result p2

    or-int/2addr p1, p2

    iget-object p2, p0, LAnyGlass;->material:LAnyMaterial;

    iget-object v0, p0, LAnyGlass;->dark:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iput v0, p2, LAnyMaterial;->dark:F

    invoke-virtual {p0}, LAnyGlass;->place()V

    iget-object p2, p0, LAnyGlass;->touch:LAnyMiniTouch;

    invoke-virtual {p2}, LAnyMiniTouch;->frame()V

    invoke-virtual {p0}, LAnyGlass;->redraw()V

    if-nez p1, :cond_1ac

    iget p1, p0, LAnyGlass;->landing:I

    if-gez p1, :cond_1ac

    iget-object p1, p0, LAnyGlass;->touch:LAnyMiniTouch;

    invoke-virtual {p1}, LAnyMiniTouch;->waiting()Z

    move-result p1

    if-eqz p1, :cond_1a5

    goto :goto_1ac

    :cond_1a5
    invoke-direct {p0}, LAnyGlass;->keepPeek()V

    invoke-virtual {p0}, LAnyGlass;->place()V

    goto :goto_1b3

    :cond_1ac
    :goto_1ac
    iput-boolean v2, p0, LAnyGlass;->running:Z

    iget-object p1, p0, LAnyGlass;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :goto_1b3
    return-void
.end method

.method floating(Landroid/graphics/Path;F)V
    .registers 7

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gez v0, :cond_56

    iget v0, p0, LAnyGlass;->width:I

    if-nez v0, :cond_d

    goto :goto_56

    :cond_d
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    invoke-direct {p0, v0}, LAnyGlass;->barRect(Landroid/graphics/RectF;)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {p1, v0, v1, p2}, LAnyGlass;->outline(Landroid/graphics/Path;Landroid/graphics/RectF;FF)V

    iget-object v1, p0, LAnyGlass;->split:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_33

    invoke-direct {p0, v0}, LAnyGlass;->searchRect(Landroid/graphics/RectF;)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v2

    invoke-static {p1, v0, v1, p2}, LAnyGlass;->outline(Landroid/graphics/Path;Landroid/graphics/RectF;FF)V

    :cond_33
    iget-object v1, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    invoke-virtual {v1}, LAnyGlass$Mini;->getVisibility()I

    move-result v1

    if-nez v1, :cond_51

    invoke-direct {p0, v0}, LAnyGlass;->openingRect(Landroid/graphics/RectF;)V

    iget v1, p0, LAnyGlass;->open:F

    cmpl-float v1, v1, v3

    if-lez v1, :cond_49

    invoke-direct {p0}, LAnyGlass;->openingRadius()F

    move-result v1

    goto :goto_4e

    :cond_49
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v2

    :goto_4e
    invoke-static {p1, v0, v1, p2}, LAnyGlass;->outline(Landroid/graphics/Path;Landroid/graphics/RectF;FF)V

    :cond_51
    iget-object v0, p0, LAnyGlass;->top:Ljava/lang/Object;

    invoke-static {v0, p1, p2}, LAnyBar;->floating(Ljava/lang/Object;Landroid/graphics/Path;F)V

    :cond_56
    :goto_56
    return-void
.end method

.method hideWords(Z)V
    .registers 3

    iget-object v0, p0, LAnyGlass;->words:Landroid/view/View;

    if-eqz v0, :cond_d

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_a

    :cond_8
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_a
    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_d
    return-void
.end method

.method public holds(Landroid/view/View;)Z
    .registers 3

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_11

    iget-object v0, p0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    if-ne p1, v0, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public kick()V
    .registers 3

    iget-boolean v0, p0, LAnyGlass;->running:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyGlass;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LAnyGlass;->last:J

    iget-object v0, p0, LAnyGlass;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method nextNames()[Ljava/lang/CharSequence;
    .registers 9

    invoke-direct {p0}, LAnyGlass;->player()Lapple/Player;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    invoke-interface {v0}, Lapple/Player;->getCurrentTimeline()Lapple/Timeline;

    move-result-object v2

    if-eqz v2, :cond_63

    invoke-virtual {v2}, Lapple/Timeline;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_63

    :cond_15
    invoke-interface {v0}, Lapple/Player;->getCurrentMediaItemIndex()I

    move-result v3

    invoke-interface {v0}, Lapple/Player;->getRepeatMode()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_23

    move v4, v5

    goto :goto_27

    :cond_23
    invoke-interface {v0}, Lapple/Player;->getRepeatMode()I

    move-result v4

    :goto_27
    invoke-interface {v0}, Lapple/Player;->getShuffleModeEnabled()Z

    move-result v7

    invoke-virtual {v2, v3, v4, v7}, Lapple/Timeline;->getNextWindowIndex(IIZ)I

    move-result v3

    if-ltz v3, :cond_63

    invoke-interface {v0}, Lapple/Player;->getCurrentMediaItemIndex()I

    move-result v0

    if-ne v3, v0, :cond_38

    goto :goto_63

    :cond_38
    new-instance v0, Lapple/Timeline$Window;

    invoke-direct {v0}, Lapple/Timeline$Window;-><init>()V

    invoke-virtual {v2, v3, v0}, Lapple/Timeline;->getWindow(ILapple/Timeline$Window;)V

    iget-object v2, v0, Lapple/Timeline$Window;->mediaItem:Lapple/MediaItem;

    if-nez v2, :cond_46

    move-object v0, v1

    goto :goto_4a

    :cond_46
    iget-object v0, v0, Lapple/Timeline$Window;->mediaItem:Lapple/MediaItem;

    iget-object v0, v0, Lapple/MediaItem;->mediaMetadata:Lapple/MediaMetadata;

    :goto_4a
    if-eqz v0, :cond_63

    iget-object v2, v0, Lapple/MediaMetadata;->title:Ljava/lang/CharSequence;

    if-nez v2, :cond_51

    goto :goto_63

    :cond_51
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/CharSequence;

    iget-object v2, v0, Lapple/MediaMetadata;->title:Ljava/lang/CharSequence;

    aput-object v2, v1, v5

    iget-object v2, v0, Lapple/MediaMetadata;->artist:Ljava/lang/CharSequence;

    if-nez v2, :cond_5f

    const-string v0, ""

    goto :goto_61

    :cond_5f
    iget-object v0, v0, Lapple/MediaMetadata;->artist:Ljava/lang/CharSequence;

    :goto_61
    aput-object v0, v1, v6

    :cond_63
    :goto_63
    return-object v1
.end method

.method night()Z
    .registers 3

    iget v0, p0, LAnyGlass;->open:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_13

    iget-object v0, p0, LAnyGlass;->dark:LAnySpring;

    iget v0, v0, LAnySpring;->to:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method onPlay(FF)Z
    .registers 4

    iget-object v0, p0, LAnyGlass;->playZone:Landroid/graphics/Rect;

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method

.method public onPreDraw()Z
    .registers 4

    iget-boolean v0, p0, LAnyGlass;->paused:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyGlass;->paused:Z

    invoke-virtual {p0}, LAnyGlass;->kick()V

    :cond_a
    :try_start_a
    invoke-direct {p0}, LAnyGlass;->sync()V

    iget-object v0, p0, LAnyGlass;->top:Ljava/lang/Object;

    invoke-static {v0}, LAnyBar;->sync(Ljava/lang/Object;)V
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_13

    goto :goto_1b

    :catchall_13
    move-exception v0

    const-string v1, "AnyGlass"

    const-string v2, "sync"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1b
    const/4 v0, 0x1

    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, LAnyGlass;->alive:Ljava/lang/ref/WeakReference;

    iget-object p1, p0, LAnyGlass;->follow:LAnyFollow;

    invoke-virtual {p1}, LAnyFollow;->start()V

    iget-object p1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_22

    return-void

    :cond_22
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, LAnyGlass;->material:LAnyMaterial;

    instance-of v2, v0, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v3, -0x1000000

    if-eqz v2, :cond_3d

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    or-int/2addr v3, v0

    :cond_3d
    iput v3, v1, LAnyMaterial;->backdrop:I

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    instance-of v1, v0, LAnyTouchSpy;

    if-eqz v1, :cond_50

    check-cast v0, LAnyTouchSpy;

    iput-object p0, v0, LAnyTouchSpy;->glass:LAnyGlass;

    goto :goto_5a

    :cond_50
    if-eqz v0, :cond_5a

    new-instance v1, LAnyTouchSpy;

    invoke-direct {v1, v0, p0}, LAnyTouchSpy;-><init>(Landroid/view/Window$Callback;LAnyGlass;)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    :cond_5a
    :goto_5a
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget-object p1, p0, LAnyGlass;->follow:LAnyFollow;

    invoke-virtual {p1}, LAnyFollow;->stop()V

    iget-object p1, p0, LAnyGlass;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, LAnyGlass;->running:Z

    iget-object p1, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, LAnyGlass;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_25

    move-object p1, v0

    goto :goto_2d

    :cond_25
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p1

    :goto_2d
    instance-of v1, p1, LAnyTouchSpy;

    if-eqz v1, :cond_39

    check-cast p1, LAnyTouchSpy;

    iget-object v1, p1, LAnyTouchSpy;->glass:LAnyGlass;

    if-ne v1, p0, :cond_39

    iput-object v0, p1, LAnyTouchSpy;->glass:LAnyGlass;

    :cond_39
    return-void
.end method

.method pageTouch(Landroid/view/MotionEvent;)V
    .registers 4

    :try_start_0
    invoke-direct {p0, p1}, LAnyGlass;->readPage(Landroid/view/MotionEvent;)V

    invoke-direct {p0, p1}, LAnyGlass;->readPull(Landroid/view/MotionEvent;)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception p1

    const-string v0, "AnyGlass"

    const-string v1, "page"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_f
    return-void
.end method

.method public picture()Landroid/graphics/RenderNode;
    .registers 2

    iget-object v0, p0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    iget-object v0, v0, Leightbitlab/com/blurview/BlurTarget;->node:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method place()V
    .registers 10

    iget-object v0, p0, LAnyGlass;->content:Landroid/view/View;

    if-eqz v0, :cond_e3

    iget-boolean v1, p0, LAnyGlass;->placing:Z

    if-nez v1, :cond_e3

    iget v1, p0, LAnyGlass;->width:I

    if-eqz v1, :cond_e3

    iget v1, p0, LAnyGlass;->appPeek:I

    if-gtz v1, :cond_12

    goto/16 :goto_e3

    :cond_12
    invoke-direct {p0}, LAnyGlass;->behavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v1

    if-nez v1, :cond_19

    return-void

    :cond_19
    const/4 v2, 0x1

    iput-boolean v2, p0, LAnyGlass;->placing:Z

    const/4 v2, 0x0

    :try_start_1d
    iget v3, p0, LAnyGlass;->side:F

    iget v4, p0, LAnyGlass;->dp:F

    const/high16 v5, 0x42740000    # 61.0f

    mul-float/2addr v4, v5

    iget-object v5, p0, LAnyGlass;->miniX:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v5, p0, LAnyGlass;->width:I

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v3, v6

    sub-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v5, p0, LAnyGlass;->dp:F

    const/high16 v7, 0x42400000    # 48.0f

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {p0}, LAnyGlass;->drop()F

    move-result v7

    iget-object v8, p0, LAnyGlass;->miniY:LAnySpring;

    iget v8, v8, LAnySpring;->x:F

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v8, p0, LAnyGlass;->appPeek:I

    iget v1, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I

    sub-int/2addr v8, v1

    sub-int/2addr v7, v8

    iget v1, p0, LAnyGlass;->late:I

    sub-int/2addr v7, v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-ne v1, v3, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-ne v1, v5, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v1

    if-eqz v1, :cond_77

    :cond_6a
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v3, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-static {v5, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {v0, v8, v1}, Landroid/view/View;->measure(II)V

    :cond_77
    add-int v1, v4, v3

    add-int v8, v7, v5

    invoke-virtual {v0, v4, v7, v1, v8}, Landroid/view/View;->layout(IIII)V

    iget-object v1, p0, LAnyGlass;->pre:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    const v4, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v1, v4, v1

    iget-object v7, p0, LAnyGlass;->press:LAnySpring;

    iget v7, v7, LAnySpring;->x:F

    const v8, 0x3cf5c28f    # 0.03f

    mul-float/2addr v7, v8

    add-float/2addr v7, v4

    mul-float/2addr v1, v7

    int-to-float v3, v3

    div-float/2addr v3, v6

    invoke-virtual {v0, v3}, Landroid/view/View;->setPivotX(F)V

    int-to-float v3, v5

    div-float/2addr v3, v6

    iget v5, p0, LAnyGlass;->bottom:F

    iget v7, p0, LAnyGlass;->full:F

    div-float v6, v7, v6

    sub-float v6, v5, v6

    sub-float/2addr v5, v7

    iget v7, p0, LAnyGlass;->dp:F

    const/high16 v8, 0x42000000    # 32.0f

    mul-float/2addr v7, v8

    sub-float/2addr v5, v7

    invoke-direct {p0}, LAnyGlass;->drop()F

    move-result v7

    iget-object v8, p0, LAnyGlass;->miniY:LAnySpring;

    iget v8, v8, LAnySpring;->x:F

    mul-float/2addr v7, v8

    add-float/2addr v5, v7

    sub-float/2addr v6, v5

    iget-object v5, p0, LAnyGlass;->pre:LAnySpring;

    iget v5, v5, LAnySpring;->x:F

    const/4 v7, 0x0

    cmpl-float v5, v5, v7

    if-lez v5, :cond_bf

    goto :goto_c0

    :cond_bf
    move v4, v7

    :goto_c0
    mul-float/2addr v6, v4

    add-float/2addr v3, v6

    invoke-virtual {v0, v3}, Landroid/view/View;->setPivotY(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object v1, p0, LAnyGlass;->pull:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    iget-object v1, p0, LAnyGlass;->sag:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    invoke-direct {p0}, LAnyGlass;->placeButtons()V
    :try_end_dc
    .catchall {:try_start_1d .. :try_end_dc} :catchall_df

    iput-boolean v2, p0, LAnyGlass;->placing:Z

    return-void

    :catchall_df
    move-exception v0

    iput-boolean v2, p0, LAnyGlass;->placing:Z

    throw v0

    :cond_e3
    :goto_e3
    return-void
.end method

.method redraw()V
    .registers 2

    iget-object v0, p0, LAnyGlass;->bar:LAnyGlass$Bar;

    invoke-virtual {v0}, LAnyGlass$Bar;->invalidate()V

    iget-object v0, p0, LAnyGlass;->mini:LAnyGlass$Mini;

    invoke-virtual {v0}, LAnyGlass$Mini;->invalidate()V

    return-void
.end method

.method shrink(Z)V
    .registers 10

    iget-boolean v0, p0, LAnyGlass;->small:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, LAnyGlass;->small:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyGlass;->pullingDown:Z

    const/4 v1, 0x0

    iput v1, p0, LAnyGlass;->travelled:F

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_13

    move v3, v2

    goto :goto_14

    :cond_13
    move v3, v1

    :goto_14
    if-nez p1, :cond_19

    invoke-direct {p0}, LAnyGlass;->keepPeek()V

    :cond_19
    iget-object v4, p0, LAnyGlass;->split:LAnySpring;

    if-eqz p1, :cond_20

    const/high16 v5, 0x41e80000    # 29.0f

    goto :goto_22

    :cond_20
    const/high16 v5, 0x42080000    # 34.0f

    :goto_22
    invoke-virtual {v4, v3, v5, v2, v1}, LAnySpring;->go(FFFF)V

    iget-object v4, p0, LAnyGlass;->tall:LAnySpring;

    if-eqz p1, :cond_2c

    const/high16 v5, 0x41a80000    # 21.0f

    goto :goto_2e

    :cond_2c
    const/high16 v5, 0x42280000    # 42.0f

    :goto_2e
    invoke-virtual {v4, v3, v5, v2, v1}, LAnySpring;->go(FFFF)V

    iget-object v4, p0, LAnyGlass;->miniX:LAnySpring;

    const/high16 v5, 0x41c80000    # 25.0f

    if-eqz p1, :cond_3a

    const/high16 v6, 0x41b80000    # 23.0f

    goto :goto_3b

    :cond_3a
    move v6, v5

    :goto_3b
    if-eqz p1, :cond_41

    const v7, 0x3c449ba6    # 0.012f

    goto :goto_42

    :cond_41
    move v7, v1

    :goto_42
    invoke-virtual {v4, v3, v6, v2, v7}, LAnySpring;->go(FFFF)V

    iget-object v4, p0, LAnyGlass;->miniY:LAnySpring;

    if-eqz p1, :cond_4b

    const/high16 v5, 0x41800000    # 16.0f

    :cond_4b
    if-eqz p1, :cond_51

    const v6, 0x3f733333    # 0.95f

    goto :goto_54

    :cond_51
    const v6, 0x3f666666    # 0.9f

    :goto_54
    if-eqz p1, :cond_5a

    const p1, 0x3cf5c28f    # 0.03f

    goto :goto_5d

    :cond_5a
    const p1, 0x3c23d70a    # 0.01f

    :goto_5d
    invoke-virtual {v4, v3, v5, v6, p1}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->pre:LAnySpring;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {p1, v1, v3, v2, v1}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass;->lensX:LAnySpring;

    iget v1, p0, LAnyGlass;->selected:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p0, v0}, LAnyGlass;->center(I)F

    move-result v0

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    invoke-virtual {p0}, LAnyGlass;->kick()V

    return-void
.end method

.method skip(I)V
    .registers 3

    invoke-direct {p0}, LAnyGlass;->player()Lapple/Player;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-lez p1, :cond_d

    invoke-interface {v0}, Lapple/Player;->seekToNextMediaItem()V

    goto :goto_10

    :cond_d
    invoke-interface {v0}, Lapple/Player;->seekToPreviousMediaItem()V

    :goto_10
    return-void
.end method

.method public top()F
    .registers 4

    iget-object v0, p0, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    goto :goto_1a

    :cond_a
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    int-to-float v0, v0

    :goto_1a
    return v0
.end method

.method wordsLeft()F
    .registers 2

    iget-object v0, p0, LAnyGlass;->words:Landroid/view/View;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_b

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    :goto_b
    return v0
.end method

.method wordsWidth()F
    .registers 2

    iget-object v0, p0, LAnyGlass;->words:Landroid/view/View;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_b

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    :goto_b
    return v0
.end method
