.class public Lcom/box/boxandroidlibv2/BoxAndroidClient;
.super Lcom/box/boxjavalibv2/BoxClient;
.source "BoxAndroidClient.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 37
    invoke-direct {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 0
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .param p3, "resourcehub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p4, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/box/boxjavalibv2/BoxClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 33
    return-void
.end method


# virtual methods
.method protected createResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .locals 1

    .prologue
    .line 42
    new-instance v0, Lcom/box/boxandroidlibv2/jsonparsing/AndroidBoxResourceHub;

    invoke-direct {v0}, Lcom/box/boxandroidlibv2/jsonparsing/AndroidBoxResourceHub;-><init>()V

    return-object v0
.end method

.method public getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;
    .locals 1

    .prologue
    .line 47
    invoke-static {}, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->getInstance()Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    move-result-object v0

    return-object v0
.end method

.method protected getOAuthTokenFromMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 2
    .param p1, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 52
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    invoke-super {p0, p1}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthTokenFromMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;-><init>(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V

    return-object v0
.end method
