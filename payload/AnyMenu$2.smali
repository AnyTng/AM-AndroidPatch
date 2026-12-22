.class LAnyMenu$2;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu;->fill(Landroid/view/Menu;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyMenu;

.field final synthetic val$m:Landroid/view/MenuItem;

.field final synthetic val$menu:Landroid/view/Menu;


# direct methods
.method constructor <init>(LAnyMenu;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$2;->this$0:LAnyMenu;

    iput-object p2, p0, LAnyMenu$2;->val$menu:Landroid/view/Menu;

    iput-object p3, p0, LAnyMenu$2;->val$m:Landroid/view/MenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, LAnyMenu$2;->this$0:LAnyMenu;

    invoke-virtual {p1}, LAnyMenu;->dismiss()V

    iget-object p1, p0, LAnyMenu$2;->val$menu:Landroid/view/Menu;

    iget-object v0, p0, LAnyMenu$2;->val$m:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/view/Menu;->performIdentifierAction(II)Z

    return-void
.end method
