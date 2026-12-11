.class public Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;
.super Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;
.source "MockOAuthManager.java"


# static fields
.field public static volatile refreshShouldFail:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, v0, v0, v0, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    .line 19
    return-void
.end method

.method private createMockToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 2
    .param p1, "accessToken"    # Ljava/lang/String;

    .prologue
    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 43
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "access_token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    new-instance v1, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-direct {v1, v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;-><init>(Ljava/util/Map;)V

    return-object v1
.end method


# virtual methods
.method public createOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 1
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 38
    sget-object v0, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->createMockToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    return-object v0
.end method

.method public refreshOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 23
    sget-boolean v1, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->refreshShouldFail:Z

    if-eqz v1, :cond_0

    .line 24
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>()V

    throw v1

    .line 28
    :cond_0
    const-wide/16 v1, 0x3e8

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    :goto_0
    sget-object v1, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->createMockToken(Ljava/lang/String;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    return-object v1

    .line 30
    :catch_0
    move-exception v0

    .line 31
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method
