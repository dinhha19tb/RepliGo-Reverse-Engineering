.class public Lcom/box/boxjavalibv2/request/requestobjects/BoxCommentRequestObjectTest;
.super Ljava/lang/Object;
.source "BoxCommentRequestObjectTest.java"


# static fields
.field private static final JSON_STR:Ljava/lang/String; = "{\"message\":\"%s\"}"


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
    .line 19
    const-string v1, "testmessage123"

    .line 20
    .local v1, "message":Ljava/lang/String;
    invoke-static {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->updateCommentRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v0

    .line 22
    .local v0, "entity":Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
    const-string v2, "{\"message\":\"%s\"}"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v3

    new-instance v4, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v5, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v4, v5}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-virtual {v3, v4}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    return-void
.end method
