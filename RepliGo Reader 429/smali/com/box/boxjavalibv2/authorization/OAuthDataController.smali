.class public Lcom/box/boxjavalibv2/authorization/OAuthDataController;
.super Ljava/lang/Object;
.source "OAuthDataController.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IAuthDataController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;
    }
.end annotation


# static fields
.field private static final WAIT:I = 0x64

.field private static final WAIT_TIME_OUT:I = 0xea60


# instance fields
.field private volatile locked:Z

.field private mAutoRefresh:Z

.field private final mClient:Lcom/box/boxjavalibv2/BoxClient;

.field private final mClientId:Ljava/lang/String;

.field private final mClientSecret:Ljava/lang/String;

.field private mDeviceId:Ljava/lang/String;

.field private mDeviceName:Ljava/lang/String;

.field private mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

.field private mTokenState:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

.field private mWaitTimeOut:I

.field private refreshListener:Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/BoxClient;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .param p1, "boxClient"    # Lcom/box/boxjavalibv2/BoxClient;
    .param p2, "clientId"    # Ljava/lang/String;
    .param p3, "clientSecret"    # Ljava/lang/String;
    .param p4, "autoRefresh"    # Z

    .prologue
    const/4 v0, 0x0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceId:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceName:Ljava/lang/String;

    .line 35
    sget-object v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->PRE_CREATION:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    iput-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mTokenState:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    .line 37
    const v0, 0xea60

    iput v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mWaitTimeOut:I

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->locked:Z

    .line 58
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClient:Lcom/box/boxjavalibv2/BoxClient;

    .line 59
    iput-object p2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientId:Ljava/lang/String;

    .line 60
    iput-object p3, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientSecret:Ljava/lang/String;

    .line 61
    iput-boolean p4, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mAutoRefresh:Z

    .line 62
    return-void
.end method

