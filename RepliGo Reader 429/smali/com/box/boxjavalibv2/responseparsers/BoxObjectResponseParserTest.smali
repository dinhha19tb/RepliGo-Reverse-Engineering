.class public Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;
.super Ljava/lang/Object;
.source "BoxObjectResponseParserTest.java"


# instance fields
.field private boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

.field private entity:Lorg/apache/http/HttpEntity;

.field private file:Lcom/box/boxjavalibv2/dao/BoxFile;

.field private inputStream:Ljava/io/InputStream;

.field private response:Lorg/apache/http/HttpResponse;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setUp()V
    .locals 1
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 35
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/dao/BoxFile;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->file:Lcom/box/boxjavalibv2/dao/BoxFile;

    .line 36
    const-class v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 37
    const-class v0, Lorg/apache/http/message/BasicHttpResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    .line 38
    const-class v0, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpEntity;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    .line 39
    return-void
.end method

.method public testCanParseBoxObject()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 43
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    .local v0, "hub":Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;
    new-array v3, v9, [Ljava/lang/Object;

    .line 44
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v8

    invoke-static {v3}, Lorg/easymock/EasyMock;->reset([Ljava/lang/Object;)V

    .line 45
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->file:Lcom/box/boxjavalibv2/dao/BoxFile;

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v5, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v4, v5}, Lcom/box/boxjavalibv2/dao/BoxFile;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->inputStream:Ljava/io/InputStream;

    .line 46
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 47
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 48
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->inputStream:Ljava/io/InputStream;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    new-array v3, v9, [Ljava/lang/Object;

    .line 49
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v8

    invoke-static {v3}, Lorg/easymock/EasyMock;->replay([Ljava/lang/Object;)V

    .line 50
    new-instance v2, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;

    const-class v3, Lcom/box/boxjavalibv2/dao/BoxFile;

    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v4, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-direct {v2, v3, v4}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;-><init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 51
    .local v2, "parser":Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v2, v3}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    .line 52
    .local v1, "object":Ljava/lang/Object;
    const-class v3, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->file:Lcom/box/boxjavalibv2/dao/BoxFile;

    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v4, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v3, v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxFile;

    .end local v1    # "object":Ljava/lang/Object;
    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v4, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v1, v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    new-array v3, v9, [Ljava/lang/Object;

    .line 54
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v8

    invoke-static {v3}, Lorg/easymock/EasyMock;->verify([Ljava/lang/Object;)V

    .line 56
    return-void
.end method
