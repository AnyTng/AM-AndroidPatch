.class LAnyMenu$Stage$2;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Stage;->choose(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LAnyMenu$Stage;


# direct methods
.method constructor <init>(LAnyMenu$Stage;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Stage$2;->this$1:LAnyMenu$Stage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, LAnyMenu$Stage$2;->this$1:LAnyMenu$Stage;

    iget-object v0, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->nests:Z
    invoke-static {v0}, LAnyMenu;->access$4100(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, LAnyMenu$Stage$2;->this$1:LAnyMenu$Stage;

    iget-object v0, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->inner:LAnyMenu;
    invoke-static {v0}, LAnyMenu;->access$4300(LAnyMenu;)LAnyMenu;

    move-result-object v0

    if-nez v0, :cond_1c

    iget-object v0, p0, LAnyMenu$Stage$2;->this$1:LAnyMenu$Stage;

    iget-object v0, v0, LAnyMenu$Stage;->this$0:LAnyMenu;

    const/4 v1, 0x0

    # invokes: LAnyMenu;->release(Z)V
    invoke-static {v0, v1}, LAnyMenu;->access$4400(LAnyMenu;Z)V

    :cond_1c
    return-void
.end method
