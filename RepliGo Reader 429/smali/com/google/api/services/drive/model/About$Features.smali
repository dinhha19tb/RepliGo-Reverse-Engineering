.class public final Lcom/google/api/services/drive/model/About$Features;
.super Lcom/google/api/client/json/GenericJson;
.source "About.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Features"
.end annotation


# instance fields
.field private featureName:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private featureRate:Ljava/lang/Double;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 727
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getFeatureName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 748
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$Features;->featureName:Ljava/lang/String;

    return-object v0
.end method

.method public getFeatureRate()Ljava/lang/Double;
    .locals 1

    .prologue
    .line 765
    iget-object v0, p0, Lcom/google/api/services/drive/model/About$Features;->featureRate:Ljava/lang/Double;

    return-object v0
.end method

.method public setFeatureName(Ljava/lang/String;)Lcom/google/api/services/drive/model/About$Features;
    .locals 0

    .prologue
    .line 756
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$Features;->featureName:Ljava/lang/String;

    .line 757
    return-object p0
.end method

.method public setFeatureRate(Ljava/lang/Double;)Lcom/google/api/services/drive/model/About$Features;
    .locals 0

    .prologue
    .line 773
    iput-object p1, p0, Lcom/google/api/services/drive/model/About$Features;->featureRate:Ljava/lang/Double;

    .line 774
    return-object p0
.end method
