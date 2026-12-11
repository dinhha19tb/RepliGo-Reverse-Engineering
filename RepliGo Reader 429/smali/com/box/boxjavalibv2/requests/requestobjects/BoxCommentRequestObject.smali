.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxCommentRequestObject.java"


# static fields
.field private static final MESSAGE:Ljava/lang/String; = "message"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 18
    return-void
.end method

.method public static addCommentRequestObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
    .locals 1
    .param p0, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p1, "itemId"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 32
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->setItem(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->setMessage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v0

    return-object v0
.end method

.method private static getItemEntity(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 3
    .param p0, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p1, "itemId"    # Ljava/lang/String;

    .prologue
    .line 73
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 74
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "type"

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    return-object v0
.end method

.method public static updateCommentRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
    .locals 1
    .param p0, "message"    # Ljava/lang/String;

    .prologue
    .line 43
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->setMessage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public setItem(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
    .locals 2
    .param p1, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p2, "itemId"    # Ljava/lang/String;

    .prologue
    .line 68
    const-string v0, "item"

    invoke-static {p1, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->getItemEntity(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;)Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 69
    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 54
    const-string v0, "message"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxCommentRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 55
    return-object p0
.end method
