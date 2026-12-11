.class public Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;
.super Lcom/box/boxjavalibv2/dao/BoxSharedLink;
.source "BoxAndroidSharedLink.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 63
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink$1;

    invoke-direct {v0}, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink$1;-><init>()V

    sput-object v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 74
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;-><init>()V

    .line 18
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .prologue
    .line 21
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxParcel;

    invoke-direct {v0, p1}, Lcom/box/boxandroidlibv2/dao/BoxParcel;-><init>(Landroid/os/Parcel;)V

    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 22
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;)V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0, p1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;-><init>(Lcom/box/boxjavalibv2/dao/BoxSharedLink;)V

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
    .line 39
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;-><init>(Ljava/util/Map;)V

    .line 40
    return-void
.end method

.method private setPermissions(Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLinkPermissions;)V
    .locals 1
    .param p1, "permissionsEntity"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLinkPermissions;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "permissions"
    .end annotation

    .prologue
    .line 50
    const-string v0, "permissions"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 51
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .prologue
    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public getPermissions()Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLinkPermissions;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "permissions"
    .end annotation

    .prologue
    .line 45
    const-string v0, "permissions"

    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLinkPermissions;

    return-object v0
.end method

.method public bridge synthetic getPermissions()Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLink;->getPermissions()Lcom/box/boxandroidlibv2/dao/BoxAndroidSharedLinkPermissions;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    .line 60
    new-instance v0, Lcom/box/boxandroidlibv2/dao/BoxParcel;

    invoke-direct {v0, p1}, Lcom/box/boxandroidlibv2/dao/BoxParcel;-><init>(Landroid/os/Parcel;)V

    invoke-super {p0, v0, p2}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    .line 61
    return-void
.end method
