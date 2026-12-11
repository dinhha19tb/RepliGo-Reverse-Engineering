.class enum Lcom/microsoft/live/OverwriteOption$3;
.super Lcom/microsoft/live/OverwriteOption;
.source "OverwriteOption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OverwriteOption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 31
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/microsoft/live/OverwriteOption;-><init>(Ljava/lang/String;ILcom/microsoft/live/OverwriteOption;)V

    .line 1
    return-void
.end method


# virtual methods
.method protected overwriteQueryParamValue()Ljava/lang/String;
    .locals 1

    .prologue
    .line 34
    const-string v0, "choosenewname"

    return-object v0
.end method
