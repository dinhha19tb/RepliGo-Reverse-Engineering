.class public Lcom/box/boxjavalibv2/requests/DeleteFolderRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "DeleteFolderRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 25
    const/4 v9, 0x1

    .line 26
    .local v9, "recursive":Z
    const-string v6, "testetag123"

    .line 27
    .local v6, "etag":Ljava/lang/String;
    const-string v8, "testid456"

    .line 29
    .local v8, "id":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/DeleteFolderRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/DeleteFolderRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 30
    invoke-static {v9}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->deleteFolderRequestObject(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->setIfMatch(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    .line 29
    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v1, v2, v3, v8, v0}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)V

    .line 31
    .local v1, "request":Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xcc

    sget-object v5, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 31
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 34
    invoke-static {v9}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    const-string v3, "recursive"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    const-string v2, "If-Match"

    invoke-virtual {v0, v2}, Lorg/apache/http/client/methods/HttpRequestBase;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v7

    .line 36
    .local v7, "header":Lorg/apache/http/Header;
    invoke-static {v7}, Ljunit/framework/Assert;->assertNotNull(Ljava/lang/Object;)V

    .line 37
    invoke-interface {v7}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 20
    const-string v0, "/folders/123"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/DeleteFolderRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    return-void
.end method
