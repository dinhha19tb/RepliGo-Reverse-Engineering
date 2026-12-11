.class public Lcom/box/boxjavalibv2/jsonentities/SharedLinkRequestObjectTest;
.super Ljava/lang/Object;
.source "SharedLinkRequestObjectTest.java"


# static fields
.field private static final ACCESS_STR:Ljava/lang/String; = "\"access\":\"%s\""

.field private static final PERMISSIONS_STR:Ljava/lang/String; = "\"permissions\":%s"

.field private static final UNSHARED_STR:Ljava/lang/String; = "\"unshared_at\":\"%s\""


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testFull()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 25
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 26
    .local v2, "date":Ljava/util/Date;
    const-string v0, "open"

    .line 27
    .local v0, "access":Ljava/lang/String;
    invoke-static {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->createSharedLinkRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v6

    new-instance v7, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    invoke-direct {v7, v8}, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;-><init>(Z)V

    invoke-virtual {v6, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v6

    .line 28
    invoke-virtual {v6, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setUnshared_at(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v4

    .line 30
    .local v4, "entity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    const-string v6, "\"access\":\"%s\""

    new-array v7, v8, [Ljava/lang/Object;

    aput-object v0, v7, v9

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 31
    .local v1, "accessStr":Ljava/lang/String;
    const-string v6, "\"unshared_at\":\"%s\""

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v2}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v9

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 33
    .local v3, "dateStr":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v6

    new-instance v7, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v8, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v8}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v7, v8}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v6, v7}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v5

    .line 34
    .local v5, "entityStr":Ljava/lang/String;
    const-string v6, "\"permissions\":%s"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertFalse(Z)V

    .line 35
    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 36
    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 37
    return-void
.end method

.method public testNoUnsharedAt()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    const/4 v6, 0x1

    .line 41
    const-string v0, "open"

    .line 42
    .local v0, "access":Ljava/lang/String;
    invoke-static {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->createSharedLinkRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v4

    new-instance v5, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    invoke-direct {v5, v6}, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;-><init>(Z)V

    invoke-virtual {v4, v5}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v2

    .line 44
    .local v2, "entity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    const-string v4, "\"access\":\"%s\""

    new-array v5, v6, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 46
    .local v1, "accessStr":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v4

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v6, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v6}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v5, v6}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v4, v5}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    .line 47
    .local v3, "entityStr":Ljava/lang/String;
    const-string v4, "\"permissions\":%s"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljunit/framework/Assert;->assertFalse(Z)V

    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 49
    const-string v4, "\"unshared_at\":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljunit/framework/Assert;->assertFalse(Z)V

    .line 51
    return-void
.end method
