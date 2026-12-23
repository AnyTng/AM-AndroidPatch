.class final LAnyMenu$Choice;
.super Ljava/lang/Object;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Choice"
.end annotation


# instance fields
.field drawn:Landroid/graphics/drawable/Drawable;

.field end:Landroid/graphics/drawable/Drawable;

.field final go:Ljava/lang/Runnable;

.field final icon:I

.field leaves:Z

.field line:Z

.field final words:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LAnyMenu$Choice;->words:Ljava/lang/String;

    iput p2, p0, LAnyMenu$Choice;->icon:I

    iput-object p3, p0, LAnyMenu$Choice;->go:Ljava/lang/Runnable;

    return-void
.end method
