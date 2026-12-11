.class public Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;
.super Ljava/lang/Object;
.source "DefaultBoxJSONResponseParserTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;
    }
.end annotation


# instance fields
.field private boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

.field private entity:Lorg/apache/http/HttpEntity;

.field private final fieldA:Ljava/lang/String;

.field private final fieldB:Ljava/lang/String;

.field private inputStream:Ljava/io/InputStream;

.field private response:Lorg/apache/http/HttpResponse;

.field private testObject:Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-string v0, "fa"

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->fieldA:Ljava/lang/String;

    .line 25
    const-string v0, "fb"

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->fieldB:Ljava/lang/String;

    .line 21
    return-void
.end method


# virtual methods
.method public setUp()V
    .locals 3
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 34
    new-instance v0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    const-string v1, "fa"

    const-string v2, "fb"

    invoke-direct {v0, v1, v2}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->testObject:Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    .line 35
    const-class v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 36
    const-class v0, Lorg/apache/http/message/BasicHttpResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpResponse;

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    .line 37
    const-class v0, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpEntity;

    iput-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    .line 38
    return-void
.end method

.method public testParse()V
    .locals 8
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 42
    const/4 v5, 0x3

    :try_start_0
    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    .line 43
    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v7, v5, v6

    const/4 v6, 0x2

    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v7, v5, v6

    invoke-static {v5}, Lorg/easymock/EasyMock;->reset([Ljava/lang/Object;)V

    .line 44
    new-instance v5, Ljava/io/ByteArrayInputStream;

    iget-object v6, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->testObject:Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    invoke-virtual {v6}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v5, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->inputStream:Ljava/io/InputStream;

    .line 45
    iget-object v5, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v5}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v5

    invoke-static {v5}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v5

    iget-object v6, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v5, v6}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 46
    iget-object v5, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v5}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v5

    invoke-static {v5}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v5

    iget-object v6, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v5, v6}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 47
    iget-object v5, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v5}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v5

    iget-object v6, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->inputStream:Ljava/io/InputStream;

    invoke-interface {v5, v6}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    .line 48
    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v7, v5, v6

    const/4 v6, 0x2

    iget-object v7, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v7, v5, v6

    invoke-static {v5}, Lorg/easymock/EasyMock;->replay([Ljava/lang/Object;)V

    .line 49
    new-instance v3, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;

    const-class v5, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    new-instance v6, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v7, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v7}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v6, v7}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-direct {v3, v5, v6}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;-><init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 50
    .local v3, "parser":Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
    iget-object v5, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3, v5}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v2

    .line 51
    .local v2, "object":Ljava/lang/Object;
    const-class v5, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v5, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    move-object v0, v2

    check-cast v0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;

    move-object v4, v0

    .line 53
    .local v4, "tObject":Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;
    const-string v5, "fa"

    invoke-virtual {v4}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->getFieldAWithAnnotation()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v5, "fb"

    invoke-virtual {v4}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->getFieldB()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    .end local v2    # "object":Ljava/lang/Object;
    .end local v3    # "parser":Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
    .end local v4    # "tObject":Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;
    :goto_0
    return-void

    .line 56
    :catch_0
    move-exception v1

    .line 57
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_0
.end method
