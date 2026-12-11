.class public Lcom/box/boxjavalibv2/dao/BoxOAuthTokenTest;
.super Ljava/lang/Object;
.source "BoxOAuthTokenTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testParcelRoundTrip()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 18
    new-instance v4, Ljava/io/File;

    const-string v5, "testdata/oauthdata.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "oauthdataJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-static {v1, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 21
    .local v2, "original":Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    new-instance v3, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v3, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-direct {v0, v3}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v0, "oauthdata":Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    const-string v4, "testaccesstoken"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getAccessToken()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const/16 v4, 0xa

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getExpiresIn()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 27
    const-string v4, "testtokentype"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getTokenType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v4, "testrefreshtoken"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getRefreshToken()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-void
.end method
