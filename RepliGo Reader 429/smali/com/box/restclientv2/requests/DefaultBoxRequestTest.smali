.class public Lcom/box/restclientv2/requests/DefaultBoxRequestTest;
.super Ljava/lang/Object;
.source "DefaultBoxRequestTest.java"


# instance fields
.field private config:Lcom/box/restclientv2/interfaces/IBoxConfig;

.field private host:Ljava/lang/String;

.field private requestEntity:Lorg/apache/http/HttpEntity;

.field private restMethod:Lcom/box/restclientv2/RestMethod;

.field private scheme:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ConstructHttpUriRequestTest()V
    .locals 8
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 73
    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v2, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    .line 75
    .local v2, "parser":Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;
    :try_start_0
    const-class v7, Lorg/apache/http/client/methods/HttpGet;

    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    sget-object v4, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v7, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    const-class v7, Lorg/apache/http/client/methods/HttpPut;

    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    sget-object v4, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v7, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    const-class v7, Lorg/apache/http/client/methods/HttpPost;

    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    sget-object v4, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v7, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    const-class v7, Lorg/apache/http/client/methods/HttpDelete;

    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    sget-object v4, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v7, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    :goto_0
    return-void

    .line 80
    :catch_0
    move-exception v6

    .line 81
    .local v6, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-virtual {v6}, Lcom/box/restclientv2/exceptions/BoxRestException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljunit/framework/Assert;->fail(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public prepareRequestTest()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 53
    :try_start_0
    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->restMethod:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 54
    .local v0, "request":Lcom/box/restclientv2/requests/DefaultBoxRequest;
    const-string v1, "a"

    const-string v2, "b"

    invoke-virtual {v0, v1, v2}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->requestEntity:Lorg/apache/http/HttpEntity;

    invoke-virtual {v0, v1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 56
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    .line 57
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v7

    .line 58
    .local v7, "rawRequest":Lorg/apache/http/client/methods/HttpRequestBase;
    const-class v1, Lorg/apache/http/client/methods/HttpPost;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 59
    invoke-virtual {v7}, Lorg/apache/http/client/methods/HttpRequestBase;->getURI()Ljava/net/URI;

    move-result-object v8

    .line 60
    .local v8, "url":Ljava/net/URI;
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->scheme:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->host:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v8}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v1

    const-string v2, "a=b"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 64
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->requestEntity:Lorg/apache/http/HttpEntity;

    check-cast v7, Lorg/apache/http/client/methods/HttpPost;

    .end local v7    # "rawRequest":Lorg/apache/http/client/methods/HttpRequestBase;
    invoke-virtual {v7}, Lorg/apache/http/client/methods/HttpPost;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .end local v0    # "request":Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .end local v8    # "url":Ljava/net/URI;
    :goto_0
    return-void

    .line 66
    :catch_0
    move-exception v6

    .line 67
    .local v6, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_0
.end method

.method public setup()V
    .locals 3
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 37
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 38
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v1}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->host:Ljava/lang/String;

    .line 39
    iget-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->config:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v1}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlScheme()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->scheme:Ljava/lang/String;

    .line 40
    const-string v1, "/uri"

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->uri:Ljava/lang/String;

    .line 41
    sget-object v1, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->restMethod:Lcom/box/restclientv2/RestMethod;

    .line 43
    :try_start_0
    new-instance v1, Lorg/apache/http/entity/StringEntity;

    const-string v2, "str"

    invoke-direct {v1, v2}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequestTest;->requestEntity:Lorg/apache/http/HttpEntity;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    :goto_0
    return-void

    .line 45
    :catch_0
    move-exception v0

    .line 46
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_0
.end method
