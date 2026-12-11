.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
.source "BoxFileRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;-><init>()V

    .line 6
    return-void
.end method

.method public static copyFileRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .locals 1
    .param p0, "parentId"    # Ljava/lang/String;

    .prologue
    .line 25
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    return-object v0
.end method

.method public static createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .locals 1
    .param p0, "sharedLinkObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    .prologue
    .line 33
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    return-object v0
.end method

.method public static bridge synthetic createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1

    .prologue
    .line 1
    invoke-static {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->createSharedLinkRequestObject(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static deleteFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .locals 1

    .prologue
    .line 14
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;-><init>()V

    return-object v0
.end method

.method public static deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .locals 2

    .prologue
    .line 29
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setSharedLink(Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    return-object v0
.end method

.method public static bridge synthetic deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .locals 1

    .prologue
    .line 1
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->deleteSharedLinkRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static updateFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .locals 1

    .prologue
    .line 37
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;-><init>()V

    return-object v0
.end method
