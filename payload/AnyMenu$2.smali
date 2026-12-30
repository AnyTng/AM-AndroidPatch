.class LAnyMenu$2;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyMenu;

.field private times:I


# direct methods
.method constructor <init>(LAnyMenu;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$2;->this$0:LAnyMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->gone:Z
    invoke-static {v0}, LAnyMenu;->access$200(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_44

    :cond_11
    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {v0}, LAnyMenu$Stage;->access$300(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object v0

    invoke-virtual {v0}, LAnyMenu$Card;->waits()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {v0}, LAnyMenu$Stage;->access$300(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object v0

    invoke-virtual {v0}, LAnyMenu$Card;->renew()V

    goto :goto_44

    :cond_2f
    iget v0, p0, LAnyMenu$2;->times:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LAnyMenu$2;->times:I

    const/16 v1, 0x64

    if-ge v0, v1, :cond_44

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, LAnyMenu$Stage;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_44
    :goto_44
    return-void
.end method
