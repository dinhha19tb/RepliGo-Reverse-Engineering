.class Lcom/microsoft/live/PostRequest;
.super Lcom/microsoft/live/EntityEnclosingApiRequest;
.source "PostRequest.java"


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
.field public static final METHOD:Ljava/lang/String; = "POST"


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V
    .locals 6
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "entity"    # Lorg/apache/http/HttpEntity;

    .prologue
    .line 34
    sget-object v3, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/microsoft/live/EntityEnclosingApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    .line 35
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
    .line 50
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    iget-object v1, p0, Lcom/microsoft/live/PostRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 52
    .local v0, "request":Lorg/apache/http/client/methods/HttpPost;
    iget-object v1, p0, Lcom/microsoft/live/PostRequest;->entity:Lorg/apache/http/HttpEntity;

    invoke-virtual {v0, v1}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 54
    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 40
    const-string v0, "POST"

    return-object v0
.end method
