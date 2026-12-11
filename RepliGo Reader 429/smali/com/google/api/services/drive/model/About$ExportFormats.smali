.class public final Lcom/google/api/services/drive/model/About$ExportFormats;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExportFormats"
.end annotation


# instance fields
.field private source:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private targets:Ljava/util/List;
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


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 672
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getSource()Ljava/lang/String;
    .locals 1

    .prologue
    .line 693
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$ExportFormats;->source:Ljava/lang/String;

    return-object v0
.end method

.method public getTargets()Ljava/util/List;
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
    .line 710
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$ExportFormats;->targets:Ljava/util/List;

    return-object v0
.end method

.method public setSource(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$ExportFormats;
    .locals 0

    .prologue
    .line 701
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$ExportFormats;->source:Ljava/lang/String;

    .line 702
    return-object p0
.end method

.method public setTargets(Ljava/util/List;)Lcom/google/api/services/drive/model/About$ExportFormats;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/About$ExportFormats;"
        }
    .end annotation

    .prologue
    .line 718
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$ExportFormats;->targets:Ljava/util/List;

    .line 719
    return-object p0
.end method
