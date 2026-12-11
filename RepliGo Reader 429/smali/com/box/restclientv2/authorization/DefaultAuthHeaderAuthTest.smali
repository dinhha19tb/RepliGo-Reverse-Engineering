.class public Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuthTest;
.super Ljava/lang/Object;
.source "DefaultAuthHeaderAuthTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testSetAuth()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 19
    new-instance v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;

    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    const-string v3, "fakeuri"

    sget-object v4, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    .line 20
    const/4 v5, 0x0

    .line 19
    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 21
    .local v0, "request":Lcom/box/restclientv2/requests/DefaultBoxRequest;
    const-string v10, "test token"

    .line 22
    .local v10, "token":Ljava/lang/String;
    const-string v6, "test api key"

    .line 23
    .local v6, "apiKey":Ljava/lang/String;
    const-string v8, "f9h30fhflzkhg84ghgzhgr534653"

    .line 24
    .local v8, "deviceId":Ljava/lang/String;
    const-string v9, "Galaxy Death Star"

    .line 25
    .local v9, "deviceName":Ljava/lang/String;
    new-instance v7, Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuth;

    invoke-direct {v7, v10, v6, v8, v9}, Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuth;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .local v7, "auth":Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuth;
    invoke-virtual {v7, v0}, Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuth;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 27
    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    .line 28
    invoke-virtual {v7}, Lcom/box/restclientv2/authorization/DefaultAuthHeaderAuth;->getAuthString()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v2

    const-string v3, "Authorization"

    invoke-virtual {v2, v3}, Lorg/apache/http/client/methods/HttpRequestBase;->getHeaders(Ljava/lang/String;)[Lorg/apache/http/Header;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-interface {v2}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-void
.end method
