.class public Lcom/google/api/services/drive/Drive$Files$Patch;
.super Lcom/google/api/services/drive/DriveRequest;
.source "Drive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/Drive$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Patch"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/api/services/drive/DriveRequest",
        "<",
        "Lcom/google/api/services/drive/model/File;",
        ">;"
    }
.end annotation


# static fields
.field private static final REST_PATH:Ljava/lang/String; = "files/{fileId}"


# instance fields
.field private convert:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private fileId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private newRevision:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private ocr:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private ocrLanguage:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private pinned:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private setModifiedDate:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private sourceLanguage:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private targetLanguage:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field final synthetic this$1:Lcom/google/api/services/drive/Drive$Files;

.field private timedTextLanguage:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private timedTextTrackName:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private updateViewedDate:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/google/api/services/drive/Drive$Files;Ljava/lang/String;Lcom/google/api/services/drive/model/File;)V
    .locals 6

    .prologue
    .line 3049
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->this$1:Lcom/google/api/services/drive/Drive$Files;

    .line 3050
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v2, "PATCH"

    const-string v3, "files/{fileId}"

    const-class v5, Lcom/google/api/services/drive/model/File;

    move-object v0, p0

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 3051
    const-string v0, "Required parameter fileId must be specified."

    invoke-static {p2, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->fileId:Ljava/lang/String;

    .line 3052
    return-void
.end method


# virtual methods
.method public getConvert()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3112
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->convert:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFileId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3096
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->fileId:Ljava/lang/String;

    return-object v0
.end method

.method public getNewRevision()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3343
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->newRevision:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcr()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3390
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocr:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcrLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3280
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocrLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getPinned()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3296
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->pinned:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSetModifiedDate()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3178
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->setModifiedDate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSourceLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3264
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->sourceLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3159
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->targetLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3433
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->timedTextLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextTrackName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 3449
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->timedTextTrackName:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateViewedDate()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 3221
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->updateViewedDate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public isConvert()Z
    .locals 2

    .prologue
    .line 3142
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->convert:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->convert:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3143
    :cond_0
    const/4 v0, 0x0

    .line 3145
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->convert:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isNewRevision()Z
    .locals 2

    .prologue
    .line 3377
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->newRevision:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->newRevision:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3378
    :cond_0
    const/4 v0, 0x1

    .line 3380
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->newRevision:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isOcr()Z
    .locals 2

    .prologue
    .line 3420
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocr:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocr:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3421
    :cond_0
    const/4 v0, 0x0

    .line 3423
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocr:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isPinned()Z
    .locals 2

    .prologue
    .line 3326
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->pinned:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->pinned:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3327
    :cond_0
    const/4 v0, 0x0

    .line 3329
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->pinned:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isSetModifiedDate()Z
    .locals 2

    .prologue
    .line 3208
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->setModifiedDate:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->setModifiedDate:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3209
    :cond_0
    const/4 v0, 0x0

    .line 3211
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->setModifiedDate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isUpdateViewedDate()Z
    .locals 2

    .prologue
    .line 3251
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->updateViewedDate:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->updateViewedDate:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 3252
    :cond_0
    const/4 v0, 0x1

    .line 3254
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->updateViewedDate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3056
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setConvert(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3117
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->convert:Ljava/lang/Boolean;

    .line 3118
    return-object p0
.end method

.method public setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3061
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setFileId(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3101
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->fileId:Ljava/lang/String;

    .line 3102
    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3066
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setNewRevision(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3351
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->newRevision:Ljava/lang/Boolean;

    .line 3352
    return-object p0
.end method

.method public setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3071
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setOcr(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3395
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocr:Ljava/lang/Boolean;

    .line 3396
    return-object p0
.end method

.method public setOcrLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3285
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->ocrLanguage:Ljava/lang/String;

    .line 3286
    return-object p0
.end method

.method public setPinned(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3301
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->pinned:Ljava/lang/Boolean;

    .line 3302
    return-object p0
.end method

.method public setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3076
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3081
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method

.method public setSetModifiedDate(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3183
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->setModifiedDate:Ljava/lang/Boolean;

    .line 3184
    return-object p0
.end method

.method public setSourceLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3269
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->sourceLanguage:Ljava/lang/String;

    .line 3270
    return-object p0
.end method

.method public setTargetLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3167
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->targetLanguage:Ljava/lang/String;

    .line 3168
    return-object p0
.end method

.method public setTimedTextLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3438
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->timedTextLanguage:Ljava/lang/String;

    .line 3439
    return-object p0
.end method

.method public setTimedTextTrackName(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3454
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->timedTextTrackName:Ljava/lang/String;

    .line 3455
    return-object p0
.end method

.method public setUpdateViewedDate(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 0

    .prologue
    .line 3226
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Patch;->updateViewedDate:Ljava/lang/Boolean;

    .line 3227
    return-object p0
.end method

.method public setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;
    .locals 1

    .prologue
    .line 3086
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Patch;

    return-object v0
.end method

.method public bridge synthetic setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 3045
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Patch;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v0

    return-object v0
.end method
