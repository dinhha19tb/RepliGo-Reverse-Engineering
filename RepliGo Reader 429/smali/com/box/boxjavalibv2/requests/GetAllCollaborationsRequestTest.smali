.class public Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetAllCollaborationsRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 26
    const-string v7, "teststatus789"

    .line 28
    .local v7, "status":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 29
    invoke-static {v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->getAllCollaborationsRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v3

    .line 28
    invoke-direct {v1, v0, v2, v3}, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;)V

    .line 30
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 31
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 30
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 33
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v6

    .line 34
    .local v6, "queries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "status"

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v7, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 21
    const-string v0, "/collaborations"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/GetAllCollaborationsRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    return-void
.end method
