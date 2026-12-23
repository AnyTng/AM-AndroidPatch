.class LAnyPlace$1;
.super Ljava/lang/Object;
.source "AnyPlace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyPlace;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyPlace;


# direct methods
.method constructor <init>(LAnyPlace;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyPlace$1;->this$0:LAnyPlace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, LAnyPlace$1;->this$0:LAnyPlace;

    # getter for: LAnyPlace;->over:Landroid/widget/FrameLayout;
    invoke-static {v0}, LAnyPlace;->access$000(LAnyPlace;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, LAnyPlace$1;->this$0:LAnyPlace;

    # invokes: LAnyPlace;->start()V
    invoke-static {v0}, LAnyPlace;->access$100(LAnyPlace;)V

    :cond_11
    return-void
.end method
