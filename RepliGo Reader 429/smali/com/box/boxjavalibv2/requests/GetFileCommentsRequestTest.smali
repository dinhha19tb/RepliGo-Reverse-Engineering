.class public Lcom/box/boxjavalibv2/requests/GetFileCommentsRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetFileCommentsRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 22
    const-string v6, "testid123"

    .line 24
    .local v6, "id":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v6, v3}, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 25
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 26
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6}, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 25
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 28
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 17
    const-string v0, "/files/123/comments"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    return-void
.end method
