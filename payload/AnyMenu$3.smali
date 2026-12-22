.class LAnyMenu$3;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$o:LAnyMenu$Choice;


# direct methods
.method constructor <init>(LAnyMenu;LAnyMenu$Choice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$3;->this$0:LAnyMenu;

    iput-object p2, p0, LAnyMenu$3;->val$o:LAnyMenu$Choice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, LAnyMenu$3;->this$0:LAnyMenu;

    iget-object v0, p0, LAnyMenu$3;->val$o:LAnyMenu$Choice;

    iget-boolean v0, v0, LAnyMenu$Choice;->leaves:Z

    # setter for: LAnyMenu;->leaves:Z
    invoke-static {p1, v0}, LAnyMenu;->access$102(LAnyMenu;Z)Z

    iget-object p1, p0, LAnyMenu$3;->this$0:LAnyMenu;

    invoke-virtual {p1}, LAnyMenu;->dismiss()V

    iget-object p1, p0, LAnyMenu$3;->val$o:LAnyMenu$Choice;

    iget-object p1, p1, LAnyMenu$Choice;->go:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
