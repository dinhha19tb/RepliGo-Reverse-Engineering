.class public Lcom/box/boxjavalibv2/dao/BoxSharedLink;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxSharedLink.java"


# static fields
.field public static final FIELD_ACCESS:Ljava/lang/String; = "access"

.field public static final FIELD_DOWNLOAD_COUNT:Ljava/lang/String; = "download_count"

.field public static final FIELD_DOWNLOAD_URL:Ljava/lang/String; = "download_url"

.field public static final FIELD_PASSWORD_ENABLED:Ljava/lang/String; = "password_enabled"

.field public static final FIELD_PERMISSIONS:Ljava/lang/String; = "permissions"

.field public static final FIELD_PREVIEW_COUNT:Ljava/lang/String; = "preview_count"

.field public static final FIELD_UNSHARED_AT:Ljava/lang/String; = "unshared_at"

.field public static final FIELD_URL:Ljava/lang/String; = "url"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 24
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxSharedLink;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxSharedLink;

    .prologue
    .line 32
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxObject;)V

    .line 33
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 214
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 215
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
    .line 41
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Ljava/util/Map;)V

    .line 42
    return-void
.end method

.method private setAccess(Ljava/lang/String;)V
    .locals 1
    .param p1, "accessLevel"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "access"
    .end annotation

    .prologue
    .line 189
    const-string v0, "access"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 190
    return-void
.end method

.method private setDownloadCount(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "downloadCount"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "download_count"
    .end annotation

    .prologue
    .line 125
    const-string v0, "download_count"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 126
    return-void
.end method

.method private setDownloadUrl(Ljava/lang/String;)V
    .locals 1
    .param p1, "downloadUrl"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "download_url"
    .end annotation

    .prologue
    .line 83
    const-string v0, "download_url"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 84
    return-void
.end method

.method private setPasswordEnabled(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "passwordEnabled"    # Ljava/lang/Boolean;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "password_enabled"
    .end annotation

    .prologue
    .line 104
    const-string v0, "password_enabled"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    return-void
.end method

.method private setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)V
    .locals 1
    .param p1, "permissionsEntity"    # Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "permissions"
    .end annotation

    .prologue
    .line 210
    const-string v0, "permissions"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 211
    return-void
.end method

.method private setPreviewCount(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "previewCount"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "preview_count"
    .end annotation

    .prologue
    .line 168
    const-string v0, "preview_count"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 169
    return-void
.end method

.method private setUnsharedAt(Ljava/lang/String;)V
    .locals 1
    .param p1, "unsharedAt"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "unshared_at"
    .end annotation

    .prologue
    .line 147
    const-string v0, "unshared_at"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 148
    return-void
.end method

.method private setUrl(Ljava/lang/String;)V
    .locals 1
    .param p1, "theUrl"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "url"
    .end annotation

    .prologue
    .line 62
    const-string v0, "url"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 63
    return-void
.end method


# virtual methods
.method public getAccess()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "access"
    .end annotation

    .prologue
    .line 178
    const-string v0, "access"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadCount()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "download_count"
    .end annotation

    .prologue
    .line 114
    const-string v0, "download_count"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getDownloadUrl()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "download_url"
    .end annotation

    .prologue
    .line 72
    const-string v0, "download_url"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getPermissions()Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "permissions"
    .end annotation

    .prologue
    .line 199
    const-string v0, "permissions"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    return-object v0
.end method

.method public getPreviewCount()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "preview_count"
    .end annotation

    .prologue
    .line 157
    const-string v0, "preview_count"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getUnsharedAt()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "unshared_at"
    .end annotation

    .prologue
    .line 136
    const-string v0, "unshared_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "url"
    .end annotation

    .prologue
    .line 51
    const-string v0, "url"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public isPasswordEnabled()Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "password_enabled"
    .end annotation

    .prologue
    .line 93
    const-string v0, "password_enabled"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxSharedLink;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method
