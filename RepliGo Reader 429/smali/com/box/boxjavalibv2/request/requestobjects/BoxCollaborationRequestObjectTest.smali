.class public Lcom/box/boxjavalibv2/request/requestobjects/BoxCollaborationRequestObjectTest;
.super Ljava/lang/Object;
.source "BoxCollaborationRequestObjectTest.java"


# static fields
.field private static final ACCESSIBLE_STR:Ljava/lang/String; = "\"accessible_by\":"

.field private static final ITEM_STR:Ljava/lang/String; = "\"item\":"

.field private static final ROLE_STR:Ljava/lang/String; = "\"role\":\"%s\""


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public testJSONHasAllFields()V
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
    .line 21
    const-string v1, "testfolderid123"

    .line 22
    .local v1, "folderId":Ljava/lang/String;
    const-string v5, "testuserid456"

    .line 23
    .local v5, "userId":Ljava/lang/String;
    const-string v3, "abc@box.com"

    .line 24
    .local v3, "login":Ljava/lang/String;
    const-string v4, "testrole789"

    .line 26
    .local v4, "role":Ljava/lang/String;
    invoke-static {v1, v5, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->createCollaborationObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;

    move-result-object v0

    .line 27
    .local v0, "entity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCollabRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v6

    new-instance v7, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v8, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v8}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v7, v8}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v6, v7}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v2

    .line 28
    .local v2, "jsonStr":Ljava/lang/String;
    const-string v6, "\"item\":"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 29
    const-string v6, "\"accessible_by\":"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 30
    const-string v6, "\"role\":\"%s\""

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v4, v7, v8

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-static {v6}, Ljunit/framework/Assert;->assertTrue(Z)V

    .line 31
    return-void
.end method
