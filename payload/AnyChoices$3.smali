.class LAnyChoices$3;
.super Ljava/lang/Object;
.source "AnyChoices.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyChoices;->read(Lapple/Options;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$go:Lapple/Function0;


# direct methods
.method constructor <init>(Lapple/Function0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LAnyChoices$3;->val$go:Lapple/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, LAnyChoices$3;->val$go:Lapple/Function0;

    invoke-interface {v0}, Lapple/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method
