.class LAnyMenu$5;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu;->title()Landroid/view/View;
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

    iput-object p1, p0, LAnyMenu$5;->this$0:LAnyMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, LAnyMenu$5;->this$0:LAnyMenu;

    invoke-virtual {p1}, LAnyMenu;->onBackPressed()V

    return-void
.end method
