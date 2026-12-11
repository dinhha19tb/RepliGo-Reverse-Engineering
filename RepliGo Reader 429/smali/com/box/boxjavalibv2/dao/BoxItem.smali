.class public Lcom/box/boxjavalibv2/dao/BoxItem;
.super Lcom/box/boxjavalibv2/dao/BoxTypedObject;
.source "BoxItem.java"


# annotations
.annotation runtime Lcom/fasterxml/jackson/annotation/JsonTypeInfo;
    include = .enum Lcom/fasterxml/jackson/annotation/JsonTypeInfo$As;->PROPERTY:Lcom/fasterxml/jackson/annotation/JsonTypeInfo$As;
    property = "type"
    use = .enum Lcom/fasterxml/jackson/annotation/JsonTypeInfo$Id;->NAME:Lcom/fasterxml/jackson/annotation/JsonTypeInfo$Id;
.end annotation


# static fields
.field public static final FIELD_CREATED_BY:Ljava/lang/String; = "created_by"

.field public static final FIELD_DESCRIPTION:Ljava/lang/String; = "description"

.field public static final FIELD_ETAG:Ljava/lang/String; = "etag"

.field public static final FIELD_ITEM_STATUS:Ljava/lang/String; = "item_status"

.field public static final FIELD_MODIFIED_BY:Ljava/lang/String; = "modified_by"

.field public static final FIELD_NAME:Ljava/lang/String; = "name"

.field public static final FIELD_OWNED_BY:Ljava/lang/String; = "owned_by"

.field public static final FIELD_PARENT:Ljava/lang/String; = "parent"

.field public static final FIELD_PATH_COLLECTION:Ljava/lang/String; = "path_collection"

.field public static final FIELD_SEQUENCE_ID:Ljava/lang/String; = "sequence_id"

.field public static final FIELD_SHARED_LINK:Ljava/lang/String; = "shared_link"

.field public static final FIELD_SIZE:Ljava/lang/String; = "size"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>()V

    .line 29
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxItem;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxItem;

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V

    .line 38
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 300
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 301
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
    .line 46
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Ljava/util/Map;)V

    .line 47
    return-void
.end method

.method private setCreatedBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "createdBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 192
    const-string v0, "created_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 193
    return-void
.end method

.method private setDescription(Ljava/lang/String;)V
    .locals 1
    .param p1, "description"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "description"
    .end annotation

    .prologue
    .line 130
    const-string v0, "description"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 131
    return-void
.end method

.method private setEtag(Ljava/lang/String;)V
    .locals 1
    .param p1, "etag"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "etag"
    .end annotation

    .prologue
    .line 275
    const-string v0, "etag"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 276
    return-void
.end method

.method private setItemStatus(Ljava/lang/String;)V
    .locals 1
    .param p1, "itemStatus"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_status"
    .end annotation

    .prologue
    .line 296
    const-string v0, "item_status"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 297
    return-void
.end method

.method private setModifiedBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "modifiedBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "modified_by"
    .end annotation

    .prologue
    .line 212
    const-string v0, "modified_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 213
    return-void
.end method

.method private setName(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "name"
    .end annotation

    .prologue
    .line 109
    const-string v0, "name"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 110
    return-void
.end method

.method private setOwnedBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "ownedBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "owned_by"
    .end annotation

    .prologue
    .line 233
    const-string v0, "owned_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 234
    return-void
.end method

.method private setParent(Lcom/box/boxjavalibv2/dao/BoxFolder;)V
    .locals 1
    .param p1, "parent"    # Lcom/box/boxjavalibv2/dao/BoxFolder;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "parent"
    .end annotation

    .prologue
    .line 254
    const-string v0, "parent"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 255
    return-void
.end method

.method private setPathCollection(Lcom/box/boxjavalibv2/dao/BoxCollection;)V
    .locals 1
    .param p1, "pathCollection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "path_collection"
    .end annotation

    .prologue
    .line 67
    const-string v0, "path_collection"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 68
    return-void
.end method

.method private setSequenceId(Ljava/lang/String;)V
    .locals 1
    .param p1, "sequenceId"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "sequence_id"
    .end annotation

    .prologue
    .line 88
    const-string v0, "sequence_id"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    return-void
.end method

.method private setSharedLink(Lcom/box/boxjavalibv2/dao/BoxSharedLink;)V
    .locals 1
    .param p1, "sharedLink"    # Lcom/box/boxjavalibv2/dao/BoxSharedLink;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "shared_link"
    .end annotation

    .prologue
    .line 171
    const-string v0, "shared_link"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 172
    return-void
.end method

.method private setSize(Ljava/lang/Double;)V
    .locals 1
    .param p1, "size"    # Ljava/lang/Double;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "size"
    .end annotation

    .prologue
    .line 150
    const-string v0, "size"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 151
    return-void
.end method


# virtual methods
.method public getCreatedBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 181
    const-string v0, "created_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "description"
    .end annotation

    .prologue
    .line 119
    const-string v0, "description"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getEtag()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "etag"
    .end annotation

    .prologue
    .line 264
    const-string v0, "etag"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getItemStatus()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_status"
    .end annotation

    .prologue
    .line 285
    const-string v0, "item_status"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getModifiedBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "modified_by"
    .end annotation

    .prologue
    .line 202
    const-string v0, "modified_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "name"
    .end annotation

    .prologue
    .line 98
    const-string v0, "name"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getOwnedBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "owned_by"
    .end annotation

    .prologue
    .line 222
    const-string v0, "owned_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getParent()Lcom/box/boxjavalibv2/dao/BoxFolder;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "parent"
    .end annotation

    .prologue
    .line 243
    const-string v0, "parent"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFolder;

    return-object v0
.end method

.method public getPathCollection()Lcom/box/boxjavalibv2/dao/BoxCollection;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "path_collection"
    .end annotation

    .prologue
    .line 56
    const-string v0, "path_collection"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    return-object v0
.end method

.method public getSequenceId()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "sequence_id"
    .end annotation

    .prologue
    .line 77
    const-string v0, "sequence_id"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSharedLink()Lcom/box/boxjavalibv2/dao/BoxSharedLink;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "shared_link"
    .end annotation

    .prologue
    .line 160
    const-string v0, "shared_link"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxSharedLink;

    return-object v0
.end method

.method public getSize()Ljava/lang/Double;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "size"
    .end annotation

    .prologue
    .line 140
    const-string v0, "size"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxItem;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    return-object v0
.end method
