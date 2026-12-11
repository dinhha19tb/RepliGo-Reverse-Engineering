.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxItemRestoreRequestObject.java"


# direct methods
.method protected constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 10
    return-void
.end method

.method public static restoreItemRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    .locals 1

    .prologue
    .line 18
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;-><init>()V

    return-object v0
.end method


# virtual methods
.method public setNewName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    .locals 1
    .param p1, "newName"    # Ljava/lang/String;

    .prologue
    .line 28
    const-string v0, "name"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 29
    return-object p0
.end method

.method public setNewParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    .locals 2
    .param p1, "parentId"    # Ljava/lang/String;

    .prologue
    .line 39
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 40
    .local v0, "id":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    const-string v1, "parent"

    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 42
    return-object p0
.end method
