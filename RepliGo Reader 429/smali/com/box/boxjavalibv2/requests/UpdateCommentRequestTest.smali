.class public Lcom/box/boxjavalibv2/requests/UpdateCommentRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UpdateCommentRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 28
    const-string v7, "testid123"

    .line 29
    .local v7, "id":Ljava/lang/String;
    const-string v8, "testmessage456"

    .line 31
    .local v8, "message":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/UpdateCommentRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UpdateCommentRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-static {v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->updateCommentRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v3

    invoke-direct {v1, v0, v2, v7, v3}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;)V

    .line 32
    .local v1, "request":Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 32
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 35
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v6

    .line 36
    .local v6, "entity":Lorg/apache/http/HttpEntity;
    instance-of v0, v6, Lorg/apache/http/entity/StringEntity;

    invoke-static {v0}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 37
    invoke-static {v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->updateCommentRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 38
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 23
    const-string v0, "/comments/123"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/UpdateCommentRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    return-void
.end method
