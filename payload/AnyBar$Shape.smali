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

.field final w:LAnySpring;

.field final x:LAnySpring;

.field final y:LAnySpring;


# direct methods
.method constructor <init>()V
    .registers 3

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

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->seen:LAnySpring;

    new-instance v0, LAnySpring;

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyBar$Shape;->dye:LAnySpring;

    return-void
.end method


# virtual methods
.method go(FFFZ)V
    .registers 8

    if-eqz p4, :cond_12

    iget-object p4, p0, LAnyBar$Shape;->x:LAnySpring;

    invoke-virtual {p4, p1}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Shape;->y:LAnySpring;

    invoke-virtual {p1, p2}, LAnySpring;->snap(F)V

    iget-object p1, p0, LAnyBar$Shape;->w:LAnySpring;

    invoke-virtual {p1, p3}, LAnySpring;->snap(F)V

    goto :goto_2f

    :cond_12
    iget-object p4, p0, LAnyBar$Shape;->x:LAnySpring;

    const v0, 0x3f47ae14    # 0.78f

    const/high16 v1, 0x41d80000    # 27.0f

    const/4 v2, 0x0

    invoke-virtual {p4, p1, v1, v0, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar$Shape;->y:LAnySpring;

    const/high16 p4, 0x41b80000    # 23.0f

    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p1, p2, p4, v0, v2}, LAnySpring;->go(FFFF)V

    iget-object p1, p0, LAnyBar$Shape;->w:LAnySpring;

    const p2, 0x3f3d70a4    # 0.74f

    invoke-virtual {p1, p3, v1, p2, v2}, LAnySpring;->go(FFFF)V

    :goto_2f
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
