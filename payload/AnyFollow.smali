.class public final LAnyFollow;
.super Ljava/lang/Object;
.source "AnyFollow.java"

# interfaces
.implements Lapple/Player$Listener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final TAG:Ljava/lang/String; = "AnyGlass"

.field private static final screens:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final fragment:Ljava/lang/Object;

.field private final main:Landroid/os/Handler;

.field private on:Z

.field private final root:Landroid/view/View;

.field private wrong:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LAnyFollow;->screens:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, LAnyFollow;->main:Landroid/os/Handler;

    iput-object p1, p0, LAnyFollow;->fragment:Ljava/lang/Object;

    iput-object p2, p0, LAnyFollow;->root:Landroid/view/View;

    sget-object p2, LAnyFollow;->screens:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private check()Z
    .registers 13

    iget-object v0, p0, LAnyFollow;->fragment:Ljava/lang/Object;

    check-cast v0, Lapple/MediaBrowserOwner;

    invoke-interface {v0}, Lapple/MediaBrowserOwner;->getMediaBrowser()Lapple/MediaBrowser;

    move-result-object v0

    iget-object v1, p0, LAnyFollow;->fragment:Ljava/lang/Object;

    check-cast v1, Lcom/apple/android/music/common/fragment/MusicContentFragment;

    invoke-virtual {v1}, Lcom/apple/android/music/common/fragment/MusicContentFragment;->getPlayer()Lcom/apple/android/music/player/fragment/PlayerMainFragment;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v0, :cond_160

    if-eqz v1, :cond_160

    iget-object v3, v1, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->binding:Ljava/lang/Object;

    if-eqz v3, :cond_160

    iget-object v3, p0, LAnyFollow;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_23

    goto/16 :goto_160

    :cond_23
    iget-object v3, v1, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->binding:Ljava/lang/Object;

    check-cast v3, Landroidx/databinding/ViewDataBinding;

    iget-object v3, v3, Landroidx/databinding/ViewDataBinding;->root:Landroid/view/View;

    invoke-virtual {v0}, Lapple/MediaBrowser;->getPlayWhenReady()Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-nez v4, :cond_33

    move v4, v5

    goto :goto_3d

    :cond_33
    invoke-virtual {v0}, Lapple/MediaBrowser;->getPlaybackState()I

    move-result v4

    const/4 v7, 0x3

    if-ne v4, v7, :cond_3c

    move v4, v2

    goto :goto_3d

    :cond_3c
    move v4, v6

    :goto_3d
    invoke-virtual {v0}, Lapple/MediaBrowser;->getMediaMetadata()Lapple/MediaMetadata;

    move-result-object v7

    if-eqz v7, :cond_4f

    iget-object v8, v7, Lapple/MediaMetadata;->title:Ljava/lang/CharSequence;

    if-nez v8, :cond_48

    goto :goto_4f

    :cond_48
    iget-object v8, v7, Lapple/MediaMetadata;->title:Ljava/lang/CharSequence;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_50

    :cond_4f
    :goto_4f
    const/4 v8, 0x0

    :goto_50
    const-string v9, "mini_player_play_btn"

    invoke-static {v3, v9}, LAnyFollow;->view(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    const-string v10, "mini_player_title"

    invoke-static {v3, v10}, LAnyFollow;->view(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v9, :cond_160

    if-nez v3, :cond_64

    goto/16 :goto_160

    :cond_64
    const-string v10, "play_button"

    invoke-direct {p0, v10}, LAnyFollow;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v9

    const-string v10, "AnyGlass"

    if-eqz v4, :cond_81

    if-ne v4, v5, :cond_7e

    move v11, v2

    goto :goto_7f

    :cond_7e
    move v11, v6

    :goto_7f
    if-ne v9, v11, :cond_93

    :cond_81
    if-eqz v8, :cond_146

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_93

    goto/16 :goto_146

    :cond_93
    iget v11, p0, LAnyFollow;->wrong:I

    add-int/2addr v11, v2

    iput v11, p0, LAnyFollow;->wrong:I

    if-ge v11, v5, :cond_9b

    return v6

    :cond_9b
    if-eq v11, v5, :cond_a1

    rem-int/lit8 v11, v11, 0x14

    if-nez v11, :cond_108

    :cond_a1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v11, "bar wrong "

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v11, p0, LAnyFollow;->wrong:I

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, ": wants "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \'"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, "\' shows "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v9, :cond_cd

    const-string v8, "play"

    goto :goto_cf

    :cond_cd
    const-string v8, "pause"

    :goto_cf
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' listening "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lapple/PlayerHub;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v4, v1, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->listener:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lapple/PlayerHub;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_108
    iget-object v2, v1, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->binding:Ljava/lang/Object;

    check-cast v2, Landroidx/databinding/ViewDataBinding;

    iget v3, p0, LAnyFollow;->wrong:I

    if-le v3, v5, :cond_114

    iput-boolean v6, v2, Landroidx/databinding/ViewDataBinding;->executing:Z

    iput-boolean v6, v2, Landroidx/databinding/ViewDataBinding;->pending:Z

    :cond_114
    iget-object v1, v1, Lcom/apple/android/music/player/fragment/PlayerMainFragment;->listener:Ljava/lang/Object;

    check-cast v1, Lapple/Player$Listener;

    sget-object v3, Lapple/PlayerHub;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_123

    invoke-static {v1}, Lapple/PlayerHub;->add(Lapple/Player$Listener;)V

    :cond_123
    sget-object v3, Lapple/PlayerHub;->hub:Lapple/PlayerHub;

    invoke-virtual {v0, v3}, Lapple/MediaBrowser;->removeListener(Lapple/Player$Listener;)V

    sget-object v3, Lapple/PlayerHub;->hub:Lapple/PlayerHub;

    invoke-virtual {v0, v3}, Lapple/MediaBrowser;->addListener(Lapple/Player$Listener;)V

    if-eqz v7, :cond_132

    invoke-interface {v1, v7}, Lapple/Player$Listener;->onMediaMetadataChanged(Lapple/MediaMetadata;)V

    :cond_132
    const/16 v3, 0x8

    const/16 v4, 0x9

    const/4 v5, 0x4

    filled-new-array {v5, v6, v3, v4}, [I

    move-result-object v3

    invoke-static {v3}, Lapple/PlayerEvents;->of([I)Lapple/Player$Events;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Lapple/Player$Listener;->onEvents(Lapple/Player;Lapple/Player$Events;)V

    invoke-virtual {v2}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    return v6

    :cond_146
    :goto_146
    iget v0, p0, LAnyFollow;->wrong:I

    if-le v0, v2, :cond_15e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bar right again after "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, LAnyFollow;->wrong:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15e
    iput v6, p0, LAnyFollow;->wrong:I

    :cond_160
    :goto_160
    return v2
.end method

.method public static leave(Lapple/Player;Lapple/Player$Listener;)V
    .registers 3

    sget-object v0, LAnyFollow;->screens:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p0, p1}, Lapple/Player;->removeListener(Lapple/Player$Listener;)V

    goto :goto_13

    :cond_c
    const-string p0, "AnyGlass"

    const-string p1, "the hub stays for the open screen"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_13
    return-void
.end method

.method private soon(J)V
    .registers 4

    iget-boolean v0, p0, LAnyFollow;->on:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, LAnyFollow;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, LAnyFollow;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private text(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, LAnyFollow;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, LAnyFollow;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, LAnyFollow;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "string"

    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static view(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onEvents(Lapple/Player;Lapple/Player$Events;)V
    .registers 3

    const-wide/16 p1, 0xfa

    invoke-direct {p0, p1, p2}, LAnyFollow;->soon(J)V

    return-void
.end method

.method public run()V
    .registers 4

    iget-boolean v0, p0, LAnyFollow;->on:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    invoke-direct {p0}, LAnyFollow;->check()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_a

    goto :goto_13

    :catchall_a
    move-exception v0

    const-string v1, "AnyGlass"

    const-string v2, "follow"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x1

    :goto_13
    if-eqz v0, :cond_18

    const-wide/16 v0, 0x3e8

    goto :goto_1a

    :cond_18
    const-wide/16 v0, 0xfa

    :goto_1a
    invoke-direct {p0, v0, v1}, LAnyFollow;->soon(J)V

    return-void
.end method

.method start()V
    .registers 4

    iget-boolean v0, p0, LAnyFollow;->on:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyFollow;->on:Z

    sget-object v0, LAnyFollow;->screens:Ljava/util/Set;

    iget-object v1, p0, LAnyFollow;->fragment:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {p0}, Lapple/PlayerHub;->add(Lapple/Player$Listener;)V

    iget-object v0, p0, LAnyFollow;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method stop()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, LAnyFollow;->on:Z

    sget-object v0, LAnyFollow;->screens:Ljava/util/Set;

    iget-object v1, p0, LAnyFollow;->fragment:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-static {p0}, Lapple/PlayerHub;->remove(Lapple/Player$Listener;)V

    iget-object v0, p0, LAnyFollow;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
