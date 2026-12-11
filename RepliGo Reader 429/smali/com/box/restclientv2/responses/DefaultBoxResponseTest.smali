.class public Lcom/box/restclientv2/responses/DefaultBoxResponseTest;
.super Ljava/lang/Object;
.source "DefaultBoxResponseTest.java"


# instance fields
.field private errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

.field private final parsedErrorObject:Ljava/lang/Object;

.field private final parsedObject:Ljava/lang/Object;

.field private parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

.field private rawResponse:Lorg/apache/http/HttpResponse;

.field private response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

.field statusCode:I

.field private statusLine:Lorg/apache/http/StatusLine;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/16 v0, 0xc8

    iput v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusCode:I

    .line 26
    new-instance v0, Ljava/lang/String;

    const-string v1, "pass"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedObject:Ljava/lang/Object;

    .line 27
    new-instance v0, Ljava/lang/String;

    const-string v1, "error"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedErrorObject:Ljava/lang/Object;

    .line 17
    return-void
.end method

.method private parseResponseTest(Z)V
    .locals 8
    .param p1, "isExpectedResponse"    # Z

    .prologue
    const/4 v2, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 63
    new-array v2, v2, [Ljava/lang/Object;

    .line 48
    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->rawResponse:Lorg/apache/http/HttpResponse;

    aput-object v3, v2, v6

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusLine:Lorg/apache/http/StatusLine;

    aput-object v3, v2, v7

    invoke-static {v2}, Lorg/easymock/EasyMock;->reset([Ljava/lang/Object;)V

    .line 50
    :try_start_0
    new-instance v2, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->rawResponse:Lorg/apache/http/HttpResponse;

    invoke-direct {v2, v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;-><init>(Lorg/apache/http/HttpResponse;)V

    iput-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 51
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-interface {v2, v3}, Lcom/box/restclientv2/interfaces/IBoxResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v2

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedObject:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 52
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-interface {v2, v3}, Lcom/box/restclientv2/interfaces/IBoxResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v2

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedErrorObject:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 53
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->rawResponse:Lorg/apache/http/HttpResponse;

    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    invoke-static {v2}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v2

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusLine:Lorg/apache/http/StatusLine;

    invoke-interface {v2, v3}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 54
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusLine:Lorg/apache/http/StatusLine;

    invoke-interface {v2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v2

    iget v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusCode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 55
    iget-object v4, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->rawResponse:Lorg/apache/http/HttpResponse;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusLine:Lorg/apache/http/StatusLine;

    aput-object v4, v2, v3

    invoke-static {v2}, Lorg/easymock/EasyMock;->replay([Ljava/lang/Object;)V

    .line 56
    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    if-eqz p1, :cond_0

    iget v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusCode:I

    :goto_0
    invoke-virtual {v3, v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->setExpectedResponseCode(I)V

    .line 57
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->response:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iget-object v3, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    iget-object v4, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    invoke-virtual {v2, v3, v4}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;

    move-result-object v1

    .line 58
    .local v1, "x":Ljava/lang/Object;
    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedObject:Ljava/lang/Object;

    :goto_1
    invoke-static {v2, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 61
    .end local v1    # "x":Ljava/lang/Object;
    :goto_2
    return-void

    .line 56
    :cond_0
    const/16 v2, 0x1f4

    goto :goto_0

    .line 58
    .restart local v1    # "x":Ljava/lang/Object;
    :cond_1
    iget-object v2, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parsedErrorObject:Ljava/lang/Object;
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 60
    .end local v1    # "x":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 61
    .local v0, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-virtual {v0}, Lcom/box/restclientv2/exceptions/BoxRestException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljunit/framework/Assert;->fail(Ljava/lang/String;)V

    goto :goto_2
.end method


# virtual methods
.method public parseExpectedResponseTest()V
    .locals 1
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 39
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parseResponseTest(Z)V

    .line 40
    return-void
.end method

.method public parseUnexpectedResponseTest()V
    .locals 1
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 44
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parseResponseTest(Z)V

    .line 45
    return-void
.end method

.method public setup()V
    .locals 1
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 31
    const-class v0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->parser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    .line 32
    const-class v0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->errorParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    .line 33
    const-class v0, Lorg/apache/http/message/BasicHttpResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpResponse;

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->rawResponse:Lorg/apache/http/HttpResponse;

    .line 34
    const-class v0, Lorg/apache/http/StatusLine;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/StatusLine;

    iput-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponseTest;->statusLine:Lorg/apache/http/StatusLine;

    .line 35
    return-void
.end method
