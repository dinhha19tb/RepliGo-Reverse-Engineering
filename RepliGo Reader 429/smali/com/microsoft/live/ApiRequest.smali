.class abstract Lcom/microsoft/live/ApiRequest;
.super Ljava/lang/Object;
.source "ApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/ApiRequest$Observer;,
        Lcom/microsoft/live/ApiRequest$Redirects;,
        Lcom/microsoft/live/ApiRequest$ResponseCodes;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResponseType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final LIVE_LIBRARY_HEADER:Lorg/apache/http/Header;

.field private static final SESSION_REFRESH_BUFFER_SECS:I = 0x1e

.field private static final SESSION_TOKEN_SEND_BUFFER_SECS:I = 0x3


# instance fields
.field private final client:Lorg/apache/http/client/HttpClient;

.field private final observers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/ApiRequest$Observer;",
            ">;"
        }
    .end annotation
.end field

.field private final path:Ljava/lang/String;

.field protected final pathUri:Landroid/net/Uri;

.field protected final requestUri:Lcom/microsoft/live/UriBuilder;

.field private final responseHandler:Lorg/apache/http/client/ResponseHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/http/client/ResponseHandler",
            "<TResponseType;>;"
        }
    .end annotation
.end field

.field private final session:Lcom/microsoft/live/LiveConnectSession;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 34
    const-class v0, Lcom/microsoft/live/ApiRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    .line 97
    new-instance v0, Lorg/apache/http/message/BasicHeader;

    const-string v1, "X-HTTP-Live-Library"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "android/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 98
    sget-object v3, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v3}, Lcom/microsoft/live/Config;->getApiVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 97
    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    sput-object v0, Lcom/microsoft/live/ApiRequest;->LIVE_LIBRARY_HEADER:Lorg/apache/http/Header;

    .line 100
    return-void

    .line 34
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;)V
    .locals 7
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p4, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/LiveConnectSession;",
            "Lorg/apache/http/client/HttpClient;",
            "Lorg/apache/http/client/ResponseHandler",
            "<TResponseType;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 133
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    .local p3, "responseHandler":Lorg/apache/http/client/ResponseHandler;, "Lorg/apache/http/client/ResponseHandler<TResponseType;>;"
    sget-object v5, Lcom/microsoft/live/ApiRequest$ResponseCodes;->SUPPRESS:Lcom/microsoft/live/ApiRequest$ResponseCodes;

    sget-object v6, Lcom/microsoft/live/ApiRequest$Redirects;->SUPPRESS:Lcom/microsoft/live/ApiRequest$Redirects;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/ApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V

    .line 134
    return-void
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V
    .locals 3
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p4, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/LiveConnectSession;",
            "Lorg/apache/http/client/HttpClient;",
            "Lorg/apache/http/client/ResponseHandler",
            "<TResponseType;>;",
            "Ljava/lang/String;",
            "Lcom/microsoft/live/ApiRequest$ResponseCodes;",
            "Lcom/microsoft/live/ApiRequest$Redirects;",
            ")V"
        }
    .end annotation

    .prologue
    .line 144
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    .local p3, "responseHandler":Lorg/apache/http/client/ResponseHandler;, "Lorg/apache/http/client/ResponseHandler<TResponseType;>;"
    .local p5, "responseCodes":Lcom/microsoft/live/ApiRequest$ResponseCodes;, "Lcom/microsoft/live/ApiRequest$ResponseCodes;"
    .local p6, "redirects":Lcom/microsoft/live/ApiRequest$Redirects;, "Lcom/microsoft/live/ApiRequest$Redirects;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    sget-boolean v1, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    if-nez p1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 151
    :cond_0
    sget-boolean v1, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    if-nez p2, :cond_1

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 152
    :cond_1
    sget-boolean v1, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v1, :cond_2

    if-nez p3, :cond_2

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 153
    :cond_2
    sget-boolean v1, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v1, :cond_3

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 155
    :cond_3
    iput-object p1, p0, Lcom/microsoft/live/ApiRequest;->session:Lcom/microsoft/live/LiveConnectSession;

    .line 156
    iput-object p2, p0, Lcom/microsoft/live/ApiRequest;->client:Lorg/apache/http/client/HttpClient;

    .line 157
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/microsoft/live/ApiRequest;->observers:Ljava/util/List;

    .line 158
    iput-object p3, p0, Lcom/microsoft/live/ApiRequest;->responseHandler:Lorg/apache/http/client/ResponseHandler;

    .line 159
    iput-object p4, p0, Lcom/microsoft/live/ApiRequest;->path:Ljava/lang/String;

    .line 162
    invoke-static {p4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/microsoft/live/ApiRequest;->pathUri:Landroid/net/Uri;

    .line 164
    iget-object v1, p0, Lcom/microsoft/live/ApiRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 166
    iget-object v1, p0, Lcom/microsoft/live/ApiRequest;->pathUri:Landroid/net/Uri;

    invoke-static {v1}, Lcom/microsoft/live/UriBuilder;->newInstance(Landroid/net/Uri;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 175
    .local v0, "builder":Lcom/microsoft/live/UriBuilder;
    :goto_0
    invoke-virtual {p5, v0}, Lcom/microsoft/live/ApiRequest$ResponseCodes;->setQueryParameterOn(Lcom/microsoft/live/UriBuilder;)V

    .line 176
    invoke-virtual {p6, v0}, Lcom/microsoft/live/ApiRequest$Redirects;->setQueryParameterOn(Lcom/microsoft/live/UriBuilder;)V

    .line 178
    iput-object v0, p0, Lcom/microsoft/live/ApiRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    .line 179
    return-void

    .line 170
    .end local v0    # "builder":Lcom/microsoft/live/UriBuilder;
    :cond_4
    sget-object v1, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v1}, Lcom/microsoft/live/Config;->getApiUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Lcom/microsoft/live/UriBuilder;->newInstance(Landroid/net/Uri;)Lcom/microsoft/live/UriBuilder;

    move-result-object v1

    .line 171
    iget-object v2, p0, Lcom/microsoft/live/ApiRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/microsoft/live/UriBuilder;->appendToPath(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v1

    .line 172
    iget-object v2, p0, Lcom/microsoft/live/ApiRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/microsoft/live/UriBuilder;->query(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 170
    .restart local v0    # "builder":Lcom/microsoft/live/UriBuilder;
    goto :goto_0
.end method

.method private static createAuthroizationHeader(Lcom/microsoft/live/LiveConnectSession;)Lorg/apache/http/Header;
    .locals 6
    .param p0, "session"    # Lcom/microsoft/live/LiveConnectSession;

    .prologue
    .line 108
    sget-boolean v3, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v3, :cond_0

    if-nez p0, :cond_0

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 110
    :cond_0
    invoke-virtual {p0}, Lcom/microsoft/live/LiveConnectSession;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    .line 111
    .local v0, "accessToken":Ljava/lang/String;
    sget-boolean v3, Lcom/microsoft/live/ApiRequest;->$assertionsDisabled:Z

    if-nez v3, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 113
    :cond_1
    sget-object v3, Lcom/microsoft/live/OAuth$TokenType;->BEARER:Lcom/microsoft/live/OAuth$TokenType;

    invoke-virtual {v3}, Lcom/microsoft/live/OAuth$TokenType;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 114
    .local v1, "tokenType":Ljava/lang/String;
    const-string v3, " "

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v5, 0x1

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 115
    .local v2, "value":Ljava/lang/String;
    new-instance v3, Lorg/apache/http/message/BasicHeader;

    const-string v4, "Authorization"

    invoke-direct {v3, v4, v2}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method


# virtual methods
.method public addObserver(Lcom/microsoft/live/ApiRequest$Observer;)V
    .locals 1

    .prologue
    .line 182
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequest$Observer;, "Lcom/microsoft/live/ApiRequest$Observer;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequest;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    return-void
.end method

.method protected abstract createHttpRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation
.end method

.method public execute()Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResponseType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 193
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    invoke-virtual {p0}, Lcom/microsoft/live/ApiRequest;->createHttpRequest()Lorg/apache/http/client/methods/HttpUriRequest;

    move-result-object v3

    .line 195
    .local v3, "request":Lorg/apache/http/client/methods/HttpUriRequest;
    sget-object v5, Lcom/microsoft/live/ApiRequest;->LIVE_LIBRARY_HEADER:Lorg/apache/http/Header;

    invoke-interface {v3, v5}, Lorg/apache/http/client/methods/HttpUriRequest;->addHeader(Lorg/apache/http/Header;)V

    .line 197
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->session:Lcom/microsoft/live/LiveConnectSession;

    const/16 v6, 0x1e

    invoke-virtual {v5, v6}, Lcom/microsoft/live/LiveConnectSession;->willExpireInSecs(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 198
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v5}, Lcom/microsoft/live/LiveConnectSession;->refresh()Z

    .line 204
    :cond_0
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lcom/microsoft/live/LiveConnectSession;->willExpireInSecs(I)Z

    move-result v5

    if-nez v5, :cond_1

    .line 205
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-static {v5}, Lcom/microsoft/live/ApiRequest;->createAuthroizationHeader(Lcom/microsoft/live/LiveConnectSession;)Lorg/apache/http/Header;

    move-result-object v5

    invoke-interface {v3, v5}, Lorg/apache/http/client/methods/HttpUriRequest;->addHeader(Lorg/apache/http/Header;)V

    .line 209
    :cond_1
    :try_start_0
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->client:Lorg/apache/http/client/HttpClient;

    invoke-interface {v5, v3}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v4

    .line 211
    .local v4, "response":Lorg/apache/http/HttpResponse;
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->observers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 215
    iget-object v5, p0, Lcom/microsoft/live/ApiRequest;->responseHandler:Lorg/apache/http/client/ResponseHandler;

    invoke-interface {v5, v4}, Lorg/apache/http/client/ResponseHandler;->handleResponse(Lorg/apache/http/HttpResponse;)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 211
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/microsoft/live/ApiRequest$Observer;

    .line 212
    .local v2, "observer":Lcom/microsoft/live/ApiRequest$Observer;, "Lcom/microsoft/live/ApiRequest$Observer;"
    invoke-interface {v2, v4}, Lcom/microsoft/live/ApiRequest$Observer;->onComplete(Lorg/apache/http/HttpResponse;)V
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 216
    .end local v2    # "observer":Lcom/microsoft/live/ApiRequest$Observer;, "Lcom/microsoft/live/ApiRequest$Observer;"
    .end local v4    # "response":Lorg/apache/http/HttpResponse;
    :catch_0
    move-exception v0

    .line 217
    .local v0, "e":Lorg/apache/http/client/ClientProtocolException;
    new-instance v5, Lcom/microsoft/live/LiveOperationException;

    const-string v6, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v5, v6, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 218
    .end local v0    # "e":Lorg/apache/http/client/ClientProtocolException;
    :catch_1
    move-exception v0

    .line 224
    .local v0, "e":Ljava/io/IOException;
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 225
    new-instance v5, Lcom/microsoft/live/LiveOperationException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    .line 226
    :catch_2
    move-exception v1

    .line 227
    .local v1, "jsonException":Lorg/json/JSONException;
    new-instance v5, Lcom/microsoft/live/LiveOperationException;

    const-string v6, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v5, v6, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5
.end method

.method public abstract getMethod()Ljava/lang/String;
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 237
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequest;->path:Ljava/lang/String;

    return-object v0
.end method

.method public removeObserver(Lcom/microsoft/live/ApiRequest$Observer;)V
    .locals 1

    .prologue
    .line 241
    .local p0, "this":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequest$Observer;, "Lcom/microsoft/live/ApiRequest$Observer;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequest;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 242
    return-void
.end method
