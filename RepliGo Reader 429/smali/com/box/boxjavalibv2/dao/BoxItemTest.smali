.class public Lcom/box/boxjavalibv2/dao/BoxItemTest;
.super Ljava/lang/Object;
.source "BoxItemTest.java"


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
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 18
    new-instance v4, Ljava/io/File;

    const-string v5, "testdata/file.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 19
    .local v0, "fileJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxItem;

    invoke-static {v0, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxItem;

    .line 21
    .local v2, "originalItem":Lcom/box/boxjavalibv2/dao/BoxItem;
    new-instance v3, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v3, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/box/boxjavalibv2/dao/BoxItem;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v1, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-direct {v1, v3}, Lcom/box/boxjavalibv2/dao/BoxFile;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v1, "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    instance-of v4, v1, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-static {v4}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 26
    const-string v4, "file"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v4, "testfileid"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v4, "testcreatedat"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getCreatedAt()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    const-string v4, "testmodifiedat"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getModifiedAt()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-string v4, "testetag"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getEtag()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v4, "testsequenceid"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getSequenceId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    const-string v4, "testname"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v4, "testdescription"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getDescription()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getSize()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    const-string v4, "testitemstatus"

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getItemStatus()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    return-void
.end method
