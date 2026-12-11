.class public Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;
.super Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;
.source "BoxOAuthManager.java"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V
    .locals 6
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .prologue
    .line 35
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    .line 36
    return-void
.end method


# virtual methods
.method public createOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 52
    new-instance v0, Lcom/box/boxjavalibv2/requests/CreateOAuthRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/requests/CreateOAuthRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)V

    .line 53
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CreateOAuthRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    return-object v1
.end method

.method public refreshOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 70
    new-instance v0, Lcom/box/boxjavalibv2/requests/RefreshOAuthRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/requests/RefreshOAuthRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)V

    .line 71
    .local v0, "request":Lcom/box/boxjavalibv2/requests/RefreshOAuthRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    return-object v1
.end method

.method public revokeOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)V
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 75
    new-instance v0, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)V

    .line 76
    .local v0, "request":Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;
    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->executeRequestWithNoResponseBody(Lcom/box/restclientv2/requests/DefaultBoxRequest;)V

    .line 77
    return-void
.end method
