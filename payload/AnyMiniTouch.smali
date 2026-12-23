.class final LAnyMiniTouch;
.super Ljava/lang/Object;
.source "AnyMiniTouch.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field private static final ARRIVED:I = 0x2

.field private static final IDLE:I = 0x0

.field private static final LEAVING:I = 0x1


# instance fields
.field private downX:F

.field private downY:F

.field private final g:LAnyGlass;

.field private left:Ljava/lang/String;

.field private names:[Ljava/lang/CharSequence;

.field private final paint:Landroid/text/TextPaint;

.field private side:I

.field private since:J

.field private state:I

.field private swiping:Z

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method constructor <init>(LAnyGlass;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    const/4 v0, 0x0

    iput v0, p0, LAnyMiniTouch;->state:I

    const-string v0, ""

    iput-object v0, p0, LAnyMiniTouch;->left:Ljava/lang/String;

    iput-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    return-void
.end method

.method private line(Landroid/graphics/Canvas;Landroid/widget/TextView;Ljava/lang/CharSequence;FFLandroid/graphics/RectF;)V
    .registers 19

    move-object v0, p0

    if-eqz p2, :cond_6c

    invoke-virtual {p2}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_6c

    :cond_a
    iget-object v1, v0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual {p2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v8

    iget-object v1, v0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    invoke-virtual {v1, v8}, Landroid/text/TextPaint;->setColor(I)V

    iget-object v1, v0, LAnyMiniTouch;->g:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    iget-object v2, v0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    new-instance v11, Landroid/graphics/LinearGradient;

    sub-float v4, p5, v1

    const v1, 0xffffff

    and-int v9, v8, v1

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v11

    move/from16 v6, p5

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    sub-float/2addr v2, v1

    invoke-virtual {p2}, Landroid/widget/TextView;->getTop()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    invoke-virtual {p2}, Landroid/widget/TextView;->getBaseline()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    move-object v4, p1

    move/from16 v5, p4

    invoke-virtual {p1, v1, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, LAnyMiniTouch;->paint:Landroid/text/TextPaint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_6c
    :goto_6c
    return-void
.end method

.method private reach()F
    .registers 4

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v0}, LAnyGlass;->wordsWidth()F

    move-result v0

    iget-object v1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget v1, v1, LAnyGlass;->dp:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private reset()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, LAnyMiniTouch;->state:I

    const/4 v1, 0x0

    iput-object v1, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    iput v0, p0, LAnyMiniTouch;->side:I

    iget-object v1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v1, v1, LAnyGlass;->text:LAnySpring;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LAnySpring;->snap(F)V

    iget-object v1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v1, v0}, LAnyGlass;->hideWords(Z)V

    return-void
.end method

.method private track(Landroid/view/MotionEvent;)V
    .registers 4

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr v1, p1

    const/4 p1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    iget-object p1, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 13

    iget-object v0, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_67

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->title:Landroid/widget/TextView;

    if-eqz v0, :cond_67

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->text:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_16

    goto :goto_67

    :cond_16
    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v2}, LAnyGlass;->wordsLeft()F

    move-result v2

    add-float/2addr v0, v2

    iget-object v2, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v2}, LAnyGlass;->wordsWidth()F

    move-result v2

    iget v3, p0, LAnyMiniTouch;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2b

    goto :goto_3a

    :cond_2b
    iget-object v1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v1, v1, LAnyGlass;->text:LAnySpring;

    iget v1, v1, LAnySpring;->x:F

    iget v3, p0, LAnyMiniTouch;->side:I

    int-to-float v3, v3

    invoke-direct {p0}, LAnyMiniTouch;->reach()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    :goto_3a
    add-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v3, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v0

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v3, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v5, v0, LAnyGlass;->title:Landroid/widget/TextView;

    iget-object v0, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    const/4 v3, 0x0

    aget-object v6, v0, v3

    move-object v3, p0

    move-object v4, p1

    move v7, v1

    move v8, v2

    move-object v9, p2

    invoke-direct/range {v3 .. v9}, LAnyMiniTouch;->line(Landroid/graphics/Canvas;Landroid/widget/TextView;Ljava/lang/CharSequence;FFLandroid/graphics/RectF;)V

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v5, v0, LAnyGlass;->artist:Landroid/widget/TextView;

    iget-object v0, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    const/4 v3, 0x1

    aget-object v6, v0, v3

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, LAnyMiniTouch;->line(Landroid/graphics/Canvas;Landroid/widget/TextView;Ljava/lang/CharSequence;FFLandroid/graphics/RectF;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_67
    :goto_67
    return-void
.end method

.method frame()V
    .registers 6

    iget v0, p0, LAnyMiniTouch;->state:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_37

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->text:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    iget-object v3, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v3, v3, LAnyGlass;->text:LAnySpring;

    iget v3, v3, LAnySpring;->to:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v3, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget v3, v3, LAnyGlass;->dp:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    cmpg-float v0, v0, v3

    if-gez v0, :cond_37

    iput v1, p0, LAnyMiniTouch;->state:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, LAnyMiniTouch;->since:J

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v0, v2}, LAnyGlass;->hideWords(Z)V

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget v1, p0, LAnyMiniTouch;->side:I

    invoke-virtual {v0, v1}, LAnyGlass;->skip(I)V

    goto :goto_85

    :cond_37
    iget v0, p0, LAnyMiniTouch;->state:I

    if-ne v0, v1, :cond_85

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LAnyMiniTouch;->left:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v2

    if-nez v0, :cond_5f

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v3, p0, LAnyMiniTouch;->since:J

    sub-long/2addr v0, v3

    const-wide/32 v3, 0x47868c00

    cmp-long v0, v0, v3

    if-gez v0, :cond_5f

    return-void

    :cond_5f
    iget-object v0, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    if-nez v0, :cond_64

    goto :goto_65

    :cond_64
    const/4 v2, 0x0

    :goto_65
    iget v0, p0, LAnyMiniTouch;->side:I

    int-to-float v0, v0

    invoke-direct {p0}, LAnyMiniTouch;->reach()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-direct {p0}, LAnyMiniTouch;->reset()V

    if-eqz v2, :cond_85

    iget-object v1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v1, v1, LAnyGlass;->text:LAnySpring;

    invoke-virtual {v1, v0}, LAnySpring;->snap(F)V

    iget-object v0, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v0, v0, LAnyGlass;->text:LAnySpring;

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2, v3}, LAnySpring;->go(FFFF)V

    :cond_85
    :goto_85
    return-void
