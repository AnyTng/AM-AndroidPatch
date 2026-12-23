.class final LAnyMenu$Tick;
.super LAnyMenu$Stroke;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Tick"
.end annotation


# instance fields
.field final synthetic this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Tick;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {p1}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v0

    const v1, 0x40066666    # 2.1f

    invoke-direct {p0, p1, v0, v1}, LAnyMenu$Stroke;-><init>(LAnyMenu;IF)V

    return-void
.end method


# virtual methods
.method shape(Landroid/graphics/Path;)V
    .registers 4

    const v0, -0x3f533333    # -5.4f

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const v0, -0x40266666    # -1.7f

    const v1, 0x409ccccd    # 4.9f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const v0, 0x40accccd    # 5.4f

    const v1, -0x3f59999a    # -5.2f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method
