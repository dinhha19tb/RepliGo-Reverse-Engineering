.class public Lcom/google/api/services/drive/Drive$Files$Copy;
.super Lcom/google/api/services/drive/DriveRequest;
.source "Drive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/Drive$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Copy"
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
.field private static final REST_PATH:Ljava/lang/String; = "files/{fileId}/copy"


# instance fields
.field private convert:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private fileId:Ljava/lang/String;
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


# direct methods
.method constructor <init>(Lcom/google/api/services/drive/Drive$Files;Ljava/lang/String;Lcom/google/api/services/drive/model/File;)V
    .locals 6

    .prologue
    .line 2070
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->this$1:Lcom/google/api/services/drive/Drive$Files;

    .line 2071
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v2, "POST"

    const-string v3, "files/{fileId}/copy"

    const-class v5, Lcom/google/api/services/drive/model/File;

    move-object v0, p0

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 2072
    const-string v0, "Required parameter fileId must be specified."

    invoke-static {p2, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    .line 2073
    return-void
.end method


# virtual methods
.method public getConvert()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2133
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->convert:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFileId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2117
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    return-object v0
.end method

.method public getOcr()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2274
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocr:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcrLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2215
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocrLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getPinned()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2231
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->pinned:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSourceLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2199
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->sourceLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2180
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->targetLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2317
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->timedTextLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextTrackName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2333
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->timedTextTrackName:Ljava/lang/String;

    return-object v0
.end method

.method public isConvert()Z
    .locals 2

    .prologue
    .line 2163
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->convert:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->convert:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2164
    :cond_0
    const/4 v0, 0x0

    .line 2166
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->convert:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isOcr()Z
    .locals 2

    .prologue
    .line 2304
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocr:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocr:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2305
    :cond_0
    const/4 v0, 0x0

    .line 2307
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocr:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isPinned()Z
    .locals 2

    .prologue
    .line 2261
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->pinned:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->pinned:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2262
    :cond_0
    const/4 v0, 0x0

    .line 2264
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->pinned:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2077
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setConvert(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2138
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->convert:Ljava/lang/Boolean;

    .line 2139
    return-object p0
.end method

.method public setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2082
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setFileId(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2122
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    .line 2123
    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2087
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2092
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setOcr(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2279
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocr:Ljava/lang/Boolean;

    .line 2280
    return-object p0
.end method

.method public setOcrLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2220
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocrLanguage:Ljava/lang/String;

    .line 2221
    return-object p0
.end method

.method public setPinned(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2236
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->pinned:Ljava/lang/Boolean;

    .line 2237
    return-object p0
.end method

.method public setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2097
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2102
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method

.method public setSourceLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2204
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->sourceLanguage:Ljava/lang/String;

    .line 2205
    return-object p0
.end method

.method public setTargetLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2188
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->targetLanguage:Ljava/lang/String;

    .line 2189
    return-object p0
.end method

.method public setTimedTextLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2322
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->timedTextLanguage:Ljava/lang/String;

    .line 2323
    return-object p0
.end method

.method public setTimedTextTrackName(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .prologue
    .line 2338
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->timedTextTrackName:Ljava/lang/String;

    .line 2339
    return-object p0
.end method

.method public setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 1

    .prologue
    .line 2107
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object v0
.end method

.method public bridge synthetic setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2066
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object v0

    return-object v0
.end method
