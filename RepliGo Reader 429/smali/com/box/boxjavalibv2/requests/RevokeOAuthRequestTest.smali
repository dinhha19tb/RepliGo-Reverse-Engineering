.class public Lcom/box/boxjavalibv2/requests/RevokeOAuthRequestTest;
.super Ljava/lang/Object;
.source "RevokeOAuthRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testRestMethod()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 21
    new-instance v0, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;

    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-direct {v0, v1, v2, v2}, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)V

    .line 22
    .local v0, "request":Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;
    sget-object v1, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;->getRestMethod()Lcom/box/restclientv2/RestMethod;

    move-result-object v2

    invoke-static {v1, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 16
    const-string v0, "/oauth2/revoke"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/RevokeOAuthRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    return-void
.end method
