.class LAnyGlass$2;
.super Ljava/lang/Object;
.source "AnyGlass.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyGlass;->findMini()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LAnyGlass;


# direct methods
.method constructor <init>(LAnyGlass;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyGlass$2;->this$0:LAnyGlass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    iget-object p1, p0, LAnyGlass$2;->this$0:LAnyGlass;

    invoke-virtual {p1}, LAnyGlass;->place()V

    return-void
.end method
