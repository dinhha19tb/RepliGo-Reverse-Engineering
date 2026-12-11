.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxItemRequestObject.java"


# direct methods
.method protected constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 11
    return-void
.end method

.method public static createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1
    .param p0, "sharedLink"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    .prologue
    .line 18
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 2

    .prologue
    .line 14
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public setDescription(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1
    .param p1, "description"    # Ljava/lang/String;

    .prologue
    .line 78
    const-string v0, "description"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 79
    return-object p0
.end method

.method public setIfMatch(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1
    .param p1, "etag"    # Ljava/lang/String;

    .prologue
    .line 54
    const-string v0, "If-Match"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 55
    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 66
    const-string v0, "name"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    return-object p0
.end method

.method public setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 2
    .param p1, "parentId"    # Ljava/lang/String;

    .prologue
    .line 40
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 41
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    const-string v1, "parent"

    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 43
    return-object p0
.end method

.method public setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 2
    .param p1, "sharedLink"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    .prologue
    .line 28
    const-string v1, "shared_link"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 29
    return-object p0

    .line 28
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
