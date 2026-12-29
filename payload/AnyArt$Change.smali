.class final LAnyArt$Change;
.super Ljava/lang/Object;
.source "AnyArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Change"
.end annotation


# instance fields
.field by:Lapple/CoverSize;

.field seeking:Z

.field state:I


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(LAnyArt$1;)V
    .registers 2

    invoke-direct {p0}, LAnyArt$Change;-><init>()V

    return-void
.end method
