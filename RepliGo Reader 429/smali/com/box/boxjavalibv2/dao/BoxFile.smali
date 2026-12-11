.class public Lcom/box/boxjavalibv2/dao/BoxFile;
.super Lcom/box/boxjavalibv2/dao/BoxItem;
.source "BoxFile.java"


# static fields
.field public static final FIELD_COMMENT_COUNT:Ljava/lang/String; = "comment_count"

.field public static final FIELD_CONTENT_CREATED_AT:Ljava/lang/String; = "content_created_at"

.field public static final FIELD_CONTENT_MODIFIED_AT:Ljava/lang/String; = "content_modified_at"

.field public static final FIELD_SHA1:Ljava/lang/String; = "sha1"

.field public static final FIELD_VERSION_NUMBER:Ljava/lang/String; = "version_number"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 24
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>()V

    .line 25
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->setType(Ljava/lang/String;)V

    .line 26
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxFile;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxFile;

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Lcom/box/boxjavalibv2/dao/BoxItem;)V

    .line 35
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 148
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 149
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 43
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Ljava/util/Map;)V

    .line 44
    return-void
.end method

.method private setCommentCount(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "commentCount"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "comment_count"
    .end annotation

    .prologue
    .line 144
    const-string v0, "comment_count"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFile;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 145
    return-void
.end method

.method private setContentCreatedAt(Ljava/lang/String;)V
    .locals 1
    .param p1, "createdAt"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content_created_at"
    .end annotation

    .prologue
    .line 83
    const-string v0, "content_created_at"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFile;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 84
    return-void
.end method

.method private setContentModifiedAt(Ljava/lang/String;)V
    .locals 1
    .param p1, "modifiedAt"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content_modified_at"
    .end annotation

    .prologue
    .line 102
    const-string v0, "content_modified_at"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFile;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 103
    return-void
.end method

.method private setSha1(Ljava/lang/String;)V
    .locals 1
    .param p1, "sha1"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "sha1"
    .end annotation

    .prologue
    .line 64
    const-string v0, "sha1"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFile;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 65
    return-void
.end method

.method private setVersionNumber(Ljava/lang/String;)V
    .locals 1
    .param p1, "versionNumber"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "version_number"
    .end annotation

    .prologue
    .line 123
    const-string v0, "version_number"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFile;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 124
    return-void
.end method


# virtual methods
.method public dateContentCreatedAt()Ljava/util/Date;
    .locals 1

    .prologue
    .line 78
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getContentCreatedAt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->parseSilently(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public dateContentModifieddAt()Ljava/util/Date;
    .locals 1

    .prologue
    .line 97
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getContentModifiedAt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->parseSilently(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public getCommentCount()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "comment_count"
    .end annotation

    .prologue
    .line 133
    const-string v0, "comment_count"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getContentCreatedAt()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content_created_at"
    .end annotation

    .prologue
    .line 69
    const-string v0, "content_created_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getContentModifiedAt()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content_modified_at"
    .end annotation

    .prologue
    .line 88
    const-string v0, "content_modified_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSha1()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "sha1"
    .end annotation

    .prologue
    .line 53
    const-string v0, "sha1"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getVersionNumber()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "version_number"
    .end annotation

    .prologue
    .line 112
    const-string v0, "version_number"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
