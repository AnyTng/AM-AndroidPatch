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


# static fields
.field private static final PICTURE:F = 92.0f


# instance fields
.field private final area:Landroid/view/View;

.field private drawing:Z

.field final ground:I

.field private final own:Landroid/widget/ImageView;

.field private final picture:Landroid/view/View;

.field private final round:Landroid/graphics/Path;

.field private final theirs:Landroid/widget/ImageView;

.field final synthetic this$0:LAnyMenu;


# direct methods
.method constructor <init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Ljava/util/List;Z)V
    .registers 22
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x10,
            0x10,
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/View;",
            "Landroid/widget/ImageView;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    move-object v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v5, p3

    move-object/from16 v9, p5

    iput-object v7, v6, LAnyMenu$Card;->this$0:LAnyMenu;

    invoke-direct {p0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    # getter for: LAnyMenu;->night:Z
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_18

    const v0, -0xe1e1e0

    goto :goto_19

    :cond_18
    const/4 v0, -0x1

    :goto_19
    iput v0, v6, LAnyMenu$Card;->ground:I

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, v6, LAnyMenu$Card;->round:Landroid/graphics/Path;

    move-object/from16 v4, p4

    iput-object v4, v6, LAnyMenu$Card;->own:Landroid/widget/ImageView;

    iput-object v5, v6, LAnyMenu$Card;->area:Landroid/view/View;

    if-nez v5, :cond_2c

    const/4 v0, 0x0

    goto :goto_30

    :cond_2c
    invoke-direct {p0, v5}, LAnyMenu$Card;->first(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v0

    :goto_30
    iput-object v0, v6, LAnyMenu$Card;->theirs:Landroid/widget/ImageView;

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, LAnyMenu$Card;->setGravity(I)V

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const/high16 v10, 0x41800000    # 16.0f

    mul-float/2addr v0, v10

    float-to-int v11, v0

    const/high16 v0, 0x42b80000    # 92.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v12, v1

    invoke-virtual {p0, v11, v11, v11, v11}, LAnyMenu$Card;->setPadding(IIII)V

    const/high16 v0, 0x437a0000    # 250.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    invoke-virtual {p0, v0}, LAnyMenu$Card;->setMinimumWidth(I)V

    new-instance v13, LAnyMenu$Card$1;

    move-object v0, v13

    move-object v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object/from16 v4, p4

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, LAnyMenu$Card$1;-><init>(LAnyMenu$Card;Landroid/content/Context;LAnyMenu;Landroid/widget/ImageView;Landroid/view/View;)V

    iput-object v13, v6, LAnyMenu$Card;->picture:Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v13, v0}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v13, 0x0

    move v14, v13

    :goto_79
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v14, v0, :cond_c1

    const/4 v0, 0x3

    if-ge v14, v0, :cond_c1

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8f

    goto :goto_be

    :cond_8f
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    if-nez v14, :cond_a7

    const-string v4, "semibold"

    # invokes: LAnyMenu;->ink()I
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v5

    const/high16 v2, 0x41880000    # 17.0f

    const/4 v3, 0x2

    :goto_a1
    move-object v0, p0

    invoke-direct/range {v0 .. v5}, LAnyMenu$Card;->text(Ljava/lang/String;FILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    goto :goto_bb

    :cond_a7
    # getter for: LAnyMenu;->night:Z
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_b1

    const v0, -0x6614140b

    goto :goto_b4

    :cond_b1
    const v0, -0x66c3c3bd

    :goto_b4
    move v5, v0

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, 0x1

    const-string v4, "regular"

    goto :goto_a1

    :goto_bb
    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_be
    add-int/lit8 v14, v14, 0x1

    goto :goto_79

    :cond_c1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v11, v13, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v12, v0}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p6, :cond_d2

    return-void

    :cond_d2
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, LAnyMenu$Arrow;

    # getter for: LAnyMenu;->night:Z
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v2

    if-eqz v2, :cond_e3

    const v2, 0x4debebf5    # 4.9476368E8f

    goto :goto_e6

    :cond_e3
    const v2, 0x4d3c3c43    # 1.9737912E8f

    :goto_e6
    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v1, v7, v2, v3}, LAnyMenu$Arrow;-><init>(LAnyMenu;IF)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41100000    # 9.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v10

    float-to-int v3, v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41400000    # 12.0f

    # getter for: LAnyMenu;->dp:F
    invoke-static/range {p1 .. p1}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v1, v2, v13, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v0, v1}, LAnyMenu$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$4702(LAnyMenu$Card;Z)Z
    .registers 2

    iput-boolean p1, p0, LAnyMenu$Card;->drawing:Z

    return p1
.end method

.method static synthetic access$4800(LAnyMenu$Card;)Landroid/graphics/Path;
    .registers 1

    iget-object p0, p0, LAnyMenu$Card;->round:Landroid/graphics/Path;

    return-object p0
.end method

.method static synthetic access$4900(LAnyMenu$Card;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, LAnyMenu$Card;->theirs:Landroid/widget/ImageView;

    return-object p0
.end method

.method private first(Landroid/view/View;)Landroid/widget/ImageView;
    .registers 5

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    const/4 v0, 0x0

    :goto_5
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1c

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/ImageView;

    if-eqz v2, :cond_19

    check-cast v1, Landroid/widget/ImageView;

    return-object v1

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1c
    const/4 p1, 0x0

    return-object p1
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
    invoke-static {p1, v0, p4}, LAnyMenu;->access$5100(LAnyMenu;Landroid/widget/TextView;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method changed(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, LAnyMenu$Card;->area:Landroid/view/View;

    if-eqz v0, :cond_20

    iget-boolean v0, p0, LAnyMenu$Card;->drawing:Z

    if-eqz v0, :cond_9

    goto :goto_20

    :cond_9
    :goto_9
    iget-object v0, p0, LAnyMenu$Card;->area:Landroid/view/View;

    if-eq p1, v0, :cond_1d

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_16

    return-void

    :cond_16
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_9

    :cond_1d
    invoke-virtual {p0}, LAnyMenu$Card;->renew()V

    :cond_20
    :goto_20
    return-void
.end method

.method renew()V
    .registers 2

    iget-object v0, p0, LAnyMenu$Card;->picture:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-object v0, p0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, LAnyMenu$Card;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v0}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, LAnyMenu$Card;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->kick()V
    invoke-static {v0}, LAnyMenu;->access$2200(LAnyMenu;)V

    :cond_1a
    return-void
.end method

.method waits()Z
    .registers 2

    iget-object v0, p0, LAnyMenu$Card;->theirs:Landroid/widget/ImageView;

    if-eqz v0, :cond_c

    # invokes: LAnyMenu;->loaded(Landroid/widget/ImageView;)Z
    invoke-static {v0}, LAnyMenu;->access$5000(Landroid/widget/ImageView;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
