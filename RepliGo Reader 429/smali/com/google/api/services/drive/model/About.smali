.class public final Lcom/google/api/services/drive/model/About;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/services/drive/model/About$MaxUploadSizes;,
        Lcom/google/api/services/drive/model/About$ImportFormats;,
        Lcom/google/api/services/drive/model/About$Features;,
        Lcom/google/api/services/drive/model/About$ExportFormats;,
        Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;
    }
.end annotation


# instance fields
.field private additionalRoleInfo:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private domainSharingPolicy:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private etag:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private exportFormats:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ExportFormats;",
            ">;"
        }
    .end annotation
.end field

.field private features:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$Features;",
            ">;"
        }
    .end annotation
.end field

.field private importFormats:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ImportFormats;",
            ">;"
        }
    .end annotation
.end field

.field private isCurrentAppInstalled:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private largestChangeId:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private maxUploadSizes:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$MaxUploadSizes;",
            ">;"
        }
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private permissionId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private quotaBytesTotal:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private quotaBytesUsed:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private quotaBytesUsedAggregate:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private quotaBytesUsedInTrash:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private remainingChangeIds:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private rootFolderId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private selfLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private user:Lcom/google/api/services/drive/model/User;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 52
    const-class v0, Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 79
    const-class v0, Lcom/google/api/services/drive/model/About$ExportFormats;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 92
    const-class v0, Lcom/google/api/services/drive/model/About$Features;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 105
    const-class v0, Lcom/google/api/services/drive/model/About$ImportFormats;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 139
    const-class v0, Lcom/google/api/services/drive/model/About$MaxUploadSizes;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 140
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    .line 837
    return-void
.end method


# virtual methods
.method public getAdditionalRoleInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 218
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->additionalRoleInfo:Ljava/util/List;

    return-object v0
.end method

.method public getDomainSharingPolicy()Ljava/lang/String;
    .locals 1

    .prologue
    .line 236
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->domainSharingPolicy:Ljava/lang/String;

    return-object v0
.end method

.method public getEtag()Ljava/lang/String;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getExportFormats()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ExportFormats;",
            ">;"
        }
    .end annotation

    .prologue
    .line 270
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->exportFormats:Ljava/util/List;

    return-object v0
.end method

.method public getFeatures()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$Features;",
            ">;"
        }
    .end annotation

    .prologue
    .line 287
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->features:Ljava/util/List;

    return-object v0
.end method

.method public getImportFormats()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ImportFormats;",
            ">;"
        }
    .end annotation

    .prologue
    .line 304
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->importFormats:Ljava/util/List;

    return-object v0
.end method

.method public getIsCurrentAppInstalled()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 321
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->isCurrentAppInstalled:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 338
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getLargestChangeId()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 355
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->largestChangeId:Ljava/lang/Long;

    return-object v0
.end method

.method public getMaxUploadSizes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$MaxUploadSizes;",
            ">;"
        }
    .end annotation

    .prologue
    .line 372
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->maxUploadSizes:Ljava/util/List;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 389
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 406
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->permissionId:Ljava/lang/String;

    return-object v0
.end method

.method public getQuotaBytesTotal()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 423
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->quotaBytesTotal:Ljava/lang/Long;

    return-object v0
.end method

.method public getQuotaBytesUsed()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 440
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsed:Ljava/lang/Long;

    return-object v0
.end method

.method public getQuotaBytesUsedAggregate()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 457
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsedAggregate:Ljava/lang/Long;

    return-object v0
.end method

.method public getQuotaBytesUsedInTrash()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 474
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsedInTrash:Ljava/lang/Long;

    return-object v0
.end method

.method public getRemainingChangeIds()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 491
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->remainingChangeIds:Ljava/lang/Long;

    return-object v0
.end method

.method public getRootFolderId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 508
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->rootFolderId:Ljava/lang/String;

    return-object v0
.end method

.method public getSelfLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 525
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->selfLink:Ljava/lang/String;

    return-object v0
.end method

