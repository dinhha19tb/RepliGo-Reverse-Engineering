.class public Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;
.super Ljava/lang/Object;
.source "OAuthWebViewData.java"


# static fields
.field public static final CODE_RESPONSE:Ljava/lang/String; = "code"

.field private static final REDIRECT_URL:Ljava/lang/String; = "https://cloud.box.com/platform/"

.field private static final RESPONSE_TYPE:Ljava/lang/String; = "code"


# instance fields
.field private final mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

.field private mOptionalState:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/authorization/OAuthDataController;)V
    .locals 0
    .param p1, "oAuthDataController"    # Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    .line 40
    return-void
.end method


# virtual methods
.method public buildUrl()Ljava/net/URI;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 111
    new-instance v0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    .local v0, "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setHost(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 113
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setScheme(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 114
    const-string v1, "response_type"

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getResponseType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->addParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 115
    const-string v1, "client_id"

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getClientId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->addParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 116
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getOptionalState()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 117
    const-string v1, "state"

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getOptionalState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->addParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    .line 119
    :cond_0
    invoke-virtual {v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->getQueryParams()Ljava/util/List;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->format(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    invoke-virtual {v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->build()Ljava/net/URI;

    move-result-object v1

    return-object v1
.end method

.method public getClientId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getClientId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClientSecret()Ljava/lang/String;
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getClientSecret()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthority()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOptionalState()Ljava/lang/String;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOptionalState:Ljava/lang/String;

    return-object v0
.end method

.method public getRedirectUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 61
    const-string v0, "https://cloud.box.com/platform/"

    return-object v0
.end method

.method public getResponseType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 75
    const-string v0, "code"

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getScheme()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOAuthDataController:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getUrlPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setOptionalState(Ljava/lang/String;)V
    .locals 0
    .param p1, "optionalState"    # Ljava/lang/String;

    .prologue
    .line 54
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->mOptionalState:Ljava/lang/String;

    .line 55
    return-void
.end method
