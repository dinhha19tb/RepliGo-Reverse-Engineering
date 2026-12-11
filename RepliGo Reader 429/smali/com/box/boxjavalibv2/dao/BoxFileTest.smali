.class public Lcom/box/boxjavalibv2/dao/BoxFileTest;
.super Ljava/lang/Object;
.source "BoxFileTest.java"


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
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-static {v0, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxFile;

    .line 21
    .local v1, "filev2":Lcom/box/boxjavalibv2/dao/BoxFile;
    new-instance v3, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v3, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v2, Lcom/box/boxjavalibv2/dao/BoxFile;

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/dao/BoxFile;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v2, "fromParcel":Lcom/box/boxjavalibv2/dao/BoxFile;
    const-string v4, "file"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxFile;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v4, "testfileid"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxFile;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v4, "testsha1"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxFile;->getSha1()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v4, "2"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxFile;->getVersionNumber()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    const/4 v4, 0x2

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxFile;->getCommentCount()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 31
    return-void
.end method
