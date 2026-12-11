.class public final Lcom/google/api/services/drive/model/About$ImportFormats;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImportFormats"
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
    .line 782
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getSource()Ljava/lang/String;
    .locals 1

    .prologue
    .line 803
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$ImportFormats;->source:Ljava/lang/String;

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
    .line 820
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$ImportFormats;->targets:Ljava/util/List;

    return-object v0
.end method

.method public setSource(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$ImportFormats;
    .locals 0

    .prologue
    .line 811
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$ImportFormats;->source:Ljava/lang/String;

    .line 812
    return-object p0
.end method

.method public setTargets(Ljava/util/List;)Lcom/google/api/services/drive/model/About$ImportFormats;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/About$ImportFormats;"
        }
    .end annotation

    .prologue
    .line 828
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$ImportFormats;->targets:Ljava/util/List;

    .line 829
    return-object p0
.end method
