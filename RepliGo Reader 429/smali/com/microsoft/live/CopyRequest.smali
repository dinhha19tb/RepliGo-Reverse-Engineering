.class Lcom/microsoft/live/CopyRequest;
.super Lcom/microsoft/live/EntityEnclosingApiRequest;
.source "CopyRequest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/microsoft/live/EntityEnclosingApiRequest",
        "<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final METHOD:Ljava/lang/String; = "COPY"


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V
    .locals 6
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "entity"    # Lorg/apache/http/HttpEntity;

    .prologue
    .line 33
    sget-object v3, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/microsoft/live/EntityEnclosingApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    .line 34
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
    .line 49
    new-instance v0, Lcom/microsoft/live/HttpCopy;

    iget-object v1, p0, Lcom/microsoft/live/CopyRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/microsoft/live/HttpCopy;-><init>(Ljava/lang/String;)V

    .line 51
    .local v0, "request":Lcom/microsoft/live/HttpCopy;
    iget-object v1, p0, Lcom/microsoft/live/CopyRequest;->entity:Lorg/apache/http/HttpEntity;

    invoke-virtual {v0, v1}, Lcom/microsoft/live/HttpCopy;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 53
    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 39
    const-string v0, "COPY"

    return-object v0
.end method
