.class public final Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RoleSets"
.end annotation


# instance fields
.field private additionalRoles:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private primaryRole:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 616
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getAdditionalRoles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 637
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;->additionalRoles:Ljava/util/List;

    return-object v0
.end method

.method public getPrimaryRole()Ljava/lang/String;
    .locals 1

    .prologue
    .line 654
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;->primaryRole:Ljava/lang/String;

    return-object v0
.end method

.method public setAdditionalRoles(Ljava/util/List;)Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;"
        }
    .end annotation

    .prologue
    .line 645
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;->additionalRoles:Ljava/util/List;

    .line 646
    return-object p0
.end method

.method public setPrimaryRole(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;
    .locals 0

    .prologue
    .line 662
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;->primaryRole:Ljava/lang/String;

    .line 663
    return-object p0
.end method
