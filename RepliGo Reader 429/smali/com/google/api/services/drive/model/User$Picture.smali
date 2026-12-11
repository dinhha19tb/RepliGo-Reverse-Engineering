.class public final Lcom/google/api/services/drive/model/User$Picture;
.super Lcom/google/api/client/json/GenericJson;
.source "User.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/User;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Picture"
.end annotation


# instance fields
.field private url:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 142
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 156
    iget-object v0, p0, Lcom/google/api/services/drive/model/User$Picture;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setUrl(Ljava/lang/String;)Lcom/google/api/services/drive/model/User$Picture;
    .locals 0

    .prologue
    .line 164
    iput-object p1, p0, Lcom/google/api/services/drive/model/User$Picture;->url:Ljava/lang/String;

    .line 165
    return-object p0
.end method
