.class public Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "CopyItemRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method

.method private testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V
    .locals 13
    .param p1, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 39
    const-string v3, "testid123"

    .line 40
    .local v3, "id":Ljava/lang/String;
    const-string v12, "testparentid456"

    .line 41
    .local v12, "parentId":Ljava/lang/String;
    const-string v11, "testnewname789"

    .line 43
    .local v11, "newName":Ljava/lang/String;
    new-instance v0, Lcom/box/boxjavalibv2/requests/CopyItemRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {v12}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->copyFileRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v4

    invoke-virtual {v4, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 44
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CopyItemRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v6

    .line 45
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, p1}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc9

    sget-object v9, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v4, p0

    move-object v5, v0

    .line 44
    invoke-virtual/range {v4 .. v9}, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 47
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    .line 48
    .local v10, "entity":Lorg/apache/http/HttpEntity;
    instance-of v1, v10, Lorg/apache/http/entity/StringEntity;

    invoke-static {v1}, Lorg/junit/Assert;->assertTrue(Z)V

    .line 49
    invoke-static {v12}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->copyFileRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    invoke-virtual {p0, v1, v10}, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 51
    return-void
.end method


# virtual methods
.method public testFileRequestWellFormed()V
    .locals 1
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
    .line 34
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 35
    return-void
.end method

.method public testFolderRequestWellFormed()V
    .locals 1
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
    .line 29
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/requests/CopyItemRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 30
    return-void
.end method

.method public uriTest()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 23
    const-string v0, "/files/123/copy"

    const-string v1, "123"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/junit/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    const-string v0, "/folders/1234/copy"

    const-string v1, "1234"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/CopyItemRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/junit/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    return-void
.end method
