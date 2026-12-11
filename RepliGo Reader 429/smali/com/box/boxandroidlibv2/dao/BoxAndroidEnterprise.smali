.class public Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;
.super Lcom/box/boxjavalibv2/dao/BoxEnterprise;
.source "BoxAndroidEnterprise.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 47
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise$1;

    invoke-direct {v0}, Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise$1;-><init>()V

    sput-object v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 58
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;-><init>()V

    .line 14
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .prologue
    .line 17
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxParcel;

    invoke-direct {v0, p1}, Lcom/box/boxandroidlibv2/dao/BoxParcel;-><init>(Landroid/os/Parcel;)V

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 18
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0, p1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidEnterprise;

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;-><init>(Lcom/box/boxjavalibv2/dao/BoxEnterprise;)V

    .line 35
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxEnterprise;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxEnterprise;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;-><init>(Lcom/box/boxjavalibv2/dao/BoxEnterprise;)V

    .line 31
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 26
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;-><init>(Ljava/util/Map;)V

    .line 27
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .prologue
    .line 39
    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    .line 44
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxParcel;

    invoke-direct {v0, p1}, Lcom/box/boxandroidlibv2/dao/BoxParcel;-><init>(Landroid/os/Parcel;)V

    invoke-super {p0, v0, p2}, Lcom/box/boxjavalibv2/dao/BoxEnterprise;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 45
    return-void
.end method
