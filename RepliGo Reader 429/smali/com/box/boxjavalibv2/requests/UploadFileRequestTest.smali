.class public Lcom/box/boxjavalibv2/requests/UploadFileRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UploadFileRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequstIsWellFormed()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 44
    const-string v9, "testid123"

    .line 45
    .local v9, "parentId":Ljava/lang/String;
    const-string v6, "testcontent456"

    .line 46
    .local v6, "content":Ljava/lang/String;
    const/4 v7, 0x0

    .line 47
    .local v7, "f":Ljava/io/File;
    invoke-static {v6}, Lcom/box/boxjavalibv2/testutils/TestUtils;->createTempFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 49
    const-string v8, "testfilename998"

    .line 51
    .local v8, "fileName":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/UploadFileRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/UploadFileRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UploadFileRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 52
    sget-object v3, Lcom/box/boxjavalibv2/requests/UploadFileRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 51
    invoke-static {v9, v8, v7, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->uploadFileRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)V

    .line 53
    .local v1, "request":Lcom/box/boxjavalibv2/requests/UploadFileRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getUploadUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getUploadUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc9

    sget-object v5, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 53
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UploadFileRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 55
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 29
    const-string v0, "/files/content"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    return-void
.end method
