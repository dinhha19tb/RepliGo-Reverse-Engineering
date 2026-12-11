.class public Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxSharedLinkPermissions.java"


# instance fields
.field private can_download:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 20
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxObject;)V

    .line 29
    return-void
.end method

.method protected constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "parcel"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 69
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 70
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
    .line 37
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Ljava/util/Map;)V

    .line 38
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0
    .param p1, "canDownload"    # Z

    .prologue
    .line 46
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 47
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;->setCan_download(Z)V

    .line 48
    return-void
.end method

.method private setCan_download(Z)V
    .locals 0
    .param p1, "canDownload"    # Z

    .prologue
    .line 65
    iput-boolean p1, p0, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;->can_download:Z

    .line 66
    return-void
.end method


# virtual methods
.method public isCan_download()Z
    .locals 1

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;->can_download:Z

    return v0
.end method
