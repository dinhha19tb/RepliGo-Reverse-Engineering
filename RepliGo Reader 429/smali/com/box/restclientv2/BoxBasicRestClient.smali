.class public Lcom/box/restclientv2/BoxBasicRestClient;
.super Ljava/lang/Object;
.source "BoxBasicRestClient.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxRESTClient;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method


# virtual methods
.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 5
    .param p1, "boxRequest"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 32
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpUriRequest;

    move-result-object v2

    .line 36
    .local v2, "httpRequest":Lorg/apache/http/client/methods/HttpUriRequest;
    :try_start_0
    invoke-virtual {p0}, Lcom/box/restclientv2/BoxBasicRestClient;->getRawHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v4

    invoke-interface {v4, v2}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    .line 41
    .local v3, "response":Lorg/apache/http/HttpResponse;
    new-instance v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-direct {v0, v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;-><init>(Lorg/apache/http/HttpResponse;)V

    .line 42
    .local v0, "boxResponse":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->getExpectedResponseCode()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->setExpectedResponseCode(I)V

    .line 43
    return-object v0

    .line 38
    .end local v0    # "boxResponse":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    .end local v3    # "response":Lorg/apache/http/HttpResponse;
    :catch_0
    move-exception v1

    .line 39
    .local v1, "e":Ljava/lang/Exception;
    new-instance v4, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v4, v1}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v4
.end method

.method public getRawHttpClient()Lorg/apache/http/client/HttpClient;
    .locals 1

    .prologue
    .line 21
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    return-object v0
.end method
