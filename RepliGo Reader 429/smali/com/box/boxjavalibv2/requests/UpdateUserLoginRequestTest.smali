.class public Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UpdateUserLoginRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 10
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
    const-string v9, "testuserid"

    .line 30
    .local v9, "userId":Ljava/lang/String;
    const-string v8, "testnewlogin"

    .line 31
    .local v8, "newLogin":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 32
    invoke-static {v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->updateUserPrimaryLoginRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v3

    .line 31
    invoke-direct {v1, v0, v2, v9, v3}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 34
    .local v1, "request":Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 35
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 34
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 37
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v6

    .line 38
    .local v6, "entity":Lorg/apache/http/HttpEntity;
    instance-of v0, v6, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 40
    new-instance v7, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v7}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 41
    .local v7, "mEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v0, "login"

    invoke-virtual {v7, v0, v8}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    invoke-virtual {p0, v7, v6}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 43
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 24
    const-string v0, "/users/123"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    return-void
.end method
