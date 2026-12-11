.class public Lcom/box/boxjavalibv2/BoxConfig;
.super Ljava/lang/Object;
.source "BoxConfig.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxConfig;


# static fields
.field private static final API_URL_AUTHORITY:Ljava/lang/String; = "api.box.com"

.field private static final API_URL_PATH:Ljava/lang/String; = "/2.0"

.field private static final API_URL_SCHEME:Ljava/lang/String; = "https"

.field private static final DOWNLOAD_URL_AUTHORITY:Ljava/lang/String; = "api.box.com"

.field private static final DOWNLOAD_URL_PATH:Ljava/lang/String; = "/2.0"

.field private static final DOWNLOAD_URL_SCHEME:Ljava/lang/String; = "https"

.field private static final ENGLISH_ACCEPT_LANGUAGE:Ljava/lang/String; = "en-us"

.field private static final OAUTH_API_URL_PATH:Ljava/lang/String; = "/api"

.field private static final OAUTH_URL_AUTHORITY:Ljava/lang/String; = "www.box.com"

.field private static final OAUTH_URL_SCHEME:Ljava/lang/String; = "https"

.field private static final OAUTH_WEB_URL_PATH:Ljava/lang/String; = "/api/oauth2/authorize"

.field private static final UPLOAD_URL_AUTHORITY:Ljava/lang/String; = "upload.box.com"

.field private static final UPLOAD_URL_PATH:Ljava/lang/String; = "/api/2.0"

.field private static final UPLOAD_URL_SCHEME:Ljava/lang/String; = "https"

.field private static final USER_AGENT:Ljava/lang/String; = "BoxJavaLibraryV2"

.field private static mConnectionTimout:I

.field private static mInstance:Lcom/box/boxjavalibv2/BoxConfig;


# instance fields
.field private mApiUrlAuthority:Ljava/lang/String;

.field private mApiUrlPath:Ljava/lang/String;

.field private mApiUrlScheme:Ljava/lang/String;

.field private final mCustomQueryParams:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/message/BasicNameValuePair;",
            ">;"
        }
    .end annotation
.end field

.field private mDownloadUrlAuthority:Ljava/lang/String;

.field private mDownloadUrlPath:Ljava/lang/String;

.field private mDownloadUrlScheme:Ljava/lang/String;

.field private mEnableHttpLogging:Z

.field private mOAuthApiUrlPath:Ljava/lang/String;

.field private mOAuthUrlAuthority:Ljava/lang/String;

.field private mOAuthUrlScheme:Ljava/lang/String;

.field private mOAuthWebUrlPath:Ljava/lang/String;

.field private mUploadUrlAuthority:Ljava/lang/String;

.field private mUploadUrlPath:Ljava/lang/String;

.field private mUploadUrlScheme:Ljava/lang/String;

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 99
    const/4 v0, 0x0

    sput v0, Lcom/box/boxjavalibv2/BoxConfig;->mConnectionTimout:I

    .line 406
    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .prologue
    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    const-string v0, "https"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlScheme:Ljava/lang/String;

    .line 67
    const-string v0, "www.box.com"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlAuthority:Ljava/lang/String;

    .line 69
    const-string v0, "/api"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthApiUrlPath:Ljava/lang/String;

    .line 71
    const-string v0, "/api/oauth2/authorize"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthWebUrlPath:Ljava/lang/String;

    .line 74
    const-string v0, "https"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlScheme:Ljava/lang/String;

    .line 76
    const-string v0, "api.box.com"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlAuthority:Ljava/lang/String;

    .line 78
    const-string v0, "/2.0"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlPath:Ljava/lang/String;

    .line 81
    const-string v0, "https"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlScheme:Ljava/lang/String;

    .line 83
    const-string v0, "upload.box.com"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlAuthority:Ljava/lang/String;

    .line 85
    const-string v0, "/api/2.0"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlPath:Ljava/lang/String;

    .line 88
    const-string v0, "https"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlScheme:Ljava/lang/String;

    .line 90
    const-string v0, "api.box.com"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlAuthority:Ljava/lang/String;

    .line 92
    const-string v0, "/2.0"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlPath:Ljava/lang/String;

    .line 94
    const-string v0, "BoxJavaLibraryV2"

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUserAgent:Ljava/lang/String;

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mEnableHttpLogging:Z

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mCustomQueryParams:Ljava/util/List;

    .line 111
    return-void
