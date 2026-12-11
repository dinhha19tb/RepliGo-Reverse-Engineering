.class public Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
.super Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
.source "ErrorResponseParser.java"


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 1
    .param p1, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 19
    const-class v0, Lcom/box/boxjavalibv2/dao/BoxServerError;

    invoke-direct {p0, v0, p1}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;-><init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 20
    return-void
.end method

.method private isErrorResponse(I)Z
    .locals 1
    .param p1, "statusCode"    # I

    .prologue
    .line 41
    const/16 v0, 0x190

    if-lt p1, v0, :cond_0

    const/16 v0, 0x258

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;
    .locals 5
    .param p1, "response"    # Lcom/box/restclientv2/interfaces/IBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 24
    instance-of v2, p1, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    if-nez v2, :cond_0

    .line 25
    new-instance v2, Lcom/box/restclientv2/exceptions/BoxRestException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "class mismatch, expected:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v4, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ";current:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_0
    move-object v2, p1

    .line 28
    check-cast v2, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v2

    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    invoke-interface {v2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v1

    .line 29
    .local v1, "statusCode":I
    const/4 v0, 0x0

    .line 30
    .local v0, "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    invoke-direct {p0, v1}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;->isErrorResponse(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 31
    invoke-super {p0, p1}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxServerError;

    .line 36
    .restart local v0    # "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/box/boxjavalibv2/dao/BoxServerError;->setHttpStatusCode(Ljava/lang/Integer;)V

    .line 37
    return-object v0

    .line 34
    :cond_1
    new-instance v0, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;

    .end local v0    # "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;-><init>(I)V

    .restart local v0    # "error":Lcom/box/boxjavalibv2/dao/BoxServerError;
    goto :goto_0
.end method
