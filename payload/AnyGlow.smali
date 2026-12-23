.class final LAnyGlow;
.super Ljava/lang/Object;
.source "AnyGlow.java"


# static fields
.field private static final FALL:F = 12.0f

.field private static final RISE:F = 75.0f

.field static final RUN:F = 420.0f


# instance fields
.field final on:LAnySpring;

.field private owed:Z

.field private final wide:LAnySpring;


# direct methods
.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlow;->on:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyGlow;->wide:LAnySpring;

    return-void
.end method

.method private fade()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyGlow;->owed:Z

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2, v3}, LAnySpring;->go(FFFF)V

    invoke-virtual {p0}, LAnyGlow;->run()V

    return-void
.end method


# virtual methods
.method amount()F
    .registers 3

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method gather(F)V
    .registers 5

    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float p1, p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_e

    iget-object p1, p0, LAnyGlow;->wide:LAnySpring;

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    goto :goto_17

    :cond_e
    iget-object p1, p0, LAnyGlow;->wide:LAnySpring;

    const/high16 v1, 0x42960000    # 75.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1, v2, v0}, LAnySpring;->go(FFFF)V

    :goto_17
    return-void
.end method

.method press()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyGlow;->owed:Z

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    const/high16 v1, 0x42960000    # 75.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v1, v3, v2}, LAnySpring;->go(FFFF)V

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    invoke-virtual {p0, v0}, LAnyGlow;->gather(F)V

    return-void
.end method

.method reach(F)F
    .registers 4

    iget-object v0, p0, LAnyGlow;->wide:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x43d20000    # 420.0f

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method release()V
    .registers 3

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    iget v0, v0, LAnySpring;->to:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_18

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3f4ccccd    # 0.8f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyGlow;->owed:Z

    goto :goto_1b

    :cond_18
    invoke-direct {p0}, LAnyGlow;->fade()V

    :goto_1b
    return-void
.end method

.method run()V
    .registers 5

    iget-object v0, p0, LAnyGlow;->wide:LAnySpring;

    const/high16 v1, 0x41400000    # 12.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v1, v3, v2}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method step(F)Z
    .registers 5

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    const v1, 0x3b83126f    # 0.004f

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    iget-object v2, p0, LAnyGlow;->wide:LAnySpring;

    invoke-virtual {v2, p1, v1}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, v0

    iget-boolean v0, p0, LAnyGlow;->owed:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, LAnyGlow;->on:LAnySpring;

    iget v0, v0, LAnySpring;->x:F

    const v1, 0x3f4ccccd    # 0.8f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_22

    invoke-direct {p0}, LAnyGlow;->fade()V

    :cond_22
    if-nez p1, :cond_2b

    iget-boolean p1, p0, LAnyGlow;->owed:Z

    if-eqz p1, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p1, 0x0

    goto :goto_2c

    :cond_2b
    :goto_2b
    const/4 p1, 0x1

    :goto_2c
    return p1
.end method
