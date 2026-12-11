.class public Lcom/box/boxjavalibv2/dao/BoxUserTest;
.super Ljava/lang/Object;
.source "BoxUserTest.java"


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
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 18
    new-instance v4, Ljava/io/File;

    const-string v5, "testdata/user.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 19
    .local v3, "userJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxUser;

    invoke-static {v3, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    .line 21
    .local v1, "original":Lcom/box/boxjavalibv2/dao/BoxUser;
    new-instance v2, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v2}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v2, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    invoke-virtual {v1, v2, v6}, Lcom/box/boxjavalibv2/dao/BoxUser;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    invoke-direct {v0, v2}, Lcom/box/boxjavalibv2/dao/BoxUser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v0, "fromParcel":Lcom/box/boxjavalibv2/dao/BoxUser;
    const-string v4, "user"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v4, "testuserid"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v4, "testname"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v4, "testrole"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getRole()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    const-string v4, "testlanguage"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const/16 v4, 0x3e7

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceAmount()Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Double;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 31
    const/16 v4, 0x22b

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceUsed()Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Double;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 32
    const/16 v4, 0x3e8

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getMaxUploadSize()Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Double;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 33
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->isSyncEnabled()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v7, v4}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 34
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->canSeeManagedUsers()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v6, v4}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 35
    const-string v4, "teststatus"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getStatus()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v4, "testjobtitle"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getJobTitle()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v4, "123"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getPhone()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    const-string v4, "testaddress"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getAddress()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string v4, "http://testboxavatarurl.com"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getAvatarUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->isExemptFromDeviceLimits()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v7, v4}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 41
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->isExemptFromLoginVerification()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v6, v4}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 42
    return-void
.end method
