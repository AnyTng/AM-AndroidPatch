.class public final LAnyChoices;
.super Ljava/lang/Object;
.source "AnyChoices.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LAnyChoices$Drop;
    }
.end annotation


# static fields
.field private static final MOST:I = 0xc

.field private static final TAG:Ljava/lang/String; = "AnyChoices"

.field private static final drops:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LAnyChoices$Drop;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LAnyChoices;->drops:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;LAnyBar;)V
    .registers 2

    invoke-static {p0, p1}, LAnyChoices;->open(Ljava/lang/Object;LAnyBar;)V

    return-void
.end method

.method static check()V
    .registers 6

    sget-object v0, LAnyBar;->last:LAnyBar;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-object v1, LAnyChoices;->drops:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LAnyChoices$Drop;

    iget-object v3, v2, LAnyChoices$Drop;->open:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapple/State;

    if-eqz v3, :cond_b

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3}, Lapple/State;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2e

    goto :goto_b

    :cond_2e
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, v4}, Lapple/State;->setValue(Ljava/lang/Object;)V

    iget-object v2, v2, LAnyChoices$Drop;->content:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3c

    goto :goto_b

    :cond_3c
    new-instance v1, LAnyChoices$1;

    invoke-direct {v1, v2, v0}, LAnyChoices$1;-><init>(Ljava/lang/Object;LAnyBar;)V

    invoke-virtual {v0, v1}, LAnyBar;->post(Ljava/lang/Runnable;)Z

    :cond_44
    return-void
.end method

