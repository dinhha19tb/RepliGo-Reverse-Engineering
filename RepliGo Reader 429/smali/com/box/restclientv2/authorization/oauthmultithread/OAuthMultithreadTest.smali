.class public Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;
.super Ljava/lang/Object;
.source "OAuthMultithreadTest.java"


# instance fields
.field private client:Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private aThreadMakesCallsRandomly()Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 66
    new-instance v0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest$1;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest$1;-><init>(Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;)V

    return-object v0
.end method

.method static synthetic access$0(Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 93
    invoke-direct {p0}, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->makeRequestAndGetStatusCode()I

    move-result v0

    return v0
.end method

.method private createOAuthDataController(Z)V
    .locals 3
    .param p1, "autoRefresh"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 102
    new-instance v0, Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;

    invoke-direct {v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;-><init>()V

    iput-object v0, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->client:Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;

    .line 103
    iget-object v0, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->client:Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;

    invoke-virtual {v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    iget-object v1, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->client:Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;

    invoke-virtual {v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;->getOAuthManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->createOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V

    .line 104
    return-void
.end method

.method private makeRequestAndGetStatusCode()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 94
    new-instance v1, Lcom/box/restclientv2/authorization/oauthmultithread/MockRequest;

    invoke-direct {v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRequest;-><init>()V

    .line 95
    .local v1, "request":Lcom/box/restclientv2/authorization/oauthmultithread/MockRequest;
    new-instance v3, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    iget-object v4, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->client:Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;

    invoke-virtual {v4}, Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;-><init>(Lcom/box/boxjavalibv2/authorization/OAuthDataController;)V

    invoke-virtual {v1, v3}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 96
    new-instance v0, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;

    invoke-direct {v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;-><init>()V

    .line 97
    .local v0, "client":Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;
    invoke-virtual {v0, v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v2

    check-cast v2, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 98
    .local v2, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    invoke-virtual {v2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getResponseStatusCode()I

    move-result v3

    return v3
.end method


# virtual methods
.method public testMultipleThreadUsingOAuth()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v5, 0x1

    .line 23
    const/4 v3, 0x0

    sput-boolean v3, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->refreshShouldFail:Z

    .line 24
    const-string v3, "testa"

    sput-object v3, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    .line 25
    invoke-direct {p0, v5}, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->createOAuthDataController(Z)V

    .line 27
    const/4 v1, 0x1

    .line 28
    .local v1, "numThreads":I
    new-array v2, v1, [Ljava/lang/Thread;

    .line 29
    .local v2, "threads":[Ljava/lang/Thread;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 33
    const/4 v0, 0x0

    :goto_1
    if-lt v0, v1, :cond_1

    .line 38
    const-wide/16 v3, 0xbb8

    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :goto_2
    const-string v3, "testb"

    sput-object v3, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    .line 46
    const-wide/16 v3, 0xbb8

    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 52
    :goto_3
    sput-boolean v5, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->refreshShouldFail:Z

    .line 53
    const-string v3, "testc"

    sput-object v3, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    .line 55
    const-wide/16 v3, 0xbb8

    :try_start_2
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    .line 59
    :goto_4
    const/4 v0, 0x0

    :goto_5
    if-lt v0, v1, :cond_2

    .line 63
    return-void

    .line 30
    :cond_0
    invoke-direct {p0}, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->aThreadMakesCallsRandomly()Ljava/lang/Thread;

    move-result-object v3

    aput-object v3, v2, v0

    .line 29
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 34
    :cond_1
    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 60
    :cond_2
    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 59
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 40
    :catch_0
    move-exception v3

    goto :goto_2

    .line 48
    :catch_1
    move-exception v3

    goto :goto_3

    .line 57
    :catch_2
    move-exception v3

    goto :goto_4
.end method
