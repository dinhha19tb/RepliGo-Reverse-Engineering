.class public Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetFolderTrashItemsRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 27
    const-string v9, "testid123"

    .line 28
    .local v9, "id":Ljava/lang/String;
    const/4 v10, 0x5

    .line 29
    .local v10, "limit":I
    const/4 v11, 0x2

    .line 30
    .local v11, "offset":I
    const-string v6, "fieldA"

    .line 31
    .local v6, "fieldA":Ljava/lang/String;
    const-string v7, "fieldB"

    .line 32
    .local v7, "fieldB":Ljava/lang/String;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .local v8, "fields":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 37
    invoke-static {v10, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->getTrashItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addFields(Ljava/util/List;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    move-result-object v0

    .line 36
    check-cast v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    invoke-direct {v1, v2, v3, v9, v0}, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)V

    .line 38
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 38
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 41
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v12

    .line 42
    .local v12, "queries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v0, "limit"

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v0, "offset"

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v0, "fields"

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 22
    const-string v0, "/folders/123/trash/items"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/GetFolderTrashItemsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    return-void
.end method