.end method

.method public static getInstance()Lcom/box/boxjavalibv2/BoxConfig;
    .locals 1

    .prologue
    .line 119
    sget-object v0, Lcom/box/boxjavalibv2/BoxConfig;->mInstance:Lcom/box/boxjavalibv2/BoxConfig;

    if-nez v0, :cond_0

    .line 120
    new-instance v0, Lcom/box/boxjavalibv2/BoxConfig;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/BoxConfig;-><init>()V

    sput-object v0, Lcom/box/boxjavalibv2/BoxConfig;->mInstance:Lcom/box/boxjavalibv2/BoxConfig;

    .line 122
    :cond_0
    sget-object v0, Lcom/box/boxjavalibv2/BoxConfig;->mInstance:Lcom/box/boxjavalibv2/BoxConfig;

    return-object v0
.end method


# virtual methods
.method public appendCustomQueryParameterToAllRequests(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 362
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mCustomQueryParams:Ljava/util/List;

    new-instance v1, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v1, p1, p2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    return-void
.end method

.method public clearCustomQueryParameters()V
    .locals 1

    .prologue
    .line 369
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mCustomQueryParams:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 370
    return-void
.end method

.method public getAcceptLanguage()Ljava/lang/String;
    .locals 5

    .prologue
    .line 415
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    if-nez v3, :cond_0

    .line 416
    const-string v3, "en-us"

    .line 435
    :goto_0
    return-object v3

    .line 418
    :cond_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 419
    .local v2, "sb":Ljava/lang/StringBuffer;
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 420
    .local v1, "language":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 421
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 422
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 423
    .local v0, "country":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 424
    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 425
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 428
    .end local v0    # "country":Ljava/lang/String;
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-nez v3, :cond_3

    .line 429
    const-string v3, "en-us"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 435
    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 431
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "en-us"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 432
    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 433
    const-string v3, "en-us"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1
.end method

.method public getApiUrlAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 162
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlAuthority:Ljava/lang/String;

    return-object v0
.end method

.method public getApiUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlPath:Ljava/lang/String;

    return-object v0
.end method

.method public getApiUrlScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlScheme:Ljava/lang/String;

    return-object v0
.end method

.method public getConnectionTimeOut()I
    .locals 1

    .prologue
    .line 282
    sget v0, Lcom/box/boxjavalibv2/BoxConfig;->mConnectionTimout:I

    return v0
.end method

.method public getCustomQueryParameters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/message/BasicNameValuePair;",
            ">;"
        }
    .end annotation

    .prologue
    .line 379
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mCustomQueryParams:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadUrlAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 262
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlAuthority:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 469
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlPath:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadUrlScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlScheme:Ljava/lang/String;

    return-object v0
.end method

.method public getHttpLoggingEnabled()Z
    .locals 1

    .prologue
    .line 402
    iget-boolean v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mEnableHttpLogging:Z

    return v0
.end method

.method public getOAuthApiUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 443
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthApiUrlPath:Ljava/lang/String;

    return-object v0
.end method

.method public getOAuthUrlAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 326
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlAuthority:Ljava/lang/String;

    return-object v0
.end method

.method public getOAuthUrlScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 310
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlScheme:Ljava/lang/String;

    return-object v0
.end method

