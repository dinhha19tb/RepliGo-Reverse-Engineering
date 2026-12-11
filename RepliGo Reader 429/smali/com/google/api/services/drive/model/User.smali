.class public final Lcom/google/api/services/drive/model/User;
.super Lcom/google/api/client/json/GenericJson;
.source "User.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/services/drive/model/User$Picture;
    }
.end annotation


# instance fields
.field private displayName:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private isAuthenticatedUser:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private picture:Lcom/google/api/services/drive/model/User$Picture;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    .line 142
    return-void
.end method


# virtual methods
.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/google/api/services/drive/model/User;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public getIsAuthenticatedUser()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 92
    iget-object v0, p0, Lcom/google/api/services/drive/model/User;->isAuthenticatedUser:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcom/google/api/services/drive/model/User;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getPicture()Lcom/google/api/services/drive/model/User$Picture;
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/google/api/services/drive/model/User;->picture:Lcom/google/api/services/drive/model/User$Picture;

    return-object v0
.end method

.method public setDisplayName(Ljava/lang/String;)Lcom/google/api/services/drive/model/User;
    .locals 0

    .prologue
    .line 82
    iput-object p1, p0, Lcom/google/api/services/drive/model/User;->displayName:Ljava/lang/String;

    .line 83
    return-object p0
.end method

.method public setIsAuthenticatedUser(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/User;
    .locals 0

    .prologue
    .line 101
    iput-object p1, p0, Lcom/google/api/services/drive/model/User;->isAuthenticatedUser:Ljava/lang/Boolean;

    .line 102
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/User;
    .locals 0

    .prologue
    .line 118
    iput-object p1, p0, Lcom/google/api/services/drive/model/User;->kind:Ljava/lang/String;

    .line 119
    return-object p0
.end method

.method public setPicture(Lcom/google/api/services/drive/model/User$Picture;)Lcom/google/api/services/drive/model/User;
    .locals 0

    .prologue
    .line 135
    iput-object p1, p0, Lcom/google/api/services/drive/model/User;->picture:Lcom/google/api/services/drive/model/User$Picture;

    .line 136
    return-object p0
.end method
