.class abstract LAnyMenu$Anchor;
.super Ljava/lang/Object;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Anchor"
.end annotation


# instance fields
.field middle:F

.field width:F

.field x:F

.field y:F


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract colour()I
.end method

.method abstract draw(Landroid/graphics/Canvas;FFF)V
.end method

.method abstract dye()F
.end method

.method abstract find()Z
.end method

.method abstract glow()F
.end method

.method abstract hide(Z)V
.end method

.method abstract night()Z
.end method

.method abstract swell()F
.end method
