.class public Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "CreateSharedLinkRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method

.method private testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V
    .locals 16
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
    .line 46
    const-string v4, "testid123"

    .line 47
    .local v4, "id":Ljava/lang/String;
    new-instance v13, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    const/4 v2, 0x1

    invoke-direct {v13, v2}, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;-><init>(Z)V

    .line 48
    .local v13, "permissions":Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
    const-string v11, "collaborators"

    .line 49
    .local v11, "access":Ljava/lang/String;
    new-instance v15, Ljava/util/Date;

    invoke-direct {v15}, Ljava/util/Date;-><init>()V

    .line 51
    .local v15, "unsharedAt":Ljava/util/Date;
    new-instance v1, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->createSharedLinkRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v5

    .line 52
    invoke-virtual {v5, v13}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v5

    invoke-virtual {v5, v15}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setUnshared_at(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v5

    move-object/from16 v6, p1

    .line 51
    invoke-direct/range {v1 .. v6}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 53
    .local v1, "request":Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v7

    .line 54
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-static {v4, v0}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xc8

    sget-object v10, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object/from16 v5, p0

    move-object v6, v1

    .line 53
    invoke-virtual/range {v5 .. v10}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 55
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v12

    .line 56
    .local v12, "entity":Lorg/apache/http/HttpEntity;
    instance-of v2, v12, Lorg/apache/http/entity/StringEntity;

    invoke-static {v2}, Lorg/junit/Assert;->assertTrue(Z)V

    .line 58
    invoke-static {v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->createSharedLinkRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v2

    .line 59
    invoke-virtual {v2, v15}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setUnshared_at(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v14

    .line 60
    .local v14, "sEntity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    invoke-virtual {v14}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-super {v0, v2, v12}, Lcom/box/boxjavalibv2/requests/RequestTestBase;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 61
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
    .line 36
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 37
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
    .line 41
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 42
    return-void
.end method

.method public testUri()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 30
    const-string v0, "/folders/123"

    const-string v1, "123"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/junit/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 31
    const-string v0, "/files/123"

    const-string v1, "123"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/CreateSharedLinkRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/junit/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    return-void
.end method
