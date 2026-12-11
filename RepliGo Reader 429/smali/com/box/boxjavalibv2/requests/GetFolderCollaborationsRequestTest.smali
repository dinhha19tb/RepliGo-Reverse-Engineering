.class public Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetFolderCollaborationsRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testNoStatusSetInRequestIfInputNullStatus()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 35
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    const-string v4, "1"

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 37
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    .line 38
    .local v0, "queries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v2, "status"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljunit/framework/Assert;->assertFalse(Z)V

    .line 39
    return-void
.end method

.method public testRequestIsWellFormed()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 26
    const-string v6, "testfolderid123"

    .line 28
    .local v6, "folderId":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    invoke-direct {v1, v0, v2, v6, v3}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 29
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 30
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 29
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 31
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 21
    const-string v0, "/folders/123/collaborations"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/GetFolderCollaborationsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    return-void
.end method
