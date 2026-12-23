.class final LAnyBar$Shape;
.super Ljava/lang/Object;
.source "AnyBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shape"
.end annotation


# instance fields
.field final dye:LAnySpring;

.field final seen:LAnySpring;

.field final size:LAnySpring;

.field final w:LAnySpring;

.field final x:LAnySpring;

.field final y:LAnySpring;


# direct methods
.method constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->x:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->y:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->w:LAnySpring;

    new-instance v0, LAnySpring;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->size:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->seen:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->dye:LAnySpring;

    return-void
.end method


# virtual methods
.method go(FFFZ)V
    .registers 12

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p4, :cond_19

    iget-object p4, p0, LAnyBar$Shape;->x:LAnySpring;

    invoke-virtual {p4, p1}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Shape;->y:LAnySpring;

    invoke-virtual {p1, p2}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Shape;->w:LAnySpring;

    invoke-virtual {p1, p3}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Shape;->size:LAnySpring;

    invoke-virtual {p1, v0}, LAnySpring;->snap(F)V

    return-void

    :cond_19
    iget-object p4, p0, LAnyBar$Shape;->w:LAnySpring;

    iget p4, p4, LAnySpring;->to:F

    cmpg-float p4, p3, p4

    if-gez p4, :cond_23

    const/4 p4, 0x1

    goto :goto_24

    :cond_23
    const/4 p4, 0x0

    :goto_24
    iget-object v1, p0, LAnyBar$Shape;->x:LAnySpring;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v3, 0x41a00000    # 20.0f

    if-eqz p4, :cond_2e

    move v4, v2

    goto :goto_2f

    :cond_2e
    move v4, v3

    :goto_2f
    const v5, 0x3f6147ae    # 0.88f

    const/4 v6, 0x0

    invoke-virtual {v1, p1, v4, v5, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar$Shape;->w:LAnySpring;

    if-eqz p4, :cond_3b

    goto :goto_3c

    :cond_3b
    move v2, v3

    :goto_3c
    invoke-virtual {p1, p3, v2, v5, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar$Shape;->y:LAnySpring;

    const/high16 p3, 0x41b80000    # 23.0f

    const p4, 0x3f666666    # 0.9f

    invoke-virtual {p1, p2, p3, p4, v6}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar$Shape;->size:LAnySpring;

    const/high16 p2, 0x41d80000    # 27.0f

    const p3, 0x3f051eb8    # 0.52f

    invoke-virtual {p1, v0, p2, p3, v6}, LAnySpring;->go(FFFF)V

    return-void
.end method

.method step(FF)Z
    .registers 5

    iget-object v0, p0, LAnyBar$Shape;->x:LAnySpring;

    invoke-virtual {v0, p1, p2}, LAnySpring;->step(FF)Z

    move-result v0

    iget-object v1, p0, LAnyBar$Shape;->y:LAnySpring;

    invoke-virtual {v1, p1, p2}, LAnySpring;->step(FF)Z

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, LAnyBar$Shape;->w:LAnySpring;

    invoke-virtual {v1, p1, p2}, LAnySpring;->step(FF)Z

    move-result p2

    or-int/2addr p2, v0

    iget-object v0, p0, LAnyBar$Shape;->size:LAnySpring;

    const v1, 0x3b03126f    # 0.002f

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr p2, v0

    iget-object v0, p0, LAnyBar$Shape;->seen:LAnySpring;

    const v1, 0x3b83126f    # 0.004f

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result v0

    or-int/2addr p2, v0

    iget-object v0, p0, LAnyBar$Shape;->dye:LAnySpring;

    invoke-virtual {v0, p1, v1}, LAnySpring;->step(FF)Z

    move-result p1

    or-int/2addr p1, p2

    return p1
.end method
