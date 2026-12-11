.class public Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequestTest;
.super Lcom/box/boxjavalibv2/requests/RequestTestBase;
.source "CreateEnterpriseUserRequestTest.java"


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
    .locals 27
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
    const-string v16, "testname"

    .line 30
    .local v16, "name":Ljava/lang/String;
    const-string v15, "testlogin"

    .line 31
    .local v15, "login":Ljava/lang/String;
    const-string v18, "testrole"

    .line 32
    .local v18, "role":Ljava/lang/String;
    const-string v14, "tetstlan"

    .line 33
    .local v14, "language":Ljava/lang/String;
    const-string v23, "testtitle"

    .line 34
    .local v23, "title":Ljava/lang/String;
    const-string v17, "testphone"

    .line 35
    .local v17, "phone":Ljava/lang/String;
    const-string v7, "testaddress"

    .line 36
    .local v7, "address":Ljava/lang/String;
    const-string v21, "teststatus"

    .line 37
    .local v21, "status":Ljava/lang/String;
    const/16 v22, 0x1

    .line 38
    .local v22, "sync":Z
    const/16 v20, 0x7b

    .line 39
    .local v20, "space":I
    const/16 v19, 0x1

    .line 40
    .local v19, "seeManaged":Z
    const/4 v10, 0x1

    .line 41
    .local v10, "exemptLimit":Z
    const/4 v11, 0x1

    .line 42
    .local v11, "exemptLogin":Z
    const-string v12, "testkey1"

    .line 43
    .local v12, "key1":Ljava/lang/String;
    const-string v25, "testvalue1"

    .line 44
    .local v25, "value1":Ljava/lang/String;
    const-string v13, "testkey2"

    .line 45
    .local v13, "key2":Ljava/lang/String;
    const-string v26, "testvalue2"

    .line 46
    .local v26, "value2":Ljava/lang/String;
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 47
    .local v8, "codes":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, v25

    invoke-virtual {v8, v12, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    move-object/from16 v0, v26

    invoke-virtual {v8, v13, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    new-instance v2, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;

    sget-object v1, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequestTest;->CONFIG:Lcom/box/restclientv2/interfaces/IBoxConfig;

    sget-object v3, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequestTest;->JSON_PARSER:Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    .line 51
    invoke-static/range {v15 .. v16}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->createEnterpriseUserRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    invoke-virtual {v4, v14}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setLanguage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move/from16 v0, v22

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSyncEnabled(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move-object/from16 v0, v23

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setJobTitle(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setPhone(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    .line 52
    invoke-virtual {v4, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setAddress(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move/from16 v0, v20

    int-to-double v5, v0

    invoke-virtual {v4, v5, v6}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSpaceAmount(D)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setTrackingCodes(Ljava/util/LinkedHashMap;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setCanSeeManagedUsers(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    move-object/from16 v0, v21

    invoke-virtual {v4, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setStatus(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    .line 53
    invoke-virtual {v4, v10}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromDeviceLimits(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    invoke-virtual {v4, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromLoginVerification(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v4

    .line 50
    invoke-direct {v2, v1, v3, v4}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 54
    .local v2, "request":Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlAuthority()Ljava/lang/String;

    move-result-object v3

    .line 55
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/BoxConfig;->getApiUrlPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;->getUri()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xc9

    sget-object v6, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object/from16 v1, p0

    .line 54
    invoke-virtual/range {v1 .. v6}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequestTest;->testRequestIsWellFormed(Lcom/box/restclientv2/requests/DefaultBoxRequest;Ljava/lang/String;Ljava/lang/String;ILcom/box/restclientv2/RestMethod;)V

    .line 57
    invoke-virtual {v2}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;->getRequestEntity()Lorg/apache/http/HttpEntity;

    move-result-object v9

    .line 58
    .local v9, "entity":Lorg/apache/http/HttpEntity;
    instance-of v1, v9, Lorg/apache/http/entity/StringEntity;

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 60
    invoke-static/range {v15 .. v16}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->createEnterpriseUserRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    move-object/from16 v0, v18

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1, v14}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setLanguage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    .line 61
    move/from16 v0, v22

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSyncEnabled(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    move-object/from16 v0, v23

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setJobTitle(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setPhone(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setAddress(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    move/from16 v0, v20

    int-to-double v3, v0

    invoke-virtual {v1, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setSpaceAmount(D)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setTrackingCodes(Ljava/util/LinkedHashMap;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    .line 62
    move/from16 v0, v19

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setCanSeeManagedUsers(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    move-object/from16 v0, v21

    invoke-virtual {v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setStatus(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1, v10}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromDeviceLimits(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setExemptFromLoginVerification(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v24

    .line 63
    .local v24, "userEntity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    invoke-virtual/range {v24 .. v24}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v9}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequestTest;->assertEqualStringEntity(Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;Lorg/apache/http/HttpEntity;)V

    .line 64
    return-void
.end method

.method public testUri()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 24
    const-string v0, "/users"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    return-void
.end method
