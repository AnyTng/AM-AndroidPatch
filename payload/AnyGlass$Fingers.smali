.class final LAnyGlass$Fingers;
.super Landroid/view/ViewGroup;
.source "AnyGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Fingers"
.end annotation


# instance fields
.field circle:I

.field private fingerX:F

.field private moved:Z

.field private startX:F

.field private final t:Landroid/graphics/RectF;

.field final synthetic this$0:LAnyGlass;


# direct methods
.method constructor <init>(LAnyGlass;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, LAnyGlass$Fingers;->t:Landroid/graphics/RectF;

    const/4 p1, -0x1

    iput p1, p0, LAnyGlass$Fingers;->circle:I

    return-void
.end method

.method static synthetic access$4100(LAnyGlass$Fingers;I)V
    .registers 2

    invoke-direct {p0, p1}, LAnyGlass$Fingers;->pick(I)V

    return-void
.end method

.method private hit(ZFF)Z
    .registers 7

    if-eqz p1, :cond_a

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget-object v0, p0, LAnyGlass$Fingers;->t:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->searchRect(Landroid/graphics/RectF;)V
    invoke-static {p1, v0}, LAnyGlass;->access$2500(LAnyGlass;Landroid/graphics/RectF;)V

    goto :goto_11

    :cond_a
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget-object v0, p0, LAnyGlass$Fingers;->t:Landroid/graphics/RectF;

    # invokes: LAnyGlass;->barRect(Landroid/graphics/RectF;)V
    invoke-static {p1, v0}, LAnyGlass;->access$2400(LAnyGlass;Landroid/graphics/RectF;)V

    :goto_11
    iget-object p1, p0, LAnyGlass$Fingers;->t:Landroid/graphics/RectF;

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget v0, v0, LAnyGlass;->dp:F

    const/high16 v1, -0x3f400000    # -6.0f

    mul-float/2addr v0, v1

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget v2, v2, LAnyGlass;->dp:F

    mul-float/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p1, p0, LAnyGlass$Fingers;->t:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1
.end method

.method private nearest(F)I
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_2
    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v2}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_29

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v2, v1}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v2

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v3, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v3, v0}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v3

    sub-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_26

    move v0, v1

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_29
    return v0
.end method

