.class public Lcom/box/boxjavalibv2/dao/BoxCollaborationTest;
.super Ljava/lang/Object;
.source "BoxCollaborationTest.java"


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
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 19
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/user.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 21
    .local v6, "userJson":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/email.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 22
    .local v2, "emailJson":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/folder.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 23
    .local v3, "folderJson":Ljava/lang/String;
    const-string v7, "$folder_upload_email"

    invoke-virtual {v3, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 25
    new-instance v7, Ljava/io/File;

    const-string v8, "testdata/collaboration.json"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 26
    .local v1, "collabJson":Ljava/lang/String;
    const-string v7, "$created_by"

    invoke-virtual {v1, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "$item"

    invoke-virtual {v7, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 28
    const-class v7, Lcom/box/boxjavalibv2/dao/BoxCollaboration;

    invoke-static {v1, v7}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v4

    check-cast v4, Lcom/box/boxjavalibv2/dao/BoxCollaboration;

    .line 29
    .local v4, "originalCollab":Lcom/box/boxjavalibv2/dao/BoxCollaboration;
    new-instance v5, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v5}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 30
    .local v5, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 31
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxCollaboration;

    invoke-direct {v0, v5}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 33
    .local v0, "collab":Lcom/box/boxjavalibv2/dao/BoxCollaboration;
    const-string v7, "collaboration"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v7, "testexpiresat"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getExpiresAt()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const-string v7, "teststatus"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getStatus()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v7, "testrole"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getRole()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v7, "testacknowledgedat"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getAcknowledgedAt()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    return-void
.end method
