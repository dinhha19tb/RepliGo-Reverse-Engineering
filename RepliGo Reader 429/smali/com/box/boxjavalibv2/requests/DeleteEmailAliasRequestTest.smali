.class public Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "DeleteEmailAliasRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 11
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
    .line 24
    const-string v3, "testuserid"

    .line 25
    .local v3, "userId":Ljava/lang/String;
    const-string v4, "testemailid"

    .line 26
    .local v4, "emailId":Ljava/lang/String;
    new-instance v0, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 28
    .local v0, "request":Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v7

    .line 29
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v4}, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xc8

    sget-object v10, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    move-object v5, p0

    move-object v6, v0

    .line 28
    invoke-virtual/range {v5 .. v10}, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 31
    return-void
.end method

.method public testUri()V
    .locals 3
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 19
    const-string v0, "/users/123/email_aliases/456"

    const-string v1, "123"

    const-string v2, "456"

    invoke-static {v1, v2}, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;->getUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    return-void
.end method
