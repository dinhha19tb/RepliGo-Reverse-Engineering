.class public Lcom/box/boxjavalibv2/dao/BoxComment;
.super Lcom/box/boxjavalibv2/dao/BoxTypedObject;
.source "BoxComment.java"


# static fields
.field public static final FIELD_CREATED_BY:Ljava/lang/String; = "created_by"

.field public static final FIELD_IS_REPLY_COMMENT:Ljava/lang/String; = "is_reply_comment"

.field public static final FIELD_ITEM:Ljava/lang/String; = "item"

.field public static final FIELD_MESSAGE:Ljava/lang/String; = "message"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 21
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>()V

    .line 22
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->setType(Ljava/lang/String;)V

    .line 23
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxComment;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxComment;

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V

    .line 32
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 128
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 129
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 40
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Ljava/util/Map;)V

    .line 41
    return-void
.end method

.method private setCreatedBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "createdBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 103
    const-string v0, "created_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxComment;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 104
    return-void
.end method

.method private setIsReplyComment(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "isReplyComment"    # Ljava/lang/Boolean;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "is_reply_comment"
    .end annotation

    .prologue
    .line 61
    const-string v0, "is_reply_comment"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxComment;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 62
    return-void
.end method

.method private setItem(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V
    .locals 1
    .param p1, "item"    # Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item"
    .end annotation

    .prologue
    .line 124
    const-string v0, "item"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxComment;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    return-void
.end method

.method private setMessage(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "message"
    .end annotation

    .prologue
    .line 82
    const-string v0, "message"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxComment;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 83
    return-void
.end method


# virtual methods
.method public getCreatedBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 92
    const-string v0, "created_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getItem()Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item"
    .end annotation

    .prologue
    .line 113
    const-string v0, "item"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "message"
    .end annotation

    .prologue
    .line 71
    const-string v0, "message"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public isReplyComment()Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "is_reply_comment"
    .end annotation

    .prologue
    .line 50
    const-string v0, "is_reply_comment"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxComment;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method
