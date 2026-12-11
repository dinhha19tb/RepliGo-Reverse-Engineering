.class public Lcom/box/boxjavalibv2/dao/BoxEmailTest;
.super Ljava/lang/Object;
.source "BoxEmailTest.java"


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

    const-string v5, "testdata/email.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "emailJson":Ljava/lang/String;
    const-class v4, Lcom/box/boxjavalibv2/dao/BoxEmail;

    invoke-static {v1, v4}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxEmail;

    .line 21
    .local v0, "email":Lcom/box/boxjavalibv2/dao/BoxEmail;
    new-instance v3, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 22
    .local v3, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/box/boxjavalibv2/dao/BoxEmail;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 23
    new-instance v2, Lcom/box/boxjavalibv2/dao/BoxEmail;

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/dao/BoxEmail;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 24
    .local v2, "fromParcel":Lcom/box/boxjavalibv2/dao/BoxEmail;
    const-string v4, "testaccess"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxEmail;->getAccess()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    const-string v4, "testemail@box.com"

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxEmail;->getEmail()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    return-void
.end method
