.class final LAnyStar;
.super Ljava/lang/Object;
.source "AnyStar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyStar$Icon;
    }
.end annotation


# static fields
.field private static final LATE:J = 0xbb8L


# instance fields
.field private final at:[I

.field private moreId:I

.field private since:J

.field private starId:I

.field private tapped:Landroid/view/View;

.field private undo:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, LAnyStar;->at:[I

    return-void
.end method

.method private dress(Landroid/view/View;)V
    .registers 8

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_57

    invoke-static {p1}, LAnyStar;->list(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_57

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_11

    goto :goto_57

    :cond_11
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move-object v2, v1

    :goto_1b
    if-ltz v0, :cond_47

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    iget v5, p0, LAnyStar;->starId:I

    if-ne v4, v5, :cond_31

    instance-of v4, v3, Landroid/widget/ImageView;

    if-eqz v4, :cond_31

    check-cast v3, Landroid/widget/ImageView;

    move-object v1, v3

    goto :goto_44

    :cond_31
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    iget v5, p0, LAnyStar;->moreId:I

    if-ne v4, v5, :cond_41

    instance-of v4, v3, Landroid/widget/ImageView;

    if-eqz v4, :cond_41

    check-cast v3, Landroid/widget/ImageView;

    move-object v2, v3

    goto :goto_44

    :cond_41
    invoke-direct {p0, v3}, LAnyStar;->dress(Landroid/view/View;)V

    :goto_44
    add-int/lit8 v0, v0, -0x1

    goto :goto_1b

    :cond_47
    if-nez v1, :cond_4a

    return-void

    :cond_4a
    invoke-direct {p0, v1}, LAnyStar;->filled(Landroid/view/View;)Z

    move-result p1

    invoke-static {v1, p1}, LAnyStar;->wear(Landroid/widget/ImageView;I)V

    if-eqz v2, :cond_57

    const/4 p1, 0x2

    invoke-static {v2, p1}, LAnyStar;->wear(Landroid/widget/ImageView;I)V

    :cond_57
    :goto_57
    return-void
.end method

.method private filled(Landroid/view/View;)Z
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v0, p0, LAnyStar;->undo:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method private find(Landroid/view/View;FF)Landroid/view/View;
    .registers 9

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_63

    invoke-static {p1}, LAnyStar;->list(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_63

    :cond_e
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget v2, p0, LAnyStar;->starId:I

    const/4 v3, 0x1

    if-ne v0, v2, :cond_48

    iget-object v0, p0, LAnyStar;->at:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    iget-object v0, p0, LAnyStar;->at:[I

    const/4 v2, 0x0

    aget v2, v0, v2

    int-to-float v4, v2

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_46

    aget v0, v0, v3

    int-to-float v0, v0

    cmpl-float v0, p3, v0

    if-ltz v0, :cond_46

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/2addr v2, v0

    int-to-float v0, v2

    cmpg-float p2, p2, v0

    if-gez p2, :cond_46

    iget-object p2, p0, LAnyStar;->at:[I

    aget p2, p2, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr p2, v0

    int-to-float p2, p2

    cmpg-float p2, p3, p2

    if-gez p2, :cond_46

    goto :goto_47

    :cond_46
    move-object p1, v1

    :goto_47
    return-object p1

    :cond_48
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_63

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v3

    :goto_53
    if-ltz v0, :cond_63

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2, p2, p3}, LAnyStar;->find(Landroid/view/View;FF)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_60

    return-object v2

    :cond_60
    add-int/lit8 v0, v0, -0x1

    goto :goto_53

    :cond_63
    :goto_63
    return-object v1
.end method

.method private static jump(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    int-to-float v2, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v2, v0

    invoke-virtual {p0, v2}, Landroid/view/View;->setPivotX(F)V

    int-to-float v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v2, v1

    int-to-float v1, v2

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotY(F)V

    sget-object v0, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-static {}, LAnyStar;->sizes()[Landroid/animation/Keyframe;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    sget-object v1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-static {}, LAnyStar;->sizes()[Landroid/animation/Keyframe;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    filled-new-array {v0, v1}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0x2bc

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private static list(Landroid/view/View;)Z
    .registers 1

    instance-of p0, p0, Landroidx/recyclerview/widget/RecyclerView;

    return p0
.end method

.method private ready(Landroid/view/View;)Z
    .registers 5

    iget-object v0, p0, LAnyStar;->undo:Ljava/lang/String;

    if-nez v0, :cond_35

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "list_favorite_icon"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, LAnyStar;->starId:I

    const-string v1, "list_left_icon"

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, LAnyStar;->moreId:I

    const-string v1, "undo_favorite_button"

    const-string v2, "string"

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2f

    const-string p1, ""

    goto :goto_33

    :cond_2f
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_33
    iput-object p1, p0, LAnyStar;->undo:Ljava/lang/String;

    :cond_35
    iget p1, p0, LAnyStar;->starId:I

    if-eqz p1, :cond_43

    iget-object p1, p0, LAnyStar;->undo:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_43

    const/4 p1, 0x1

    goto :goto_44

    :cond_43
    const/4 p1, 0x0

    :goto_44
    return p1
.end method

.method private static sizes()[Landroid/animation/Keyframe;
    .registers 8

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_3a

    new-array v2, v0, [F

    fill-array-data v2, :array_42

    new-array v3, v0, [F

    fill-array-data v3, :array_4a

    new-array v0, v0, [F

    fill-array-data v0, :array_52

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    const/4 v1, 0x4

    new-array v2, v1, [Landroid/animation/Keyframe;

    const/4 v3, 0x0

    move v4, v3

    :goto_1e
    if-ge v4, v1, :cond_38

    aget-object v5, v0, v4

    aget v6, v5, v3

    const/4 v7, 0x1

    aget v5, v5, v7

    invoke-static {v6, v5}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v5

    aput-object v5, v2, v4

    new-instance v6, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v5, v6}, Landroid/animation/Keyframe;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_38
    return-object v2

    nop

    :array_3a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_42
    .array-data 4
        0x3e9eb852    # 0.31f
        0x3fa00000    # 1.25f
    .end array-data

    :array_4a
    .array-data 4
        0x3f1c28f6    # 0.61f
        0x3f6b851f    # 0.92f
    .end array-data

    :array_52
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static wear(Landroid/widget/ImageView;I)V
    .registers 6

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_22

    instance-of v1, v0, LAnyStar$Icon;

    if-eqz v1, :cond_10

    check-cast v0, LAnyStar$Icon;

    iget v0, v0, LAnyStar$Icon;->kind:I

    if-eq v0, p1, :cond_22

    :cond_10
    new-instance v0, LAnyStar$Icon;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, p1, v1}, LAnyStar$Icon;-><init>(IF)V

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_22
    invoke-virtual {p0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_3f

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    :cond_3f
    return-void
.end method


# virtual methods
.method sync(Landroid/view/View;)V
    .registers 8

    invoke-direct {p0, p1}, LAnyStar;->ready(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0, p1}, LAnyStar;->dress(Landroid/view/View;)V

    iget-object p1, p0, LAnyStar;->tapped:Landroid/view/View;

    if-nez p1, :cond_f

    return-void

    :cond_f
    invoke-direct {p0, p1}, LAnyStar;->filled(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    iput-object v1, p0, LAnyStar;->tapped:Landroid/view/View;

    invoke-static {p1}, LAnyStar;->jump(Landroid/view/View;)V

    goto :goto_31

    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, LAnyStar;->since:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v2, v4

    if-gtz v0, :cond_2f

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_31

    :cond_2f
    iput-object v1, p0, LAnyStar;->tapped:Landroid/view/View;

    :cond_31
    :goto_31
    return-void
.end method

.method touch(Landroid/view/View;FF)V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, LAnyStar;->tapped:Landroid/view/View;

    invoke-direct {p0, p1}, LAnyStar;->ready(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    invoke-direct {p0, p1, p2, p3}, LAnyStar;->find(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1f

    invoke-direct {p0, p1}, LAnyStar;->filled(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_17

    goto :goto_1f

    :cond_17
    iput-object p1, p0, LAnyStar;->tapped:Landroid/view/View;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, LAnyStar;->since:J

    :cond_1f
    :goto_1f
    return-void
.end method
