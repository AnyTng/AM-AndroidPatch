.class final LAnyMenu$Rows;
.super Landroid/view/ViewGroup;
.source "AnyMenu.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Rows"
.end annotation


# instance fields
.field private album:Landroid/view/View;

.field private final arrow:LAnyMenu$Arrow;

.field private away:Landroid/view/View;

.field private final below:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private header:Landroid/view/View;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyMenu$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final line:Landroid/graphics/Paint;

.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private list:Landroid/view/ViewGroup;

.field private final own:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final paints:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field simple:Z

.field final synthetic this$0:LAnyMenu;

.field private final unseen:Landroid/graphics/RenderNode;


# direct methods
.method constructor <init>(LAnyMenu;Landroid/content/Context;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->paints:Ljava/util/Map;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->below:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->lines:Ljava/util/List;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, LAnyMenu$Rows;->line:Landroid/graphics/Paint;

    new-instance v0, LAnyMenu$Arrow;

    # invokes: LAnyMenu;->ink()I
    invoke-static {p1}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v1

    const v2, 0x400ccccd    # 2.2f

    invoke-direct {v0, p1, v1, v2}, LAnyMenu$Arrow;-><init>(LAnyMenu;IF)V

    iput-object v0, p0, LAnyMenu$Rows;->arrow:LAnyMenu$Arrow;

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "menu row, unseen"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    # getter for: LAnyMenu;->night:Z
    invoke-static {p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result p1

    if-eqz p1, :cond_50

    const p1, 0x1cffffff

    goto :goto_52

    :cond_50
    const/high16 p1, 0x1a000000

    :goto_52
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, LAnyMenu$Rows;->setMotionEventSplittingEnabled(Z)V

    return-void
.end method

.method static synthetic access$3600(LAnyMenu$Rows;Landroid/view/View;)Landroid/widget/TextView;
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu$Rows;->text(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(LAnyMenu$Rows;Landroid/view/View;)Landroid/widget/TextView;
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5200(LAnyMenu$Rows;)Landroid/view/ViewGroup;
    .registers 1

    iget-object p0, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$5700(LAnyMenu$Rows;Ljava/lang/String;)I
    .registers 2

    invoke-direct {p0, p1}, LAnyMenu$Rows;->slot(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private again()V
    .registers 3

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->started:Z
    invoke-static {v0}, LAnyMenu;->access$400(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->closing:Z
    invoke-static {v0}, LAnyMenu;->access$100(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_1f

    :cond_11
    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    new-instance v1, LAnyMenu$Rows$1;

    invoke-direct {v1, p0}, LAnyMenu$Rows$1;-><init>(LAnyMenu$Rows;)V

    invoke-virtual {v0, v1}, LAnyMenu$Stage;->post(Ljava/lang/Runnable;)Z

    :cond_1f
    :goto_1f
    return-void
.end method

.method private anew(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1b

    const/4 v0, 0x0

    :goto_8
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1b

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, LAnyMenu$Rows;->anew(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_1b
    return-void
.end method

.method private around(Landroid/view/View;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v2, 0x0

    move-object v3, p1

    :goto_d
    const/4 v4, 0x4

    if-ge v2, v4, :cond_3d

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_3d

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    instance-of v4, v3, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_29

    goto :goto_3d

    :cond_29
    const/4 v4, 0x1

    aget v4, v1, v4

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-direct {p0, v3, v4, v0}, LAnyMenu$Rows;->gather(Landroid/view/View;FLjava/util/List;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_3d
    :goto_3d
    return-object v0
.end method

.method private bare(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private byWords(Landroid/view/View;)Ljava/lang/String;
    .registers 15

    invoke-direct {p0, p1}, LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    if-nez p1, :cond_9

    return-object v0

    :cond_9
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    new-array v2, v1, [[[Ljava/lang/String;

    # getter for: LAnyMenu;->TOP:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5400()[[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    # getter for: LAnyMenu;->GROUPS:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5500()[[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    move v3, v4

    :goto_23
    if-ge v3, v1, :cond_4f

    aget-object v5, v2, v3

    array-length v6, v5

    move v7, v4

    :goto_29
    if-ge v7, v6, :cond_4c

    aget-object v8, v5, v7

    array-length v9, v8

    move v10, v4

    :goto_2f
    if-ge v10, v9, :cond_49

    aget-object v11, v8, v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {p0, v12}, LAnyMenu$Rows;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_46

    invoke-virtual {v12, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_46

    return-object v11

    :cond_46
    add-int/lit8 v10, v10, 0x1

    goto :goto_2f

    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    :cond_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_4f
    return-object v0
.end method

.method private dress(LAnyMenu$Item;)V
    .registers 14

    iget-object v0, p1, LAnyMenu$Item;->v:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a8

    iget-object v0, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, LAnyMenu$Item;

    if-eqz v0, :cond_20

    iget-object v0, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LAnyMenu$Item;

    invoke-direct {p0, v0, p1}, LAnyMenu$Rows;->same(LAnyMenu$Item;LAnyMenu$Item;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto/16 :goto_1a8

    :cond_20
    iget-object v0, p0, LAnyMenu$Rows;->paints:Ljava/util/Map;

    iget-object v1, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3a

    iget-object v0, p0, LAnyMenu$Rows;->paints:Ljava/util/Map;

    iget-object v2, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_3b

    :cond_3a
    move v0, v1

    :goto_3b
    iget-object v2, p1, LAnyMenu$Item;->v:Landroid/view/View;

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v3

    # getter for: LAnyMenu;->RED:[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$6100()[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iget-object v5, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->night:Z
    invoke-static {v0}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result v0

    if-eqz v0, :cond_5f

    const v0, -0x949a

    goto :goto_70

    :cond_5f
    const v0, -0xc7c4

    goto :goto_70

    :cond_63
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    if-eqz v4, :cond_6a

    goto :goto_70

    :cond_6a
    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {v0}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result v0

    :goto_70
    iget-boolean v4, p1, LAnyMenu$Item;->top:Z

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v4, p1, LAnyMenu$Item;->top:Z

    const/16 v5, 0x10

    const/4 v6, 0x1

    if-eqz v4, :cond_7e

    move v4, v6

    goto :goto_7f

    :cond_7e
    move v4, v5

    :goto_7f
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-boolean v4, p1, LAnyMenu$Item;->top:Z

    if-eqz v4, :cond_88

    move v4, v1

    goto :goto_8e

    :cond_88
    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v4

    :goto_8e
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget-boolean v4, p1, LAnyMenu$Item;->top:Z

    if-eqz v4, :cond_97

    move v4, v1

    goto :goto_9d

    :cond_97
    const/high16 v4, 0x41980000    # 19.0f

    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v4

    :goto_9d
    iget-boolean v7, p1, LAnyMenu$Item;->top:Z

    if-eqz v7, :cond_a8

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, LAnyMenu$Rows;->px(F)I

    move-result v7

    goto :goto_a9

    :cond_a8
    move v7, v1

    :goto_a9
    iget-boolean v8, p1, LAnyMenu$Item;->top:Z

    if-eqz v8, :cond_af

    move v8, v1

    goto :goto_c4

    :cond_af
    # getter for: LAnyMenu;->NESTS:Ljava/util/List;
    invoke-static {}, LAnyMenu;->access$4400()Ljava/util/List;

    move-result-object v8

    iget-object v9, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_be

    const/high16 v8, 0x42180000    # 38.0f

    goto :goto_c0

    :cond_be
    const/high16 v8, 0x41a00000    # 20.0f

    :goto_c0
    invoke-direct {p0, v8}, LAnyMenu$Rows;->px(F)I

    move-result v8

    :goto_c4
    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    if-eqz v9, :cond_cf

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    goto :goto_d0

    :cond_cf
    move v9, v1

    :goto_d0
    invoke-virtual {v2, v4, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v4, v1

    :goto_d4
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    if-ge v4, v7, :cond_177

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    if-eq v7, v3, :cond_f1

    if-eqz v3, :cond_ef

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    if-ne v7, v9, :cond_ef

    goto :goto_f1

    :cond_ef
    move v9, v1

    goto :goto_f2

    :cond_f1
    :goto_f1
    move v9, v6

    :goto_f2
    if-nez v4, :cond_127

    const/high16 v9, 0x41e00000    # 28.0f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {v8, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    if-eqz v9, :cond_107

    move v9, v1

    goto :goto_10d

    :cond_107
    const/high16 v9, 0x41700000    # 15.0f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    :goto_10d
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    instance-of v9, v7, Landroid/widget/ImageView;

    if-eqz v9, :cond_11c

    move-object v9, v7

    check-cast v9, Landroid/widget/ImageView;

    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_11c
    instance-of v9, v7, Lcom/apple/android/music/common/views/TintableImageView;

    if-eqz v9, :cond_167

    move-object v9, v7

    check-cast v9, Lcom/apple/android/music/common/views/TintableImageView;

    invoke-virtual {v9, v0}, Lcom/apple/android/music/common/views/TintableImageView;->setTintColor(I)V

    goto :goto_167

    :cond_127
    if-eqz v9, :cond_163

    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    if-eqz v9, :cond_134

    const/high16 v9, 0x42980000    # 76.0f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    goto :goto_135

    :cond_134
    move v9, v1

    :goto_135
    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    if-eqz v9, :cond_13d

    const/4 v9, 0x0

    goto :goto_13f

    :cond_13d
    const/high16 v9, 0x3f800000    # 1.0f

    :goto_13f
    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    const/high16 v10, 0x41300000    # 11.0f

    if-eqz v9, :cond_14e

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    goto :goto_152

    :cond_14e
    invoke-direct {p0, v10}, LAnyMenu$Rows;->px(F)I

    move-result v9

    :goto_152
    iget-boolean v11, p1, LAnyMenu$Item;->top:Z

    if-eqz v11, :cond_158

    move v10, v1

    goto :goto_15c

    :cond_158
    invoke-direct {p0, v10}, LAnyMenu$Rows;->px(F)I

    move-result v10

    :goto_15c
    invoke-virtual {v8, v1, v9, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_167

    :cond_163
    iput v1, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v1, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :cond_167
    :goto_167
    iget-boolean v9, p1, LAnyMenu$Item;->top:Z

    if-eqz v9, :cond_16d

    move v9, v6

    goto :goto_16e

    :cond_16d
    move v9, v5

    :goto_16e
    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_d4

    :cond_177
    if-eqz v3, :cond_1a3

    iget-boolean v2, p1, LAnyMenu$Item;->top:Z

    if-eqz v2, :cond_180

    const/high16 v2, 0x41480000    # 12.5f

    goto :goto_182

    :cond_180
    const/high16 v2, 0x41880000    # 17.0f

    :goto_182
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-boolean v0, p1, LAnyMenu$Item;->top:Z

    if-eqz v0, :cond_18f

    move v0, v6

    goto :goto_192

    :cond_18f
    const v0, 0x800003

    :goto_192
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x3

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-boolean v0, p1, LAnyMenu$Item;->top:Z

    if-eqz v0, :cond_1a3

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setHyphenationFrequency(I)V

    :cond_1a3
    iget-object v0, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_1a8
    :goto_1a8
    return-void
.end method

.method private fits(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const-string v0, "*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    goto :goto_1c

    :cond_18
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    :goto_1c
    return p1
.end method

.method private gather(Landroid/view/View;FLjava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "F",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2d

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    cmpl-float p2, v0, p2

    if-ltz p2, :cond_45

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->length()I

    move-result p2

    if-lez p2, :cond_45

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_2d
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_45

    const/4 v0, 0x0

    :goto_32
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_45

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2, p3}, LAnyMenu$Rows;->gather(Landroid/view/View;FLjava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    :cond_45
    :goto_45
    return-void
.end method

.method private hold()V
    .registers 6

    iget-object v0, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyMenu$Item;

    iget v2, v1, LAnyMenu$Item;->left:I

    int-to-float v2, v2

    iget v3, v1, LAnyMenu$Item;->width:I

    invoke-virtual {p0}, LAnyMenu$Rows;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, v1, LAnyMenu$Item;->y:I

    iget-object v4, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v4

    cmpl-float v4, v4, v2

    if-eqz v4, :cond_3a

    iget-object v4, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationX(F)V

    :cond_3a
    iget-object v2, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v2

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_6

    iget-object v1, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_6

    :cond_4a
    return-void
.end method

.method private line(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/view/View;
    .registers 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p3, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {p3}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result p3

    invoke-virtual {v2, p3}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/TextView;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->ink()I
    invoke-static {p1}, LAnyMenu;->access$1200(LAnyMenu;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->font(Landroid/widget/TextView;)V
    invoke-static {p1, p3}, LAnyMenu;->access$6000(LAnyMenu;Landroid/widget/TextView;)V

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # invokes: LAnyMenu;->font(Landroid/widget/TextView;)V
    invoke-static {p1, v2}, LAnyMenu;->access$6000(LAnyMenu;Landroid/widget/TextView;)V

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, v3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private named()Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    invoke-static {v1}, LAnyMenu;->access$5300(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    move-result-object v1

    if-nez v1, :cond_e

    return-object v0

    :cond_e
    :try_start_e
    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    invoke-static {v1}, LAnyMenu;->access$5300(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_1a
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_70

    if-nez v3, :cond_70

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    move v8, v5

    :goto_26
    if-ge v8, v7, :cond_6b

    aget-object v9, v6, v8

    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-nez v10, :cond_68

    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "ActionSheetDialogViewModel"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_45

    goto :goto_68

    :cond_45
    invoke-virtual {v9, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object v3, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    invoke-static {v3}, LAnyMenu;->access$5300(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_56

    move-object v3, v2

    goto :goto_68

    :cond_56
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "getDataSource"

    new-array v11, v5, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v5, [Ljava/lang/Object;

    invoke-virtual {v9, v3, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :cond_68
    :goto_68
    add-int/lit8 v8, v8, 0x1

    goto :goto_26

    :cond_6b
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_1a

    :cond_70
    if-nez v3, :cond_73

    goto :goto_77

    :cond_73
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_77
    if-eqz v2, :cond_de

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v6, v1

    move v7, v5

    :goto_7f
    if-ge v7, v6, :cond_cf

    aget-object v8, v1, v7

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v9

    if-nez v9, :cond_cc

    const-class v9, Ljava/util/List;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-nez v9, :cond_9a

    goto :goto_cc

    :cond_9a
    invoke-virtual {v8, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v8, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v8, :cond_c9

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_ae
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Ljava/lang/Enum;

    if-eqz v11, :cond_c3

    check-cast v10, Ljava/lang/Enum;

    invoke-virtual {v10}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v10

    goto :goto_c5

    :cond_c3
    const-string v10, ""

    :goto_c5
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ae

    :cond_c9
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_cc
    :goto_cc
    add-int/lit8 v7, v7, 0x1

    goto :goto_7f

    :cond_cf
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2
    :try_end_d3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_e .. :try_end_d3} :catch_d6
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_d3} :catch_d4

    goto :goto_77

    :catch_d4
    move-exception v1

    goto :goto_d7

    :catch_d6
    move-exception v1

    :goto_d7
    const-string v2, "AnyMenu"

    const-string v3, "the options go by their words"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_de
    return-object v0
.end method

.method private px(F)I
    .registers 3

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private said(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_12

    :cond_6
    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v2, "text_area"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v1, v2}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_12
    instance-of v1, v0, Landroid/view/ViewGroup;

    const-string v2, ""

    if-eqz v1, :cond_39

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-gt v1, p1, :cond_21

    goto :goto_39

    :cond_21
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_39

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_39

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_39
    :goto_39
    return-object v2
.end method

.method private same(LAnyMenu$Item;LAnyMenu$Item;)Z
    .registers 5

    iget-boolean v0, p1, LAnyMenu$Item;->top:Z

    iget-boolean v1, p2, LAnyMenu$Item;->top:Z

    if-ne v0, v1, :cond_12

    iget-object p1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    iget-object p2, p2, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private say(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    if-eqz p2, :cond_f

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    return-void
.end method

.method private slot(Ljava/lang/String;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    # getter for: LAnyMenu;->TOP:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5400()[[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_22

    # getter for: LAnyMenu;->TOP:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5400()[[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    array-length v3, v2

    move v4, v0

    :goto_11
    if-ge v4, v3, :cond_1f

    aget-object v5, v2, v4

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    return v1

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_22
    # getter for: LAnyMenu;->TOP:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5400()[[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    return p1
.end method

.method private sort()V
    .registers 15

    iget-object v0, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_f
    iget-object v4, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_3a

    iget-object v4, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v6, "artwork_area"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v5, v6}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2e

    iput-object v4, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    goto :goto_37

    :cond_2e
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_37

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_37
    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_3a
    new-instance v3, LAnyMenu$Rows$2;

    invoke-direct {v3, p0}, LAnyMenu$Rows$2;-><init>(LAnyMenu$Rows;)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-direct {p0}, LAnyMenu$Rows;->named()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v4, v0

    move-object v5, v4

    :cond_4c
    :goto_4c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-nez v4, :cond_6c

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_6c

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6c

    move-object v4, v6

    goto :goto_4c

    :cond_6c
    if-nez v5, :cond_4c

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    iget-object v8, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_4c

    move-object v5, v6

    goto :goto_4c

    :cond_7c
    move v3, v2

    :goto_7d
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_a9

    iget-object v6, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    new-instance v7, LAnyMenu$Item;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    if-eqz v4, :cond_96

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_a0

    :cond_96
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-direct {p0, v9}, LAnyMenu$Rows;->byWords(Landroid/view/View;)Ljava/lang/String;

    move-result-object v9

    :goto_a0
    invoke-direct {v7, v8, v9}, LAnyMenu$Item;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_7d

    :cond_a9
    move v1, v2

    :goto_aa
    iget-object v3, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_dc

    iget-object v3, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    new-instance v4, LAnyMenu$Item;

    iget-object v6, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v5, :cond_c7

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_d3

    :cond_c7
    iget-object v7, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-direct {p0, v7}, LAnyMenu$Rows;->byWords(Landroid/view/View;)Ljava/lang/String;

    move-result-object v7

    :goto_d3
    invoke-direct {v4, v6, v7}, LAnyMenu$Item;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_aa

    :cond_dc
    iget-object v1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-eqz v1, :cond_eb

    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    invoke-static {v1}, LAnyMenu;->access$5300(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    move-result-object v1

    if-eqz v1, :cond_eb

    invoke-direct {p0}, LAnyMenu$Rows;->wayToAlbum()V

    :cond_eb
    iget-object v1, p0, LAnyMenu$Rows;->album:Landroid/view/View;

    if-eqz v1, :cond_fd

    iget-object v1, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    new-instance v3, LAnyMenu$Item;

    iget-object v4, p0, LAnyMenu$Rows;->album:Landroid/view/View;

    const-string v5, "ANY_ALBUM"

    invoke-direct {v3, v4, v5}, LAnyMenu$Item;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_fd
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    # getter for: LAnyMenu;->TOP:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5400()[[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_108
    if-ge v5, v4, :cond_13c

    aget-object v6, v3, v5

    array-length v7, v6

    move-object v9, v0

    move v8, v2

    :goto_10f
    if-ge v8, v7, :cond_134

    aget-object v10, v6, v8

    iget-object v11, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_119
    :goto_119
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_131

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LAnyMenu$Item;

    if-nez v9, :cond_119

    iget-object v13, v12, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_119

    move-object v9, v12

    goto :goto_119

    :cond_131
    add-int/lit8 v8, v8, 0x1

    goto :goto_10f

    :cond_134
    if-eqz v9, :cond_139

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_139
    add-int/lit8 v5, v5, 0x1

    goto :goto_108

    :cond_13c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-le v0, v3, :cond_156

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_147
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_156

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyMenu$Item;

    iput-boolean v3, v1, LAnyMenu$Item;->top:Z

    goto :goto_147

    :cond_156
    iget-object v0, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, -0x1

    move v4, v2

    :goto_15e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LAnyMenu$Item;

    move v6, v2

    move v7, v6

    :goto_16c
    # getter for: LAnyMenu;->GROUPS:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5500()[[Ljava/lang/String;

    move-result-object v8

    array-length v8, v8

    if-ge v6, v8, :cond_19a

    if-nez v7, :cond_19a

    move v8, v2

    :goto_176
    # getter for: LAnyMenu;->GROUPS:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5500()[[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v6

    array-length v9, v9

    if-ge v8, v9, :cond_197

    if-nez v7, :cond_197

    # getter for: LAnyMenu;->GROUPS:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$5500()[[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v6

    aget-object v9, v9, v8

    iget-object v10, v5, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-direct {p0, v9, v10}, LAnyMenu$Rows;->fits(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_194

    move v7, v3

    move v4, v6

    move v1, v8

    :cond_194
    add-int/lit8 v8, v8, 0x1

    goto :goto_176

    :cond_197
    add-int/lit8 v6, v6, 0x1

    goto :goto_16c

    :cond_19a
    iput v4, v5, LAnyMenu$Item;->group:I

    iput v1, v5, LAnyMenu$Item;->order:I

    goto :goto_15e

    :cond_19f
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    new-instance v2, LAnyMenu$Rows$3;

    invoke-direct {v2, p0, v0}, LAnyMenu$Rows$3;-><init>(LAnyMenu$Rows;Ljava/util/List;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private string(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "string"

    invoke-static {v0, p1, v1}, LAnyNames;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_16

    :cond_e
    invoke-virtual {p0}, LAnyMenu$Rows;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_16
    return-object p1
.end method

.method private text(Landroid/view/View;)Landroid/widget/TextView;
    .registers 5

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_7

    check-cast p1, Landroid/widget/TextView;

    return-object p1

    :cond_7
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    const/4 v0, 0x0

    :goto_c
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_23

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, LAnyMenu$Rows;->text(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_20

    return-object v1

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_23
    const/4 p1, 0x0

    return-object p1
.end method

.method private title(Landroid/view/View;)Landroid/widget/TextView;
    .registers 4

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v1, "list_title"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v0, v1}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_11

    goto :goto_15

    :cond_11
    invoke-direct {p0, p1}, LAnyMenu$Rows;->text(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    :goto_15
    return-object v0
.end method

.method private usable(Landroid/view/View;)Z
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1b

    :cond_e
    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {p1}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    :goto_1b
    return v1
.end method

.method private wayToAlbum()V
    .registers 10

    iget-object v0, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v2, "chevron"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v1, v2}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Rows;->album:Landroid/view/View;

    if-nez v1, :cond_c9

    iget-object v1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {v1}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_c9

    if-eqz v0, :cond_c9

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_24

    goto/16 :goto_c9

    :cond_24
    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->sheet:Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;
    invoke-static {v0}, LAnyMenu;->access$5300(LAnyMenu;)Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/apple/android/music/common/actionsheet/ActionSheetDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_33

    move-object v0, v1

    goto :goto_39

    :cond_33
    const-string v2, "item"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    :goto_39
    instance-of v2, v0, Lcom/apple/android/music/model/CollectionItemView;

    const/4 v3, 0x0

    if-eqz v2, :cond_45

    check-cast v0, Lcom/apple/android/music/model/CollectionItemView;

    invoke-interface {v0}, Lcom/apple/android/music/model/CollectionItemView;->getContentType()I

    move-result v0

    goto :goto_46

    :cond_45
    move v0, v3

    :goto_46
    const/4 v2, 0x1

    if-eq v0, v2, :cond_66

    iget-object v4, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->lifts:Z
    invoke-static {v4}, LAnyMenu;->access$1700(LAnyMenu;)Z

    move-result v4

    if-nez v4, :cond_65

    iget-object v4, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->anchor:LAnyMenu$Anchor;
    invoke-static {v4}, LAnyMenu;->access$600(LAnyMenu;)LAnyMenu$Anchor;

    move-result-object v4

    if-nez v4, :cond_65

    iget-object v4, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->button:Landroid/view/View;
    invoke-static {v4}, LAnyMenu;->access$4000(LAnyMenu;)Landroid/view/View;

    move-result-object v4

    # invokes: LAnyMenu;->inBar(Landroid/view/View;)Z
    invoke-static {v4}, LAnyMenu;->access$5800(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_66

    :cond_65
    return-void

    :cond_66
    const-string v4, ""

    if-eq v0, v2, :cond_76

    const/4 v5, 0x3

    if-ne v0, v5, :cond_6e

    goto :goto_76

    :cond_6e
    const/4 v5, 0x4

    if-ne v0, v5, :cond_74

    const-string v5, "player_go_to_playlist"

    goto :goto_78

    :cond_74
    move-object v5, v4

    goto :goto_78

    :cond_76
    :goto_76
    const-string v5, "player_go_to_album"

    :goto_78
    invoke-direct {p0, v5}, LAnyMenu$Rows;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_82

    invoke-direct {p0, v3}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object v5

    :cond_82
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_89

    return-void

    :cond_89
    invoke-virtual {p0}, LAnyMenu$Rows;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "library_menu_item_filter_album"

    const-string v8, "drawable"

    invoke-virtual {v3, v7, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-ne v0, v2, :cond_a4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object v4

    :cond_a4
    if-nez v3, :cond_a7

    goto :goto_af

    :cond_a7
    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_af
    invoke-direct {p0, v5, v4, v1}, LAnyMenu$Rows;->line(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, LAnyMenu$Rows;->album:Landroid/view/View;

    new-instance v1, LAnyMenu$Rows$4;

    invoke-direct {v1, p0}, LAnyMenu$Rows$4;-><init>(LAnyMenu$Rows;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, LAnyMenu$Rows;->album:Landroid/view/View;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, LAnyMenu$Rows;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c9
    :goto_c9
    return-void
.end method

.method private word(LAnyMenu$Item;)V
    .registers 11

    iget-object v0, p1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-direct {p0, v0}, LAnyMenu$Rows;->title(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-boolean v1, p1, LAnyMenu$Item;->top:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2f

    # getter for: LAnyMenu;->SHORT:[[Ljava/lang/String;
    invoke-static {}, LAnyMenu;->access$6200()[[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    move v5, v2

    :goto_15
    if-ge v5, v4, :cond_2f

    aget-object v6, v1, v5

    aget-object v7, v6, v2

    iget-object v8, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-direct {p0, v7, v8}, LAnyMenu$Rows;->fits(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2c

    aget-object v6, v6, v3

    invoke-direct {p0, v6}, LAnyMenu$Rows;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v0, v6}, LAnyMenu$Rows;->say(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_2c
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_2f
    iget-object v1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    const-string v4, "SHOW_ARTIST"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    iget-object v1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    const-string v5, "ANY_ALBUM"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    return-void

    :cond_44
    iget-object v1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_55

    const-string v1, "player_go_to_artist"

    invoke-direct {p0, v1}, LAnyMenu$Rows;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, LAnyMenu$Rows;->say(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_55
    iget-object v1, p1, LAnyMenu$Item;->v:Landroid/view/View;

    iget-object v5, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v6, "list_chevron_icon"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v5, v6}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6e

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_6c

    goto :goto_6e

    :cond_6c
    move v1, v2

    goto :goto_6f

    :cond_6e
    :goto_6e
    move v1, v3

    :goto_6f
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup;

    const/4 v6, 0x0

    if-eqz v5, :cond_95

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-le v5, v3, :cond_95

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v5, v0, Landroid/widget/TextView;

    if-eqz v5, :cond_95

    check-cast v0, Landroid/widget/TextView;

    move-object v6, v0

    :cond_95
    if-nez v6, :cond_98

    return-void

    :cond_98
    iget-object p1, p1, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ac

    if-eqz v1, :cond_a7

    invoke-direct {p0, v3}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_a9

    :cond_a7
    const-string p1, ""

    :goto_a9
    invoke-direct {p0, v6, p1}, LAnyMenu$Rows;->say(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_ac
    const/high16 p1, 0x41680000    # 14.5f

    const/4 v0, 0x2

    invoke-virtual {v6, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->night:Z
    invoke-static {p1}, LAnyMenu;->access$1300(LAnyMenu;)Z

    move-result p1

    if-eqz p1, :cond_be

    const p1, -0x7f000001

    goto :goto_c0

    :cond_be
    const/high16 p1, -0x80000000

    :goto_c0
    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v6}, Landroid/widget/TextView;->length()I

    move-result p1

    if-nez p1, :cond_ce

    const/16 v2, 0x8

    :cond_ce
    invoke-virtual {v6}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-eq p1, v2, :cond_d7

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_d7
    return-void
.end method


# virtual methods
.method at(FF)Landroid/view/View;
    .registers 8

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    # getter for: LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;
    invoke-static {v0}, LAnyMenu$Stage;->access$6300(LAnyMenu$Stage;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_ba

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-gtz v1, :cond_ba

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v1, p2, v1

    if-ltz v1, :cond_ba

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_31

    goto/16 :goto_ba

    :cond_31
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr p2, v1

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p2, v0

    iget-boolean v0, p0, LAnyMenu$Rows;->simple:Z

    if-eqz v0, :cond_7c

    const/4 p1, 0x0

    :goto_48
    iget-object v0, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_7b

    iget-object v0, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v3, p2, v1

    if-ltz v3, :cond_78

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    cmpg-float v1, p2, v1

    if-gez v1, :cond_78

    invoke-direct {p0, v0}, LAnyMenu$Rows;->usable(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_77

    move-object v2, v0

    :cond_77
    return-object v2

    :cond_78
    add-int/lit8 p1, p1, 0x1

    goto :goto_48

    :cond_7b
    return-object v2

    :cond_7c
    iget-object v0, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_82
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ba

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyMenu$Item;

    iget v3, v1, LAnyMenu$Item;->left:I

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_82

    iget v3, v1, LAnyMenu$Item;->left:I

    iget v4, v1, LAnyMenu$Item;->width:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gez v3, :cond_82

    iget v3, v1, LAnyMenu$Item;->y:I

    int-to-float v3, v3

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_82

    iget v3, v1, LAnyMenu$Item;->y:I

    iget v4, v1, LAnyMenu$Item;->height:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gez v3, :cond_82

    iget-object p1, v1, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-direct {p0, p1}, LAnyMenu$Rows;->usable(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_ba

    iget-object v2, v1, LAnyMenu$Item;->v:Landroid/view/View;

    :cond_ba
    :goto_ba
    return-object v2
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 14

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->dp:F
    invoke-static {v0}, LAnyMenu;->access$1400(LAnyMenu;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-boolean v1, p0, LAnyMenu$Rows;->simple:Z

    const/high16 v2, 0x41b00000    # 22.0f

    if-eqz v1, :cond_5b

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, LAnyMenu$Rows;->below:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    iget-object v4, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTop()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v4, v3

    const/high16 v3, 0x41180000    # 9.5f

    invoke-direct {p0, v3}, LAnyMenu$Rows;->px(F)I

    move-result v3

    sub-int/2addr v4, v3

    int-to-float v7, v4

    invoke-direct {p0, v2}, LAnyMenu$Rows;->px(F)I

    move-result v3

    int-to-float v6, v3

    invoke-virtual {p0}, LAnyMenu$Rows;->getWidth()I

    move-result v3

    invoke-direct {p0, v2}, LAnyMenu$Rows;->px(F)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v8, v3

    add-float v9, v7, v0

    iget-object v10, p0, LAnyMenu$Rows;->line:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_23

    :cond_5a
    return-void

    :cond_5b
    invoke-direct {p0}, LAnyMenu$Rows;->hold()V

    invoke-virtual {p0}, LAnyMenu$Rows;->getDrawingTime()J

    move-result-wide v3

    iget-object v1, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_68
    :goto_68
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_105

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LAnyMenu$Item;

    iget-object v6, v5, LAnyMenu$Item;->v:Landroid/view/View;

    iget-object v7, p0, LAnyMenu$Rows;->away:Landroid/view/View;

    if-ne v6, v7, :cond_b2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v6

    if-eqz v6, :cond_68

    iget-object v6, v5, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eqz v6, :cond_68

    iget-object v6, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, LAnyMenu$Rows;->getWidth()I

    move-result v7

    invoke-virtual {p0}, LAnyMenu$Rows;->getHeight()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v7, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v6, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v6, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v6

    iget-object v5, v5, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {p0, v6, v5, v3, v4}, LAnyMenu$Rows;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    iget-object v5, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v5, p0, LAnyMenu$Rows;->unseen:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_68

    :cond_b2
    iget-object v6, v5, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eqz v6, :cond_bf

    iget-object v6, v5, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {p0, p1, v6, v3, v4}, LAnyMenu$Rows;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    :cond_bf
    iget-boolean v6, v5, LAnyMenu$Item;->top:Z

    if-nez v6, :cond_68

    # getter for: LAnyMenu;->NESTS:Ljava/util/List;
    invoke-static {}, LAnyMenu;->access$4400()Ljava/util/List;

    move-result-object v6

    iget-object v7, v5, LAnyMenu$Item;->name:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d0

    goto :goto_68

    :cond_d0
    iget v6, v5, LAnyMenu$Item;->left:I

    iget v7, v5, LAnyMenu$Item;->width:I

    add-int/2addr v6, v7

    invoke-direct {p0, v2}, LAnyMenu$Rows;->px(F)I

    move-result v7

    sub-int/2addr v6, v7

    iget v7, v5, LAnyMenu$Item;->y:I

    iget v5, v5, LAnyMenu$Item;->height:I

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v7, v5

    iget-object v5, p0, LAnyMenu$Rows;->arrow:LAnyMenu$Arrow;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, LAnyMenu$Rows;->px(F)I

    move-result v9

    sub-int v9, v6, v9

    invoke-direct {p0, v8}, LAnyMenu$Rows;->px(F)I

    move-result v10

    sub-int v10, v7, v10

    invoke-direct {p0, v8}, LAnyMenu$Rows;->px(F)I

    move-result v11

    add-int/2addr v6, v11

    invoke-direct {p0, v8}, LAnyMenu$Rows;->px(F)I

    move-result v8

    add-int/2addr v7, v8

    invoke-virtual {v5, v9, v10, v6, v7}, LAnyMenu$Arrow;->setBounds(IIII)V

    iget-object v5, p0, LAnyMenu$Rows;->arrow:LAnyMenu$Arrow;

    invoke-virtual {v5, p1}, LAnyMenu$Arrow;->draw(Landroid/graphics/Canvas;)V

    goto/16 :goto_68

    :cond_105
    iget-object v1, p0, LAnyMenu$Rows;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_134

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v2}, LAnyMenu$Rows;->px(F)I

    move-result v4

    int-to-float v6, v4

    int-to-float v7, v3

    invoke-virtual {p0}, LAnyMenu$Rows;->getWidth()I

    move-result v3

    invoke-direct {p0, v2}, LAnyMenu$Rows;->px(F)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v8, v3

    add-float v9, v7, v0

    iget-object v10, p0, LAnyMenu$Rows;->line:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_10b

    :cond_134
    return-void
.end method

.method face()LAnyMenu$Card;
    .registers 10

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    move-object v6, v1

    goto :goto_18

    :cond_b
    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v2

    iget-object v2, v2, LAnyHold;->view:Landroid/view/View;

    # invokes: LAnyMenu;->picture(Landroid/view/View;)Landroid/widget/ImageView;
    invoke-static {v0, v2}, LAnyMenu;->access$5900(LAnyMenu;Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v0

    move-object v6, v0

    :goto_18
    iget-object v0, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-nez v0, :cond_1e

    move-object v5, v1

    goto :goto_2b

    :cond_1e
    iget-object v2, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    const-string v3, "artwork_area"

    # invokes: LAnyMenu;->id(Ljava/lang/String;)I
    invoke-static {v2, v3}, LAnyMenu;->access$5600(LAnyMenu;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    :goto_2b
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz v5, :cond_64

    invoke-direct {p0, v2}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_64

    new-instance v1, LAnyMenu$Card;

    iget-object v3, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    invoke-direct {p0, v2}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v2

    invoke-direct {p0, v0}, LAnyMenu$Rows;->said(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v0

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    iget-object v8, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {v8}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_5e

    move v8, v0

    goto :goto_5f

    :cond_5e
    move v8, v2

    :goto_5f
    move-object v2, v1

    invoke-direct/range {v2 .. v8}, LAnyMenu$Card;-><init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Ljava/util/List;Z)V

    return-object v1

    :cond_64
    if-nez v6, :cond_6c

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    goto :goto_70

    :cond_6c
    invoke-direct {p0, v6}, LAnyMenu$Rows;->around(Landroid/view/View;)Ljava/util/List;

    move-result-object v3

    :goto_70
    move-object v7, v3

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_78

    goto :goto_96

    :cond_78
    new-instance v1, LAnyMenu$Card;

    iget-object v3, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    invoke-virtual {p0}, LAnyMenu$Rows;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v5}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v5

    iget-object v5, v5, LAnyHold;->view:Landroid/view/View;

    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {v5}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_90

    move v8, v0

    goto :goto_91

    :cond_90
    move v8, v2

    :goto_91
    const/4 v5, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, LAnyMenu$Card;-><init>(LAnyMenu;Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Ljava/util/List;Z)V

    :goto_96
    return-object v1
.end method

.method fill(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 9

    iput-object p1, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setOverScrollMode(I)V

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setNestedScrollingEnabled(Z)V

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    instance-of v2, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_1e

    move-object v2, p1

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    :cond_1e
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, LAnyMenu$Rows;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_28
    if-eqz p2, :cond_63

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_63

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    iget-object v4, p0, LAnyMenu$Rows;->own:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v4}, LAnyMenu$Rows;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    instance-of v4, v4, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v4, :cond_5f

    iget-object v4, p0, LAnyMenu$Rows;->paints:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5f
    invoke-direct {p0, v0}, LAnyMenu$Rows;->bare(Landroid/view/View;)V

    goto :goto_28

    :cond_63
    :goto_63
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-ge v1, p2, :cond_73

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p2}, LAnyMenu$Rows;->bare(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_63

    :cond_73
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    return-void
.end method

.method follow()V
    .registers 3

    iget-object v0, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-eqz v0, :cond_9

    :goto_4
    # invokes: LAnyMenu;->tappable(Landroid/view/View;)Landroid/view/View;
    invoke-static {v0}, LAnyMenu;->access$4200(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    goto :goto_1b

    :cond_9
    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->hold:LAnyHold;
    invoke-static {v0}, LAnyMenu;->access$2300(LAnyMenu;)LAnyHold;

    move-result-object v0

    iget-object v0, v0, LAnyHold;->view:Landroid/view/View;

    goto :goto_4

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    if-nez v0, :cond_1e

    return-void

    :cond_1e
    iget-object v1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-nez v1, :cond_27

    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    invoke-virtual {v1}, LAnyMenu;->cancel()V

    :cond_27
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    return-void
.end method

.method lend(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, LAnyMenu$Rows;->away:Landroid/view/View;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    if-eqz v0, :cond_a

    invoke-direct {p0, v0}, LAnyMenu$Rows;->anew(Landroid/view/View;)V

    :cond_a
    iput-object p1, p0, LAnyMenu$Rows;->away:Landroid/view/View;

    invoke-virtual {p0}, LAnyMenu$Rows;->invalidate()V

    return-void
.end method

.method line(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, LAnyMenu$Rows;->below:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method name(Landroid/view/View;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LAnyMenu$Item;

    iget-object v2, v1, LAnyMenu$Item;->v:Landroid/view/View;

    if-ne v2, p1, :cond_6

    iget-object p1, v1, LAnyMenu$Item;->name:Ljava/lang/String;

    return-object p1

    :cond_19
    const-string p1, ""

    return-object p1
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p2}, LAnyMenu$Rows;->bare(Landroid/view/View;)V

    invoke-direct {p0}, LAnyMenu$Rows;->again()V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-ne p2, p1, :cond_7

    const/4 p1, 0x0

    iput-object p1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    :cond_7
    return-void
.end method

.method public onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p1

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {p1}, LAnyMenu$Stage;->access$300(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object p1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {p1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object p1

    # getter for: LAnyMenu$Stage;->face:LAnyMenu$Card;
    invoke-static {p1}, LAnyMenu$Stage;->access$300(LAnyMenu$Stage;)LAnyMenu$Card;

    move-result-object p1

    invoke-virtual {p1, p2}, LAnyMenu$Card;->changed(Landroid/view/View;)V

    :cond_24
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    iget-boolean p1, p0, LAnyMenu$Rows;->simple:Z

    const/4 p3, 0x0

    if-eqz p1, :cond_1d

    iget-object p1, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    const/high16 p5, 0x40a00000    # 5.0f

    invoke-direct {p0, p5}, LAnyMenu$Rows;->px(F)I

    move-result v0

    sub-int/2addr p4, p2

    invoke-direct {p0, p5}, LAnyMenu$Rows;->px(F)I

    move-result p2

    iget-object p5, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {p5}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p5

    add-int/2addr p2, p5

    invoke-virtual {p1, p3, v0, p4, p2}, Landroid/view/ViewGroup;->layout(IIII)V

    return-void

    :cond_1d
    iget-object p1, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    sub-int/2addr p4, p2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1, p3, p3, p4, p2}, Landroid/view/ViewGroup;->layout(IIII)V

    iget-object p1, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2d
    :goto_2d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LAnyMenu$Item;

    iget-object p5, p2, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {p5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p5

    iget-object v0, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    if-eq p5, v0, :cond_2d

    iget-object p5, p2, LAnyMenu$Item;->v:Landroid/view/View;

    iget-object p2, p2, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p5, p3, p3, p4, p2}, Landroid/view/View;->layout(IIII)V

    goto :goto_2d

    :cond_4f
    invoke-direct {p0}, LAnyMenu$Rows;->hold()V

    iget-object p1, p0, LAnyMenu$Rows;->header:Landroid/view/View;

    if-eqz p1, :cond_5a

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_5a
    return-void
.end method

.method protected onMeasure(II)V
    .registers 15

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iget-object v2, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v2, p2, v1}, Landroid/view/ViewGroup;->measure(II)V

    iget-boolean v2, p0, LAnyMenu$Rows;->simple:Z

    if-eqz v2, :cond_29

    iget-object p2, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p2

    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, LAnyMenu$Rows;->px(F)I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, LAnyMenu$Rows;->setMeasuredDimension(II)V

    return-void

    :cond_29
    invoke-direct {p0}, LAnyMenu$Rows;->sort()V

    iget-object v2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LAnyMenu$Item;

    invoke-direct {p0, v3}, LAnyMenu$Rows;->dress(LAnyMenu$Item;)V

    invoke-direct {p0, v3}, LAnyMenu$Rows;->word(LAnyMenu$Item;)V

    goto :goto_32

    :cond_45
    iget-object v2, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v2, p2, v1}, Landroid/view/ViewGroup;->measure(II)V

    iget-object v2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :cond_51
    :goto_51
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LAnyMenu$Item;

    iget-boolean v4, v4, LAnyMenu$Item;->top:Z

    if-eqz v4, :cond_51

    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_64
    iget-object v2, p0, LAnyMenu$Rows;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, -0x1

    move v5, v0

    move v6, v5

    move v7, v6

    :goto_73
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    if-eqz v8, :cond_f6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LAnyMenu$Item;

    iget-object v10, v8, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    iget-object v11, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    if-eq v10, v11, :cond_90

    iget-object v10, v8, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v10, p2, v1}, Landroid/view/View;->measure(II)V

    :cond_90
    iget-object v10, v8, LAnyMenu$Item;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    iput v10, v8, LAnyMenu$Item;->height:I

    iget-boolean v10, v8, LAnyMenu$Item;->top:Z

    if-eqz v10, :cond_c0

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, LAnyMenu$Rows;->px(F)I

    move-result v7

    sub-int v7, p1, v7

    div-int/2addr v7, v3

    iput v7, v8, LAnyMenu$Item;->width:I

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, LAnyMenu$Rows;->px(F)I

    move-result v7

    add-int/lit8 v9, v5, 0x1

    iget v10, v8, LAnyMenu$Item;->width:I

    mul-int/2addr v5, v10

    add-int/2addr v7, v5

    iput v7, v8, LAnyMenu$Item;->left:I

    iput v0, v8, LAnyMenu$Item;->y:I

    iget v5, v8, LAnyMenu$Item;->height:I

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    move v6, v7

    move v5, v9

    goto :goto_73

    :cond_c0
    if-gez v4, :cond_c8

    if-nez v7, :cond_c8

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v7

    :cond_c8
    iget v10, v8, LAnyMenu$Item;->group:I

    if-eq v4, v10, :cond_e9

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v4

    if-le v7, v4, :cond_e9

    iget-object v4, p0, LAnyMenu$Rows;->lines:Ljava/util/List;

    const/high16 v9, 0x41180000    # 9.5f

    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result v9

    add-int/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/high16 v4, 0x41980000    # 19.0f

    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v4

    add-int/2addr v7, v4

    :cond_e9
    iget v4, v8, LAnyMenu$Item;->group:I

    iput v0, v8, LAnyMenu$Item;->left:I

    iput p1, v8, LAnyMenu$Item;->width:I

    iput v7, v8, LAnyMenu$Item;->y:I

    iget v8, v8, LAnyMenu$Item;->height:I

    add-int/2addr v7, v8

    goto/16 :goto_73

    :cond_f6
    iget-object p2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_fc
    :goto_fc
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LAnyMenu$Item;

    iget-boolean v1, v0, LAnyMenu$Item;->top:Z

    if-eqz v1, :cond_fc

    iput v6, v0, LAnyMenu$Item;->height:I

    goto :goto_fc

    :cond_10f
    invoke-direct {p0, v9}, LAnyMenu$Rows;->px(F)I

    move-result p2

    add-int/2addr v7, p2

    invoke-virtual {p0, p1, v7}, LAnyMenu$Rows;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method place(Landroid/view/View;Landroid/graphics/RectF;)V
    .registers 14

    iget-object v0, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v0}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v0

    # getter for: LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;
    invoke-static {v0}, LAnyMenu$Stage;->access$6300(LAnyMenu$Stage;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLeft()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v1}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v1

    # getter for: LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;
    invoke-static {v1}, LAnyMenu$Stage;->access$6300(LAnyMenu$Stage;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getTop()I

    move-result v1

    iget-object v2, p0, LAnyMenu$Rows;->this$0:LAnyMenu;

    # getter for: LAnyMenu;->stage:LAnyMenu$Stage;
    invoke-static {v2}, LAnyMenu;->access$000(LAnyMenu;)LAnyMenu$Stage;

    move-result-object v2

    # getter for: LAnyMenu$Stage;->scroll:Landroid/widget/ScrollView;
    invoke-static {v2}, LAnyMenu$Stage;->access$6300(LAnyMenu$Stage;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-boolean v2, p0, LAnyMenu$Rows;->simple:Z

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41000000    # 8.0f

    if-eqz v2, :cond_6a

    iget-object v2, p0, LAnyMenu$Rows;->list:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTop()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v5

    add-int/2addr v2, v5

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v0

    invoke-direct {p0, v3}, LAnyMenu$Rows;->px(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v1

    invoke-virtual {p0}, LAnyMenu$Rows;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v0, v6

    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v0, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v1, p1

    invoke-direct {p0, v3}, LAnyMenu$Rows;->px(F)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v1, p1

    invoke-virtual {p2, v2, v5, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void

    :cond_6a
    iget-object v2, p0, LAnyMenu$Rows;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_70
    :goto_70
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_bf

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LAnyMenu$Item;

    iget-object v6, v5, LAnyMenu$Item;->v:Landroid/view/View;

    if-ne v6, p1, :cond_70

    iget v6, v5, LAnyMenu$Item;->left:I

    int-to-float v6, v6

    add-float/2addr v6, v0

    iget v7, v5, LAnyMenu$Item;->y:I

    int-to-float v7, v7

    add-float/2addr v7, v1

    iget v8, v5, LAnyMenu$Item;->left:I

    int-to-float v8, v8

    add-float/2addr v8, v0

    iget v9, v5, LAnyMenu$Item;->width:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    iget v9, v5, LAnyMenu$Item;->y:I

    int-to-float v9, v9

    add-float/2addr v9, v1

    iget v10, v5, LAnyMenu$Item;->height:I

    int-to-float v10, v10

    add-float/2addr v9, v10

    invoke-virtual {p2, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget-boolean v5, v5, LAnyMenu$Item;->top:Z

    if-eqz v5, :cond_b1

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, LAnyMenu$Rows;->px(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, LAnyMenu$Rows;->px(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p2, v5, v6}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_70

    :cond_b1
    invoke-direct {p0, v4}, LAnyMenu$Rows;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {p0, v3}, LAnyMenu$Rows;->px(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p2, v5, v6}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_70

    :cond_bf
    return-void
.end method
