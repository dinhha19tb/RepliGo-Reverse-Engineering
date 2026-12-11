.class public Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UpdateItemInfoRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testFileRequestIsWellFormed()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 35
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 36
    return-void
.end method

.method public testFolderRequestIsWellFormed()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 30
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 31
    return-void
.end method

.method public testRequestIsWellFormed(Lcom/box/boxjavalibv2/dao/BoxResourceType;)V
    .locals 12
    .param p1, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 40
    const-string v3, "testid123"

    .line 41
    .local v3, "id":Ljava/lang/String;
    const-string v11, "testparentid456"

    .line 43
    .local v11, "parentId":Ljava/lang/String;
    new-instance v0, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->updateFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v4

    invoke-virtual {v4, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)V

    .line 45
    .local v0, "request":Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v6

    .line 46
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, p1}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc8

    sget-object v9, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object v4, p0

    move-object v5, v0

    .line 45
    invoke-virtual/range {v4 .. v9}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 48
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    .line 49
    .local v10, "entity":Lorg/apache/http/HttpEntity;
    instance-of v1, v10, Lorg/apache/http/entity/StringEntity;

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 50
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->updateFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->setParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    invoke-virtual {p0, v1, v10}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 51
    return-void
.end method

.method public testUri()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 24
    const-string v0, "/files/123"

    const-string v1, "123"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    const-string v0, "/folders/123"

    const-string v1, "123"

    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/UpdateItemInfoRequest;->getUri(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    return-void
.end method
