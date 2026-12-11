.class public Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuthTest;
.super Ljava/lang/Object;
.source "DefaultUsernamePasswordAuthTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testSetAuth()V
    .locals 13
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 21
    :try_start_0
    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    const-string v3, "/uri"

    sget-object v4, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    .line 22
    const/4 v5, 0x0

    .line 21
    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 23
    .local v0, "request":Lcom/box/restclientv2/requests/DefaultBoxRequest;
    const-string v12, "testusername"

    .line 24
    .local v12, "userName":Ljava/lang/String;
    const-string v8, "testpassword"

    .line 26
    .local v8, "password":Ljava/lang/String;
    new-instance v6, Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuth;

    invoke-direct {v6, v12, v8}, Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuth;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .local v6, "auth":Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuth;
    invoke-virtual {v6, v0}, Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuth;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 28
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v10

    .line 29
    .local v10, "queryParams":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "login"

    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v12, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-string v1, "password"

    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v8, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    .line 33
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v11

    .line 34
    .local v11, "rawRequest":Lorg/apache/http/client/methods/HttpRequestBase;
    invoke-virtual {v11}, Lorg/apache/http/client/methods/HttpRequestBase;->getURI()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v9

    .line 35
    .local v9, "query":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "login="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "password="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    .end local v0    # "request":Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .end local v6    # "auth":Lcom/box/restclientv2/authorization/DefaultUsernamePasswordAuth;
    .end local v8    # "password":Ljava/lang/String;
    .end local v9    # "query":Ljava/lang/String;
    .end local v10    # "queryParams":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v11    # "rawRequest":Lorg/apache/http/client/methods/HttpRequestBase;
    .end local v12    # "userName":Ljava/lang/String;
    :goto_0
    return-void

    .line 38
    :catch_0
    move-exception v7

    .line 39
    .local v7, "e":Ljava/lang/Exception;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_0
.end method
