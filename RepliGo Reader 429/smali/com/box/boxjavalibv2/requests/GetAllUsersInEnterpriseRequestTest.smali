.class public Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "GetAllUsersInEnterpriseRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestDoesNotHaveFilterTermIfNotSupplied()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 40
    new-instance v0, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->setPage(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Ljava/lang/String;)V

    .line 41
    .local v0, "request":Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v1

    const-string v2, "filter_term"

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljunit/framework/Assert;->assertFalse(Z)V

    .line 43
    return-void
.end method

.method public testRequestIsWellFormed()V
    .locals 9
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
    .line 25
    const/16 v7, 0x64

    .line 26
    .local v7, "limit":I
    const/16 v8, 0xc8

    .line 27
    .local v8, "offset":I
    const-string v6, "testfilterterm"

    .line 28
    .local v6, "filterTerm":Ljava/lang/String;
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;

    sget-object v0, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v2, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v3, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    invoke-virtual {v3, v7, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->setPage(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3, v6}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Ljava/lang/String;)V

    .line 31
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v5, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    .line 31
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 33
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    const-string v3, "limit"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    const-string v3, "offset"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v0

    const-string v2, "filter_term"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v6, v0}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 20
    const-string v0, "/users"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    return-void
.end method
