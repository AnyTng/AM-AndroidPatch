.class final LAnyMenu$Card;
.super Landroid/widget/LinearLayout;
.source "AnyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Card"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyMenu$Card$Arrow;
    }
.end annotation


# static fields
.field private static final PICTURE:F = 92.0f


# instance fields
.field final ground:I

.field private final round:Landroid/graphics/Path;

.field final synthetic this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x10,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Card;->this$0:LAnyMenu;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    # getter for: LAnyMenu;->night:Z
    invoke-static {p1}, LAnyMenu;->access$300(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_f

    const v0, -0xe1e1e0

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    :goto_10
    iput v0, p0, LAnyMenu$Card;->ground:I

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, LAnyMenu$Card;->round:Landroid/graphics/Path;

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, LAnyMenu$Card;->setGravity(I)V

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/high16 v2, 0x42b80000    # 92.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {p0, v0, v0, v0, v0}, LAnyMenu$Card;->setPadding(IIII)V

    const/high16 v3, 0x437a0000    # 250.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result v4

    mul-float/2addr v4, v3

    float-to-int v3, v4

    invoke-virtual {p0, v3}, LAnyMenu$Card;->setMinimumWidth(I)V

    new-instance v3, LAnyMenu$Card$1;

    invoke-direct {v3, p0, p2, p1, p3}, LAnyMenu$Card$1;-><init>(LAnyMenu$Card;Landroid/content/Context;LAnyMenu;Landroid/view/View;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, p3}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v7, "semibold"

    # invokes: LAnyMenu;->ink()I
    invoke-static {p1}, LAnyMenu;->access$2600(LAnyMenu;)I

    move-result v8

    const/high16 v5, 0x41880000    # 17.0f

    const/4 v6, 0x2

    move-object v3, p0

    move-object v4, p4

    invoke-direct/range {v3 .. v8}, LAnyMenu$Card;->text(Ljava/lang/String;FILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_86

    # getter for: LAnyMenu;->night:Z
    invoke-static {p1}, LAnyMenu;->access$300(LAnyMenu;)Z

    move-result p4

    if-eqz p4, :cond_74

    const p4, -0x6614140b

    goto :goto_77

    :cond_74
    const p4, -0x66c3c3bd

    :goto_77
    move v7, p4

    const/high16 v4, 0x41800000    # 16.0f

    const/4 v5, 0x1

    const-string v6, "regular"

    move-object v2, p0

    move-object v3, p5

    invoke-direct/range {v2 .. v7}, LAnyMenu$Card;->text(Ljava/lang/String;FILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_86
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p5, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p4, v2, v2, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 p5, 0x0

    invoke-virtual {p4, v0, p5, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, p3, p4}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p6, :cond_98

    return-void

    :cond_98
    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance p2, LAnyMenu$Card$Arrow;

    const/4 p4, 0x0

    invoke-direct {p2, p0, p4}, LAnyMenu$Card$Arrow;-><init>(LAnyMenu$Card;LAnyMenu$1;)V

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41100000    # 9.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result p6

    mul-float/2addr p6, p4

    float-to-int p4, p6

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result p6

    mul-float/2addr p6, v1

    float-to-int p6, p6

    invoke-direct {p2, p4, p6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p4, 0x41400000    # 12.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static {p1}, LAnyMenu;->access$400(LAnyMenu;)F

    move-result p1

    mul-float/2addr p1, p4

    float-to-int p1, p1

    invoke-virtual {p2, p1, p5, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, p3, p2}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$2500(LAnyMenu$Card;)Landroid/graphics/Path;
    .registers 1

    iget-object p0, p0, LAnyMenu$Card;->round:Landroid/graphics/Path;

    return-object p0
.end method

.method private text(Ljava/lang/String;FILjava/lang/String;I)Landroid/widget/TextView;
    .registers 8

    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, LAnyMenu$Card;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object p1, p0, LAnyMenu$Card;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->font(Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-static {p1, v0, p4}, LAnyMenu;->access$2800(LAnyMenu;Landroid/widget/TextView;Ljava/lang/String;)V

    return-object v0
.end method
