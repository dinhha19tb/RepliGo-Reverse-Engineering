.class public Lcom/box/boxjavalibv2/requests/RequestTestBase;
.super Ljava/lang/Object;
.source "RequestTestBase.java"


# static fields
.field protected static final CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

.field protected static final JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

.field protected static final SCHEME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 24
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    sput-object v0, Lcom/box/boxjavalibv2/requests/RequestTestBase;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 25
    sget-object v0, Lcom/box/boxjavalibv2/requests/RequestTestBase;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlScheme()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/box/boxjavalibv2/requests/RequestTestBase;->SCHEME:Ljava/lang/String;

    .line 26
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v1, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    sput-object v0, Lcom/box/boxjavalibv2/requests/RequestTestBase;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V
    .locals 2
    .param p1, "expected"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;
    .param p2, "current"    # Lorg/apache/http/HttpEntity;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 44
    sget-object v0, Lcom/box/boxjavalibv2/requests/RequestTestBase;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-interface {p1, v0}, Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/commons/io/IOUtils;->toString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    return-void
.end method

.method protected testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V
    .locals 3
    .param p1, "request"    # Lcom/box/restclientv2/requests/DefaultBoxRequest;
    .param p2, "expectedHost"    # Ljava/lang/String;
    .param p3, "expectedUriPath"    # Ljava/lang/String;
    .param p4, "expectedReturnCode"    # I
    .param p5, "expectedMethod"    # Lcom/box/restclientv2/RestMethod;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 31
    invoke-virtual {p1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    .line 33
    invoke-virtual {p1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getExpectedResponseCode()I

    move-result v1

    invoke-static {p4, v1}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 34
    invoke-virtual {p1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRestMethod()Lcom/box/restclientv2/RestMethod;

    move-result-object v1

    invoke-static {p5, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    invoke-virtual {p1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/http/client/methods/HttpRequestBase;->getURI()Ljava/net/URI;

    move-result-object v0

    .line 36
    .local v0, "uri":Ljava/net/URI;
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    sget-object v1, Lcom/box/boxjavalibv2/requests/RequestTestBase;->SCHEME:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    return-void
.end method