.end method

.method on(Landroid/view/View;)V
    .registers 2

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-direct {p0}, LAnyMiniTouch;->reset()V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 13

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_159

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v0, v5, :cond_be

    const/4 v6, 0x2

    const/4 v7, 0x3

    if-eq v0, v6, :cond_17

    if-eq v0, v7, :cond_be

    iget-boolean p1, p0, LAnyMiniTouch;->swiping:Z

    return p1

    :cond_17
    iget-object v0, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_1c

    return v3

    :cond_1c
    invoke-direct {p0, p2}, LAnyMiniTouch;->track(Landroid/view/MotionEvent;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, LAnyMiniTouch;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v6, p0, LAnyMiniTouch;->downY:F

    sub-float/2addr v1, v6

    iget-object v6, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iput v8, v6, LAnyGlass;->pressX:F

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v6

    iget-boolean v8, p0, LAnyMiniTouch;->swiping:Z

    if-nez v8, :cond_8f

    iget v8, p0, LAnyMiniTouch;->state:I

    if-nez v8, :cond_8e

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v8

    int-to-float v6, v6

    cmpg-float v8, v8, v6

    if-ltz v8, :cond_8e

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v9, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v9

    cmpg-float v1, v8, v1

    if-gez v1, :cond_63

    goto :goto_8e

    :cond_63
    iput-boolean v5, p0, LAnyMiniTouch;->swiping:Z

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->setAction(I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    iget p1, p0, LAnyMiniTouch;->downX:F

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    mul-float/2addr v0, v6

    add-float/2addr p1, v0

    iput p1, p0, LAnyMiniTouch;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget p2, p0, LAnyMiniTouch;->downX:F

    sub-float v0, p1, p2

    iput v3, p0, LAnyMiniTouch;->side:I

    goto :goto_8f

    :cond_8e
    :goto_8e
    return v3

    :cond_8f
    :goto_8f
    cmpg-float p1, v0, v2

    if-gez p1, :cond_95

    move p1, v5

    goto :goto_96

    :cond_95
    const/4 p1, -0x1

    :goto_96
    iget p2, p0, LAnyMiniTouch;->side:I

    if-eq p1, p2, :cond_a6

    iput p1, p0, LAnyMiniTouch;->side:I

    if-lez p1, :cond_a4

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->nextNames()[Ljava/lang/CharSequence;

    move-result-object v4

    :cond_a4
    iput-object v4, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    :cond_a6
    iget p1, p0, LAnyMiniTouch;->side:I

    if-lez p1, :cond_b1

    iget-object p1, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    if-nez p1, :cond_b1

    const/high16 p1, 0x3e800000    # 0.25f

    mul-float/2addr v0, p1

    :cond_b1
    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p1, p1, LAnyGlass;->text:LAnySpring;

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v5

    :cond_be
    iget-boolean p1, p0, LAnyMiniTouch;->swiping:Z

    iput-boolean v3, p0, LAnyMiniTouch;->swiping:Z

    if-eqz p1, :cond_14a

    iget-object v0, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    const/16 v6, 0x3e8

    invoke-virtual {v0, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget-object v0, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    iget-object v6, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object v6, v6, LAnyGlass;->text:LAnySpring;

    iget v6, v6, LAnySpring;->x:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget-object v8, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {v8}, LAnyGlass;->wordsWidth()F

    move-result v8

    const v9, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-gtz v7, :cond_104

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget-object v8, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget v8, v8, LAnyGlass;->dp:F

    const/high16 v9, 0x43d20000    # 420.0f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_105

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v7

    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    move-result v6

    cmpl-float v6, v7, v6

    if-nez v6, :cond_105

    :cond_104
    move v3, v5

    :cond_105
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-ne p2, v5, :cond_13e

    iget-object p2, p0, LAnyMiniTouch;->names:[Ljava/lang/CharSequence;

    if-nez p2, :cond_113

    iget p2, p0, LAnyMiniTouch;->side:I

    if-gez p2, :cond_13e

    :cond_113
    if-eqz v3, :cond_13e

    iput v5, p0, LAnyMiniTouch;->state:I

    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p2, p2, LAnyGlass;->title:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LAnyMiniTouch;->left:Ljava/lang/String;

    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p2, p2, LAnyGlass;->text:LAnySpring;

    iget v3, p0, LAnyMiniTouch;->side:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-direct {p0}, LAnyMiniTouch;->reach()F

    move-result v5

    mul-float/2addr v3, v5

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {p2, v3, v5, v1, v2}, LAnySpring;->go(FFFF)V

    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p2, p2, LAnyGlass;->text:LAnySpring;

    iput v0, p2, LAnySpring;->v:F

    goto :goto_14a

    :cond_13e
    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p2, p2, LAnyGlass;->text:LAnySpring;

    const/high16 v0, 0x41a00000    # 20.0f

    const v1, 0x3f666666    # 0.9f

    invoke-virtual {p2, v2, v0, v1, v2}, LAnySpring;->go(FFFF)V

    :cond_14a
    :goto_14a
    iget-object p2, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_151

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    :cond_151
    iput-object v4, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p2}, LAnyGlass;->kick()V

    return p1

    :cond_159
    iget-object p1, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_160

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_160
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p1

    iput-object p1, p0, LAnyMiniTouch;->velocity:Landroid/view/VelocityTracker;

    invoke-direct {p0, p2}, LAnyMiniTouch;->track(Landroid/view/MotionEvent;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, LAnyMiniTouch;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, LAnyMiniTouch;->downY:F

    iput-boolean v3, p0, LAnyMiniTouch;->swiping:Z

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p1, LAnyGlass;->pressX:F

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1, v0, p2}, LAnyGlass;->onPlay(FF)Z

    move-result p1

    if-nez p1, :cond_19b

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p1, p1, LAnyGlass;->press:LAnySpring;

    const/high16 p2, 0x41c00000    # 24.0f

    const v0, 0x3f333333    # 0.7f

    invoke-virtual {p1, v1, p2, v0, v2}, LAnySpring;->go(FFFF)V

    :cond_19b
    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p1, p1, LAnyGlass;->lamp:LAnyGlow;

    iget-object p2, p0, LAnyMiniTouch;->g:LAnyGlass;

    iget-object p2, p2, LAnyGlass;->press:LAnySpring;

    iget p2, p2, LAnySpring;->x:F

    invoke-virtual {p1, p2}, LAnyGlow;->gather(F)V

    iget-object p1, p0, LAnyMiniTouch;->g:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->kick()V

    return v3
.end method

.method waiting()Z
    .registers 2

    iget v0, p0, LAnyMiniTouch;->state:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
