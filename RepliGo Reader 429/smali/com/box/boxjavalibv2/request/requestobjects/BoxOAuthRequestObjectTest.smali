.class public Lcom/box/boxjavalibv2/request/requestobjects/BoxOAuthRequestObjectTest;
.super Ljava/lang/Object;
.source "BoxOAuthRequestObjectTest.java"


# static fields
.field private static final CLIENT_ID:Ljava/lang/String; = "testclientId123"

.field private static final CLIENT_SECRET:Ljava/lang/String; = "testClientSecret324324"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testCreateRequestObject()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 28
    const-string v0, "testcode"

    .line 29
    .local v0, "code":Ljava/lang/String;
    const-string v3, "testurl"

    .line 30
    .local v3, "url":Ljava/lang/String;
    const-string v4, "testclientId123"

    const-string v5, "testClientSecret324324"

    invoke-static {v0, v4, v5, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->createOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v2

    .line 31
    .local v2, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    invoke-virtual {v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    .line 32
    .local v1, "jEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v4, "testclientId123"

    const-string v5, "client_id"

    invoke-virtual {v1, v5}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 33
    const-string v4, "testClientSecret324324"

    const-string v5, "client_secret"

    invoke-virtual {v1, v5}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 34
    const-string v4, "code"

    invoke-virtual {v1, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    const-string v4, "redirect_url"

    invoke-virtual {v1, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 36
    return-void
.end method

.method public testRefreshRequestObject()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 40
    const-string v2, "testrefreshtoken"

    .line 41
    .local v2, "token":Ljava/lang/String;
    const-string v3, "testclientId123"

    const-string v4, "testClientSecret324324"

    invoke-static {v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->refreshOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v1

    .line 42
    .local v1, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    .line 43
    .local v0, "jEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v3, "testclientId123"

    const-string v4, "client_id"

    invoke-virtual {v0, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    const-string v3, "testClientSecret324324"

    const-string v4, "client_secret"

    invoke-virtual {v0, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    const-string v3, "refresh_token"

    invoke-virtual {v0, v3}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 46
    return-void
.end method

.method public testRevokeRequestObject()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 18
    const-string v2, "testtoken1212"

    .line 19
    .local v2, "token":Ljava/lang/String;
    const-string v3, "testclientId123"

    const-string v4, "testClientSecret324324"

    invoke-static {v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->revokeOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v1

    .line 20
    .local v1, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    .line 21
    .local v0, "jEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v3, "testclientId123"

    const-string v4, "client_id"

    invoke-virtual {v0, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 22
    const-string v3, "testClientSecret324324"

    const-string v4, "client_secret"

    invoke-virtual {v0, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    const-string v3, "token"

    invoke-virtual {v0, v3}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    return-void
.end method
