.class public final Lcom/google/api/services/drive/model/CommentReply;
.super Lcom/google/api/client/json/GenericJson;
.source "CommentReply.java"


# instance fields
.field private author:Lcom/google/api/services/drive/model/User;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private content:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private createdDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private deleted:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private htmlContent:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private modifiedDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private replyId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private verb:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuthor()Lcom/google/api/services/drive/model/User;
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->author:Lcom/google/api/services/drive/model/User;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatedDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->createdDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getDeleted()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 170
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->deleted:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getHtmlContent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->htmlContent:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 205
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getModifiedDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->modifiedDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getReplyId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 239
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->replyId:Ljava/lang/String;

    return-object v0
.end method

.method public getVerb()Ljava/lang/String;
    .locals 1

    .prologue
    .line 258
    iget-object v0, p0, Lcom/google/api/services/drive/model/CommentReply;->verb:Ljava/lang/String;

    return-object v0
.end method

.method public setAuthor(Lcom/google/api/services/drive/model/User;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 122
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->author:Lcom/google/api/services/drive/model/User;

    .line 123
    return-object p0
.end method

.method public setContent(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 143
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->content:Ljava/lang/String;

    .line 144
    return-object p0
.end method

.method public setCreatedDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 160
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->createdDate:Lcom/google/api/client/util/DateTime;

    .line 161
    return-object p0
.end method

.method public setDeleted(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 179
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->deleted:Ljava/lang/Boolean;

    .line 180
    return-object p0
.end method

.method public setHtmlContent(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 196
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->htmlContent:Ljava/lang/String;

    .line 197
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 213
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->kind:Ljava/lang/String;

    .line 214
    return-object p0
.end method

.method public setModifiedDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 230
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->modifiedDate:Lcom/google/api/client/util/DateTime;

    .line 231
    return-object p0
.end method

.method public setReplyId(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 247
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->replyId:Ljava/lang/String;

    .line 248
    return-object p0
.end method

.method public setVerb(Ljava/lang/String;)Lcom/google/api/services/drive/model/CommentReply;
    .locals 0

    .prologue
    .line 268
    iput-object p1, p0, Lcom/google/api/services/drive/model/CommentReply;->verb:Ljava/lang/String;

    .line 269
    return-object p0
.end method
