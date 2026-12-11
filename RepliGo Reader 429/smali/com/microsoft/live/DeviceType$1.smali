.class enum Lcom/microsoft/live/DeviceType$1;
.super Lcom/microsoft/live/DeviceType;
.source "DeviceType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/DeviceType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 17
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/microsoft/live/DeviceType;-><init>(Ljava/lang/String;ILcom/microsoft/live/DeviceType;)V

    .line 1
    return-void
.end method


# virtual methods
.method public getDisplayParameter()Lcom/microsoft/live/OAuth$DisplayType;
    .locals 1

    .prologue
    .line 20
    sget-object v0, Lcom/microsoft/live/OAuth$DisplayType;->ANDROID_PHONE:Lcom/microsoft/live/OAuth$DisplayType;

    return-object v0
.end method
