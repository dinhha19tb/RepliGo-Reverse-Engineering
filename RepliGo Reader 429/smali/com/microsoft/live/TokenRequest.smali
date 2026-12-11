.class abstract Lcom/microsoft/live/TokenRequest;
.super Ljava/lang/Object;
.source "TokenRequest.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final CONTENT_TYPE:Ljava/lang/String; = "application/x-www-form-urlencoded;charset=UTF-8"


# instance fields
.field protected final client:Lorg/apache/http/client/HttpClient;

.field protected final clientId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const-class v0, Lcom/microsoft/live/TokenRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/TokenRequest;->$assertionsDisabled:Z

    .line 38
    return-void

    .line 35
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V
    .locals 1
    .param p1, "client"    # Lorg/apache/http/client/HttpClient;
    .param p2, "clientId"    # Ljava/lang/String;

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    sget-boolean v0, Lcom/microsoft/live/TokenRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 51
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/TokenRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 52
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/TokenRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 54
    :cond_2
    iput-object p1, p0, Lcom/microsoft/live/TokenRequest;->client:Lorg/apache/http/client/HttpClient;

    .line 55
    iput-object p2, p0, Lcom/microsoft/live/TokenRequest;->clientId:Ljava/lang/String;

    .line 56
    return-void
.end method


# virtual methods
.method protected abstract constructBody(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)V"
        }
    .end annotation
.end method

.method public execute()Lcom/microsoft/live/OAuthResponse;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveAuthException;
        }
    .end annotation

    .prologue
    .line 66
    sget-object v8, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v8}, Lcom/microsoft/live/Config;->getOAuthTokenUri()Landroid/net/Uri;

    move-result-object v5

    .line 68
    .local v5, "requestUri":Landroid/net/Uri;
    new-instance v4, Lorg/apache/http/client/methods/HttpPost;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v4, v8}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 70
    .local v4, "request":Lorg/apache/http/client/methods/HttpPost;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 71
    .local v0, "body":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    new-instance v8, Lorg/apache/http/message/BasicNameValuePair;

    const-string v9, "client_id"

    iget-object v10, p0, Lcom/microsoft/live/TokenRequest;->clientId:Ljava/lang/String;

    invoke-direct {v8, v9, v10}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    invoke-virtual {p0, v0}, Lcom/microsoft/live/TokenRequest;->constructBody(Ljava/util/List;)V

    .line 77
    :try_start_0
    new-instance v2, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    const-string v8, "UTF-8"

    invoke-direct {v2, v0, v8}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 78
    .local v2, "entity":Lorg/apache/http/client/entity/UrlEncodedFormEntity;
    const-string v8, "application/x-www-form-urlencoded;charset=UTF-8"

    invoke-virtual {v2, v8}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;->setContentType(Ljava/lang/String;)V

    .line 79
    invoke-virtual {v4, v2}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    :try_start_1
    iget-object v8, p0, Lcom/microsoft/live/TokenRequest;->client:Lorg/apache/http/client/HttpClient;

    invoke-interface {v8, v4}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    :try_end_1
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v6

    .line 93
    .local v6, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v6}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v2

    .line 96
    .local v2, "entity":Lorg/apache/http/HttpEntity;
    :try_start_2
    invoke-static {v2}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    move-result-object v7

    .line 103
    .local v7, "stringResponse":Ljava/lang/String;
    :try_start_3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    .line 108
    .local v3, "jsonResponse":Lorg/json/JSONObject;
    invoke-static {v3}, Lcom/microsoft/live/OAuthErrorResponse;->validOAuthErrorResponse(Lorg/json/JSONObject;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 109
    invoke-static {v3}, Lcom/microsoft/live/OAuthErrorResponse;->createFromJson(Lorg/json/JSONObject;)Lcom/microsoft/live/OAuthErrorResponse;

    move-result-object v8

    .line 111
    :goto_0
    return-object v8

    .line 80
    .end local v2    # "entity":Lorg/apache/http/HttpEntity;
    .end local v3    # "jsonResponse":Lorg/json/JSONObject;
    .end local v6    # "response":Lorg/apache/http/HttpResponse;
    .end local v7    # "stringResponse":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 81
    .local v1, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured on the client during the operation."

    invoke-direct {v8, v9, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8

    .line 87
    .end local v1    # "e":Ljava/io/UnsupportedEncodingException;
    .local v2, "entity":Lorg/apache/http/client/entity/UrlEncodedFormEntity;
    :catch_1
    move-exception v1

    .line 88
    .local v1, "e":Lorg/apache/http/client/ClientProtocolException;
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v8, v9, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8

    .line 89
    .end local v1    # "e":Lorg/apache/http/client/ClientProtocolException;
    :catch_2
    move-exception v1

    .line 90
    .local v1, "e":Ljava/io/IOException;
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v8, v9, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8

    .line 97
    .end local v1    # "e":Ljava/io/IOException;
    .local v2, "entity":Lorg/apache/http/HttpEntity;
    .restart local v6    # "response":Lorg/apache/http/HttpResponse;
    :catch_3
    move-exception v1

    .line 98
    .restart local v1    # "e":Ljava/io/IOException;
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v8, v9, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8

    .line 104
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v7    # "stringResponse":Ljava/lang/String;
    :catch_4
    move-exception v1

    .line 105
    .local v1, "e":Lorg/json/JSONException;
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v8, v9, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8

    .line 110
    .end local v1    # "e":Lorg/json/JSONException;
    .restart local v3    # "jsonResponse":Lorg/json/JSONObject;
    :cond_0
    invoke-static {v3}, Lcom/microsoft/live/OAuthSuccessfulResponse;->validOAuthSuccessfulResponse(Lorg/json/JSONObject;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 111
    invoke-static {v3}, Lcom/microsoft/live/OAuthSuccessfulResponse;->createFromJson(Lorg/json/JSONObject;)Lcom/microsoft/live/OAuthSuccessfulResponse;

    move-result-object v8

    goto :goto_0

    .line 113
    :cond_1
    new-instance v8, Lcom/microsoft/live/LiveAuthException;

    const-string v9, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v8, v9}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;)V

    throw v8
.end method
