.class public final Lcom/google/api/services/drive/model/File$Thumbnail;
.super Lcom/google/api/client/json/GenericJson;
.source "File.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Thumbnail"
.end annotation


# instance fields
.field private image:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private mimeType:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 1724
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getImage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1745
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Thumbnail;->image:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1762
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Thumbnail;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public setImage(Ljava/lang/String;)Lcom/google/api/services/drive/model/File$Thumbnail;
    .locals 0

    .prologue
    .line 1753
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Thumbnail;->image:Ljava/lang/String;

    .line 1754
    return-object p0
.end method

.method public setMimeType(Ljava/lang/String;)Lcom/google/api/services/drive/model/File$Thumbnail;
    .locals 0

    .prologue
    .line 1770
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Thumbnail;->mimeType:Ljava/lang/String;

    .line 1771
    return-object p0
.end method
