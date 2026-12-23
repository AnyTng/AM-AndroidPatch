.class LAnyGlass$Fingers$1;
.super Ljava/lang/Object;
.source "AnyGlass.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyGlass$Fingers;->tabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LAnyGlass$Fingers;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(LAnyGlass$Fingers;I)V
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

    iput-object p1, p0, LAnyGlass$Fingers$1;->this$1:LAnyGlass$Fingers;

    iput p2, p0, LAnyGlass$Fingers$1;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, LAnyGlass$Fingers$1;->this$1:LAnyGlass$Fingers;

    iget v0, p0, LAnyGlass$Fingers$1;->val$i:I

    # invokes: LAnyGlass$Fingers;->pick(I)V
    invoke-static {p1, v0}, LAnyGlass$Fingers;->access$4100(LAnyGlass$Fingers;I)V

    return-void
.end method
