.class public Lcom/box/boxjavalibv2/requests/CreateNewFolderRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "CreateNewFolderRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 28
    const-string v7, "foldername123"

    .line 29
    .local v7, "name":Ljava/lang/String;
    const-string v8, "parentid456"

    .line 31
    .local v8, "parentId":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {v7, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->createFolderRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)V

    .line 32
    .local v1, "request":Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc9

    sget-object v5, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 32
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 34
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v6

    .line 35
    .local v6, "entity":Lorg/apache/http/HttpEntity;
    instance-of v0, v6, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 36
    invoke-static {v7, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->createFolderRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 37
    return-void
.end method

.method public uriTest()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 23
    const-string v0, "/folders"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/CreateNewFolderRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    return-void
.end method
