.class public Lcom/box/restclientv2/requests/DefaultBoxRequest;
.super Ljava/lang/Object;
.source "DefaultBoxRequest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxRequest;


# static fields
.field private static synthetic $SWITCH_TABLE$com$box$restclientv2$RestMethod:[I = null

.field private static final DELIMITER:Ljava/lang/String; = ","

.field private static final FIELDS:Ljava/lang/String; = "fields"


# instance fields
.field private expectedResponseCode:I

.field private final headers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final httpParams:Lorg/apache/http/params/HttpParams;

.field private mAuth:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/box/restclientv2/interfaces/IBoxRequestAuth;",
            ">;"
        }
    .end annotation
.end field

.field private final mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

.field private mCookie:Lcom/box/restclientv2/interfaces/ICookie;

.field private mEntity:Lorg/apache/http/HttpEntity;

.field private final mRestMethod:Lcom/box/restclientv2/RestMethod;

.field private final queryParams:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

.field private final uriPath:Ljava/lang/String;


# direct methods
.method static synthetic $SWITCH_TABLE$com$box$restclientv2$RestMethod()[I
    .locals 3

    .prologue
    .line 36
    sget-object v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->$SWITCH_TABLE$com$box$restclientv2$RestMethod:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/box/restclientv2/RestMethod;->values()[Lcom/box/restclientv2/RestMethod;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_5

    :goto_1
    :try_start_1
    sget-object v1, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_4

    :goto_2
    :try_start_2
    sget-object v1, Lcom/box/restclientv2/RestMethod;->OPTIONS:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_3

    :goto_3
    :try_start_3
    sget-object v1, Lcom/box/restclientv2/RestMethod;->OTHERS:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_2

    :goto_4
    :try_start_4
    sget-object v1, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_1

    :goto_5
    :try_start_5
    sget-object v1, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_0

    :goto_6
    sput-object v0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->$SWITCH_TABLE$com$box$restclientv2$RestMethod:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_6

    :catch_1
    move-exception v1

    goto :goto_5

    :catch_2
    move-exception v1

    goto :goto_4

    :catch_3
    move-exception v1

    goto :goto_3

    :catch_4
    move-exception v1

    goto :goto_2

    :catch_5
    move-exception v1

    goto :goto_1
.end method

.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 3
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p3, "uriPath"    # Ljava/lang/String;
    .param p4, "restMethod"    # Lcom/box/restclientv2/RestMethod;
    .param p5, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->queryParams:Ljava/util/HashMap;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->headers:Ljava/util/HashMap;

    .line 60
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    iput-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->httpParams:Lorg/apache/http/params/HttpParams;

    .line 62
    const/16 v0, 0xc8

    iput v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->expectedResponseCode:I

    .line 82
    iput-object p1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 83
    iput-object p4, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mRestMethod:Lcom/box/restclientv2/RestMethod;

    .line 84
    iput-object p3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->uriPath:Ljava/lang/String;

    .line 85
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "User-Agent"

    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v2

    invoke-interface {v2}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    if-eqz p5, :cond_0

    .line 87
    invoke-virtual {p5, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->setJSONParser(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 88
    invoke-virtual {p5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 89
    invoke-virtual {p5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getFields()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->setRequestFields(Ljava/util/List;)V

    .line 90
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getQueryParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 91
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getHeaders()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 93
    :cond_0
    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 171
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->headers:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    return-void
.end method

.method public addHttpParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 222
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->httpParams:Lorg/apache/http/params/HttpParams;

    invoke-interface {v0, p1, p2}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 223
    return-void
.end method

.method public addQueryParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 166
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->queryParams:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    return-void
.end method

.method constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 301
    invoke-static {}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->$SWITCH_TABLE$com$box$restclientv2$RestMethod()[I

    move-result-object v0

    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRestMethod()Lcom/box/restclientv2/RestMethod;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 313
    new-instance v0, Lcom/box/restclientv2/exceptions/BoxRestException;

    const-string v1, "Method Not Implemented"

    invoke-direct {v0, v1}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 303
    :pswitch_0
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpGet;-><init>()V

    .line 311
    :goto_0
    return-object v0

    .line 305
    :pswitch_1
    new-instance v0, Lorg/apache/http/client/methods/HttpPut;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpPut;-><init>()V

    goto :goto_0

    .line 307
    :pswitch_2
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpPost;-><init>()V

    goto :goto_0

    .line 309
    :pswitch_3
    new-instance v0, Lorg/apache/http/client/methods/HttpDelete;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpDelete;-><init>()V

    goto :goto_0

    .line 311
    :pswitch_4
    new-instance v0, Lorg/apache/http/client/methods/HttpOptions;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpOptions;-><init>()V

    goto :goto_0

    .line 301
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public getApiUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 290
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 1

    .prologue
    .line 117
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mAuth:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mAuth:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 285
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;
    .locals 1

    .prologue
    .line 275
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    return-object v0
.end method

.method public getCookie()Lcom/box/restclientv2/interfaces/ICookie;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mCookie:Lcom/box/restclientv2/interfaces/ICookie;

    return-object v0
.end method

.method public getExpectedResponseCode()I
    .locals 1

    .prologue
    .line 97
    iget v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->expectedResponseCode:I

    return v0
.end method

.method public getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 210
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->headers:Ljava/util/HashMap;

    return-object v0
.end method

.method public getHttpParams()Lorg/apache/http/params/HttpParams;
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->httpParams:Lorg/apache/http/params/HttpParams;

    return-object v0
.end method

.method public getQueryParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 231
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->queryParams:Ljava/util/HashMap;

    return-object v0
.end method

.method public getRawRequest()Lorg/apache/http/client/methods/HttpRequestBase;
    .locals 1

    .prologue
    .line 141
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    return-object v0
.end method

.method public getRequestEntity()Lorg/apache/http/HttpEntity;
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mEntity:Lorg/apache/http/HttpEntity;

    return-object v0
.end method

.method public getRestMethod()Lcom/box/restclientv2/RestMethod;
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mRestMethod:Lcom/box/restclientv2/RestMethod;

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 280
    iget-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getApiUrlScheme()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 236
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->constructHttpUriRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v3

    iput-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    .line 239
    :try_start_0
    new-instance v2, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    invoke-direct {v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;-><init>()V

    .line 240
    .local v2, "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setHost(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 241
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setScheme(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 242
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getApiUrlPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->uriPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/{2,}"

    const-string v5, "/"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setPath(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 243
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    .line 247
    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    invoke-virtual {v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->build()Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/http/client/methods/HttpRequestBase;->setURI(Ljava/net/URI;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 253
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v3

    invoke-interface {v3, p0}, Lcom/box/restclientv2/interfaces/IBoxRequestAuth;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 257
    :cond_0
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getCookie()Lcom/box/restclientv2/interfaces/ICookie;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 258
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getCookie()Lcom/box/restclientv2/interfaces/ICookie;

    move-result-object v3

    invoke-interface {v3, p0}, Lcom/box/restclientv2/interfaces/ICookie;->setCookie(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 261
    :cond_1
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    instance-of v3, v3, Lorg/apache/http/client/methods/HttpEntityEnclosingRequestBase;

    if-eqz v3, :cond_2

    .line 262
    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    check-cast v3, Lorg/apache/http/client/methods/HttpEntityEnclosingRequestBase;

    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/http/client/methods/HttpEntityEnclosingRequestBase;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 265
    :cond_2
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 269
    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->getHttpParams()Lorg/apache/http/params/HttpParams;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/http/client/methods/HttpRequestBase;->setParams(Lorg/apache/http/params/HttpParams;)V

    .line 271
    iget-object v3, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    return-object v3

    .line 243
    :cond_3
    :try_start_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 244
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v6, ""

    invoke-static {v4, v6}, Lorg/apache/commons/lang/StringUtils;->defaultIfEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->addParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 249
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v2    # "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :catch_0
    move-exception v0

    .line 250
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v3, Lcom/box/restclientv2/exceptions/BoxRestException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "URISyntaxException:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URISyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 265
    .end local v0    # "e":Ljava/net/URISyntaxException;
    .restart local v2    # "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 266
    .restart local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v6, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->rawRequest:Lorg/apache/http/client/methods/HttpRequestBase;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v6, v3, v4}, Lorg/apache/http/client/methods/HttpRequestBase;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method public bridge synthetic prepareRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->prepareRequest()Lorg/apache/http/client/methods/HttpRequestBase;

    move-result-object v0

    return-object v0
.end method

.method public setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V
    .locals 1
    .param p1, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    .prologue
    .line 146
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mAuth:Ljava/lang/ref/WeakReference;

    .line 147
    return-void
.end method

.method public setCookie(Lcom/box/restclientv2/interfaces/ICookie;)V
    .locals 0
    .param p1, "cookie"    # Lcom/box/restclientv2/interfaces/ICookie;

    .prologue
    .line 151
    iput-object p1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mCookie:Lcom/box/restclientv2/interfaces/ICookie;

    .line 152
    return-void
.end method

.method public setEntity(Lorg/apache/http/HttpEntity;)V
    .locals 0
    .param p1, "entity"    # Lorg/apache/http/HttpEntity;

    .prologue
    .line 161
    iput-object p1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->mEntity:Lorg/apache/http/HttpEntity;

    .line 162
    return-void
.end method

.method protected setExpectedResponseCode(I)V
    .locals 0
    .param p1, "code"    # I

    .prologue
    .line 107
    iput p1, p0, Lcom/box/restclientv2/requests/DefaultBoxRequest;->expectedResponseCode:I

    .line 108
    return-void
.end method

.method public setIfMatch(Ljava/lang/String;)V
    .locals 1
    .param p1, "ifMatch"    # Ljava/lang/String;

    .prologue
    .line 181
    const-string v0, "If-Match"

    invoke-virtual {p0, v0, p1}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    return-void
.end method

.method public setRequestFields(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 193
    .local p1, "fields":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 194
    .local v1, "sbr":Ljava/lang/StringBuilder;
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 195
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .line 196
    .local v2, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    add-int/lit8 v3, v2, -0x1

    if-lt v0, v3, :cond_1

    .line 199
    add-int/lit8 v3, v2, -0x1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    const-string v3, "fields"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/box/restclientv2/requests/DefaultBoxRequest;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    .end local v0    # "i":I
    .end local v2    # "size":I
    :cond_0
    return-void

    .line 197
    .restart local v0    # "i":I
    .restart local v2    # "size":I
    :cond_1
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
