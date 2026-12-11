.class public Lcom/box/restclientv2/authorization/oauthmultithread/MockBoxClient;
.super Lcom/box/boxjavalibv2/BoxClient;
.source "MockBoxClient.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 10
    const-string v0, ""

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/box/boxjavalibv2/BoxClient;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    return-void
.end method


# virtual methods
.method protected createRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;
    .locals 1

    .prologue
    .line 15
    new-instance v0, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;

    invoke-direct {v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;-><init>()V

    return-object v0
.end method

.method public getOAuthManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;
    .locals 1

    .prologue
    .line 20
    new-instance v0, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;

    invoke-direct {v0}, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;-><init>()V

    return-object v0
.end method
