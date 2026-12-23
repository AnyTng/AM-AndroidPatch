.class final LAnyMaterial$Light;
.super Ljava/lang/Object;
.source "AnyMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Light"
.end annotation


# instance fields
.field all:F

.field reach:F

.field spot:F

.field x:F

.field y:F


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x428c0000    # 70.0f

    iput v0, p0, LAnyMaterial$Light;->reach:F

    return-void
.end method


# virtual methods
.method at(FF)LAnyMaterial$Light;
    .registers 3

    iput p1, p0, LAnyMaterial$Light;->x:F

    iput p2, p0, LAnyMaterial$Light;->y:F

    return-object p0
.end method

.method pressed(F)LAnyMaterial$Light;
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3efae148    # 0.49f

    mul-float/2addr v0, p1

    iput v0, p0, LAnyMaterial$Light;->spot:F

    const v0, 0x3e851eb8    # 0.26f

    mul-float/2addr p1, v0

    iput p1, p0, LAnyMaterial$Light;->all:F

    const/high16 p1, 0x428c0000    # 70.0f

    iput p1, p0, LAnyMaterial$Light;->reach:F

    return-object p0
.end method

.method pressed(FLAnyGlow;)LAnyMaterial$Light;
    .registers 3

    invoke-virtual {p0, p1}, LAnyMaterial$Light;->pressed(F)LAnyMaterial$Light;

    iget p1, p0, LAnyMaterial$Light;->reach:F

    invoke-virtual {p2, p1}, LAnyGlow;->reach(F)F

    move-result p1

    iput p1, p0, LAnyMaterial$Light;->reach:F

    return-object p0
.end method
