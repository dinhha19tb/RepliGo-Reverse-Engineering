.class public Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;
.super Lcom/box/restclientv2/authorization/DefaultRequestAuth;
.source "OAuthAuthorization.java"


# static fields
.field private static final BEARER:Ljava/lang/String; = "Bearer"


# instance fields
.field private final mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/authorization/OAuthDataController;)V
    .locals 0
    .param p1, "oAuth"    # Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/box/restclientv2/authorization/DefaultRequestAuth;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    .line 29
    return-void
.end method

.method private getAuthString()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 67
    iget-object v1, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    .line 68
    .local v0, "data":Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bearer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public initOAuthForRequest()V
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->initialize()V

    .line 51
    return-void
.end method

.method public refresh()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 43
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->refresh()V

    .line 44
    return-void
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
    .line 55
    invoke-super {p0, p1}, Lcom/box/restclientv2/authorization/DefaultRequestAuth;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V

    .line 57
    const-string v0, "Authorization"

    invoke-direct {p0}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->getAuthString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/box/restclientv2/interfaces/IBoxRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method public setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V
    .locals 1
    .param p1, "data"    # Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .prologue
    .line 32
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V

    .line 33
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->mOAuth:Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->initialize()V

    .line 34
    return-void
.end method
