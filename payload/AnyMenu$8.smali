.class LAnyMenu$8;
.super Landroid/widget/LinearLayout;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu;->fill(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu;Landroid/content/Context;)V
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

    iput-object p1, p0, LAnyMenu$8;->this$0:LAnyMenu;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .registers 6

    iget-object v0, p0, LAnyMenu$8;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    iget-object v0, v0, LAnyMenu$Stage;->title:Landroid/view/View;

    if-eq p2, v0, :cond_12

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method
