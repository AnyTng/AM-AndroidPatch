.class final LAnyLyrics$Line;
.super Ljava/lang/Object;
.source "AnyLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Line"
.end annotation


# instance fields
.field at:I

.field final blur:LAnySpring;

.field step:I


# direct methods
.method private constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LAnySpring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LAnySpring;-><init>(F)V

    iput-object v0, p0, LAnyLyrics$Line;->blur:LAnySpring;

    const/4 v0, -0x1

    iput v0, p0, LAnyLyrics$Line;->at:I

    return-void
.end method

.method synthetic constructor <init>(LAnyLyrics$1;)V
    .registers 2

    invoke-direct {p0}, LAnyLyrics$Line;-><init>()V

    return-void
.end method
