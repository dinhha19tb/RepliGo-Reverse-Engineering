.class public Lcom/box/boxjavalibv2/request/requestobjects/BoxItemRestoreRequestObjectTest;
.super Ljava/lang/Object;
.source "BoxItemRestoreRequestObjectTest.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "\"name\":\"%s\""

.field private static final PARENT:Ljava/lang/String; = "\"parent\":{\"id\":\"%s\"}"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testBothParentAndNameInObject()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 40
    const-string v1, "testname"

    .line 41
    .local v1, "name":Ljava/lang/String;
    const-string v3, "testid"

    .line 42
    .local v3, "parentid":Ljava/lang/String;
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->restoreItemRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->setNewName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->setNewParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v2

    .line 43
    .local v2, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    invoke-virtual {v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v4

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v6, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v6}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v5, v6}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v4, v5}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v0

    .line 44
    .local v0, "json":Ljava/lang/String;
    const-string v4, "\"name\":\"%s\""

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v1, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 45
    const-string v4, "\"parent\":{\"id\":\"%s\"}"

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v3, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 46
    return-void
.end method

.method public testDefaultObjectHasNoField()V
    .locals 2
    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 20
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->restoreItemRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v0

    .line 21
    .local v0, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->isEmpty()Z

    move-result v1

    invoke-static {v1}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 22
    return-void
.end method

.method public testNameInObject()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 26
    const-string v0, "testname"

    .line 27
    .local v0, "name":Ljava/lang/String;
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->restoreItemRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->setNewName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v1

    .line 28
    .local v1, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\"name\":\"%s\""

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v3

    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v4, v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v3, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-void
.end method

.method public testParentInObject()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 33
    const-string v1, "testid"

    .line 34
    .local v1, "parentid":Ljava/lang/String;
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->restoreItemRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->setNewParent(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;

    move-result-object v0

    .line 35
    .local v0, "obj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\"parent\":{\"id\":\"%s\"}"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v3

    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v4, v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v3, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    return-void
.end method
