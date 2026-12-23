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


# static fields
.field private static final DAY:F = 0.8f

.field private static final DIP:F = 0.12f

.field static final NEAR:F = 128.0f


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

.method menu(LAnyGlow;F)LAnyMaterial$Light;
    .registers 5

    const/high16 v0, 0x43000000    # 128.0f

    invoke-virtual {p1, v0}, LAnyGlow;->reach(F)F

    move-result v0

    iput v0, p0, LAnyMaterial$Light;->reach:F

    invoke-virtual {p1}, LAnyGlow;->amount()F

    move-result p1

    const/4 v0, 0x0

    const v1, 0x3eeb851f    # 0.46f

    invoke-virtual {p0, p1, v0, v1, p2}, LAnyMaterial$Light;->shine(FFFF)LAnyMaterial$Light;

    move-result-object p1

    return-object p1
.end method

.method pressed(FF)LAnyMaterial$Light;
    .registers 5

    const/high16 v0, 0x428c0000    # 70.0f

    iput v0, p0, LAnyMaterial$Light;->reach:F

    const v0, 0x3e851eb8    # 0.26f

    const v1, 0x3efae148    # 0.49f

    invoke-virtual {p0, p1, v0, v1, p2}, LAnyMaterial$Light;->shine(FFFF)LAnyMaterial$Light;

    move-result-object p1

    return-object p1
.end method

.method pressed(FLAnyGlow;F)LAnyMaterial$Light;
    .registers 4

    invoke-virtual {p0, p1, p3}, LAnyMaterial$Light;->pressed(FF)LAnyMaterial$Light;

    iget p1, p0, LAnyMaterial$Light;->reach:F

    invoke-virtual {p2, p1}, LAnyGlow;->reach(F)F

    move-result p1

    iput p1, p0, LAnyMaterial$Light;->reach:F

    return-object p0
.end method

.method shine(FFFF)LAnyMaterial$Light;
    .registers 6

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, -0x420a3d71    # -0.12f

    invoke-static {v0, p2, p4}, LAnyMaterial;->mix(FFF)F

    move-result p2

    mul-float/2addr p2, p1

    iput p2, p0, LAnyMaterial$Light;->all:F

    const p2, 0x3f6b851f    # 0.92f

    invoke-static {p2, p3, p4}, LAnyMaterial;->mix(FFF)F

    move-result p2

    mul-float/2addr p1, p2

    iput p1, p0, LAnyMaterial$Light;->spot:F

    return-object p0
.end method
