.class public Lcom/box/boxjavalibv2/requests/UpdateUserRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "UpdateUserRequestTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/RequestTestBase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRequestIsWellFormed()V
    .locals 30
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
    .line 29
    const/16 v20, 0x1

    .line 30
    .local v20, "removeEnterprise":Z
    const/16 v17, 0x1

    .line 31
    .local v17, "notify":Z
    const-string v27, "tstuserid"

    .line 32
    .local v27, "userId":Ljava/lang/String;
    const-string v16, "testname"

    .line 33
    .local v16, "name":Ljava/lang/String;
    const-string v21, "testrole"

    .line 34
    .local v21, "role":Ljava/lang/String;
    const-string v15, "tetstlan"

    .line 35
    .local v15, "language":Ljava/lang/String;
    const-string v26, "testtitle"

    .line 36
    .local v26, "title":Ljava/lang/String;
    const-string v19, "testphone"

    .line 37
    .local v19, "phone":Ljava/lang/String;
    const-string v8, "testaddress"

    .line 38
    .local v8, "address":Ljava/lang/String;
    const-string v24, "teststatus"

    .line 39
    .local v24, "status":Ljava/lang/String;
    const/16 v25, 0x1

    .line 40
    .local v25, "sync":Z
    const/16 v23, 0x7b

    .line 41
    .local v23, "space":I
    const/16 v22, 0x1

    .line 42
    .local v22, "seeManaged":Z
    const/4 v11, 0x1

    .line 43
    .local v11, "exemptLimit":Z
    const/4 v12, 0x1

    .line 44
    .local v12, "exemptLogin":Z
    const-string v13, "testkey1"

    .line 45
    .local v13, "key1":Ljava/lang/String;
    const-string v28, "testvalue1"

    .line 46
    .local v28, "value1":Ljava/lang/String;
    const-string v14, "testkey2"

    .line 47
    .local v14, "key2":Ljava/lang/String;
    const-string v29, "testvalue2"

    .line 48
    .local v29, "value2":Ljava/lang/String;
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 49
    .local v9, "codes":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, v28

    invoke-virtual {v9, v13, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    move-object/from16 v0, v29

    invoke-virtual {v9, v14, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-static/range {v17 .. v17}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->updateUserInfoRequestObject(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    move-object/from16 v0, v21

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setLanguage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    .line 53
    move/from16 v0, v25

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSyncEnabled(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    move-object/from16 v0, v26

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setJobTitle(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setPhone(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setAddress(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    move/from16 v0, v23

    int-to-double v4, v0

    invoke-virtual {v2, v4, v5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSpaceAmount(D)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    invoke-virtual {v2, v9}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setTrackingCodes(Ljava/util/LinkedHashMap;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    .line 54
    move/from16 v0, v22

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setCanSeeManagedUsers(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromDeviceLimits(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v2

    invoke-virtual {v2, v12}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromLoginVerification(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v18

    .line 55
    .local v18, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    if-eqz v20, :cond_0

    .line 56
    const/4 v2, 0x0

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setEnterprise(Lcom/box/boxjavalibv2/dao/BoxEnterprise;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    .line 58
    :cond_0
    new-instance v3, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;

    sget-object v2, Lcom/box/boxjavalibv2/requests/UpdateUserRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v4, Lcom/box/boxjavalibv2/requests/UpdateUserRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    move-object/from16 v0, v27

    move-object/from16 v1, v18

    invoke-direct {v3, v2, v4, v0, v1}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 59
    .local v3, "request":Lcom/box/boxjavalibv2/requests/UpdateUserRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v4

    .line 60
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v27 .. v27}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xc8

    sget-object v7, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    move-object/from16 v2, p0

    .line 59
    invoke-virtual/range {v2 .. v7}, Lcom/box/boxjavalibv2/requests/UpdateUserRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 62
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;->getQueryParams()Ljava/util/Map;

    move-result-object v2

    const-string v5, "notify"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v4, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v3}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    .line 65
    .local v10, "entity":Lorg/apache/http/HttpEntity;
    instance-of v2, v10, Lorg/apache/http/entity/StringEntity;

    invoke-static {v2}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 67
    invoke-virtual/range {v18 .. v18}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v10}, Lcom/box/boxjavalibv2/requests/UpdateUserRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 68
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 24
    const-string v0, "/users/123"

    const-string v1, "123"

    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    return-void
.end method
