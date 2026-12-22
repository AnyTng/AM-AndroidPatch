.class LAnyBar$2;
.super Ljava/lang/Object;
.source "AnyBar.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LAnyBar;->sync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "LAnyButton;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LAnyBar;


# direct methods
.method constructor <init>(LAnyBar;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyBar$2;->this$0:LAnyBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(LAnyButton;LAnyButton;)I
    .registers 3

    iget p1, p1, LAnyButton;->x:F

    iget p2, p2, LAnyButton;->x:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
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

    check-cast p1, LAnyButton;

    check-cast p2, LAnyButton;

    invoke-virtual {p0, p1, p2}, LAnyBar$2;->compare(LAnyButton;LAnyButton;)I

    move-result p1

    return p1
.end method
