.class LAnyChoices$2;
.super Ljava/lang/Object;
.source "AnyChoices.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyChoices;->sheet(Lapple/Options;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$bar:LAnyBar;

.field final synthetic val$from:LAnyMenu$Anchor;


# direct methods
.method constructor <init>(LAnyBar;Ljava/util/List;LAnyMenu$Anchor;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, LAnyChoices$2;->val$bar:LAnyBar;

    iput-object p2, p0, LAnyChoices$2;->val$all:Ljava/util/List;

    iput-object p3, p0, LAnyChoices$2;->val$from:LAnyMenu$Anchor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, LAnyChoices$2;->val$bar:LAnyBar;

    iget-object v1, p0, LAnyChoices$2;->val$all:Ljava/util/List;

    iget-object v2, p0, LAnyChoices$2;->val$from:LAnyMenu$Anchor;

    invoke-static {v0, v1, v2}, LAnyMenu;->choose(Landroid/view/View;Ljava/util/List;LAnyMenu$Anchor;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    goto :goto_12

    :catchall_a
    move-exception v0

    const-string v1, "AnyChoices"

    const-string v2, "no menu"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_12
    return-void
.end method
