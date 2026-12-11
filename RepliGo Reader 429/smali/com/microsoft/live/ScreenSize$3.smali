.class enum Lcom/microsoft/live/ScreenSize$3;
.super Lcom/microsoft/live/ScreenSize;
.source "ScreenSize.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/ScreenSize;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 32
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/microsoft/live/ScreenSize;-><init>(Ljava/lang/String;ILcom/microsoft/live/ScreenSize;)V

    .line 1
    return-void
.end method


# virtual methods
.method public getDeviceType()Lcom/microsoft/live/DeviceType;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/microsoft/live/DeviceType;->TABLET:Lcom/microsoft/live/DeviceType;

    return-object v0
.end method
