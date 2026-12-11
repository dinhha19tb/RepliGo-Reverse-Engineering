.class public Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UploadNewVersionFileRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequstIsWellFormed()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 44
    const-string v8, "testid123"

    .line 45
    .local v8, "fileId":Ljava/lang/String;
    const-string v11, "testsha1456"

    .line 46
    .local v11, "sha1":Ljava/lang/String;
    const-string v6, "testcontent456"

    .line 47
    .local v6, "content":Ljava/lang/String;
    const/4 v7, 0x0

    .line 49
    .local v7, "f":Ljava/io/File;
    invoke-static {v6}, Lcom/box/boxjavalibv2/testutils/TestUtils;->createTempFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 51
    const-string v9, "testfilename998"

    .line 53
    .local v9, "fileName":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 54
    invoke-static {v9, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->uploadNewVersionRequestObject(Ljava/lang/String;Ljava/io/File;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    move-result-object v3

    invoke-virtual {v3, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setIfMatch(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    move-result-object v3

    .line 53
    invoke-direct {v1, v0, v2, v8, v3}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)V

    .line 55
    .local v1, "request":Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getUploadUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 56
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getUploadUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc9

    sget-object v5, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 55
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 58
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    const-string v2, "If-Match"

    invoke-virtual {v0, v2}, Lorg/apache/http/client/methods/HttpRequestBase;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v10

    .line 59
    .local v10, "header":Lorg/apache/http/Header;
    invoke-static {v10}, Ljunit/framework/Assert;->assertNotNull(Ljava/lang/Object;)V

    .line 60
    invoke-interface {v10}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 30
    const-string v0, "/files/123/content"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    return-void
.end method
