.class public final Lcom/google/api/services/drive/model/Comment$Context;
.super Lcom/google/api/client/json/GenericJson;
.source "Comment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/Comment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Context"
.end annotation


# instance fields
.field private type:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private value:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 425
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 447
    iget-object v0, p0, Lcom/google/api/services/drive/model/Comment$Context;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .prologue
    .line 465
    iget-object v0, p0, Lcom/google/api/services/drive/model/Comment$Context;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setType(Ljava/lang/String;)Lcom/google/api/services/drive/model/Comment$Context;
    .locals 0

    .prologue
    .line 455
    iput-object p1, p0, Lcom/google/api/services/drive/model/Comment$Context;->type:Ljava/lang/String;

    .line 456
    return-object p0
.end method

.method public setValue(Ljava/lang/String;)Lcom/google/api/services/drive/model/Comment$Context;
    .locals 0

    .prologue
    .line 474
    iput-object p1, p0, Lcom/google/api/services/drive/model/Comment$Context;->value:Ljava/lang/String;

    .line 475
    return-object p0
.end method
