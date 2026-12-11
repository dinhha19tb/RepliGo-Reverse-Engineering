.class public Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
.super Ljava/lang/Object;
.source "DefaultBoxJSONResponseParser.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxResponseParser;


# instance fields
.field private final mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

.field private final objectClass:Ljava/lang/Class;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 0
    .param p1, "objectClass"    # Ljava/lang/Class;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->objectClass:Ljava/lang/Class;

    .line 36
    iput-object p2, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .line 37
    return-void
.end method

.method private parseInputStream(Ljava/io/InputStream;)Ljava/lang/Object;
    .locals 2
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 88
    iget-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    iget-object v1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->objectClass:Ljava/lang/Class;

    invoke-interface {v0, p1, v1}, Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;->parseIntoBoxObjectQuietly(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getObjectClass()Ljava/lang/Class;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->objectClass:Ljava/lang/Class;

    return-object v0
.end method

.method public parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;
    .locals 6
    .param p1, "response"    # Lcom/box/restclientv2/interfaces/IBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 56
    instance-of v3, p1, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    if-nez v3, :cond_0

    .line 57
    new-instance v3, Lcom/box/restclientv2/exceptions/BoxRestException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "class mismatch, expected:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v5, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";current:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 59
    :cond_0
    check-cast p1, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .end local p1    # "response":Lcom/box/restclientv2/interfaces/IBoxResponse;
    invoke-virtual {p1}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v1

    .line 61
    .local v1, "httpResponse":Lorg/apache/http/HttpResponse;
    const/4 v2, 0x0

    .line 63
    .local v2, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    .line 64
    if-nez v2, :cond_1

    .line 75
    invoke-static {v2}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 65
    const/4 v3, 0x0

    .line 68
    :goto_0
    return-object v3

    :cond_1
    :try_start_1
    invoke-direct {p0, v2}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;->parseInputStream(Ljava/io/InputStream;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v3

    .line 75
    invoke-static {v2}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    goto :goto_0

    .line 71
    :catch_0
    move-exception v0

    .line 72
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    new-instance v3, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 74
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v3

    .line 75
    invoke-static {v2}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 76
    throw v3
.end method
