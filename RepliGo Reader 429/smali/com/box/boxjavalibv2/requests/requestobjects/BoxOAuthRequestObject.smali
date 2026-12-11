.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxOAuthRequestObject.java"


# static fields
.field private static final AUTHORIZATION_CODE:Ljava/lang/String; = "authorization_code"

.field private static final CLIENT_ID:Ljava/lang/String; = "client_id"

.field private static final CLIENT_SECRET:Ljava/lang/String; = "client_secret"

.field private static final CODE:Ljava/lang/String; = "code"

.field private static final GRANT_TYPE:Ljava/lang/String; = "grant_type"

.field private static final REDIRECT_URL:Ljava/lang/String; = "redirect_url"

.field private static final REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field private static final REVOKE_TOKEN:Ljava/lang/String; = "token"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 28
    return-void
.end method

.method public static createOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p0, "code"    # Ljava/lang/String;
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .param p3, "redirectUrl"    # Ljava/lang/String;

    .prologue
    .line 45
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setAuthCode(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setClient(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setRedirectUrl(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static refreshOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p0, "refreshToken"    # Ljava/lang/String;
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 49
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setRefreshToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setClient(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static revokeOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p0, "revokeToken"    # Ljava/lang/String;
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 62
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setRevokeToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->setClient(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getEntity()Lorg/apache/http/HttpEntity;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->getEntity()Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    move-result-object v0

    return-object v0
.end method

.method public getEntity()Lorg/apache/http/client/entity/UrlEncodedFormEntity;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 107
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 108
    .local v2, "pairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 119
    :try_start_0
    new-instance v5, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    const-string v6, "UTF-8"

    invoke-direct {v5, v2, v6}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    .line 108
    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 109
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 110
    .local v4, "value":Ljava/lang/Object;
    if-eqz v4, :cond_0

    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_0

    move-object v3, v4

    .line 111
    check-cast v3, Ljava/lang/String;

    .line 112
    .local v3, "strValue":Ljava/lang/String;
    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 113
    new-instance v7, Lorg/apache/http/message/BasicNameValuePair;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v7, v5, v3}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 121
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v3    # "strValue":Ljava/lang/String;
    .end local v4    # "value":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v5, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v5, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v5
.end method

.method public setAuthCode(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 2
    .param p1, "code"    # Ljava/lang/String;

    .prologue
    .line 89
    const-string v0, "grant_type"

    const-string v1, "authorization_code"

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    const-string v0, "code"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 91
    return-object p0
.end method

.method public setClient(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 95
    const-string v0, "client_id"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 96
    const-string v0, "client_secret"

    invoke-virtual {p0, v0, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    return-object p0
.end method

.method public setRedirectUrl(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p1, "redirectUrl"    # Ljava/lang/String;

    .prologue
    .line 101
    const-string v0, "redirect_url"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    return-object p0
.end method

.method public setRefreshToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 2
    .param p1, "refreshToken"    # Ljava/lang/String;

    .prologue
    .line 78
    const-string v0, "grant_type"

    const-string v1, "refresh_token"

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 79
    const-string v0, "refresh_token"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 80
    return-object p0
.end method

.method public setRevokeToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .locals 1
    .param p1, "token"    # Ljava/lang/String;

    .prologue
    .line 73
    const-string v0, "token"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 74
    return-object p0
.end method
