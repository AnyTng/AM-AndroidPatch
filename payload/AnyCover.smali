.class public final LAnyCover;
.super Ljava/lang/Object;
.source "AnyCover.java"


# static fields
.field private static final ALBUM:I = 0x3

.field private static final OTHER_SONG:I = 0x24

.field private static final SONG:I = 0x1

.field private static final STORE:Ljava/lang/String; = "https://is1-ssl.mzstatic.com/image/thumb/"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static background(Lcom/apple/android/music/model/ArtworkVariantsInfo;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object p0, v0

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Lcom/apple/android/music/model/ArtworkVariantsInfo;->getArtworkContentMap()Lcom/apple/android/music/model/ArtworkVariants;

    move-result-object p0

    :goto_9
    if-nez p0, :cond_d

    move-object p0, v0

    goto :goto_11

    :cond_d
    invoke-virtual {p0}, Lcom/apple/android/music/model/ArtworkVariants;->getStaticSquare()Lcom/apple/android/music/model/ArtworkVariant;

    move-result-object p0

    :goto_11
    if-nez p0, :cond_15

    move-object p0, v0

    goto :goto_19

    :cond_15
    invoke-virtual {p0}, Lcom/apple/android/music/model/ArtworkVariant;->getJoeColor()Lcom/apple/android/music/model/JoeColor;

    move-result-object p0

    :goto_19
    if-nez p0, :cond_1c

    goto :goto_20

    :cond_1c
    invoke-virtual {p0}, Lcom/apple/android/music/model/JoeColor;->getBgColor()Ljava/lang/String;

    move-result-object v0

    :goto_20
    return-object v0
.end method

.method public static colours(Lcom/apple/android/music/mediaapi/models/Album;Lcom/apple/android/music/model/CollectionItemView;)V
    .registers 8

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_c

    :cond_4
    invoke-interface {p1}, Lcom/apple/android/music/model/CollectionItemView;->getArtworkVariantsInfo()Lcom/apple/android/music/model/ArtworkVariantsInfo;

    move-result-object v0

    invoke-static {v0}, LAnyCover;->background(Lcom/apple/android/music/model/ArtworkVariantsInfo;)Ljava/lang/String;

    move-result-object v0

    :goto_c
    if-nez v0, :cond_f

    return-void

    :cond_f
    invoke-virtual {p0}, Lcom/apple/android/music/mediaapi/models/Album;->getArtworkBGColor()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_20

    const-string p0, "{}"

    invoke-interface {p1, p0}, Lcom/apple/android/music/model/CollectionItemView;->setArtworkVariantsInfo(Ljava/lang/String;)V

    :cond_20
    return-void

    :cond_21
    invoke-virtual {p0}, Lcom/apple/android/music/mediaapi/models/Album;->getTrackEntities()[Lcom/apple/android/music/mediaapi/models/MediaEntity;

    move-result-object p0

    invoke-static {p1}, LAnyCover;->token(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;

    move-result-object v1

    if-eqz p0, :cond_5c

    if-nez v1, :cond_2e

    goto :goto_5c

    :cond_2e
    array-length v2, p0

    const/4 v3, 0x0

    :goto_30
    if-ge v3, v2, :cond_5c

    aget-object v4, p0, v3

    if-eqz v4, :cond_59

    invoke-virtual {v4}, Lcom/apple/android/music/mediaapi/models/MediaEntity;->getArtworkBGColor()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_59

    invoke-virtual {v4}, Lcom/apple/android/music/mediaapi/models/MediaEntity;->getFetchableArtworkToken()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    goto :goto_59

    :cond_47
    invoke-virtual {v4}, Lcom/apple/android/music/mediaapi/models/MediaEntity;->getArtworkBGColor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_58

    invoke-static {v4}, LAnyCover;->written(Lcom/apple/android/music/mediaapi/models/MediaEntity;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/apple/android/music/model/CollectionItemView;->setArtworkVariantsInfo(Ljava/lang/String;)V

    :cond_58
    return-void

    :cond_59
    :goto_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    :cond_5c
    :goto_5c
    return-void
.end method

.method public static file(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1f

    invoke-static {p1}, LAnyCover;->inStore(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "https://is1-ssl.mzstatic.com/image/thumb/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/600x600bb.jpg"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    return-object p0
.end method

.method private static find(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;
    .registers 6

    invoke-interface {p0}, Lcom/apple/android/music/model/CollectionItemView;->getContentType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_d

    const/16 v1, 0x24

    if-eq v0, v1, :cond_d

    return-object v2

    :cond_d
    invoke-interface {p0}, Lcom/apple/android/music/model/CollectionItemView;->getCollectionPersistentId()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-eqz v3, :cond_37

    invoke-static {v0, v1}, Lapple/Saved;->has(J)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_37

    :cond_1e
    invoke-static {p0}, LAnyCover;->token(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LAnyCover;->inStore(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://is1-ssl.mzstatic.com/image/thumb/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_37
    :goto_37
    return-object v2
.end method

.method public static id(Lcom/apple/android/music/model/CollectionItemView;)J
    .registers 5

    invoke-interface {p0}, Lcom/apple/android/music/model/CollectionItemView;->getPersistentId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_11

    invoke-static {p0}, LAnyCover;->find(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_11

    goto :goto_15

    :cond_11
    invoke-interface {p0}, Lcom/apple/android/music/model/CollectionItemView;->getCollectionPersistentId()J

    move-result-wide v0

    :goto_15
    return-wide v0
.end method

.method private static inStore(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_14

    const-string v0, "/v4/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method public static kind(JLcom/apple/android/music/model/CollectionItemView;)I
    .registers 5

    invoke-interface {p2}, Lcom/apple/android/music/model/CollectionItemView;->getCollectionPersistentId()J

    move-result-wide v0

    cmp-long p0, p0, v0

    if-nez p0, :cond_a

    const/4 p0, 0x3

    goto :goto_b

    :cond_a
    const/4 p0, 0x1

    :goto_b
    return p0
.end method

.method public static of(Lcom/apple/android/music/model/CollectionItemView;Lcom/apple/android/music/model/ArtworkVariantType;)Ljava/lang/String;
    .registers 4

    sget-object v0, Lcom/apple/android/music/model/ArtworkVariantType;->DEFAULT:Lcom/apple/android/music/model/ArtworkVariantType;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_a

    invoke-static {p0}, LAnyCover;->find(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;

    move-result-object p0

    goto :goto_b

    :cond_a
    move-object p0, v1

    :goto_b
    if-nez p0, :cond_e

    goto :goto_21

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/{w}x{h}{c}.jpg"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_21
    return-object v1
.end method

.method private static token(Lcom/apple/android/music/model/CollectionItemView;)Ljava/lang/String;
    .registers 2

    invoke-interface {p0}, Lcom/apple/android/music/model/CollectionItemView;->getAllArtworkTokens()Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_10

    :cond_8
    sget-object v0, Lcom/apple/android/music/model/ArtworkVariantType;->DEFAULT:Lcom/apple/android/music/model/ArtworkVariantType;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_10
    return-object p0
.end method

.method private static written(Lcom/apple/android/music/mediaapi/models/MediaEntity;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"artworkContentMap\":{\"static-square\":{\"joeColor\":{\"bgColor\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/apple/android/music/mediaapi/models/MediaEntity;->getArtworkBGColor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/apple/android/music/mediaapi/models/MediaEntity;->getArtworkJoeColors()[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :goto_19
    if-eqz p0, :cond_3e

    array-length v3, p0

    if-ge v1, v3, :cond_3e

    const/4 v3, 0x4

    if-ge v1, v3, :cond_3e

    const-string v3, ",\"textColor"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\":\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v1, p0, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v4

    goto :goto_19

    :cond_3e
    const-string p0, "}}}}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
