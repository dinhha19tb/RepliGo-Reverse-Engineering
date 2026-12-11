.class public Lcom/box/boxjavalibv2/requests/DeleteFileRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "DeleteFileRequestTest.java"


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
    .locals 9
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
    const-string v7, "testid123"

    .line 26
    .local v7, "id":Ljava/lang/String;
    const-string v8, "testsha1456"

    .line 28
    .local v8, "sha1":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/DeleteFileRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/DeleteFileRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->deleteFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v0

    .line 29
    invoke-virtual {v0, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setIfMatch(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    .line 28
    invoke-direct {v1, v2, v3, v7, v0}, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V

    .line 30
    .local v1, "request":Lcom/box/boxjavalibv2/requests/DeleteFileRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 31
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7}, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xcc

    sget-object v5, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 30
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/DeleteFileRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 33
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    const-string v2, "If-Match"

    invoke-virtual {v0, v2}, Lorg/apache/http/client/methods/HttpRequestBase;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v6

    .line 34
    .local v6, "header":Lorg/apache/http/Header;
    invoke-static {v6}, Ljunit/framework/Assert;->assertNotNull(Ljava/lang/Object;)V

    .line 35
    invoke-interface {v6}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 20
    const-string v0, "/files/123"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    return-void
.end method
