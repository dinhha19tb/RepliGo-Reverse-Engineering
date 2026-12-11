.class public Lcom/box/boxjavalibv2/dao/BoxCommentTest;
.super Ljava/lang/Object;
.source "BoxCommentTest.java"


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
            Ljava/io/IOException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 19
    new-instance v6, Ljava/io/File;

    const-string v7, "testdata/user.json"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 20
    .local v5, "userJson":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    const-string v7, "testdata/file.json"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 21
    .local v2, "fileJson":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    const-string v7, "testdata/comment.json"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lorg/apache/commons/io/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 22
    .local v1, "commentJson":Ljava/lang/String;
    const-string v6, "$created_by"

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "$item"

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 23
    const-class v6, Lcom/box/boxjavalibv2/dao/BoxComment;

    invoke-static {v1, v6}, Lcom/box/boxjavalibv2/testutils/TestUtils;->getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;

    move-result-object v3

    check-cast v3, Lcom/box/boxjavalibv2/dao/BoxComment;

    .line 25
    .local v3, "originalComment":Lcom/box/boxjavalibv2/dao/BoxComment;
    new-instance v4, Lcom/box/boxjavalibv2/dao/TestParcel;

    invoke-direct {v4}, Lcom/box/boxjavalibv2/dao/TestParcel;-><init>()V

    .line 26
    .local v4, "parcel":Lcom/box/boxjavalibv2/dao/TestParcel;
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6}, Lcom/box/boxjavalibv2/dao/BoxComment;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 27
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxComment;

    invoke-direct {v0, v4}, Lcom/box/boxjavalibv2/dao/BoxComment;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 29
    .local v0, "comment":Lcom/box/boxjavalibv2/dao/BoxComment;
    const-string v6, "testmessage"

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const/4 v6, 0x1

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->isReplyComment()Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-static {v6, v7}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    .line 31
    return-void
.end method