.method public getUser()Lcom/google/api/services/drive/model/User;
    .locals 1

    .prologue
    .line 542
    iget-object v0, p0, Lcom/google/api/services/drive/model/About;->user:Lcom/google/api/services/drive/model/User;

    return-object v0
.end method

.method public setAdditionalRoleInfo(Ljava/util/List;)Lcom/google/api/services/drive/model/About;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$AdditionalRoleInfo;",
            ">;)",
            "Lcom/google/api/services/drive/model/About;"
        }
    .end annotation

    .prologue
    .line 227
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->additionalRoleInfo:Ljava/util/List;

    .line 228
    return-object p0
.end method

.method public setDomainSharingPolicy(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 244
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->domainSharingPolicy:Ljava/lang/String;

    .line 245
    return-object p0
.end method

.method public setEtag(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 261
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->etag:Ljava/lang/String;

    .line 262
    return-object p0
.end method

.method public setExportFormats(Ljava/util/List;)Lcom/google/api/services/drive/model/About;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ExportFormats;",
            ">;)",
            "Lcom/google/api/services/drive/model/About;"
        }
    .end annotation

    .prologue
    .line 278
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->exportFormats:Ljava/util/List;

    .line 279
    return-object p0
.end method

.method public setFeatures(Ljava/util/List;)Lcom/google/api/services/drive/model/About;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$Features;",
            ">;)",
            "Lcom/google/api/services/drive/model/About;"
        }
    .end annotation

    .prologue
    .line 295
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->features:Ljava/util/List;

    .line 296
    return-object p0
.end method

.method public setImportFormats(Ljava/util/List;)Lcom/google/api/services/drive/model/About;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$ImportFormats;",
            ">;)",
            "Lcom/google/api/services/drive/model/About;"
        }
    .end annotation

    .prologue
    .line 312
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->importFormats:Ljava/util/List;

    .line 313
    return-object p0
.end method

.method public setIsCurrentAppInstalled(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 329
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->isCurrentAppInstalled:Ljava/lang/Boolean;

    .line 330
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 346
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->kind:Ljava/lang/String;

    .line 347
    return-object p0
.end method

.method public setLargestChangeId(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 363
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->largestChangeId:Ljava/lang/Long;

    .line 364
    return-object p0
.end method

.method public setMaxUploadSizes(Ljava/util/List;)Lcom/google/api/services/drive/model/About;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/About$MaxUploadSizes;",
            ">;)",
            "Lcom/google/api/services/drive/model/About;"
        }
    .end annotation

    .prologue
    .line 380
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->maxUploadSizes:Ljava/util/List;

    .line 381
    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 397
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->name:Ljava/lang/String;

    .line 398
    return-object p0
.end method

.method public setPermissionId(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 414
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->permissionId:Ljava/lang/String;

    .line 415
    return-object p0
.end method

.method public setQuotaBytesTotal(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 431
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->quotaBytesTotal:Ljava/lang/Long;

    .line 432
    return-object p0
.end method

.method public setQuotaBytesUsed(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 448
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsed:Ljava/lang/Long;

    .line 449
    return-object p0
.end method

.method public setQuotaBytesUsedAggregate(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 465
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsedAggregate:Ljava/lang/Long;

    .line 466
    return-object p0
.end method

.method public setQuotaBytesUsedInTrash(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 482
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->quotaBytesUsedInTrash:Ljava/lang/Long;

    .line 483
    return-object p0
.end method

.method public setRemainingChangeIds(Ljava/lang/Long;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 499
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->remainingChangeIds:Ljava/lang/Long;

    .line 500
    return-object p0
.end method

.method public setRootFolderId(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 516
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->rootFolderId:Ljava/lang/String;

    .line 517
    return-object p0
.end method

.method public setSelfLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 533
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->selfLink:Ljava/lang/String;

    .line 534
    return-object p0
.end method

.method public setUser(Lcom/google/api/services/drive/model/User;)Lcom/google/api/services/drive/model/About;
    .locals 0

    .prologue
    .line 550
    iput-object p1, p0, Lcom/google/api/services/drive/model/About;->user:Lcom/google/api/services/drive/model/User;

    .line 551
    return-object p0
.end method
