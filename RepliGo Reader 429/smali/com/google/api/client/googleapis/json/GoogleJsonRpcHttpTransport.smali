.class public final Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;
.super Ljava/lang/Object;
.source "GoogleJsonRpcHttpTransport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;
    }
.end annotation


# static fields
.field private static final JSON_RPC_CONTENT_TYPE:Ljava/lang/String; = "application/json-rpc"


# instance fields
.field private final accept:Ljava/lang/String;

.field private final jsonFactory:Lcom/google/api/client/json/JsonFactory;

.field private final mimeType:Ljava/lang/String;

.field private final rpcServerUrl:Ljava/lang/String;

.field private final transport:Lcom/google/api/client/http/HttpTransport;


# direct methods
.method public constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;)V
    .locals 6
    .param p1, "httpTransport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "jsonFactory"    # Lcom/google/api/client/json/JsonFactory;

    .prologue
    .line 77
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/api/client/http/HttpTransport;

    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/api/client/json/JsonFactory;

    sget-object v0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->DEFAULT_SERVER_URL:Lcom/google/api/client/http/GenericUrl;

    invoke-virtual {v0}, Lcom/google/api/client/http/GenericUrl;->build()Ljava/lang/String;

    move-result-object v3

    const-string v4, "application/json-rpc"

    const-string v5, "application/json-rpc"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    return-void
.end method

.method protected constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "httpTransport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "jsonFactory"    # Lcom/google/api/client/json/JsonFactory;
    .param p3, "rpcServerUrl"    # Ljava/lang/String;
    .param p4, "mimeType"    # Ljava/lang/String;
    .param p5, "accept"    # Ljava/lang/String;

    .prologue
    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->transport:Lcom/google/api/client/http/HttpTransport;

    .line 95
    iput-object p2, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    .line 96
    iput-object p3, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->rpcServerUrl:Ljava/lang/String;

    .line 97
    iput-object p4, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->mimeType:Ljava/lang/String;

    .line 98
    iput-object p5, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->accept:Ljava/lang/String;

    .line 99
    return-void
.end method

.method private internalExecute(Ljava/lang/Object;)Lcom/google/api/client/http/HttpRequest;
    .locals 5
    .param p1, "data"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 316
    new-instance v0, Lcom/google/api/client/http/json/JsonHttpContent;

    iget-object v2, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    invoke-direct {v0, v2, p1}, Lcom/google/api/client/http/json/JsonHttpContent;-><init>(Lcom/google/api/client/json/JsonFactory;Ljava/lang/Object;)V

    .line 317
    .local v0, "content":Lcom/google/api/client/http/json/JsonHttpContent;
    new-instance v2, Lcom/google/api/client/http/HttpMediaType;

    iget-object v3, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->mimeType:Ljava/lang/String;

    invoke-direct {v2, v3}, Lcom/google/api/client/http/HttpMediaType;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/google/api/client/http/json/JsonHttpContent;->setMediaType(Lcom/google/api/client/http/HttpMediaType;)Lcom/google/api/client/http/json/JsonHttpContent;

    .line 319
    iget-object v2, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->transport:Lcom/google/api/client/http/HttpTransport;

    invoke-virtual {v2}, Lcom/google/api/client/http/HttpTransport;->createRequestFactory()Lcom/google/api/client/http/HttpRequestFactory;

    move-result-object v2

    new-instance v3, Lcom/google/api/client/http/GenericUrl;

    iget-object v4, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->rpcServerUrl:Ljava/lang/String;

    invoke-direct {v3, v4}, Lcom/google/api/client/http/GenericUrl;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v0}, Lcom/google/api/client/http/HttpRequestFactory;->buildPostRequest(Lcom/google/api/client/http/GenericUrl;Lcom/google/api/client/http/HttpContent;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v1

    .line 321
    .local v1, "httpRequest":Lcom/google/api/client/http/HttpRequest;
    invoke-virtual {v1}, Lcom/google/api/client/http/HttpRequest;->getHeaders()Lcom/google/api/client/http/HttpHeaders;

    move-result-object v2

    iget-object v3, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->accept:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/google/api/client/http/HttpHeaders;->setAccept(Ljava/lang/String;)V

    .line 322
    return-object v1
.end method


# virtual methods
.method public buildPostRequest(Lcom/google/api/client/json/rpc2/JsonRpcRequest;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "request"    # Lcom/google/api/client/json/rpc2/JsonRpcRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 295
    invoke-direct {p0, p1}, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->internalExecute(Ljava/lang/Object;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public buildPostRequest(Ljava/util/List;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/client/json/rpc2/JsonRpcRequest;",
            ">;)",
            "Lcom/google/api/client/http/HttpRequest;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 312
    .local p1, "requests":Ljava/util/List;, "Ljava/util/List<Lcom/google/api/client/json/rpc2/JsonRpcRequest;>;"
    invoke-direct {p0, p1}, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->internalExecute(Ljava/lang/Object;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public final getAccept()Ljava/lang/String;
    .locals 1

    .prologue
    .line 143
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->accept:Ljava/lang/String;

    return-object v0
.end method

.method public final getHttpTransport()Lcom/google/api/client/http/HttpTransport;
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->transport:Lcom/google/api/client/http/HttpTransport;

    return-object v0
.end method

.method public final getJsonFactory()Lcom/google/api/client/json/JsonFactory;
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    return-object v0
.end method

.method public final getMimeType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 134
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public final getRpcServerUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;->rpcServerUrl:Ljava/lang/String;

    return-object v0
.end method
