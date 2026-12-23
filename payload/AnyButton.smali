.class public final LAnyButton;
.super Ljava/lang/Object;
.source "AnyButton.java"

# interfaces
.implements Lapple/Function1;
.implements Lapple/Function0;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyButton$Look;,
        LAnyButton$Mark;
    }
.end annotation


# static fields
.field static final BACK:I = 0x2

.field static final CLOSE:I = 0x5

.field static final DONE:I = 0x4

.field static final MORE:I = 0x1

.field private static final NAMES:[[Ljava/lang/String;

.field static final OTHER:I = 0x0

.field static final SHARE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "AnyButton"

.field private static glass:LAnyGlass;

.field private static in:Landroid/app/Activity;

.field private static nothing:Leightbitlab/com/blurview/BlurTarget;

.field private static now:LAnyButton;


# instance fields
.field private final app:Lapple/Function1;

.field born:J

.field private drop:Ljava/lang/Object;

.field private fill:I

.field fresh:Z

.field final icon:Landroid/graphics/RenderNode;

.field kind:I

.field private final look:LAnyButton$Look;

.field mark:LAnyButton$Mark;

.field off:F

.field on:LAnyBar$Shape;

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final place:Landroid/graphics/RenderNode;

.field private ring:I

.field seat:F

.field final seen:LAnySpring;

.field final shown:Landroid/graphics/RenderNode;

.field since:J

.field private taken:Z

.field private tap:Lapple/Function0;

.field tint:I

.field private final unseen:Landroid/graphics/RenderNode;

.field whole:Z

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const/4 v0, 0x5

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "more_options"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    aput-object v2, v0, v4

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v5, "navigate_up"

    aput-object v5, v3, v4

    const-string v5, "nav_app_bar_navigate_up_description"

    aput-object v5, v3, v1

    aput-object v3, v0, v1

    new-array v3, v1, [Ljava/lang/String;

    const-string v5, "share"

    aput-object v5, v3, v4

    aput-object v3, v0, v2

    const/4 v3, 0x3

    new-array v5, v3, [Ljava/lang/String;

    const-string v6, "library_edit_done"

    aput-object v6, v5, v4

    const-string v6, "done"

    aput-object v6, v5, v1

    const-string v6, "ok"

    aput-object v6, v5, v2

    aput-object v5, v0, v3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ax_close_button"

    aput-object v3, v2, v4

    const-string v3, "cancel"

    aput-object v3, v2, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    sput-object v0, LAnyButton;->NAMES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lapple/Function1;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnyButton$Look;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LAnyButton$Look;-><init>(LAnyButton;LAnyButton$1;)V

    iput-object v0, p0, LAnyButton;->look:LAnyButton$Look;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "button in its place"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "button icon, unseen"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v2, "button icon"

    invoke-direct {v0, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    const/4 v0, 0x0

    iput v0, p0, LAnyButton;->kind:I

    const/4 v0, -0x1

    iput v0, p0, LAnyButton;->tint:I

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v2, "button icon on glass"

    invoke-direct {v0, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyButton;->shown:Landroid/graphics/RenderNode;

    new-instance v0, LAnySpring;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyButton;->seen:LAnySpring;

    iput-boolean v1, p0, LAnyButton;->fresh:Z

    iput-object p1, p0, LAnyButton;->app:Lapple/Function1;

    return-void
.end method

.method static synthetic access$100(LAnyButton;Landroid/graphics/Canvas;II)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, LAnyButton;->circle(Landroid/graphics/Canvas;II)V

    return-void
.end method

.method static synthetic access$200(LAnyButton;)Landroid/graphics/RenderNode;
    .registers 1

    iget-object p0, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    return-object p0
.end method

.method static synthetic access$300(LAnyButton;)V
    .registers 1

    invoke-direct {p0}, LAnyButton;->picture()V

    return-void
.end method

.method public static activity(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 5

    const/4 v0, 0x0

    sput-object v0, LAnyButton;->now:LAnyButton;

    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v1

    sput-object v1, LAnyButton;->glass:LAnyGlass;

    invoke-static {}, LAnyGlass;->activity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_13

    if-eqz p0, :cond_15

    if-eq p0, v1, :cond_15

    :cond_13
    sput-object v0, LAnyButton;->glass:LAnyGlass;

    :cond_15
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-ge v2, v3, :cond_1c

    goto :goto_21

    :cond_1c
    if-eqz p0, :cond_20

    move-object v0, p0

    goto :goto_21

    :cond_20
    move-object v0, v1

    :goto_21
    sput-object v0, LAnyButton;->in:Landroid/app/Activity;

    if-nez v0, :cond_26

    goto :goto_27

    :cond_26
    move-object p0, v0

    :goto_27
    return-object p0
.end method

.method private static argb(J)I
    .registers 2

    :try_start_0
    invoke-static {p0, p1}, Landroid/graphics/Color;->toArgb(J)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    const/4 p0, -0x1

    return p0
.end method

.method public static build(Lapple/Function1;Lapple/Function0;Ljava/lang/Object;)V
    .registers 4

    instance-of v0, p0, LAnyButton;

    if-eqz v0, :cond_7

    check-cast p0, LAnyButton;

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    sput-object p0, LAnyButton;->now:LAnyButton;

    if-nez p0, :cond_d

    return-void

    :cond_d
    if-eq p1, p0, :cond_11

    iput-object p1, p0, LAnyButton;->tap:Lapple/Function0;

    :cond_11
    invoke-static {p2}, LAnyButton;->words(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LAnyButton;->kind(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, LAnyButton;->kind:I

    return-void
.end method

.method private circle(Landroid/graphics/Canvas;II)V
    .registers 9

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    iget v1, p0, LAnyButton;->fill:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v0, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    int-to-float v2, p3

    div-float/2addr v2, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v4, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    iget v4, p0, LAnyButton;->ring:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, v1

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p2, p3

    iget-object p3, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static draw(Lapple/Modifier;Lapple/Function1;)Lapple/Modifier;
    .registers 3

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_9

    invoke-static {p0, p1}, Lapple/Modifiers;->drawBehind(Lapple/Modifier;Lapple/Function1;)Lapple/Modifier;

    move-result-object p0

    goto :goto_f

    :cond_9
    iget-object p1, v0, LAnyButton;->look:LAnyButton$Look;

    invoke-static {p0, p1}, Lapple/Modifiers;->drawWithContent(Lapple/Modifier;Lapple/Function1;)Lapple/Modifier;

    move-result-object p0

    :goto_f
    return-object p0
.end method

.method static field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_20

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    if-eq v4, p1, :cond_17

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_17
    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fill(J)J
    .registers 3

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    return-wide p0

    :cond_5
    invoke-static {p0, p1}, LAnyButton;->argb(J)I

    move-result p0

    iput p0, v0, LAnyButton;->fill:I

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method static here()Z
    .registers 1

    sget-object v0, LAnyButton;->glass:LAnyGlass;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static keep(Ljava/lang/Object;)V
    .registers 2

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-eqz v0, :cond_6

    iput-object p0, v0, LAnyButton;->drop:Ljava/lang/Object;

    :cond_6
    return-void
.end method

.method private static kind(Ljava/lang/String;)I
    .registers 9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_39

    sget-object v0, LAnyButton;->in:Landroid/app/Activity;

    if-nez v0, :cond_c

    goto :goto_39

    :cond_c
    move v0, v1

    :goto_d
    sget-object v2, LAnyButton;->NAMES:[[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_39

    aget-object v2, v2, v0

    array-length v3, v2

    move v4, v1

    :goto_16
    if-ge v4, v3, :cond_36

    aget-object v5, v2, v4

    sget-object v6, LAnyButton;->in:Landroid/app/Activity;

    const-string v7, "string"

    invoke-static {v6, v5, v7}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_33

    sget-object v6, LAnyButton;->in:Landroid/app/Activity;

    invoke-virtual {v6, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    add-int/lit8 v0, v0, 0x1

    return v0

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_39
    :goto_39
    return v1
.end method

.method private picture()V
    .registers 6

    iget-object v0, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    iget-boolean v1, p0, LAnyButton;->taken:Z

    if-nez v1, :cond_24

    iget-boolean v1, p0, LAnyButton;->fresh:Z

    if-eqz v1, :cond_f

    goto :goto_24

    :cond_f
    iget-object v1, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v1

    iget-object v2, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->getHeight()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, LAnyButton;->circle(Landroid/graphics/Canvas;II)V

    iget-object v1, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_51

    :cond_24
    :goto_24
    iget-object v1, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    iget-object v2, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v2

    iget-object v3, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v1, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v1, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v1

    iget-object v2, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v2}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    iget-object v1, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v1, p0, LAnyButton;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :goto_51
    iget-object v0, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method

.method public static ring(J)J
    .registers 3

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    return-wide p0

    :cond_5
    invoke-static {p0, p1}, LAnyButton;->argb(J)I

    move-result p0

    iput p0, v0, LAnyButton;->ring:I

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static ripple(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return-object p0
.end method

.method public static shadow(F)F
    .registers 2

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method

.method public static tap(Lapple/Function0;)Lapple/Function0;
    .registers 2

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    goto :goto_6

    :cond_5
    move-object p0, v0

    :goto_6
    return-object p0
.end method

.method public static target(Leightbitlab/com/blurview/BlurTarget;)Leightbitlab/com/blurview/BlurTarget;
    .registers 2

    if-nez p0, :cond_21

    sget-object v0, LAnyButton;->in:Landroid/app/Activity;

    if-nez v0, :cond_7

    goto :goto_21

    :cond_7
    sget-object p0, LAnyButton;->glass:LAnyGlass;

    if-eqz p0, :cond_e

    iget-object p0, p0, LAnyGlass;->page:Leightbitlab/com/blurview/BlurTarget;

    return-object p0

    :cond_e
    sget-object p0, LAnyButton;->nothing:Leightbitlab/com/blurview/BlurTarget;

    if-nez p0, :cond_1f

    new-instance p0, Leightbitlab/com/blurview/BlurTarget;

    sget-object v0, LAnyButton;->in:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Leightbitlab/com/blurview/BlurTarget;-><init>(Landroid/content/Context;)V

    sput-object p0, LAnyButton;->nothing:Leightbitlab/com/blurview/BlurTarget;

    :cond_1f
    sget-object p0, LAnyButton;->nothing:Leightbitlab/com/blurview/BlurTarget;

    :cond_21
    :goto_21
    return-object p0
.end method

.method public static tint(J)V
    .registers 12

    sget-object v0, LAnyButton;->now:LAnyButton;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-wide/16 v1, 0x3f

    and-long/2addr v1, p0

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-nez v1, :cond_19

    const/16 v1, 0x38

    ushr-long v6, p0, v1

    cmp-long v1, v6, v3

    if-nez v1, :cond_24

    goto :goto_25

    :cond_19
    const/4 v1, 0x6

    ushr-long v6, p0, v1

    const-wide/16 v8, 0x3ff

    and-long/2addr v6, v8

    cmp-long v1, v6, v3

    if-nez v1, :cond_24

    goto :goto_25

    :cond_24
    move v2, v5

    :goto_25
    iput-boolean v2, v0, LAnyButton;->whole:Z

    if-eqz v2, :cond_2c

    iget p0, v0, LAnyButton;->tint:I

    goto :goto_33

    :cond_2c
    invoke-static {p0, p1}, LAnyButton;->argb(J)I

    move-result p0

    const/high16 p1, -0x1000000

    or-int/2addr p0, p1

    :goto_33
    sget-object p1, LAnyButton;->now:LAnyButton;

    iget v0, p1, LAnyButton;->tint:I

    if-ne p0, v0, :cond_3a

    return-void

    :cond_3a
    iput p0, p1, LAnyButton;->tint:I

    invoke-static {}, LAnyBar;->stale()V

    return-void
.end method

.method public static view(Lapple/Function1;)Lapple/Function1;
    .registers 2

    sget-object v0, LAnyButton;->in:Landroid/app/Activity;

    if-nez v0, :cond_5

    goto :goto_b

    :cond_5
    new-instance v0, LAnyButton;

    invoke-direct {v0, p0}, LAnyButton;-><init>(Lapple/Function1;)V

    move-object p0, v0

    :goto_b
    return-object p0
.end method

.method private static words(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    :try_start_2
    const-class v1, Ljava/lang/Object;

    invoke-static {p0, v1}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    goto :goto_12

    :cond_c
    const-class v1, Ljava/lang/String;

    invoke-static {p0, v1}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    :goto_12
    if-nez p0, :cond_15

    goto :goto_18

    :cond_15
    check-cast p0, Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_17} :catch_1b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_17} :catch_19

    move-object v0, p0

    :goto_18
    return-object v0

    :catch_19
    move-exception p0

    goto :goto_1c

    :catch_1b
    move-exception p0

    :goto_1c
    const-string v1, "AnyButton"

    const-string v2, "a button without a name"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method


# virtual methods
.method height()I
    .registers 3

    iget-object v0, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->getHeight()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, LAnyButton;->tap:Lapple/Function0;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lapple/Function0;->invoke()Ljava/lang/Object;

    :cond_7
    invoke-static {}, LAnyChoices;->check()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, LAnyButton$Mark;

    check-cast p1, Landroid/content/Context;

    invoke-direct {v0, p1, p0}, LAnyButton$Mark;-><init>(Landroid/content/Context;LAnyButton;)V

    iput-object v0, p0, LAnyButton;->mark:LAnyButton$Mark;

    return-object v0
.end method

.method paint(Landroid/graphics/Canvas;F)V
    .registers 11

    iget v0, p0, LAnyButton;->kind:I

    if-nez v0, :cond_38

    iget-boolean v0, p0, LAnyButton;->whole:Z

    if-eqz v0, :cond_1a

    const/high16 v0, 0x42300000    # 44.0f

    mul-float/2addr p2, v0

    invoke-virtual {p0}, LAnyButton;->width()I

    move-result v0

    invoke-virtual {p0}, LAnyButton;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    goto :goto_1c

    :cond_1a
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_1c
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p0}, LAnyButton;->width()I

    move-result p2

    neg-int p2, p2

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p0}, LAnyButton;->height()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    return-void

    :cond_38
    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    iget v1, p0, LAnyButton;->tint:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, p0, LAnyButton;->kind:I

    const/4 v1, 0x2

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v3, :cond_63

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_4e
    if-ge v2, v1, :cond_62

    const v0, 0x40f33333    # 7.6f

    mul-float/2addr v0, p2

    int-to-float v3, v2

    mul-float/2addr v0, v3

    const v3, 0x40133333    # 2.3f

    mul-float/2addr v3, p2

    iget-object v5, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_62
    return-void

    :cond_63
    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    iget v3, p0, LAnyButton;->kind:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_83

    const v3, 0x40066666    # 2.1f

    goto :goto_86

    :cond_83
    const v3, 0x402ccccd    # 2.7f

    :goto_86
    mul-float/2addr v3, p2

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget v0, p0, LAnyButton;->kind:I

    const/4 v3, 0x4

    const v5, 0x40d33333    # 6.6f

    if-ne v0, v3, :cond_c1

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3f133333    # -7.4f

    mul-float/2addr v1, p2

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3fe66666    # -2.4f

    mul-float/2addr v1, p2

    mul-float/2addr v5, p2

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, 0x40e66666    # 7.2f

    mul-float/2addr v1, p2

    const/high16 v2, -0x3f200000    # -7.0f

    mul-float/2addr p2, v2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_185

    :cond_c1
    const/4 v2, 0x5

    if-ne v0, v2, :cond_df

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3f2ccccd    # -6.6f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    mul-float/2addr p2, v5

    invoke-virtual {v0, p2, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_185

    :cond_df
    if-ne v0, v1, :cond_101

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, 0x40666666    # 3.6f

    mul-float/2addr v1, p2

    const v2, -0x3ef9999a    # -8.4f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const/high16 v2, -0x3f600000    # -5.0f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v2, 0x41066666    # 8.4f

    mul-float/2addr p2, v2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_185

    :cond_101
    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3f6ccccd    # -4.6f

    mul-float/2addr v1, p2

    const v2, -0x3f733333    # -4.4f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const/high16 v1, -0x3f400000    # -6.0f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v3, -0x3ef33333    # -8.8f

    mul-float/2addr v3, p2

    const v5, -0x40333333    # -1.6f

    mul-float/2addr v5, p2

    invoke-virtual {v0, v3, v2, v3, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v6, p2

    invoke-virtual {v0, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v7, 0x412ccccd    # 10.8f

    mul-float/2addr v7, p2

    invoke-virtual {v0, v3, v7, v1, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v1, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v3, 0x410ccccd    # 8.8f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v3, v7, v3, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v2, v1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, 0x40933333    # 4.6f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, 0x4059999a    # 3.4f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3eb9999a    # -12.4f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v1, -0x3efccccd    # -8.2f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v2, -0x3eb66666    # -12.6f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, LAnyButton;->path:Landroid/graphics/Path;

    const v2, 0x408ccccd    # 4.4f

    mul-float/2addr p2, v2

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_185
    iget-object p2, p0, LAnyButton;->path:Landroid/graphics/Path;

    iget-object v0, p0, LAnyButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method show()V
    .registers 2

    iget-object v0, p0, LAnyButton;->place:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    invoke-direct {p0}, LAnyButton;->picture()V

    iget-object v0, p0, LAnyButton;->mark:LAnyButton$Mark;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, LAnyButton$Mark;->invalidate()V

    :cond_13
    return-void
.end method

.method take(Z)V
    .registers 3

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyButton;->fresh:Z

    :cond_5
    iget-boolean v0, p0, LAnyButton;->taken:Z

    if-ne v0, p1, :cond_a

    return-void

    :cond_a
    iput-boolean p1, p0, LAnyButton;->taken:Z

    invoke-virtual {p0}, LAnyButton;->show()V

    return-void
.end method

.method width()I
    .registers 3

    iget-object v0, p0, LAnyButton;->icon:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method
