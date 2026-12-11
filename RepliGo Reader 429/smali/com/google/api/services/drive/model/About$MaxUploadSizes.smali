.class public final Lcom/google/api/services/drive/model/About$MaxUploadSizes;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MaxUploadSizes"
.end annotation


# instance fields
.field private size:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private type:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 837
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getSize()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 858
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$MaxUploadSizes;->size:Ljava/lang/Long;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 875
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$MaxUploadSizes;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setSize(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About$MaxUploadSizes;
    .locals 0

    .prologue
    .line 866
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$MaxUploadSizes;->size:Ljava/lang/Long;

    .line 867
    return-object p0
.end method

.method public setType(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$MaxUploadSizes;
    .locals 0

    .prologue
    .line 883
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$MaxUploadSizes;->type:Ljava/lang/String;

    .line 884
    return-object p0
.end method