.method private doRefresh()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 267
    sget-object v2, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->REFRESHING:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    invoke-virtual {p0, v2}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V

    .line 269
    :try_start_0
    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientId:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientSecret:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->refreshOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v1

    .line 270
    .local v1, "requestObj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    const-string v2, "device_id"

    iget-object v3, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 271
    const-string v2, "device_name"

    iget-object v3, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 272
    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClient:Lcom/box/boxjavalibv2/BoxClient;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->refreshOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 273
    sget-object v2, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->AVAILABLE:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    invoke-virtual {p0, v2}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V

    .line 274
    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->refreshListener:Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;

    if-eqz v2, :cond_0

    .line 275
    iget-object v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->refreshListener:Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;

    iget-object v3, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-interface {v2, v3}, Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;->onRefresh(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 278
    :cond_0
    invoke-direct {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->unlock()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 284
    return-void

    .line 280
    .end local v1    # "requestObj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    :catch_0
    move-exception v0

    .line 281
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->FAIL:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    invoke-virtual {p0, v2}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V

    .line 282
    new-instance v2, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>(Z)V

    throw v2
.end method

.method private doWait()V
    .locals 3

    .prologue
    .line 291
    const-wide/16 v1, 0x64

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    :goto_0
    return-void

    .line 293
    :catch_0
    move-exception v0

    .line 294
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method private getAuthData([I)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 4
    .param p1, "numRetry"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 207
    aget v0, p1, v3

    .line 208
    .local v0, "num":I
    mul-int/lit8 v1, v0, 0x64

    iget v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mWaitTimeOut:I

    if-le v1, v2, :cond_0

    .line 209
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>()V

    throw v1

    .line 212
    :cond_0
    invoke-virtual {p0, v3}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAndSetLock(Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 213
    iget-object v1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 221
    :goto_0
    return-object v1

    .line 216
    :cond_1
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getTokenState()Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    move-result-object v1

    sget-object v2, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->FAIL:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    if-ne v1, v2, :cond_2

    .line 217
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>()V

    throw v1

    .line 219
    :cond_2
    invoke-direct {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->doWait()V

    .line 220
    aget v1, p1, v3

    add-int/lit8 v1, v1, 0x1

    aput v1, p1, v3

    .line 221
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData([I)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    goto :goto_0
.end method

.method private unlock()V
    .locals 1

    .prologue
    .line 253
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->locked:Z

    .line 254
    return-void
.end method


# virtual methods
.method public addOAuthRefreshListener(Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;

    .prologue
    .line 299
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->refreshListener:Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;

    .line 300
    return-void
.end method

.method public declared-synchronized getAndSetLock(Z)Z
    .locals 3
    .param p1, "doLock"    # Z

    .prologue
    const/4 v1, 0x1

    .line 233
    monitor-enter p0

    const/4 v0, 0x0

    .line 234
    .local v0, "lockRetrieved":Z
    if-eqz p1, :cond_1

    .line 235
    :try_start_0
    iget-boolean v1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->locked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 236
    const/4 v0, 0x0

    .line 246
    :goto_0
    monitor-exit p0

    return v0

    .line 239
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    iput-boolean v1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->locked:Z

    .line 240
    const/4 v0, 0x1

    .line 242
    goto :goto_0

    .line 244
    :cond_1
    iget-boolean v2, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->locked:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    const/4 v0, 0x0

    :goto_1
    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    .line 233
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method public getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 172
    const/4 v1, 0x1

    new-array v0, v1, [I

    .line 173
    .local v0, "num":[I
    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData([I)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic getAuthData()Lcom/box/boxjavalibv2/interfaces/IAuthData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    return-object v0
.end method

.method public getAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClient:Lcom/box/boxjavalibv2/BoxClient;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getOAuthUrlAuthority()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClientId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientId:Ljava/lang/String;

    return-object v0
.end method

.method public getClientSecret()Ljava/lang/String;
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClientSecret:Ljava/lang/String;

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClient:Lcom/box/boxjavalibv2/BoxClient;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getOAuthUrlScheme()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTokenState()Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;
    .locals 1

    .prologue
    .line 145
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mTokenState:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    return-object v0
.end method

.method public getUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mClient:Lcom/box/boxjavalibv2/BoxClient;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getOAuthWebUrlPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public initialize()V
    .locals 1

    .prologue
    .line 160
    sget-object v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->AVAILABLE:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V

    .line 161
    invoke-direct {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->unlock()V

    .line 162
    return-void
.end method

.method public refresh()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    .line 184
    invoke-virtual {p0, v2}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAndSetLock(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 185
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 196
    :goto_0
    return-void

    .line 188
    :cond_0
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getTokenState()Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    move-result-object v0

    sget-object v1, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->FAIL:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mAutoRefresh:Z

    if-nez v0, :cond_2

    .line 189
    :cond_1
    sget-object v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;->FAIL:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V

    .line 190
    new-instance v0, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;

    invoke-direct {v0, v2}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>(Z)V

    throw v0

    .line 193
    :cond_2
    invoke-direct {p0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->doRefresh()V

    goto :goto_0
.end method

.method public setAutoRefreshOAuth(Z)V
    .locals 0
    .param p1, "autoRefresh"    # Z

    .prologue
    .line 70
    iput-boolean p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mAutoRefresh:Z

    .line 71
    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceId"    # Ljava/lang/String;

    .prologue
    .line 128
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceId:Ljava/lang/String;

    .line 129
    return-void
.end method

.method public setDeviceName(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceName"    # Ljava/lang/String;

    .prologue
    .line 138
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mDeviceName:Ljava/lang/String;

    .line 139
    return-void
.end method

.method public setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V
    .locals 0
    .param p1, "token"    # Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .prologue
    .line 118
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mOAuthToken:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 119
    return-void
.end method

.method public setTokenState(Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;)V
    .locals 0
    .param p1, "tokenState"    # Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    .prologue
    .line 153
    iput-object p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mTokenState:Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    .line 154
    return-void
.end method

.method public setWaitTimeOut(I)V
    .locals 0
    .param p1, "timeout"    # I

    .prologue
    .line 79
    iput p1, p0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->mWaitTimeOut:I

    .line 80
    return-void
.end method