.method private pick(I)V
    .registers 4

    if-ltz p1, :cond_3e

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v0}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v0

    array-length v0, v0

    if-lt p1, v0, :cond_c

    goto :goto_3e

    :cond_c
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-eq p1, v0, :cond_2d

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    if-ltz v0, :cond_25

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v1

    # setter for: LAnyGlass;->before:I
    invoke-static {v0, v1}, LAnyGlass;->access$3602(LAnyGlass;I)I

    :cond_25
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # setter for: LAnyGlass;->selected:I
    invoke-static {v0, p1}, LAnyGlass;->access$3302(LAnyGlass;I)I

    invoke-virtual {p0}, LAnyGlass$Fingers;->tabs()V

    :cond_2d
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->nav:Lapple/NavigationBar;
    invoke-static {v0}, LAnyGlass;->access$4700(LAnyGlass;)Lapple/NavigationBar;

    move-result-object v0

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v1

    aget p1, v1, p1

    invoke-virtual {v0, p1}, Lapple/NavigationBar;->setSelectedItemId(I)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method private reach(F)F
    .registers 5

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    const/4 v1, 0x0

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v0, v1}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v0

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v2

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v1, v2}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0}, LAnyGlass$Fingers;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_3b

    iget-object p2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->center(I)F
    invoke-static {p2, p1}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result p2

    iget-object p3, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # invokes: LAnyGlass;->pillWidth()F
    invoke-static {p3}, LAnyGlass;->access$3000(LAnyGlass;)F

    move-result p3

    const p4, 0x3ed70a3d    # 0.42f

    mul-float/2addr p3, p4

    invoke-virtual {p0, p1}, LAnyGlass$Fingers;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    sub-float p5, p2, p3

    float-to-int p5, p5

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v0}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v0

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v1}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    add-float/2addr p2, p3

    float-to-int p2, p2

    iget-object p3, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {p3}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result p3

    float-to-int p3, p3

    invoke-virtual {p4, p5, v0, p2, p3}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3b
    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, LAnyGlass$Fingers;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 15

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x42200000    # 40.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v2, :cond_137

    if-eq v2, v8, :cond_77

    const/4 v9, 0x2

    if-eq v2, v9, :cond_2d

    const/4 v4, 0x3

    if-eq v2, v4, :cond_77

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensHeld:Z
    invoke-static {p1}, LAnyGlass;->access$4400(LAnyGlass;)Z

    move-result p1

    if-nez p1, :cond_2b

    iget p1, p0, LAnyGlass$Fingers;->circle:I

    if-ltz p1, :cond_2c

    :cond_2b
    move v7, v8

    :cond_2c
    return v7

    :cond_2d
    iget p1, p0, LAnyGlass$Fingers;->circle:I

    if-ltz p1, :cond_32

    return v8

    :cond_32
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensHeld:Z
    invoke-static {p1}, LAnyGlass;->access$4400(LAnyGlass;)Z

    move-result p1

    if-nez p1, :cond_3b

    return v7

    :cond_3b
    iput v0, p0, LAnyGlass$Fingers;->fingerX:F

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shineX:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2200(LAnyGlass;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v0, v4, v5, v6}, LAnySpring;->go(FFFF)V

    iget p1, p0, LAnyGlass$Fingers;->startX:F

    sub-float p1, v0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    cmpl-float p1, p1, v1

    if-lez p1, :cond_5b

    iput-boolean v8, p0, LAnyGlass$Fingers;->moved:Z

    :cond_5b
    iget-boolean p1, p0, LAnyGlass$Fingers;->moved:Z

    if-eqz p1, :cond_71

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensX:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2900(LAnyGlass;)LAnySpring;

    move-result-object p1

    invoke-direct {p0, v0}, LAnyGlass$Fingers;->reach(F)F

    move-result v0

    const/high16 v1, 0x42180000    # 38.0f

    const v2, 0x3f733333    # 0.95f

    invoke-virtual {p1, v0, v1, v2, v6}, LAnySpring;->go(FFFF)V

    :cond_71
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v8

    :cond_77
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v8, :cond_7f

    move p1, v8

    goto :goto_80

    :cond_7f
    move p1, v7

    :goto_80
    iget v2, p0, LAnyGlass$Fingers;->circle:I

    if-ltz v2, :cond_ca

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object v2

    iget v3, p0, LAnyGlass$Fingers;->circle:I

    aget-object v2, v2, v3

    const/high16 v3, 0x41900000    # 18.0f

    const v4, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v6, v3, v4, v6}, LAnySpring;->go(FFFF)V

    if-eqz p1, :cond_a7

    iget p1, p0, LAnyGlass$Fingers;->circle:I

    if-ne p1, v8, :cond_9e

    move p1, v8

    goto :goto_9f

    :cond_9e
    move p1, v7

    :goto_9f
    invoke-direct {p0, p1, v0, v1}, LAnyGlass$Fingers;->hit(ZFF)Z

    move-result p1

    if-eqz p1, :cond_a7

    move p1, v8

    goto :goto_a8

    :cond_a7
    move p1, v7

    :goto_a8
    iget v0, p0, LAnyGlass$Fingers;->circle:I

    if-eqz p1, :cond_b4

    if-nez v0, :cond_b4

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1, v7}, LAnyGlass;->shrink(Z)V

    goto :goto_c4

    :cond_b4
    if-eqz p1, :cond_c4

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1, v7}, LAnyGlass;->shrink(Z)V

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->search:I
    invoke-static {p1}, LAnyGlass;->access$3400(LAnyGlass;)I

    move-result p1

    invoke-direct {p0, p1}, LAnyGlass$Fingers;->pick(I)V

    :cond_c4
    :goto_c4
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v8

    :cond_ca
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensHeld:Z
    invoke-static {v0}, LAnyGlass;->access$4400(LAnyGlass;)Z

    move-result v0

    if-nez v0, :cond_d3

    return v7

    :cond_d3
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # setter for: LAnyGlass;->lensHeld:Z
    invoke-static {v0, v7}, LAnyGlass;->access$4402(LAnyGlass;Z)Z

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shine:LAnySpring;
    invoke-static {v0}, LAnyGlass;->access$1800(LAnyGlass;)LAnySpring;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v6, v1, v5, v6}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->beam:LAnyGlow;
    invoke-static {v0}, LAnyGlass;->access$2300(LAnyGlass;)LAnyGlow;

    move-result-object v0

    invoke-virtual {v0}, LAnyGlow;->run()V

    if-eqz p1, :cond_f9

    iget v0, p0, LAnyGlass$Fingers;->fingerX:F

    invoke-direct {p0, v0}, LAnyGlass$Fingers;->reach(F)F

    move-result v0

    invoke-direct {p0, v0}, LAnyGlass$Fingers;->nearest(F)I

    move-result v0

    goto :goto_ff

    :cond_f9
    iget-object v0, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v0}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v0

    :goto_ff
    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensX:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$2900(LAnyGlass;)LAnySpring;

    move-result-object v1

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v2, v4}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v2

    const v4, 0x3f59999a    # 0.85f

    invoke-virtual {v1, v2, v3, v4, v6}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    # setter for: LAnyGlass;->landing:I
    invoke-static {v1, v2}, LAnyGlass;->access$4502(LAnyGlass;I)I

    if-eqz p1, :cond_131

    if-ltz v0, :cond_131

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {p1}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result p1

    if-ne v0, p1, :cond_12e

    iget-boolean p1, p0, LAnyGlass$Fingers;->moved:Z

    if-nez p1, :cond_131

    :cond_12e
    invoke-direct {p0, v0}, LAnyGlass$Fingers;->pick(I)V

    :cond_131
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v8

    :cond_137
    const/4 p1, -0x1

    iput p1, p0, LAnyGlass$Fingers;->circle:I

    iput-boolean v7, p0, LAnyGlass$Fingers;->moved:Z

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->open:F
    invoke-static {v2}, LAnyGlass;->access$000(LAnyGlass;)F

    move-result v2

    cmpl-float v2, v2, v6

    if-gtz v2, :cond_29d

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->flying:Z
    invoke-static {v2}, LAnyGlass;->access$4200(LAnyGlass;)Z

    move-result v2

    if-eqz v2, :cond_150

    goto/16 :goto_29d

    :cond_150
    iput v0, p0, LAnyGlass$Fingers;->fingerX:F

    iput v0, p0, LAnyGlass$Fingers;->startX:F

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->small:Z
    invoke-static {v2}, LAnyGlass;->access$4300(LAnyGlass;)Z

    move-result v2

    const v9, 0x3f333333    # 0.7f

    const/high16 v10, 0x41d00000    # 26.0f

    if-eqz v2, :cond_188

    invoke-direct {p0, v7, v0, v1}, LAnyGlass$Fingers;->hit(ZFF)Z

    move-result v2

    if-eqz v2, :cond_169

    move p1, v7

    goto :goto_170

    :cond_169
    invoke-direct {p0, v8, v0, v1}, LAnyGlass$Fingers;->hit(ZFF)Z

    move-result v0

    if-eqz v0, :cond_170

    move p1, v8

    :cond_170
    :goto_170
    iput p1, p0, LAnyGlass$Fingers;->circle:I

    if-gez p1, :cond_175

    return v7

    :cond_175
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->dots:[LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$1900(LAnyGlass;)[LAnySpring;

    move-result-object p1

    iget v0, p0, LAnyGlass$Fingers;->circle:I

    aget-object p1, p1, v0

    invoke-virtual {p1, v5, v10, v9, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v8

    :cond_188
    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->split:LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$2000(LAnyGlass;)LAnySpring;

    move-result-object v2

    iget v2, v2, LAnySpring;->x:F

    const v11, 0x3e99999a    # 0.3f

    cmpl-float v2, v2, v11

    if-gtz v2, :cond_29d

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v2}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v2

    iget-object v11, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->full:F
    invoke-static {v11}, LAnyGlass;->access$1400(LAnyGlass;)F

    move-result v11

    sub-float/2addr v2, v11

    iget-object v11, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget v11, v11, LAnyGlass;->dp:F

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v11, v12

    sub-float/2addr v2, v11

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_29d

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->bottom:F
    invoke-static {v2}, LAnyGlass;->access$1300(LAnyGlass;)F

    move-result v2

    iget-object v11, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    iget v11, v11, LAnyGlass;->dp:F

    const/high16 v12, 0x40c00000    # 6.0f

    mul-float/2addr v11, v12

    add-float/2addr v2, v11

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_29d

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->side:F
    invoke-static {v1}, LAnyGlass;->access$2800(LAnyGlass;)F

    move-result v1

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_29d

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->width:I
    invoke-static {v1}, LAnyGlass;->access$500(LAnyGlass;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->side:F
    invoke-static {v2}, LAnyGlass;->access$2800(LAnyGlass;)F

    move-result v2

    sub-float/2addr v1, v2

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1e0

    goto/16 :goto_29d

    :cond_1e0
    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # setter for: LAnyGlass;->lensHeld:Z
    invoke-static {v1, v8}, LAnyGlass;->access$4402(LAnyGlass;Z)Z

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shine:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$1800(LAnyGlass;)LAnySpring;

    move-result-object v1

    iget v1, v1, LAnySpring;->x:F

    const v2, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_207

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shineX:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$2200(LAnyGlass;)LAnySpring;

    move-result-object v1

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->settled:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$2100(LAnyGlass;)LAnySpring;

    move-result-object v1

    invoke-virtual {v1, v6}, LAnySpring;->snap(F)V

    goto :goto_210

    :cond_207
    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shineX:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$2200(LAnyGlass;)LAnySpring;

    move-result-object v1

    invoke-virtual {v1, v0, v4, v5, v6}, LAnySpring;->go(FFFF)V

    :goto_210
    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shine:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$1800(LAnyGlass;)LAnySpring;

    move-result-object v1

    const v2, 0x3d8f5c29    # 0.07f

    invoke-virtual {v1, v5, v10, v5, v2}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->beam:LAnyGlow;
    invoke-static {v1}, LAnyGlass;->access$2300(LAnyGlass;)LAnyGlow;

    move-result-object v1

    iget-object v2, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->shine:LAnySpring;
    invoke-static {v2}, LAnyGlass;->access$1800(LAnyGlass;)LAnySpring;

    move-result-object v2

    iget v2, v2, LAnySpring;->x:F

    invoke-virtual {v1, v2}, LAnyGlow;->gather(F)V

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->settled:LAnySpring;
    invoke-static {v1}, LAnyGlass;->access$2100(LAnyGlass;)LAnySpring;

    move-result-object v1

    const/high16 v2, 0x40e00000    # 7.0f

    const v4, 0x3df5c28f    # 0.12f

    invoke-virtual {v1, v5, v2, v5, v4}, LAnySpring;->go(FFFF)V

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # setter for: LAnyGlass;->landing:I
    invoke-static {v1, p1}, LAnyGlass;->access$4502(LAnyGlass;I)I

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lens:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2700(LAnyGlass;)LAnySpring;

    move-result-object p1

    iget p1, p1, LAnySpring;->x:F

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_266

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensX:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2900(LAnyGlass;)LAnySpring;

    move-result-object p1

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v1}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    # invokes: LAnyGlass;->center(I)F
    invoke-static {v1, v2}, LAnyGlass;->access$3800(LAnyGlass;I)F

    move-result v1

    invoke-virtual {p1, v1}, LAnySpring;->snap(F)V

    :cond_266
    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lens:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2700(LAnyGlass;)LAnySpring;

    move-result-object p1

    const v1, 0x3f3851ec    # 0.72f

    invoke-virtual {p1, v5, v10, v1, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->swell:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$4600(LAnyGlass;)LAnySpring;

    move-result-object p1

    invoke-virtual {p1, v5, v3, v9, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->lensX:LAnySpring;
    invoke-static {p1}, LAnyGlass;->access$2900(LAnyGlass;)LAnySpring;

    move-result-object p1

    invoke-direct {p0, v0}, LAnyGlass$Fingers;->reach(F)F

    move-result v0

    const v1, 0x3f666666    # 0.9f

    const v2, 0x3cf5c28f    # 0.03f

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {p1, v0, v3, v1, v2}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlass$Fingers;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v8}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    iget-object p1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v8

    :cond_29d
    :goto_29d
    return v7
.end method

.method tabs()V
    .registers 6

    :goto_0
    invoke-virtual {p0}, LAnyGlass$Fingers;->getChildCount()I

    move-result v0

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x1

    if-le v0, v1, :cond_17

    invoke-virtual {p0}, LAnyGlass$Fingers;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, LAnyGlass$Fingers;->removeViewAt(I)V

    goto :goto_0

    :cond_17
    :goto_17
    invoke-virtual {p0}, LAnyGlass$Fingers;->getChildCount()I

    move-result v0

    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v1

    array-length v1, v1

    const/4 v3, 0x0

    if-ge v0, v1, :cond_44

    invoke-virtual {p0}, LAnyGlass$Fingers;->getChildCount()I

    move-result v0

    new-instance v1, Landroid/view/View;

    invoke-virtual {p0}, LAnyGlass$Fingers;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    new-instance v3, LAnyGlass$Fingers$1;

    invoke-direct {v3, p0, v0}, LAnyGlass$Fingers$1;-><init>(LAnyGlass$Fingers;I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v1}, LAnyGlass$Fingers;->addView(Landroid/view/View;)V

    goto :goto_17

    :cond_44
    move v0, v3

    :goto_45
    iget-object v1, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->ids:[I
    invoke-static {v1}, LAnyGlass;->access$1700(LAnyGlass;)[I

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_72

    invoke-virtual {p0, v0}, LAnyGlass$Fingers;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v4, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->labels:[Ljava/lang/String;
    invoke-static {v4}, LAnyGlass;->access$4000(LAnyGlass;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v0

    invoke-virtual {v1, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v0}, LAnyGlass$Fingers;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v4, p0, LAnyGlass$Fingers;->this$0:LAnyGlass;

    # getter for: LAnyGlass;->selected:I
    invoke-static {v4}, LAnyGlass;->access$3300(LAnyGlass;)I

    move-result v4

    if-ne v0, v4, :cond_6b

    move v4, v2

    goto :goto_6c

    :cond_6b
    move v4, v3

    :goto_6c
    invoke-virtual {v1, v4}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    :cond_72
    return-void
.end method