.method private static lead(Ljava/util/List;Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;",
            "Landroid/view/View;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0, p3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    const-string v2, "id"

    invoke-virtual {v0, p4, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz p3, :cond_4d

    if-nez v1, :cond_1d

    goto :goto_4d

    :cond_1d
    new-instance v2, LAnyMenu$Choice;

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    new-instance v0, LAnyChoices$5;

    invoke-direct {v0, p2, v1}, LAnyChoices$5;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x0

    invoke-direct {v2, p3, p2, v0}, LAnyMenu$Choice;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    iput-boolean p5, v2, LAnyMenu$Choice;->line:Z

    const/4 p2, 0x1

    iput-boolean p2, v2, LAnyMenu$Choice;->leaves:Z

    new-instance p2, LAnyGlyph;

    const-string p3, "action_settings"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p4, p1}, LAnyGlyph;-><init>(ZLandroid/content/res/Resources;Ljava/lang/String;)V

    iput-object p2, v2, LAnyMenu$Choice;->drawn:Landroid/graphics/drawable/Drawable;

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4d
    :goto_4d
    return-void
.end method

.method private static open(Ljava/lang/Object;LAnyBar;)V
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, LAnyChoices;->read(Ljava/lang/Object;Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1c

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1}, LAnyBar;->more()LAnyMenu$Anchor;

    move-result-object v0

    invoke-static {p1, p0, v0}, LAnyMenu;->choose(Landroid/view/View;Ljava/util/List;LAnyMenu$Anchor;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    goto :goto_1c

    :catchall_14
    move-exception p0

    const-string p1, "AnyChoices"

    const-string v0, "no menu"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1c
    :goto_1c
    return-void
.end method

.method private static read(Lapple/Options;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapple/Options;",
            ")",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_6a

    iget-object v1, p0, Lapple/Options;->all:Ljava/util/List;

    if-eqz v1, :cond_6a

    iget-object v1, p0, Lapple/Options;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_6a

    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lapple/Options;->all:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lapple/Option;

    if-nez v3, :cond_2a

    return-object v0

    :cond_2a
    check-cast v2, Lapple/Option;

    iget-object v3, v2, Lapple/Option;->go:Lapple/Function0;

    if-eqz v3, :cond_68

    iget-object v4, v2, Lapple/Option;->words:Lapple/OptionWords;

    if-eqz v4, :cond_68

    iget-object v4, v2, Lapple/Option;->words:Lapple/OptionWords;

    iget-object v4, v4, Lapple/OptionWords;->text:Ljava/lang/String;

    if-eqz v4, :cond_68

    iget-object v4, v2, Lapple/Option;->icon:Lapple/OptionIcon;

    if-eqz v4, :cond_45

    iget-object v4, v2, Lapple/Option;->icon:Lapple/OptionIcon;

    iget-object v4, v4, Lapple/OptionIcon;->id:Ljava/lang/Integer;

    if-nez v4, :cond_45

    goto :goto_68

    :cond_45
    new-instance v4, LAnyMenu$Choice;

    iget-object v5, v2, Lapple/Option;->words:Lapple/OptionWords;

    iget-object v5, v5, Lapple/OptionWords;->text:Ljava/lang/String;

    iget-object v6, v2, Lapple/Option;->icon:Lapple/OptionIcon;

    if-nez v6, :cond_51

    const/4 v2, 0x0

    goto :goto_59

    :cond_51
    iget-object v2, v2, Lapple/Option;->icon:Lapple/OptionIcon;

    iget-object v2, v2, Lapple/OptionIcon;->id:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_59
    new-instance v6, LAnyChoices$3;

    invoke-direct {v6, v3}, LAnyChoices$3;-><init>(Lapple/Function0;)V

    invoke-direct {v4, v5, v2, v6}, LAnyMenu$Choice;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    const/4 v2, 0x1

    iput-boolean v2, v4, LAnyMenu$Choice;->leaves:Z

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_68
    :goto_68
    return-object v0

    :cond_69
    return-object v1

    :cond_6a
    :goto_6a
    return-object v0
.end method

.method private static read(Ljava/lang/Object;Landroid/view/View;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "LAnyMenu$Choice;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const-class v0, Ljava/lang/Object;

    invoke-static {p0, v0}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return-object v0

    :cond_a
    const-class v1, Ljava/util/List;

    invoke-static {p0, v1}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1c

    const-class v1, Ljava/util/ArrayList;

    invoke-static {p0, v1}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    :cond_1c
    const-class v2, Landroid/content/Context;

    invoke-static {p0, v2}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    if-nez v1, :cond_29

    if-nez v2, :cond_29

    return-object v0

    :cond_29
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    if-eqz v1, :cond_71

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_35
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const-class v6, Ljava/lang/String;

    invoke-static {v5, v6}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    const-class v7, Lapple/Function0;

    invoke-static {v5, v7}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v8}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v6, :cond_70

    if-nez v7, :cond_56

    goto :goto_70

    :cond_56
    new-instance v8, LAnyMenu$Choice;

    check-cast v6, Ljava/lang/String;

    if-nez v5, :cond_5e

    move v5, v3

    goto :goto_64

    :cond_5e
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_64
    new-instance v10, LAnyChoices$4;

    invoke-direct {v10, v7}, LAnyChoices$4;-><init>(Ljava/lang/Object;)V

    invoke-direct {v8, v6, v5, v10}, LAnyMenu$Choice;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_35

    :cond_70
    :goto_70
    return-object v0

    :cond_71
    if-nez v2, :cond_74

    return-object v9

    :cond_74
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {p0, v0}, LAnyButton;->field(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz v1, :cond_85

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_85

    const/4 v0, 0x1

    move v8, v0

    goto :goto_86

    :cond_85
    move v8, v3

    :goto_86
    const-string v6, "settings"

    const-string v7, "action_settings"

    move-object v3, v9

    move-object v4, p1

    move-object v5, v2

    invoke-static/range {v3 .. v8}, LAnyChoices;->lead(Ljava/util/List;Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a3

    const-string v7, "action_account_settings"

    const/4 v8, 0x0

    const-string v6, "account_settings"

    move-object v3, v9

    move-object v4, p1

    move-object v5, v2

    invoke-static/range {v3 .. v8}, LAnyChoices;->lead(Ljava/util/List;Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_a3
    return-object v9
.end method

.method public static sheet(Lapple/Options;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, LAnyBar;->last:LAnyBar;

    invoke-static {}, LAnyMenu;->tapped()LAnyMenu$Anchor;

    move-result-object v2

    if-eqz v1, :cond_1d

    if-nez v2, :cond_c

    goto :goto_1d

    :cond_c
    invoke-static {p0}, LAnyChoices;->read(Lapple/Options;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_13

    return v0

    :cond_13
    new-instance v3, LAnyChoices$2;

    invoke-direct {v3, v1, p0, v2}, LAnyChoices$2;-><init>(LAnyBar;Ljava/util/List;LAnyMenu$Anchor;)V

    invoke-virtual {v1, v3}, LAnyBar;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1e

    const/4 p0, 0x1

    return p0

    :cond_1d
    :goto_1d
    return v0

    :catchall_1e
    move-exception p0

    const-string v1, "AnyChoices"

    const-string v2, "the app\'s own sheet stays"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static take(Lapple/State;Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, LAnyGlass;->live()LAnyGlass;

    move-result-object v1

    if-eqz v1, :cond_76

    sget-object v2, LAnyBar;->last:LAnyBar;

    if-eqz v2, :cond_76

    iget-object v1, v1, LAnyGlass;->root:Landroid/view/ViewGroup;

    invoke-static {p1, v1}, LAnyChoices;->read(Ljava/lang/Object;Landroid/view/View;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_76

    :cond_14
    sget-object v1, LAnyChoices;->drops:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v0

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LAnyChoices$Drop;

    iget-object v3, v3, LAnyChoices$Drop;->open:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p0, :cond_31

    goto :goto_32

    :cond_31
    move v4, v0

    :goto_32
    or-int/2addr v2, v4

    goto :goto_1b

    :cond_34
    if-nez v2, :cond_3d

    invoke-static {}, LAnyButton;->here()Z

    move-result v1

    if-nez v1, :cond_3d

    return v0

    :cond_3d
    sget-object v1, LAnyChoices;->drops:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v4

    :goto_44
    if-ltz v1, :cond_68

    sget-object v2, LAnyChoices;->drops:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LAnyChoices$Drop;

    iget-object v3, v3, LAnyChoices$Drop;->open:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_62

    if-eq v3, p0, :cond_62

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v5, 0xc

    if-lt v3, v5, :cond_65

    if-nez v1, :cond_65

    :cond_62
    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_65
    add-int/lit8 v1, v1, -0x1

    goto :goto_44

    :cond_68
    sget-object v1, LAnyChoices;->drops:Ljava/util/List;

    new-instance v2, LAnyChoices$Drop;

    invoke-direct {v2, p0, p1}, LAnyChoices$Drop;-><init>(Lapple/State;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, LAnyButton;->keep(Ljava/lang/Object;)V
    :try_end_75
    .catchall {:try_start_1 .. :try_end_75} :catchall_77

    return v4

    :cond_76
    :goto_76
    return v0

    :catchall_77
    move-exception p0

    const-string p1, "AnyChoices"

    const-string v1, "the app\'s own drop-down stays"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
