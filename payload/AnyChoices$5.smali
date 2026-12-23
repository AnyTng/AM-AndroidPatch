.class LAnyChoices$5;
.super Ljava/lang/Object;
.source "AnyChoices.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyChoices;->lead(Ljava/util/List;Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LAnyChoices$5;->val$c:Landroid/content/Context;

    iput p2, p0, LAnyChoices$5;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, LAnyChoices$5;->val$c:Landroid/content/Context;

    iget v1, p0, LAnyChoices$5;->val$id:I

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Lapple/Navigation;->to(Landroid/content/Context;ILandroid/os/Bundle;I)V

    return-void
.end method
