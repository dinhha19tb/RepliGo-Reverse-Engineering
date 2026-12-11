.class public Lcom/box/boxjavalibv2/dao/BoxSharedLinkTest;
.super Ljava/lang/Object;
.source "BoxSharedLinkTest.java"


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

    const-string v5, "testdata/sharedlink.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 19
    .local v3, "sharedJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxSharedLink;

    invoke-static {v3, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxSharedLink;

    .line 21
    .local v1, "original":Lcom/box/boxjavalibv2/dao/BoxSharedLink;
    new-instance v2, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v2}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v2, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxSharedLink;

    invoke-direct {v0, v2}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v0, "fromParcel":Lcom/box/boxjavalibv2/dao/BoxSharedLink;
    const-string v4, "testurl"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v4, "downloadurl"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getDownloadUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const/4 v4, 0x1

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->isPasswordEnabled()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 28
    const-string v4, "testunsharedat"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getUnsharedAt()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    const/16 v4, 0x63

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getDownloadCount()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 30
    const-string v4, "testaccess"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getAccess()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    return-void
.end method
