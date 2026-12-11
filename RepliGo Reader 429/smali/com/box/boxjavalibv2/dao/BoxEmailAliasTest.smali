.class public Lcom/box/boxjavalibv2/dao/BoxEmailAliasTest;
.super Ljava/lang/Object;
.source "BoxEmailAliasTest.java"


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

    const-string v5, "testdata/emailalias.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "emailJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    invoke-static {v1, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    .line 21
    .local v2, "originalEmail":Lcom/box/boxjavalibv2/dao/BoxEmailAlias;
    new-instance v3, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v3, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    invoke-direct {v0, v3}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 25
    .local v0, "email":Lcom/box/boxjavalibv2/dao/BoxEmailAlias;
    const/4 v4, 0x1

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->isConfirmed()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 26
    const-string v4, "testemail@testemail.com"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->getEmail()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    return-void
.end method
