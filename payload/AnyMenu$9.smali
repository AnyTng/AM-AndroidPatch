.class LAnyMenu$9;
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

    iput-object p1, p0, LAnyMenu$9;->this$0:LAnyMenu;

    iput-object p2, p0, LAnyMenu$9;->val$o:LAnyMenu$Choice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, LAnyMenu$9;->val$o:LAnyMenu$Choice;

    iget-boolean p1, p1, LAnyMenu$Choice;->leaves:Z

    if-eqz p1, :cond_16

    iget-object p1, p0, LAnyMenu$9;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {p1}, LAnyMenu;->access$500(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    iget-object v0, p0, LAnyMenu$9;->this$0:LAnyMenu;

    invoke-virtual {v0}, LAnyMenu;->dismiss()V

    if-eqz p1, :cond_38

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1e0

    add-long/2addr v0, v2

    # setter for: LAnyMenu;->leaving:J
    invoke-static {v0, v1}, LAnyMenu;->access$602(J)J

    iget-object p1, p0, LAnyMenu$9;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->root:Landroid/view/View;
    invoke-static {p1}, LAnyMenu;->access$700(LAnyMenu;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, LAnyMenu$9;->val$o:LAnyMenu$Choice;

    iget-object v0, v0, LAnyMenu$Choice;->go:Ljava/lang/Runnable;

    const-wide/16 v1, 0xf0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3f

    :cond_38
    iget-object p1, p0, LAnyMenu$9;->val$o:LAnyMenu$Choice;

    iget-object p1, p1, LAnyMenu$Choice;->go:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_3f
    return-void
.end method
