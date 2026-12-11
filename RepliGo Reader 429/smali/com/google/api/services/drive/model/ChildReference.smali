.class public final Lcom/google/api/services/drive/model/ChildReference;
.super Lcom/google/api/client/json/GenericJson;
.source "ChildReference.java"


# instance fields
.field private childLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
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
.method public getChildLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/google/api/services/drive/model/ChildReference;->childLink:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 90
    iget-object v0, p0, Lcom/google/api/services/drive/model/ChildReference;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/google/api/services/drive/model/ChildReference;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getSelfLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lcom/google/api/services/drive/model/ChildReference;->selfLink:Ljava/lang/String;

    return-object v0
.end method

.method public setChildLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/ChildReference;
    .locals 0

    .prologue
    .line 81
    iput-object p1, p0, Lcom/google/api/services/drive/model/ChildReference;->childLink:Ljava/lang/String;

    .line 82
    return-object p0
.end method

.method public setId(Ljava/lang/String;)Lcom/google/api/services/drive/model/ChildReference;
    .locals 0

    .prologue
    .line 98
    iput-object p1, p0, Lcom/google/api/services/drive/model/ChildReference;->id:Ljava/lang/String;

    .line 99
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/ChildReference;
    .locals 0

    .prologue
    .line 115
    iput-object p1, p0, Lcom/google/api/services/drive/model/ChildReference;->kind:Ljava/lang/String;

    .line 116
    return-object p0
.end method

.method public setSelfLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/ChildReference;
    .locals 0

    .prologue
    .line 132
    iput-object p1, p0, Lcom/google/api/services/drive/model/ChildReference;->selfLink:Ljava/lang/String;

    .line 133
    return-object p0
.end method
