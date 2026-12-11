.class public Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;
.super Ljava/lang/Object;
.source "ErrorResponseParserTest.java"


# instance fields
.field private boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

.field private entity:Lorg/apache/http/HttpEntity;

.field private error:Lcom/box/boxjavalibv2/dao/BoxServerError;

.field private inputStream:Ljava/io/InputStream;

.field private response:Lorg/apache/http/HttpResponse;

.field private final statusCode:I

.field private statusLine:Lorg/apache/http/StatusLine;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/16 v0, 0x193

    iput v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusCode:I

    .line 26
    return-void
.end method


# virtual methods
.method public setUp()V
    .locals 2
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 38
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxServerError;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    .line 39
    iget-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    const/16 v1, 0x193

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->setHttpStatusCode(Ljava/lang/Integer;)V

    .line 40
    const-class v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 41
    const-class v0, Lorg/apache/http/message/BasicHttpResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    .line 42
    const-class v0, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpEntity;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    .line 43
    const-class v0, Lorg/apache/http/StatusLine;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/StatusLine;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusLine:Lorg/apache/http/StatusLine;

    .line 44
    return-void
.end method

.method public testCanParseBoxServerError()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 48
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v0, v3}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    .local v0, "jsonParser":Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;
    new-array v3, v8, [Ljava/lang/Object;

    .line 49
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v7

    invoke-static {v3}, Lorg/easymock/EasyMock;->reset([Ljava/lang/Object;)V

    .line 50
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->inputStream:Ljava/io/InputStream;

    .line 51
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 52
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 53
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->inputStream:Ljava/io/InputStream;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 55
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 56
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusLine:Lorg/apache/http/StatusLine;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 57
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusLine:Lorg/apache/http/StatusLine;

    invoke-interface {v3}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    const/16 v4, 0x193

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    new-array v3, v9, [Ljava/lang/Object;

    .line 59
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusLine:Lorg/apache/http/StatusLine;

    aput-object v4, v3, v8

    invoke-static {v3}, Lorg/easymock/EasyMock;->replay([Ljava/lang/Object;)V

    .line 60
    new-instance v2, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;

    invoke-direct {v2, v0}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 61
    .local v2, "parser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v2, v3}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    .line 62
    .local v1, "object":Ljava/lang/Object;
    const-class v3, Lcom/box/boxjavalibv2/dao/BoxServerError;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 64
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    invoke-virtual {v3, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxServerError;

    .end local v1    # "object":Ljava/lang/Object;
    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    new-array v3, v9, [Ljava/lang/Object;

    .line 65
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParserTest;->statusLine:Lorg/apache/http/StatusLine;

    aput-object v4, v3, v8

    invoke-static {v3}, Lorg/easymock/EasyMock;->verify([Ljava/lang/Object;)V

    .line 66
    return-void
.end method
