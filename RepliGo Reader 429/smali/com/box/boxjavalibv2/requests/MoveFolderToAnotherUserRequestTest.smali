.class public Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "MoveFolderToAnotherUserRequestTest.java"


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
    .locals 13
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
    const-string v3, "testuserid"

    .line 29
    .local v3, "userId":Ljava/lang/String;
    const-string v4, "testfolderid"

    .line 30
    .local v4, "folderId":Ljava/lang/String;
    const/4 v12, 0x1

    .line 31
    .local v12, "notify":Z
    new-instance v0, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 32
    invoke-static {v4, v12}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->moveFolderToAnotherUserRequestObject(Ljava/lang/String;Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v5

    .line 31
    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 33
    .local v0, "request":Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v7

    .line 34
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v4}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xc8

    sget-object v10, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object v5, p0

    move-object v6, v0

    .line 33
    invoke-virtual/range {v5 .. v10}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 35
    invoke-static {v12}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v1

    const-string v5, "notify"

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v11

    .line 38
    .local v11, "entity":Lorg/apache/http/HttpEntity;
    instance-of v1, v11, Lorg/apache/http/entity/StringEntity;

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 39
    invoke-static {v4, v12}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->moveFolderToAnotherUserRequestObject(Ljava/lang/String;Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    invoke-virtual {p0, v1, v11}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 40
    return-void
.end method

.method public testUri()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 23
    const-string v0, "/users/123/folders/456"

    const-string v1, "123"

    const-string v2, "456"

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    return-void
.end method
