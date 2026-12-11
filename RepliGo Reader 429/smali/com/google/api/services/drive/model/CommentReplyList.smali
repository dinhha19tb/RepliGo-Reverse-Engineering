.class public final Lcom/google/api/services/drive/model/CommentReplyList;
.super Lcom/google/api/client/json/GenericJson;
.source "CommentReplyList.java"


# instance fields
.field private items:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/CommentReply;",
            ">;"
        }
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private nextPageToken:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 50
    const-class v0, Lcom/google/api/services/drive/model/CommentReply;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 51
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/CommentReply;",
            ">;"
        }
    .end annotation

    .prologue
    .line 72
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReplyList;->items:Ljava/util/List;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReplyList;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getNextPageToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 106
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReplyList;->nextPageToken:Ljava/lang/String;

    return-object v0
.end method

.method public setItems(Ljava/util/List;)Lcom/google/api/services/drive/model/CommentReplyList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/CommentReply;",
            ">;)",
            "Lcom/google/api/services/drive/model/CommentReplyList;"
        }
    .end annotation

    .prologue
    .line 80
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReplyList;->items:Ljava/util/List;

    .line 81
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReplyList;
    .locals 0

    .prologue
    .line 97
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReplyList;->kind:Ljava/lang/String;

    .line 98
    return-object p0
.end method

.method public setNextPageToken(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReplyList;
    .locals 0

    .prologue
    .line 114
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReplyList;->nextPageToken:Ljava/lang/String;

    .line 115
    return-object p0
.end method
