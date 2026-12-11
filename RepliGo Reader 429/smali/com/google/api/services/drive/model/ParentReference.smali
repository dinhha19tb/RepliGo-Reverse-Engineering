.class public final Lcom/google/api/services/drive/model/ParentReference;
.super Lcom/google/api/client/json/GenericJson;
.source "ParentReference.java"


# instance fields
.field private id:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private isRoot:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private parentLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private selfLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 80
    iget-object v0, p0, Lcom/google/api/services/drive/model/ParentReference;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIsRoot()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lcom/google/api/services/drive/model/ParentReference;->isRoot:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/google/api/services/drive/model/ParentReference;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getParentLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lcom/google/api/services/drive/model/ParentReference;->parentLink:Ljava/lang/String;

    return-object v0
.end method

.method public getSelfLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lcom/google/api/services/drive/model/ParentReference;->selfLink:Ljava/lang/String;

    return-object v0
.end method

.method public setId(Ljava/lang/String;)Lcom/google/api/services/drive/model/ParentReference;
    .locals 0

    .prologue
    .line 88
    iput-object p1, p0, Lcom/google/api/services/drive/model/ParentReference;->id:Ljava/lang/String;

    .line 89
    return-object p0
.end method

.method public setIsRoot(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/ParentReference;
    .locals 0

    .prologue
    .line 105
    iput-object p1, p0, Lcom/google/api/services/drive/model/ParentReference;->isRoot:Ljava/lang/Boolean;

    .line 106
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/ParentReference;
    .locals 0

    .prologue
    .line 122
    iput-object p1, p0, Lcom/google/api/services/drive/model/ParentReference;->kind:Ljava/lang/String;

    .line 123
    return-object p0
.end method

.method public setParentLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/ParentReference;
    .locals 0

    .prologue
    .line 139
    iput-object p1, p0, Lcom/google/api/services/drive/model/ParentReference;->parentLink:Ljava/lang/String;

    .line 140
    return-object p0
.end method

.method public setSelfLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/ParentReference;
    .locals 0

    .prologue
    .line 156
    iput-object p1, p0, Lcom/google/api/services/drive/model/ParentReference;->selfLink:Ljava/lang/String;

    .line 157
    return-object p0
.end method
