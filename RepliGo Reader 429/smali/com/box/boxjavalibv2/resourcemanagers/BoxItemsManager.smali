.class public Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;
.super Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;
.source "BoxItemsManager.java"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V
    .locals 0
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p5, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .prologue
    .line 51
    invoke-direct/range {p0 .. p5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    .line 52
    return-void
.end method


# virtual methods
.method public copyItem(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .param p3, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 121
    new-instance v0, Lcom/box/boxjavalibv2/requests/CopyItemRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 122
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CopyItemRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p3, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method

.method public createSharedLink(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .param p3, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 171
    new-instance v0, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 173
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p3, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method

.method public deleteTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 191
    new-instance v0, Lcom/box/boxjavalibv2/requests/DeleteTrashItemRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/DeleteTrashItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 192
    .local v0, "request":Lcom/box/boxjavalibv2/requests/DeleteTrashItemRequest;
    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->executeRequestWithNoResponseBody(Lcom/box/restclientv2/requests/DefaultBoxRequest;)V

    .line 193
    return-void
.end method

.method public getItem(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .param p3, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 73
    new-instance v0, Lcom/box/boxjavalibv2/requests/GetItemRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 74
    .local v0, "request":Lcom/box/boxjavalibv2/requests/GetItemRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p3, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v6

    .line 75
    .local v6, "result":Ljava/lang/Object;
    invoke-virtual {p0, p3, v6}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->tryCastBoxItem(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method

.method public getTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 7
    .param p1, "itemId"    # Ljava/lang/String;
    .param p2, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;
        }
    .end annotation

    .prologue
    .line 97
    new-instance v0, Lcom/box/boxjavalibv2/requests/GetTrashItemRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetTrashItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 98
    .local v0, "request":Lcom/box/boxjavalibv2/requests/GetTrashItemRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v6

    .line 99
    .local v6, "result":Ljava/lang/Object;
    invoke-virtual {p0, p2, v6}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->tryCastBoxItem(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method

.method public restoreTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;
        }
    .end annotation

    .prologue
    .line 210
    new-instance v0, Lcom/box/boxjavalibv2/requests/RestoreTrashItemRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/RestoreTrashItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;)V

    .line 211
    .local v0, "request":Lcom/box/boxjavalibv2/requests/RestoreTrashItemRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method

.method public updateItemInfo(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
    .param p3, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 146
    new-instance v0, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 147
    .local v0, "request":Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-virtual {p0, v0, p3, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxItem;

    return-object v1
.end method
