.class LAnyMenu$1;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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

    iput-object p1, p0, LAnyMenu$1;->this$0:LAnyMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 2

    iget-object v0, p0, LAnyMenu$1;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    invoke-virtual {v0}, LAnyMenu$Stage;->invalidate()V

    const/4 v0, 0x1

    return v0
.end method
