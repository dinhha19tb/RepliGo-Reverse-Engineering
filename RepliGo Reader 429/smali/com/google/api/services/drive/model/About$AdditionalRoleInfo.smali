.class public final Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AdditionalRoleInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;
    }
.end annotation


# instance fields
.field private roleSets:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;",
            ">;"
        }
    .end annotation
.end field

.field private type:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 569
    const-class v0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 570
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 557
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    .line 616
    return-void
.end method


# virtual methods
.method public getRoleSets()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;",
            ">;"
        }
    .end annotation

    .prologue
    .line 584
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;->roleSets:Ljava/util/List;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 601
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setRoleSets(Ljava/util/List;)Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo$RoleSets;",
            ">;)",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;"
        }
    .end annotation

    .prologue
    .line 592
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;->roleSets:Ljava/util/List;

    .line 593
    return-object p0
.end method

.method public setType(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;
    .locals 0

    .prologue
    .line 609
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;->type:Ljava/lang/String;

    .line 610
    return-object p0
.end method
