.class final LAnyButton$Mark;
.super Landroid/view/View;
.source "AnyButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mark"
.end annotation


# instance fields
.field private final of:LAnyButton;


# direct methods
.method constructor <init>(Landroid/content/Context;LAnyButton;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, LAnyButton$Mark;->of:LAnyButton;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, LAnyButton$Mark;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, LAnyButton$Mark;->of:LAnyButton;

    invoke-static {v0}, LAnyBar;->add(LAnyButton;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, LAnyButton$Mark;->of:LAnyButton;

    invoke-static {v0}, LAnyBar;->remove(LAnyButton;)V

    return-void
.end method
