.class final LAnyMenu$Item;
.super Ljava/lang/Object;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field group:I

.field height:I

.field left:I

.field final name:Ljava/lang/String;

.field order:I

.field top:Z

.field final v:Landroid/view/View;

.field width:I

.field y:I


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LAnyMenu$Item;->v:Landroid/view/View;

    iput-object p2, p0, LAnyMenu$Item;->name:Ljava/lang/String;

    return-void
.end method
