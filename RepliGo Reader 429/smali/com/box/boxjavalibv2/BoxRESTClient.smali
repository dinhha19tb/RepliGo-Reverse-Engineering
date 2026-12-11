.class public Lcom/box/boxjavalibv2/BoxRESTClient;
.super Lcom/box/restclientv2/BoxBasicRestClient;
.source "BoxRESTClient.java"


# static fields
.field public static final OAUTH_ERROR_HEADER:Ljava/lang/String; = "error"

.field public static final OAUTH_INVALID_TOKEN:Ljava/lang/String; = "invalid_token"

.field public static final WWW_AUTHENTICATE:Ljava/lang/String; = "WWW-Authenticate"

.field private static apiSequenceId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private clientTimeOut:I

.field private keepConnectionOpen:Z

.field private final visitors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/box/restclientv2/interfaces/IBoxRestVisitor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 32
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/box/boxjavalibv2/BoxRESTClient;->apiSequenceId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 35
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Lcom/box/restclientv2/BoxBasicRestClient;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->keepConnectionOpen:Z

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->clientTimeOut:I

    .line 30
    return-void
.end method

.method private execute(Lcom/box/restclientv2/interfaces/IBoxRequest;Z)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 8
    .param p1, "boxRequest"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .param p2, "usingOAuth"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 74
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpUriRequest;

    move-result-object v2

    .line 75
    .local v2, "httpRequest":Lorg/apache/http/client/methods/HttpUriRequest;
    const/4 v3, 0x0

    .line 77
    .local v3, "response":Lorg/apache/http/HttpResponse;
    sget-object v6, Lcom/box/boxjavalibv2/BoxRESTClient;->apiSequenceId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v4

    .line 78
    .local v4, "sequenceId":I
    iget-object v6, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_0

    .line 83
    :try_start_0
    invoke-virtual {p0, v2}, Lcom/box/boxjavalibv2/BoxRESTClient;->getResponse(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v3

    .line 84
    iget-object v6, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_1

    .line 88
    if-eqz p2, :cond_2

    invoke-direct {p0, v3}, Lcom/box/boxjavalibv2/BoxRESTClient;->oauthExpired(Lorg/apache/http/HttpResponse;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException; {:try_start_0 .. :try_end_0} :catch_2

    move-result v6

    if-eqz v6, :cond_2

    .line 90
    :try_start_1
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v6

    check-cast v6, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    invoke-direct {p0, v6, p1}, Lcom/box/boxjavalibv2/BoxRESTClient;->handleOAuthTokenExpire(Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    :try_end_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v0

    .line 110
    :goto_2
    return-object v0

    .line 78
    :cond_0
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;

    .line 79
    .local v5, "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    invoke-interface {v5, v2, v4}, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;->visitRequestBeforeSend(Lorg/apache/http/HttpRequest;I)V

    goto :goto_0

    .line 84
    .end local v5    # "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    :cond_1
    :try_start_2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;

    .line 85
    .restart local v5    # "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    invoke-interface {v5, v3, v4}, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;->visitResponseUponReceiving(Lorg/apache/http/HttpResponse;I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 101
    .end local v5    # "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    :catch_0
    move-exception v1

    .line 102
    .local v1, "e":Ljava/io/IOException;
    invoke-direct {p0, v1, v4}, Lcom/box/boxjavalibv2/BoxRESTClient;->handleException(Ljava/lang/Exception;I)V

    .line 108
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2
    :goto_3
    new-instance v0, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    invoke-direct {v0, v3}, Lcom/box/restclientv2/responses/DefaultBoxResponse;-><init>(Lorg/apache/http/HttpResponse;)V

    .line 109
    .local v0, "boxResponse":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->getExpectedResponseCode()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->setExpectedResponseCode(I)V

    goto :goto_2

    .line 92
    .end local v0    # "boxResponse":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    :catch_1
    move-exception v1

    .line 94
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :try_start_3
    iget-object v6, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    .line 97
    throw v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException; {:try_start_3 .. :try_end_3} :catch_2

    .line 104
    .end local v1    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_2
    move-exception v1

    .line 105
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException;
    invoke-direct {p0, v1, v4}, Lcom/box/boxjavalibv2/BoxRESTClient;->handleException(Ljava/lang/Exception;I)V

    goto :goto_3

    .line 94
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :cond_3
    :try_start_4
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;

    .line 95
    .restart local v5    # "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    invoke-interface {v5, v1, v4}, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;->visitException(Ljava/lang/Exception;I)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4
.end method

.method private handleException(Ljava/lang/Exception;I)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;
    .param p2, "sequenceId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 156
    iget-object v1, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 159
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v1, p1}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 156
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;

    .line 157
    .local v0, "v":Lcom/box/restclientv2/interfaces/IBoxRestVisitor;
    invoke-interface {v0, p1, p2}, Lcom/box/restclientv2/interfaces/IBoxRestVisitor;->visitException(Ljava/lang/Exception;I)V

    goto :goto_0
.end method

.method private handleOAuthTokenExpire(Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 1
    .param p1, "auth"    # Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;
    .param p2, "boxRequest"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedHttpStatusException;
        }
    .end annotation

    .prologue
    .line 179
    invoke-virtual {p1}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->refresh()V

    .line 180
    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lcom/box/boxjavalibv2/BoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;Z)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v0

    return-object v0
.end method

.method private isInvalidTokenError(Ljava/lang/String;)Z
    .locals 7
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 145
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 146
    .local v0, "parts":[Ljava/lang/String;
    array-length v3, v0

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    aget-object v3, v0, v1

    if-eqz v3, :cond_0

    .line 147
    const-string v3, "error"

    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "invalid_token"

    aget-object v4, v0, v1

    const-string v5, "\""

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 152
    :goto_0
    return v1

    :cond_0
    move v1, v2

    goto :goto_0
.end method

.method private oauthExpired(Lorg/apache/http/HttpResponse;)Z
    .locals 8
    .param p1, "response"    # Lorg/apache/http/HttpResponse;

    .prologue
    const/4 v4, 0x0

    .line 128
    const/16 v5, 0x191

    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v6

    invoke-interface {v6}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v6

    if-eq v5, v6, :cond_1

    .line 141
    :cond_0
    :goto_0
    return v4

    .line 131
    :cond_1
    const-string v5, "WWW-Authenticate"

    invoke-interface {p1, v5}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v2

    .line 132
    .local v2, "header":Lorg/apache/http/Header;
    if-eqz v2, :cond_0

    .line 133
    invoke-interface {v2}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 134
    .local v0, "authStr":Ljava/lang/String;
    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 135
    .local v1, "authStrs":[Ljava/lang/String;
    array-length v6, v1

    move v5, v4

    :goto_1
    if-ge v5, v6, :cond_0

    aget-object v3, v1, v5

    .line 136
    .local v3, "str":Ljava/lang/String;
    invoke-direct {p0, v3}, Lcom/box/boxjavalibv2/BoxRESTClient;->isInvalidTokenError(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 137
    const/4 v4, 0x1

    goto :goto_0

    .line 135
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method


# virtual methods
.method public acceptRestVisitor(Lcom/box/restclientv2/interfaces/IBoxRestVisitor;)V
    .locals 1
    .param p1, "visitor"    # Lcom/box/restclientv2/interfaces/IBoxRestVisitor;

    .prologue
    .line 48
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->visitors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    return-void
.end method

.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 2
    .param p1, "boxRequest"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 57
    invoke-interface {p1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v0

    .line 58
    .local v0, "auth":Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    instance-of v1, v0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    invoke-direct {p0, p1, v1}, Lcom/box/boxjavalibv2/BoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;Z)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v1

    return-object v1
.end method

.method protected getResponse(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    .locals 4
    .param p1, "request"    # Lorg/apache/http/client/methods/HttpUriRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 118
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxRESTClient;->getRawHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v0

    .line 119
    .local v0, "client":Lorg/apache/http/client/HttpClient;
    iget v2, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->clientTimeOut:I

    if-lez v2, :cond_0

    .line 120
    invoke-interface {v0}, Lorg/apache/http/client/HttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v1

    .line 121
    .local v1, "params":Lorg/apache/http/params/HttpParams;
    iget v2, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->clientTimeOut:I

    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 123
    .end local v1    # "params":Lorg/apache/http/params/HttpParams;
    :cond_0
    const-string v3, "Connection"

    iget-boolean v2, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->keepConnectionOpen:Z

    if-eqz v2, :cond_1

    const-string v2, "Keep-Alive"

    :goto_0
    invoke-interface {p1, v3, v2}, Lorg/apache/http/client/methods/HttpUriRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-interface {v0, p1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v2

    return-object v2

    .line 123
    :cond_1
    const-string v2, "close"

    goto :goto_0
.end method

.method public setConnectionOpen(Z)V
    .locals 0
    .param p1, "connectionOpen"    # Z

    .prologue
    .line 52
    iput-boolean p1, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->keepConnectionOpen:Z

    .line 53
    return-void
.end method

.method public setConnectionTimeOut(I)V
    .locals 0
    .param p1, "timeOut"    # I

    .prologue
    .line 114
    iput p1, p0, Lcom/box/boxjavalibv2/BoxRESTClient;->clientTimeOut:I

    .line 115
    return-void
.end method
