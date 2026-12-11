.class abstract enum Lcom/microsoft/live/DeviceType;
.super Ljava/lang/Enum;
.source "DeviceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/DeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/DeviceType;

.field public static final enum PHONE:Lcom/microsoft/live/DeviceType;

.field public static final enum TABLET:Lcom/microsoft/live/DeviceType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 17
    new-instance v0, Lcom/microsoft/live/DeviceType$1;

    const-string v1, "PHONE"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/DeviceType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/DeviceType;->PHONE:Lcom/microsoft/live/DeviceType;

    .line 23
    new-instance v0, Lcom/microsoft/live/DeviceType$2;

    const-string v1, "TABLET"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/DeviceType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/DeviceType;->TABLET:Lcom/microsoft/live/DeviceType;

    .line 16
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/microsoft/live/DeviceType;

    sget-object v1, Lcom/microsoft/live/DeviceType;->PHONE:Lcom/microsoft/live/DeviceType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/DeviceType;->TABLET:Lcom/microsoft/live/DeviceType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/microsoft/live/DeviceType;->ENUM$VALUES:[Lcom/microsoft/live/DeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/microsoft/live/DeviceType;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/DeviceType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/DeviceType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/DeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/DeviceType;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/DeviceType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/DeviceType;->ENUM$VALUES:[Lcom/microsoft/live/DeviceType;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/DeviceType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract getDisplayParameter()Lcom/microsoft/live/OAuth$DisplayType;
.end method
