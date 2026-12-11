.class public Lcom/box/boxjavalibv2/dao/BoxFolderTest;
.super Ljava/lang/Object;
.source "BoxFolderTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testParcelRoundTrip()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v10, 0x0

    .line 21
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/email.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 23
    .local v0, "emailJson":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/folder.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 24
    .local v2, "folderJson":Ljava/lang/String;
    const-string v7, "$folder_upload_email"

    invoke-virtual {v2, v7, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 25
    const-class v7, Lcom/box/boxjavalibv2/dao/BoxFolder;

    invoke-static {v2, v7}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxFolder;

    .line 27
    .local v1, "folder":Lcom/box/boxjavalibv2/dao/BoxFolder;
    new-instance v4, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v4}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 28
    .local v4, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    invoke-virtual {v1, v4, v10}, Lcom/box/boxjavalibv2/dao/BoxFolder;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 29
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxFolder;

    invoke-direct {v3, v4}, Lcom/box/boxjavalibv2/dao/BoxFolder;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 30
    .local v3, "fromParcel":Lcom/box/boxjavalibv2/dao/BoxFolder;
    invoke-virtual {v3}, Lcom/box/boxjavalibv2/dao/BoxFolder;->getFolderUploadEmail()Lcom/box/boxjavalibv2/dao/BoxEmail;

    move-result-object v7

    new-instance v8, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v9, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v9}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v8, v9}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v7, v8}, Lcom/box/boxjavalibv2/dao/BoxEmail;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v6

    .line 31
    .local v6, "uploadEmailString":Ljava/lang/String;
    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 32
    .local v5, "parts":[Ljava/lang/String;
    const/4 v7, 0x2

    array-length v8, v5

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(II)V

    .line 33
    aget-object v7, v5, v10

    const-string v8, "{"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "}"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    invoke-static {v7}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 34
    const/4 v7, 0x1

    aget-object v7, v5, v7

    const-string v8, "{"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "}"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    invoke-static {v7}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 35
    invoke-virtual {v3}, Lcom/box/boxjavalibv2/dao/BoxFolder;->hasCollaborations()Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-static {v10, v7}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 36
    return-void
.end method
