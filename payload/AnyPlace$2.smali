.class LAnyPlace$2;
.super Ljava/lang/Object;
.source "AnyPlace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyPlace;->onViewDetachedFromWindow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyPlace;

.field final synthetic val$from:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(LAnyPlace;Landroid/widget/FrameLayout;)V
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

    iput-object p1, p0, LAnyPlace$2;->this$0:LAnyPlace;

    iput-object p2, p0, LAnyPlace$2;->val$from:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, LAnyPlace$2;->this$0:LAnyPlace;

    # getter for: LAnyPlace;->bar:LAnyBar;
    invoke-static {v0}, LAnyPlace;->access$200(LAnyPlace;)LAnyBar;

    move-result-object v0

    invoke-virtual {v0}, LAnyBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, LAnyPlace$2;->val$from:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_17

    iget-object v0, p0, LAnyPlace$2;->this$0:LAnyPlace;

    # getter for: LAnyPlace;->bar:LAnyBar;
    invoke-static {v0}, LAnyPlace;->access$200(LAnyPlace;)LAnyBar;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_17
    return-void
.end method
