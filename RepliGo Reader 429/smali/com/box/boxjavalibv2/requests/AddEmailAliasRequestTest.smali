.class public Lcom/box/boxjavalibv2/requests/AddEmailAliasRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "AddEmailAliasRequestTest.java"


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
    const-string v6, "testeamail@box.com"

    .line 32
    .local v6, "email":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/AddEmailAliasRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/AddEmailAliasRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {v6}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->addEmailAliasRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v3

    invoke-direct {v1, v0, v2, v9, v3}, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 34
    .local v1, "request":Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 35
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc9

    sget-object v5, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 34
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/AddEmailAliasRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 36
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v7

    .line 37
    .local v7, "entity":Lorg/apache/http/HttpEntity;
    instance-of v0, v7, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 38
    new-instance v8, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v8}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 39
    .local v8, "mEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v0, "email"

    invoke-virtual {v8, v0, v6}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    invoke-virtual {p0, v8, v7}, Lcom/box/boxjavalibv2/requests/AddEmailAliasRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 42
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 24
    const-string v0, "/users/123/email_aliases"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    return-void
.end method
