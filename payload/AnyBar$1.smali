.class LAnyBar$1;
.super Ljava/lang/Object;
.source "AnyBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyBar;


# direct methods
.method constructor <init>(LAnyBar;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyBar$1;->this$0:LAnyBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, LAnyBar$1;->this$0:LAnyBar;

    # getter for: LAnyBar;->held:LAnyButton;
    invoke-static {v0}, LAnyBar;->access$000(LAnyBar;)LAnyButton;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, LAnyBar$1;->this$0:LAnyBar;

    # getter for: LAnyBar;->inside:Z
    invoke-static {v0}, LAnyBar;->access$100(LAnyBar;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, LAnyBar$1;->this$0:LAnyBar;

    # getter for: LAnyBar;->done:Z
    invoke-static {v0}, LAnyBar;->access$200(LAnyBar;)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, LAnyBar$1;->this$0:LAnyBar;

    # invokes: LAnyBar;->tap()V
    invoke-static {v0}, LAnyBar;->access$300(LAnyBar;)V

    :cond_1d
    return-void
.end method
