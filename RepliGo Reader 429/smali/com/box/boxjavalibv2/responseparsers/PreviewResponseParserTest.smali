.class public Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;
.super Ljava/lang/Object;
.source "PreviewResponseParserTest.java"


# static fields
.field private static final LINK_NAME:Ljava/lang/String; = "Link"

.field private static final LINK_VALUE:Ljava/lang/String; = "<https://api.box.com/2.0/files/5000369410/preview.png?page=%d>; rel=\"first\", <https://api.box.com/2.0/files/5000369410/preview.png?page=%d>; rel=\"last\""

.field private static final PREVIEW_MOCK_CONTENT:Ljava/lang/String; = "arbitrary string"

.field private static final firstPage:I = 0x1

.field private static final lastPage:I = 0x2


# instance fields
.field private boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

.field private entity:Lorg/apache/http/HttpEntity;

.field private header:Lorg/apache/http/Header;

.field private inputStream:Ljava/io/InputStream;

.field private preview:Lcom/box/boxjavalibv2/dao/BoxPreview;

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
    .locals 8
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    .line 42
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxPreview;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/dao/BoxPreview;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->preview:Lcom/box/boxjavalibv2/dao/BoxPreview;

    .line 43
    iget-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->preview:Lcom/box/boxjavalibv2/dao/BoxPreview;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/dao/BoxPreview;->setFirstPage(Ljava/lang/Integer;)V

    .line 44
    iget-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->preview:Lcom/box/boxjavalibv2/dao/BoxPreview;

    invoke-virtual {v0, v7}, Lcom/box/boxjavalibv2/dao/BoxPreview;->setLastPage(I)V

    .line 45
    const-class v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 46
    const-class v0, Lorg/apache/http/message/BasicHttpResponse;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpResponse;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    .line 47
    const-class v0, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Lorg/easymock/EasyMock;->createMock(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/HttpEntity;

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    .line 48
    new-instance v0, Lorg/apache/http/message/BasicHeader;

    const-string v1, "Link"

    const-string v2, "<https://api.box.com/2.0/files/5000369410/preview.png?page=%d>; rel=\"first\", <https://api.box.com/2.0/files/5000369410/preview.png?page=%d>; rel=\"last\""

    new-array v3, v7, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->header:Lorg/apache/http/Header;

    .line 49
    return-void
.end method

.method public testCanParsePreview()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x0

    const/4 v6, 0x2

    const/4 v5, 0x1

    .line 73
    new-array v3, v8, [Ljava/lang/Object;

    .line 53
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v6

    invoke-static {v3}, Lorg/easymock/EasyMock;->reset([Ljava/lang/Object;)V

    .line 54
    new-instance v3, Ljava/io/ByteArrayInputStream;

    const-string v4, "arbitrary string"

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->inputStream:Ljava/io/InputStream;

    .line 55
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 56
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 57
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->inputStream:Ljava/io/InputStream;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 59
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    .line 60
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    const-string v4, "Link"

    invoke-interface {v3, v4}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v3

    invoke-static {v3}, Lorg/easymock/EasyMock;->expect(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    move-result-object v3

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->header:Lorg/apache/http/Header;

    invoke-interface {v3, v4}, Lorg/easymock/IExpectationSetters;->andReturn(Ljava/lang/Object;)Lorg/easymock/IExpectationSetters;

    new-array v3, v8, [Ljava/lang/Object;

    .line 62
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v6

    invoke-static {v3}, Lorg/easymock/EasyMock;->replay([Ljava/lang/Object;)V

    .line 63
    new-instance v2, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;

    invoke-direct {v2}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;-><init>()V

    .line 64
    .local v2, "parser":Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;
    iget-object v3, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v2, v3}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Lcom/box/boxjavalibv2/dao/BoxPreview;

    move-result-object v0

    .line 65
    .local v0, "object":Lcom/box/boxjavalibv2/dao/BoxPreview;
    const-class v3, Lcom/box/boxjavalibv2/dao/BoxPreview;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v1, v0

    .line 67
    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxPreview;

    .line 68
    .local v1, "parsed":Lcom/box/boxjavalibv2/dao/BoxPreview;
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxPreview;->getFirstPage()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v5, v3}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 69
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxPreview;->getLastPage()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v6, v3}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 70
    const-string v3, "arbitrary string"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxPreview;->getContent()Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/io/IOUtils;->toString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    new-array v3, v8, [Ljava/lang/Object;

    .line 71
    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->boxResponse:Lcom/box/restclientv2/responses/DefaultBoxResponse;

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->response:Lorg/apache/http/HttpResponse;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParserTest;->entity:Lorg/apache/http/HttpEntity;

    aput-object v4, v3, v6

    invoke-static {v3}, Lorg/easymock/EasyMock;->verify([Ljava/lang/Object;)V

    return-void
.end method
