.class Lcom/microsoft/live/DownloadRequest;
.super Lcom/microsoft/live/ApiRequest;
.source "DownloadRequest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/microsoft/live/ApiRequest",
        "<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field public static final METHOD:Ljava/lang/String; = "GET"


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V
    .locals 7
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "path"    # Ljava/lang/String;

    .prologue
    .line 20
    .line 22
    sget-object v3, Lcom/microsoft/live/InputStreamResponseHandler;->INSTANCE:Lcom/microsoft/live/InputStreamResponseHandler;

    .line 24
    sget-object v5, Lcom/microsoft/live/ApiRequest$ResponseCodes;->UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$ResponseCodes;

    .line 25
    sget-object v6, Lcom/microsoft/live/ApiRequest$Redirects;->UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$Redirects;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/ApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V

    .line 26
    return-void
.end method


# virtual methods
.method protected createHttpRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 35
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    iget-object v1, p0, Lcom/microsoft/live/DownloadRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 30
    const-string v0, "GET"

    return-object v0
.end method
