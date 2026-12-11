.class public Lcom/box/boxjavalibv2/testutils/TestUtils;
.super Ljava/lang/Object;
.source "TestUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createTempFile(Ljava/lang/String;)Ljava/io/File;
    .locals 3
    .param p0, "fileContent"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 16
    const-string v1, "tmp"

    const-string v2, "tmp"

    invoke-static {v1, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 17
    .local v0, "tmp":Ljava/io/File;
    invoke-static {v0, p0}, Lorg/apache/commons/io/FileUtils;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 18
    return-object v0
.end method

.method public static getFromJSON(Ljava/lang/String;Ljava/lang/Class;)Lcom/box/boxjavalibv2/dao/BoxObject;
    .locals 2
    .param p0, "json"    # Ljava/lang/String;
    .param p1, "cls"    # Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v1, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    .line 24
    .local v0, "jsonParser":Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;
    invoke-virtual {v0, p0, p1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->parseIntoBoxObjectQuietly(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxObject;

    return-object v1
.end method
