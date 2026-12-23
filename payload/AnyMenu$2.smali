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
    .registers 2

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, LAnyMenu$2;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {v0}, LAnyMenu;->access$200(LAnyMenu;)V

    :cond_d
    return-void
.end method
