.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
.source "BoxFolderRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;-><init>()V

    .line 11
    return-void
.end method

.method public static copyFolderRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "parentId"    # Ljava/lang/String;

    .prologue
    .line 54
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    return-object v0
.end method

.method public static createFolderRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "parentId"    # Ljava/lang/String;

    .prologue
    .line 22
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    return-object v0
.end method

.method public static createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "sharedLink"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    .prologue
    .line 18
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    return-object v0
.end method

.method public static bridge synthetic createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1

    .prologue
    .line 1
    invoke-static {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static deleteFolderRequestObject(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "recursive"    # Z

    .prologue
    .line 26
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setRecursive(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 2

    .prologue
    .line 14
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    return-object v0
.end method

.method public static bridge synthetic deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1

    .prologue
    .line 1
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static getFolderItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "limit"    # I
    .param p1, "offset"    # I

    .prologue
    .line 43
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setPage(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    return-object v0
.end method

.method public static getTrashItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1
    .param p0, "limit"    # I
    .param p1, "offset"    # I

    .prologue
    .line 30
    invoke-static {p0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->getFolderItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static updateFolderInfoRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 1

    .prologue
    .line 58
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;-><init>()V

    return-object v0
.end method


# virtual methods
.method public setRecursive(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 2
    .param p1, "recursive"    # Z

    .prologue
    .line 68
    const-string v0, "recursive"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 69
    return-object p0
.end method

.method public setUploadEmail(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .locals 2
    .param p1, "access"    # Ljava/lang/String;
    .param p2, "email"    # Ljava/lang/String;

    .prologue
    .line 82
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 83
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "access"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    const-string v1, "email"

    invoke-virtual {v0, v1, p2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    const-string v1, "folder_upload_email"

    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 86
    return-object p0
.end method
