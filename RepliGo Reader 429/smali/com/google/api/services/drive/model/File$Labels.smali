.class public final Lcom/google/api/services/drive/model/File$Labels;
.super Lcom/google/api/client/json/GenericJson;
.source "File.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Labels"
.end annotation


# instance fields
.field private hidden:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private restricted:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private starred:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private trashed:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private viewed:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 1596
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getHidden()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 1638
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Labels;->hidden:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getRestricted()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 1655
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Labels;->restricted:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getStarred()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 1672
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Labels;->starred:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getTrashed()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 1689
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Labels;->trashed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getViewed()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 1706
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$Labels;->viewed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setHidden(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File$Labels;
    .locals 0

    .prologue
    .line 1646
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Labels;->hidden:Ljava/lang/Boolean;

    .line 1647
    return-object p0
.end method

.method public setRestricted(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File$Labels;
    .locals 0

    .prologue
    .line 1663
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Labels;->restricted:Ljava/lang/Boolean;

    .line 1664
    return-object p0
.end method

.method public setStarred(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File$Labels;
    .locals 0

    .prologue
    .line 1680
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Labels;->starred:Ljava/lang/Boolean;

    .line 1681
    return-object p0
.end method

.method public setTrashed(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File$Labels;
    .locals 0

    .prologue
    .line 1697
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Labels;->trashed:Ljava/lang/Boolean;

    .line 1698
    return-object p0
.end method

.method public setViewed(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File$Labels;
    .locals 0

    .prologue
    .line 1714
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$Labels;->viewed:Ljava/lang/Boolean;

    .line 1715
    return-object p0
.end method