.method public getOAuthWebUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 342
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthWebUrlPath:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadUrlAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlAuthority:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 456
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlPath:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadUrlScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 202
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlScheme:Ljava/lang/String;

    return-object v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 302
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public setApiUrlAuthority(Ljava/lang/String;)V
    .locals 0
    .param p1, "authority"    # Ljava/lang/String;

    .prologue
    .line 152
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlAuthority:Ljava/lang/String;

    .line 153
    return-void
.end method

.method public setApiUrlPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 172
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlPath:Ljava/lang/String;

    .line 173
    return-void
.end method

.method public setApiUrlScheme(Ljava/lang/String;)V
    .locals 0
    .param p1, "scheme"    # Ljava/lang/String;

    .prologue
    .line 132
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mApiUrlScheme:Ljava/lang/String;

    .line 133
    return-void
.end method

.method public setAuthUrlScheme(Ljava/lang/String;)V
    .locals 0
    .param p1, "oAuthUrlScheme"    # Ljava/lang/String;

    .prologue
    .line 318
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlScheme:Ljava/lang/String;

    .line 319
    return-void
.end method

.method public setConnectionTimeOut(I)V
    .locals 0
    .param p1, "timeout"    # I

    .prologue
    .line 272
    sput p1, Lcom/box/boxjavalibv2/BoxConfig;->mConnectionTimout:I

    .line 273
    return-void
.end method

.method public setDownloadUrlAuthority(Ljava/lang/String;)V
    .locals 0
    .param p1, "authority"    # Ljava/lang/String;

    .prologue
    .line 252
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlAuthority:Ljava/lang/String;

    .line 253
    return-void
.end method

.method public setDownloadUrlPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "downloadUrlPath"    # Ljava/lang/String;

    .prologue
    .line 477
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlPath:Ljava/lang/String;

    .line 478
    return-void
.end method

.method public setDownloadUrlScheme(Ljava/lang/String;)V
    .locals 0
    .param p1, "scheme"    # Ljava/lang/String;

    .prologue
    .line 232
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mDownloadUrlScheme:Ljava/lang/String;

    .line 233
    return-void
.end method

.method public setEnableHttpLogging(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .prologue
    .line 393
    iput-boolean p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mEnableHttpLogging:Z

    .line 394
    return-void
.end method

.method public setOAuthApiUrlPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "oAuthApiUrlPath"    # Ljava/lang/String;

    .prologue
    .line 451
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthApiUrlPath:Ljava/lang/String;

    .line 452
    return-void
.end method

.method public setOAuthUrlAuthority(Ljava/lang/String;)V
    .locals 0
    .param p1, "oAuthUrlAuthority"    # Ljava/lang/String;

    .prologue
    .line 334
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthUrlAuthority:Ljava/lang/String;

    .line 335
    return-void
.end method

.method public setOAuthUrlPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "oAuthUrlPath"    # Ljava/lang/String;

    .prologue
    .line 350
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mOAuthWebUrlPath:Ljava/lang/String;

    .line 351
    return-void
.end method

.method public setUploadUrlAuthority(Ljava/lang/String;)V
    .locals 0
    .param p1, "authority"    # Ljava/lang/String;

    .prologue
    .line 212
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlAuthority:Ljava/lang/String;

    .line 213
    return-void
.end method

.method public setUploadUrlPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "uploadUrlPath"    # Ljava/lang/String;

    .prologue
    .line 464
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlPath:Ljava/lang/String;

    .line 465
    return-void
.end method

.method public setUploadUrlScheme(Ljava/lang/String;)V
    .locals 0
    .param p1, "scheme"    # Ljava/lang/String;

    .prologue
    .line 192
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUploadUrlScheme:Ljava/lang/String;

    .line 193
    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .locals 0
    .param p1, "agent"    # Ljava/lang/String;

    .prologue
    .line 292
    iput-object p1, p0, Lcom/box/boxjavalibv2/BoxConfig;->mUserAgent:Ljava/lang/String;

    .line 293
    return-void
.end method
