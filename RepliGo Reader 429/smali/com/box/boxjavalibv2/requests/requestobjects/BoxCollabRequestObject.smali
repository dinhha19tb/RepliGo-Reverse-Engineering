.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxCollabRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 19
    return-void
.end method

.method public static createCollaborationObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 3
    .param p0, "folderId"    # Ljava/lang/String;
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "login"    # Ljava/lang/String;
    .param p3, "role"    # Ljava/lang/String;

    .prologue
    .line 35
    invoke-static {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->getItemEntity(Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    .line 36
    .local v1, "item":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    invoke-static {p1, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->getAccessibilityEntity(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    .line 37
    .local v0, "accessibleBy":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    new-instance v2, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    invoke-direct {v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;-><init>()V

    invoke-direct {v2, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->setItem(Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v2

    invoke-direct {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->setAccessibleBy(Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v2

    invoke-direct {v2, p3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v2

    return-object v2
.end method

.method private static getAccessibilityEntity(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 2
    .param p0, "userId"    # Ljava/lang/String;
    .param p1, "login"    # Ljava/lang/String;

    .prologue
    .line 123
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 124
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    invoke-static {p0}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 125
    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    :cond_0
    const-string v1, "login"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    return-object v0
.end method

.method public static getAllCollaborationsRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p0, "status"    # Ljava/lang/String;

    .prologue
    .line 60
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->setStatus(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v0

    return-object v0
.end method

.method private static getItemEntity(Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 3
    .param p0, "folderId"    # Ljava/lang/String;

    .prologue
    .line 116
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 117
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    const-string v1, "type"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    return-object v0
.end method

.method private setAccessibleBy(Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p1, "accessibleBy"    # Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    .prologue
    .line 105
    const-string v0, "accessible_by"

    invoke-super {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 106
    return-object p0
.end method

.method private setItem(Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p1, "item"    # Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    .prologue
    .line 100
    const-string v0, "item"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 101
    return-object p0
.end method

.method private setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p1, "role"    # Ljava/lang/String;

    .prologue
    .line 111
    const-string v0, "role"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 112
    return-object p0
.end method

.method public static updateCollaborationObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p0, "role"    # Ljava/lang/String;

    .prologue
    .line 48
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;-><init>()V

    invoke-direct {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getAccessible_by()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 1

    .prologue
    .line 74
    const-string v0, "accessible_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    return-object v0
.end method

.method public getItem()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 1

    .prologue
    .line 67
    const-string v0, "item"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    return-object v0
.end method

.method public getRole()Ljava/lang/String;
    .locals 1

    .prologue
    .line 81
    const-string v0, "role"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 2

    .prologue
    .line 88
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    const-string v1, "status"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setStatus(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    .locals 1
    .param p1, "status"    # Ljava/lang/String;

    .prologue
    .line 94
    const-string v0, "status"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 95
    return-object p0
.end method
