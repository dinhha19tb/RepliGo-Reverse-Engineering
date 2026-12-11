.class public Lcom/box/boxjavalibv2/requests/GetPreviewRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetPreviewRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 25
    const-string v8, "testid123"

    .line 26
    .local v8, "id":Ljava/lang/String;
    const-string v9, "png"

    .line 27
    .local v9, "extension":Ljava/lang/String;
    const/16 v21, 0x1

    .line 28
    .local v21, "page":I
    const/16 v20, 0x2

    .line 29
    .local v20, "minWidth":I
    const/16 v18, 0x4

    .line 30
    .local v18, "maxWidth":I
    const/16 v19, 0x3

    .line 31
    .local v19, "minHeight":I
    const/16 v17, 0x5

    .line 33
    .local v17, "maxHeight":I
    move/from16 v0, v21

    move/from16 v1, v20

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v4, v17

    invoke-static {v0, v1, v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->pagePreviewRequestObject(IIIII)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v10

    .line 34
    .local v10, "requestObject":Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    new-instance v5, Lcom/box/boxjavalibv2/requests/PreviewRequest;

    sget-object v6, Lcom/box/boxjavalibv2/requests/GetPreviewRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v7, Lcom/box/boxjavalibv2/requests/GetPreviewRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct/range {v5 .. v10}, Lcom/box/boxjavalibv2/requests/PreviewRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)V

    .line 35
    .local v5, "request":Lcom/box/boxjavalibv2/requests/PreviewRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v13

    .line 36
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v9}, Lcom/box/boxjavalibv2/requests/PreviewRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0xc8

    sget-object v16, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object/from16 v11, p0

    move-object v12, v5

    .line 35
    invoke-virtual/range {v11 .. v16}, Lcom/box/boxjavalibv2/requests/GetPreviewRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 38
    invoke-virtual {v5}, Lcom/box/boxjavalibv2/requests/PreviewRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v22

    .line 39
    .local v22, "queries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v6, "min_width"

    move-object/from16 v0, v22

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v6, "max_width"

    move-object/from16 v0, v22

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v6, "min_height"

    move-object/from16 v0, v22

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v6, "max_height"

    move-object/from16 v0, v22

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v6, "page"

    move-object/from16 v0, v22

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method public testUri()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 20
    const-string v0, "/files/123/preview.png"

    const-string v1, "123"

    const-string v2, "png"

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/PreviewRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    return-void
.end method
