.class LAnyMenu$Rows$3;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Rows;->wayToAlbum()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LAnyMenu$Rows;


# direct methods
.method constructor <init>(LAnyMenu$Rows;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    # getter for: LAnyMenu$Rows;->header:Landroid/view/View;
    invoke-static {p1}, LAnyMenu$Rows;->access$2300(LAnyMenu$Rows;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p1, 0x0

    goto :goto_14

    :cond_a
    iget-object p1, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    # getter for: LAnyMenu$Rows;->header:Landroid/view/View;
    invoke-static {p1}, LAnyMenu$Rows;->access$2300(LAnyMenu$Rows;)Landroid/view/View;

    move-result-object p1

    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {p1}, LAnyMenu;->access$1600(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    :goto_14
    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_19
    return-void
.end method
