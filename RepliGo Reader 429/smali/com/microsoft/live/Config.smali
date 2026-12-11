.class final enum Lcom/microsoft/live/Config;
.super Ljava/lang/Enum;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/Config;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/Config;

.field public static final enum INSTANCE:Lcom/microsoft/live/Config;


# instance fields
.field private apiUri:Landroid/net/Uri;

.field private apiVersion:Ljava/lang/String;

.field private oAuthAuthorizeUri:Landroid/net/Uri;

.field private oAuthDesktopUri:Landroid/net/Uri;

.field private oAuthLogoutUri:Landroid/net/Uri;

.field private oAuthTokenUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 15
    const-class v0, Lcom/microsoft/live/Config;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    .line 16
    new-instance v0, Lcom/microsoft/live/Config;

    const-string v3, "INSTANCE"

    invoke-direct {v0, v3, v2}, Lcom/microsoft/live/Config;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    new-array v0, v1, [Lcom/microsoft/live/Config;

    sget-object v1, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    aput-object v1, v0, v2

    sput-object v0, Lcom/microsoft/live/Config;->ENUM$VALUES:[Lcom/microsoft/live/Config;

    return-void

    :cond_0
    move v0, v2

    .line 15
    goto :goto_0
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    const-string v0, "https://apis.live.net/v5.0"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/Config;->apiUri:Landroid/net/Uri;

    .line 28
    const-string v0, "5.0"

    iput-object v0, p0, Lcom/microsoft/live/Config;->apiVersion:Ljava/lang/String;

    .line 29
    const-string v0, "https://login.live.com/oauth20_authorize.srf"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/Config;->oAuthAuthorizeUri:Landroid/net/Uri;

    .line 30
    const-string v0, "https://login.live.com/oauth20_desktop.srf"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/Config;->oAuthDesktopUri:Landroid/net/Uri;

    .line 31
    const-string v0, "https://login.live.com/oauth20_logout.srf"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/Config;->oAuthLogoutUri:Landroid/net/Uri;

    .line 32
    const-string v0, "https://login.live.com/oauth20_token.srf"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/Config;->oAuthTokenUri:Landroid/net/Uri;

    .line 33
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/Config;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/Config;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/Config;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/Config;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/Config;->ENUM$VALUES:[Lcom/microsoft/live/Config;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/Config;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getApiUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/microsoft/live/Config;->apiUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getApiVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/microsoft/live/Config;->apiVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getOAuthAuthorizeUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/microsoft/live/Config;->oAuthAuthorizeUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getOAuthDesktopUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/microsoft/live/Config;->oAuthDesktopUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getOAuthLogoutUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/microsoft/live/Config;->oAuthLogoutUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getOAuthTokenUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/microsoft/live/Config;->oAuthTokenUri:Landroid/net/Uri;

    return-object v0
.end method

.method public setApiUri(Landroid/net/Uri;)V
    .locals 1
    .param p1, "apiUri"    # Landroid/net/Uri;

    .prologue
    .line 60
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 61
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->apiUri:Landroid/net/Uri;

    .line 62
    return-void
.end method

.method public setApiVersion(Ljava/lang/String;)V
    .locals 1
    .param p1, "apiVersion"    # Ljava/lang/String;

    .prologue
    .line 65
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 66
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->apiVersion:Ljava/lang/String;

    .line 67
    return-void
.end method

.method public setOAuthAuthorizeUri(Landroid/net/Uri;)V
    .locals 1
    .param p1, "oAuthAuthorizeUri"    # Landroid/net/Uri;

    .prologue
    .line 70
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 71
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->oAuthAuthorizeUri:Landroid/net/Uri;

    .line 72
    return-void
.end method

.method public setOAuthDesktopUri(Landroid/net/Uri;)V
    .locals 1
    .param p1, "oAuthDesktopUri"    # Landroid/net/Uri;

    .prologue
    .line 75
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 76
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->oAuthDesktopUri:Landroid/net/Uri;

    .line 77
    return-void
.end method

.method public setOAuthLogoutUri(Landroid/net/Uri;)V
    .locals 1
    .param p1, "oAuthLogoutUri"    # Landroid/net/Uri;

    .prologue
    .line 80
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 82
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->oAuthLogoutUri:Landroid/net/Uri;

    .line 83
    return-void
.end method

.method public setOAuthTokenUri(Landroid/net/Uri;)V
    .locals 1
    .param p1, "oAuthTokenUri"    # Landroid/net/Uri;

    .prologue
    .line 86
    sget-boolean v0, Lcom/microsoft/live/Config;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 87
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/Config;->oAuthTokenUri:Landroid/net/Uri;

    .line 88
    return-void
.end method
