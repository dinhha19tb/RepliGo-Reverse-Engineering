.class public Lcom/box/boxjavalibv2/dao/BoxFileVersionTest;
.super Ljava/lang/Object;
.source "BoxFileVersionTest.java"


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
    .locals 7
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
    new-instance v5, Ljava/io/File;

    const-string v6, "testdata/user.json"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 19
    .local v3, "userJson":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    const-string v6, "testdata/fileversion.json"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 20
    .local v0, "fileJson":Ljava/lang/String;
    const-string v5, "$modified_by"

    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 22
    const-class v5, Lcom/box/boxjavalibv2/dao/BoxFileVersion;

    invoke-static {v0, v5}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxFileVersion;

    .line 24
    .local v1, "original":Lcom/box/boxjavalibv2/dao/BoxFileVersion;
    new-instance v2, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v2}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 25
    .local v2, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5}, Lcom/box/boxjavalibv2/dao/BoxFileVersion;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 26
    new-instance v4, Lcom/box/boxjavalibv2/dao/BoxFileVersion;

    invoke-direct {v4, v2}, Lcom/box/boxjavalibv2/dao/BoxFileVersion;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 28
    .local v4, "version":Lcom/box/boxjavalibv2/dao/BoxFileVersion;
    const-string v5, "testname"

    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxFileVersion;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-void
.end method
