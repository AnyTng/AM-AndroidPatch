.class LAnyMenu$Rows$3;
.super Ljava/lang/Object;
.source "AnyMenu.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyMenu$Rows;->sort()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "LAnyMenu$Item;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:LAnyMenu$Rows;

.field final synthetic val$as:Ljava/util/List;


# direct methods
.method constructor <init>(LAnyMenu$Rows;Ljava/util/List;)V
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

    iput-object p1, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    iput-object p2, p0, LAnyMenu$Rows$3;->val$as:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(LAnyMenu$Item;LAnyMenu$Item;)I
    .registers 5

    iget-boolean v0, p1, LAnyMenu$Item;->top:Z

    iget-boolean v1, p2, LAnyMenu$Item;->top:Z

    if-eq v0, v1, :cond_e

    iget-boolean p1, p1, LAnyMenu$Item;->top:Z

    if-eqz p1, :cond_c

    const/4 p1, -0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x1

    :goto_d
    return p1

    :cond_e
    iget-boolean v0, p1, LAnyMenu$Item;->top:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    iget-object p1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    # invokes: LAnyMenu$Rows;->slot(Ljava/lang/String;)I
    invoke-static {v0, p1}, LAnyMenu$Rows;->access$5400(LAnyMenu$Rows;Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, LAnyMenu$Rows$3;->this$1:LAnyMenu$Rows;

    iget-object p2, p2, LAnyMenu$Item;->name:Ljava/lang/String;

    # invokes: LAnyMenu$Rows;->slot(Ljava/lang/String;)I
    invoke-static {v0, p2}, LAnyMenu$Rows;->access$5400(LAnyMenu$Rows;Ljava/lang/String;)I

    move-result p2

    :goto_22
    sub-int/2addr p1, p2

    return p1

    :cond_24
    iget v0, p1, LAnyMenu$Item;->group:I

    iget v1, p2, LAnyMenu$Item;->group:I

    if-eq v0, v1, :cond_2f

    iget p1, p1, LAnyMenu$Item;->group:I

    iget p2, p2, LAnyMenu$Item;->group:I

    goto :goto_22

    :cond_2f
    iget v0, p1, LAnyMenu$Item;->order:I

    iget v1, p2, LAnyMenu$Item;->order:I

    if-eq v0, v1, :cond_3a

    iget p1, p1, LAnyMenu$Item;->order:I

    iget p2, p2, LAnyMenu$Item;->order:I

    goto :goto_22

    :cond_3a
    iget-object v0, p0, LAnyMenu$Rows$3;->val$as:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, LAnyMenu$Rows$3;->val$as:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    goto :goto_22
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    check-cast p1, LAnyMenu$Item;

    check-cast p2, LAnyMenu$Item;

    invoke-virtual {p0, p1, p2}, LAnyMenu$Rows$3;->compare(LAnyMenu$Item;LAnyMenu$Item;)I

    move-result p1

    return p1
.end method
