.class Lcom/microsoft/live/DeleteRequest;
.super Lcom/microsoft/live/ApiRequest;
.source "DeleteRequest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/microsoft/live/ApiRequest",
        "<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final METHOD:Ljava/lang/String; = "DELETE"


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V
    .locals 1
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "path"    # Ljava/lang/String;

    .prologue
    .line 29
    sget-object v0, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/microsoft/live/ApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;)V

    .line 30
    return-void
.end method


# virtual methods
.method protected createHttpRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 2

    .prologue
    .line 45
    new-instance v0, Lorg/apache/http/client/methods/HttpDelete;

    iget-object v1, p0, Lcom/microsoft/live/DeleteRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpDelete;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 35
    const-string v0, "DELETE"

    return-object v0
.end method
