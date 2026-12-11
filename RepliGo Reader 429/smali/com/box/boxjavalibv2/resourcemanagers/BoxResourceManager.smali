.class public abstract Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;
.super Ljava/lang/Object;
.source "BoxResourceManager.java"


# instance fields
.field private final mAuth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

.field private final mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

.field private final mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

.field private final mResourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

.field private final mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V
    .locals 0
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p5, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 51
    iput-object p2, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mResourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    .line 52
    iput-object p3, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .line 53
    iput-object p4, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mAuth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    .line 54
    iput-object p5, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .line 55
    return-void
.end method


# virtual methods
.method protected executeRequestWithNoResponseBody(Lcom/box/restclientv2/requests/DefaultBoxRequest;)V
    .locals 6
    .param p1, "request"    # Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 99
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 100
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v2

    check-cast v2, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 101
    .local v2, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getExpectedResponseCode()I

    move-result v3

    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getResponseStatusCode()I

    move-result v4

    if-eq v3, v4, :cond_1

    .line 102
    new-instance v1, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 103
    .local v1, "errorParser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxServerError;

    .line 104
    .local v0, "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    if-nez v0, :cond_0

    .line 105
    new-instance v3, Lcom/box/boxjavalibv2/exceptions/BoxServerException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected response code:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getResponseStatusCode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", expecting:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 106
    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getExpectedResponseCode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getResponseStatusCode()I

    move-result v5

    .line 105
    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/exceptions/BoxServerException;-><init>(Ljava/lang/String;I)V

    throw v3

    .line 109
    :cond_0
    new-instance v3, Lcom/box/boxjavalibv2/exceptions/BoxServerException;

    invoke-direct {v3, v0}, Lcom/box/boxjavalibv2/exceptions/BoxServerException;-><init>(Lcom/box/boxjavalibv2/dao/BoxServerError;)V

    throw v3

    .line 112
    .end local v0    # "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    .end local v1    # "errorParser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    :cond_1
    return-void
.end method

.method public getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mAuth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    return-object v0
.end method

.method public getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;
    .locals 1

    .prologue
    .line 83
    iget-object v0, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    return-object v0
.end method

.method public getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    return-object v0
.end method

.method public getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mResourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    return-object v0
.end method

.method public getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;
    .locals 4
    .param p1, "request"    # Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .param p2, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 154
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 155
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v1

    check-cast v1, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 156
    .local v1, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    new-instance v2, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParser;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v3

    invoke-interface {v3, p2}, Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;->getClass(Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/Class;

    move-result-object v3

    invoke-direct {v2, v3, p3}, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParser;-><init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 157
    .local v2, "responseParser":Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParser;
    new-instance v0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 158
    .local v0, "errorParser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    invoke-virtual {v1, v2, v0}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method public getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;
    .locals 2
    .param p1, "request"    # Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .param p2, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;
        }
    .end annotation

    .prologue
    .line 133
    invoke-virtual {p0, p1, p2, p3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v0

    .line 134
    .local v0, "obj":Ljava/lang/Object;
    invoke-virtual {p0, p2, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    return-object v0
.end method

.method protected tryCastBoxItem(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p2, "item"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 176
    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "expectedType"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p2, "obj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 194
    instance-of v1, p2, Lcom/box/boxjavalibv2/dao/BoxServerError;

    if-eqz v1, :cond_0

    .line 195
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/BoxServerException;

    check-cast p2, Lcom/box/boxjavalibv2/dao/BoxServerError;

    .end local p2    # "obj":Ljava/lang/Object;
    invoke-direct {v1, p2}, Lcom/box/boxjavalibv2/exceptions/BoxServerException;-><init>(Lcom/box/boxjavalibv2/dao/BoxServerError;)V

    throw v1

    .line 197
    .restart local p2    # "obj":Ljava/lang/Object;
    :cond_0
    instance-of v1, p2, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;

    if-eqz v1, :cond_1

    .line 198
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException;

    check-cast p2, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;

    .end local p2    # "obj":Ljava/lang/Object;
    invoke-direct {v1, p2}, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException;-><init>(Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;)V

    throw v1

    .line 201
    .restart local p2    # "obj":Ljava/lang/Object;
    :cond_1
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;->getClass(Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/Class;

    move-result-object v0

    .line 202
    .local v0, "expectedClass":Ljava/lang/Class;
    invoke-virtual {v0, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 203
    return-object p2

    .line 206
    :cond_2
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid class, expected:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";current:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
