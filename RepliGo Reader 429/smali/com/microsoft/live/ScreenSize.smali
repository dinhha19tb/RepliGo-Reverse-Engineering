.class abstract enum Lcom/microsoft/live/ScreenSize;
.super Ljava/lang/Enum;
.source "ScreenSize.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/ScreenSize;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/ScreenSize;

.field public static final enum LARGE:Lcom/microsoft/live/ScreenSize;

.field public static final enum NORMAL:Lcom/microsoft/live/ScreenSize;

.field private static final SCREENLAYOUT_SIZE_XLARGE:I = 0x4

.field public static final enum SMALL:Lcom/microsoft/live/ScreenSize;

.field public static final enum XLARGE:Lcom/microsoft/live/ScreenSize;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 19
    new-instance v0, Lcom/microsoft/live/ScreenSize$1;

    const-string v1, "SMALL"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/ScreenSize$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ScreenSize;->SMALL:Lcom/microsoft/live/ScreenSize;

    .line 25
    new-instance v0, Lcom/microsoft/live/ScreenSize$2;

    const-string v1, "NORMAL"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/ScreenSize$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ScreenSize;->NORMAL:Lcom/microsoft/live/ScreenSize;

    .line 32
    new-instance v0, Lcom/microsoft/live/ScreenSize$3;

    const-string v1, "LARGE"

    invoke-direct {v0, v1, v4}, Lcom/microsoft/live/ScreenSize$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ScreenSize;->LARGE:Lcom/microsoft/live/ScreenSize;

    .line 38
    new-instance v0, Lcom/microsoft/live/ScreenSize$4;

    const-string v1, "XLARGE"

    invoke-direct {v0, v1, v5}, Lcom/microsoft/live/ScreenSize$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ScreenSize;->XLARGE:Lcom/microsoft/live/ScreenSize;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/microsoft/live/ScreenSize;

    sget-object v1, Lcom/microsoft/live/ScreenSize;->SMALL:Lcom/microsoft/live/ScreenSize;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/ScreenSize;->NORMAL:Lcom/microsoft/live/ScreenSize;

    aput-object v1, v0, v3

    sget-object v1, Lcom/microsoft/live/ScreenSize;->LARGE:Lcom/microsoft/live/ScreenSize;

    aput-object v1, v0, v4

    sget-object v1, Lcom/microsoft/live/ScreenSize;->XLARGE:Lcom/microsoft/live/ScreenSize;

    aput-object v1, v0, v5

    sput-object v0, Lcom/microsoft/live/ScreenSize;->ENUM$VALUES:[Lcom/microsoft/live/ScreenSize;

    .line 51
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/microsoft/live/ScreenSize;)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/ScreenSize;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static determineScreenSize(Landroid/app/Activity;)Lcom/microsoft/live/ScreenSize;
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v0, v2, Landroid/content/res/Configuration;->screenLayout:I

    .line 55
    .local v0, "screenLayout":I
    and-int/lit8 v1, v0, 0xf

    .line 56
    .local v1, "screenLayoutMasked":I
    packed-switch v1, :pswitch_data_0

    .line 68
    const-string v2, "Live SDK ScreenSize"

    .line 69
    const-string v3, "Unable to determine ScreenSize. A Normal ScreenSize will be returned."

    .line 67
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    sget-object v2, Lcom/microsoft/live/ScreenSize;->NORMAL:Lcom/microsoft/live/ScreenSize;

    :goto_0
    return-object v2

    .line 58
    :pswitch_0
    sget-object v2, Lcom/microsoft/live/ScreenSize;->SMALL:Lcom/microsoft/live/ScreenSize;

    goto :goto_0

    .line 60
    :pswitch_1
    sget-object v2, Lcom/microsoft/live/ScreenSize;->NORMAL:Lcom/microsoft/live/ScreenSize;

    goto :goto_0

    .line 62
    :pswitch_2
    sget-object v2, Lcom/microsoft/live/ScreenSize;->LARGE:Lcom/microsoft/live/ScreenSize;

    goto :goto_0

    .line 64
    :pswitch_3
    sget-object v2, Lcom/microsoft/live/ScreenSize;->XLARGE:Lcom/microsoft/live/ScreenSize;

    goto :goto_0

    .line 56
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/ScreenSize;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/ScreenSize;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/ScreenSize;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/ScreenSize;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/ScreenSize;->ENUM$VALUES:[Lcom/microsoft/live/ScreenSize;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/ScreenSize;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract getDeviceType()Lcom/microsoft/live/DeviceType;
.end method
