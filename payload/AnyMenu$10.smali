.class LAnyMenu$10;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu;->start()V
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

    iput-object p1, p0, LAnyMenu$10;->this$0:LAnyMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, LAnyMenu$10;->this$0:LAnyMenu;

    const/4 v1, 0x1

    # setter for: LAnyMenu;->shows:Z
    invoke-static {v0, v1}, LAnyMenu;->access$1002(LAnyMenu;Z)Z

    return-void
.end method
