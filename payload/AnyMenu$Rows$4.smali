.class LAnyMenu$Rows$4;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Rows;->wayToAlbum()V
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

    iput-object p1, p0, LAnyMenu$Rows$4;->this$1:LAnyMenu$Rows;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, LAnyMenu$Rows$4;->this$1:LAnyMenu$Rows;

    invoke-virtual {p1}, LAnyMenu$Rows;->follow()V

    return-void
.end method
