.class LAnyMenu$Rows$1;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Rows;->again()V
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

    iput-object p1, p0, LAnyMenu$Rows$1;->this$1:LAnyMenu$Rows;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, LAnyMenu$Rows$1;->this$1:LAnyMenu$Rows;

    # getter for: LAnyMenu$Rows;->list:Landroid/view/ViewGroup;
    invoke-static {v0}, LAnyMenu$Rows;->access$1900(LAnyMenu$Rows;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestLayout()V

    iget-object v0, p0, LAnyMenu$Rows$1;->this$1:LAnyMenu$Rows;

    invoke-virtual {v0}, LAnyMenu$Rows;->requestLayout()V

    return-void
.end method
