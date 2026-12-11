.class public Lcom/box/restclientv2/responses/DefaultBoxResponse;
.super Ljava/lang/Object;
.source "DefaultBoxResponse.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxResponse;


# instance fields
.field private expectedResponseCode:I

.field private final httpResponse:Lorg/apache/http/HttpResponse;


# direct methods
.method public constructor <init>(Lorg/apache/http/HttpResponse;)V
    .locals 0
    .param p1, "httpResponse"    # Lorg/apache/http/HttpResponse;

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/box/restclientv2/responses/DefaultBoxResponse;->httpResponse:Lorg/apache/http/HttpResponse;

    .line 27
    return-void
.end method


# virtual methods
.method public getExpectedResponseCode()I
    .locals 1

    .prologue
    .line 74
    iget v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponse;->expectedResponseCode:I

    return v0
.end method

.method public getHttpResponse()Lorg/apache/http/HttpResponse;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponse;->httpResponse:Lorg/apache/http/HttpResponse;

    return-object v0
.end method

.method public getResponseStatusCode()I
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/box/restclientv2/responses/DefaultBoxResponse;->httpResponse:Lorg/apache/http/HttpResponse;

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    return v0
.end method

.method public parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;
    .locals 2
    .param p1, "responseParser"    # Lcom/box/restclientv2/interfaces/IBoxResponseParser;
    .param p2, "errorParser"    # Lcom/box/restclientv2/interfaces/IBoxResponseParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 49
    invoke-virtual {p0}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    .line 50
    .local v0, "statusCode":I
    invoke-virtual {p0}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getExpectedResponseCode()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 51
    invoke-interface {p2, p0}, Lcom/box/restclientv2/interfaces/IBoxResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    .line 54
    :goto_0
    return-object v1

    :cond_0
    invoke-interface {p1, p0}, Lcom/box/restclientv2/interfaces/IBoxResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0
.end method

.method public setExpectedResponseCode(I)V
    .locals 0
    .param p1, "code"    # I

    .prologue
    .line 65
    iput p1, p0, Lcom/box/restclientv2/responses/DefaultBoxResponse;->expectedResponseCode:I

    .line 66
    return-void
.end method
