.class public Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;
.super Lcom/box/restclientv2/authorization/DefaultRequestAuth;
.source "SharedLinkAuthorization.java"


# static fields
.field private static final HEADER_NAME:Ljava/lang/String; = "BoxApi"


# instance fields
.field private final mOauth:Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

.field private mPassword:Ljava/lang/String;

.field private final mSharedLink:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "oauth"    # Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;
    .param p2, "sharedLink"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;

    .prologue
    .line 30
    invoke-direct {p0}, Lcom/box/restclientv2/authorization/DefaultRequestAuth;-><init>()V

    .line 21
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mPassword:Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mOauth:Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    .line 32
    iput-object p2, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mSharedLink:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mPassword:Ljava/lang/String;

    .line 34
    return-void
.end method


# virtual methods
.method public getAuthString()Ljava/lang/StringBuilder;
    .locals 3

    .prologue
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    .local v0, "sbr":Ljava/lang/StringBuilder;
    const-string v1, "shared_link="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mSharedLink:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    iget-object v1, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mPassword:Ljava/lang/String;

    invoke-static {v1}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 63
    const-string v1, "&shared_link_password="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mPassword:Ljava/lang/String;

    invoke-static {v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    :cond_0
    return-object v0
.end method

.method public setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V
    .locals 2
    .param p1, "request"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 48
    invoke-super {p0, p1}, Lcom/box/restclientv2/authorization/DefaultRequestAuth;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 49
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mOauth:Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 50
    const-string v0, "BoxApi"

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->getAuthString()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0
    .param p1, "password"    # Ljava/lang/String;

    .prologue
    .line 43
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;->mPassword:Ljava/lang/String;

    .line 44
    return-void
.end method
