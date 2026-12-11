.class public Lcom/google/api/services/drive/Drive$Files$Insert;
.super Lcom/google/api/services/drive/DriveRequest;
.source "Drive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/Drive$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Insert"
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
.field private static final REST_PATH:Ljava/lang/String; = "files"


# instance fields
.field private convert:Ljava/lang/Boolean;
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
.method constructor <init>(Lcom/google/api/services/drive/Drive$Files;Lcom/google/api/services/drive/model/File;)V
    .locals 6

    .prologue
    .line 2631
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->this$1:Lcom/google/api/services/drive/Drive$Files;

    .line 2632
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v2, "POST"

    const-string v3, "files"

    const-class v5, Lcom/google/api/services/drive/model/File;

    move-object v0, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 2633
    return-void
.end method

.method constructor <init>(Lcom/google/api/services/drive/Drive$Files;Lcom/google/api/services/drive/model/File;Lcom/google/api/client/http/AbstractInputStreamContent;)V
    .locals 6

    .prologue
    .line 2636
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->this$1:Lcom/google/api/services/drive/Drive$Files;

    .line 2637
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v2, "POST"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/upload/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    invoke-virtual {v3}, Lcom/google/api/services/drive/Drive;->getServicePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "files"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-class v5, Lcom/google/api/services/drive/model/File;

    move-object v0, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 2638
    invoke-virtual {p0, p3}, Lcom/google/api/services/drive/Drive$Files$Insert;->initializeMediaUpload(Lcom/google/api/client/http/AbstractInputStreamContent;)V

    .line 2639
    return-void
.end method


# virtual methods
.method public getConvert()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2683
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->convert:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcr()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2824
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocr:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcrLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2765
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocrLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getPinned()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 2781
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->pinned:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSourceLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2749
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->sourceLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2730
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->targetLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextLanguage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2883
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->timedTextLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getTimedTextTrackName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2867
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->timedTextTrackName:Ljava/lang/String;

    return-object v0
.end method

.method public isConvert()Z
    .locals 2

    .prologue
    .line 2713
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->convert:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->convert:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2714
    :cond_0
    const/4 v0, 0x0

    .line 2716
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->convert:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isOcr()Z
    .locals 2

    .prologue
    .line 2854
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocr:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocr:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2855
    :cond_0
    const/4 v0, 0x0

    .line 2857
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocr:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public isPinned()Z
    .locals 2

    .prologue
    .line 2811
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->pinned:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->pinned:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 2812
    :cond_0
    const/4 v0, 0x0

    .line 2814
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->pinned:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2643
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setConvert(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2688
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->convert:Ljava/lang/Boolean;

    .line 2689
    return-object p0
.end method

.method public setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2648
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2653
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2658
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setOcr(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2829
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocr:Ljava/lang/Boolean;

    .line 2830
    return-object p0
.end method

.method public setOcrLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2770
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->ocrLanguage:Ljava/lang/String;

    .line 2771
    return-object p0
.end method

.method public setPinned(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2786
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->pinned:Ljava/lang/Boolean;

    .line 2787
    return-object p0
.end method

.method public setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2663
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2668
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method

.method public setSourceLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2754
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->sourceLanguage:Ljava/lang/String;

    .line 2755
    return-object p0
.end method

.method public setTargetLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2738
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->targetLanguage:Ljava/lang/String;

    .line 2739
    return-object p0
.end method

.method public setTimedTextLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2888
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->timedTextLanguage:Ljava/lang/String;

    .line 2889
    return-object p0
.end method

.method public setTimedTextTrackName(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 0

    .prologue
    .line 2872
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Insert;->timedTextTrackName:Ljava/lang/String;

    .line 2873
    return-object p0
.end method

.method public setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;
    .locals 1

    .prologue
    .line 2673
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$Files$Insert;

    return-object v0
.end method

.method public bridge synthetic setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 2627
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Insert;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Insert;

    move-result-object v0

    return-object v0
.end method
