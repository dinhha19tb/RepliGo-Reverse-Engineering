.class public Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;
.super Ljava/lang/Object;
.source "GoogleJsonRpcHttpTransport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field static final DEFAULT_SERVER_URL:Lcom/google/api/client/http/GenericUrl;


# instance fields
.field private accept:Ljava/lang/String;

.field private final httpTransport:Lcom/google/api/client/http/HttpTransport;

.field private final jsonFactory:Lcom/google/api/client/json/JsonFactory;

.field private mimeType:Ljava/lang/String;

.field private rpcServerUrl:Lcom/google/api/client/http/GenericUrl;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 158
    new-instance v0, Lcom/google/api/client/http/GenericUrl;

    const-string v1, "https://www.googleapis.com"

    invoke-direct {v0, v1}, Lcom/google/api/client/http/GenericUrl;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->DEFAULT_SERVER_URL:Lcom/google/api/client/http/GenericUrl;

    return-void
.end method

.method public constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;)V
    .locals 1
    .param p1, "httpTransport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "jsonFactory"    # Lcom/google/api/client/json/JsonFactory;

    .prologue
    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    sget-object v0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->DEFAULT_SERVER_URL:Lcom/google/api/client/http/GenericUrl;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->rpcServerUrl:Lcom/google/api/client/http/GenericUrl;

    .line 170
    const-string v0, "application/json-rpc"

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->mimeType:Ljava/lang/String;

    .line 173
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->mimeType:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->accept:Ljava/lang/String;

    .line 180
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/HttpTransport;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->httpTransport:Lcom/google/api/client/http/HttpTransport;

    .line 181
    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/json/JsonFactory;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    .line 182
    return-void
.end method


# virtual methods
.method protected build()Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;
    .locals 6

    .prologue
    .line 241
    new-instance v0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;

    iget-object v1, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->httpTransport:Lcom/google/api/client/http/HttpTransport;

    iget-object v2, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    iget-object v3, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->rpcServerUrl:Lcom/google/api/client/http/GenericUrl;

    invoke-virtual {v3}, Lcom/google/api/client/http/GenericUrl;->build()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->mimeType:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->accept:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getAccept()Ljava/lang/String;
    .locals 1

    .prologue
    .line 279
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->accept:Ljava/lang/String;

    return-object v0
.end method

.method public final getHttpTransport()Lcom/google/api/client/http/HttpTransport;
    .locals 1

    .prologue
    .line 249
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->httpTransport:Lcom/google/api/client/http/HttpTransport;

    return-object v0
.end method

.method public final getJsonFactory()Lcom/google/api/client/json/JsonFactory;
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    return-object v0
.end method

.method public final getMimeType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 272
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public final getRpcServerUrl()Lcom/google/api/client/http/GenericUrl;
    .locals 1

    .prologue
    .line 263
    iget-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->rpcServerUrl:Lcom/google/api/client/http/GenericUrl;

    return-object v0
.end method

.method protected setAccept(Ljava/lang/String;)Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;
    .locals 1
    .param p1, "accept"    # Ljava/lang/String;

    .prologue
    .line 228
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->accept:Ljava/lang/String;

    .line 229
    return-object p0
.end method

.method protected setMimeType(Ljava/lang/String;)Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;
    .locals 1
    .param p1, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 212
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->mimeType:Ljava/lang/String;

    .line 213
    return-object p0
.end method

.method protected setRpcServerUrl(Lcom/google/api/client/http/GenericUrl;)Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;
    .locals 1
    .param p1, "rpcServerUrl"    # Lcom/google/api/client/http/GenericUrl;

    .prologue
    .line 195
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/GenericUrl;

    iput-object v0, p0, Lcom/google/api/client/googleapis/json/GoogleJsonRpcHttpTransport$Builder;->rpcServerUrl:Lcom/google/api/client/http/GenericUrl;

    .line 196
    return-object p0
.end method
