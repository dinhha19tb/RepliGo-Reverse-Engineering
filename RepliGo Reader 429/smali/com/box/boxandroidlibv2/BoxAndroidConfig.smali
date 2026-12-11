.class public Lcom/box/boxandroidlibv2/BoxAndroidConfig;
.super Lcom/box/boxjavalibv2/BoxConfig;
.source "BoxAndroidConfig.java"


# static fields
.field private static final USER_AGENT:Ljava/lang/String; = "BoxAndroidLibraryV2"

.field private static config:Lcom/box/boxandroidlibv2/BoxAndroidConfig;


# instance fields
.field private mUserAgent:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 15
    invoke-direct {p0}, Lcom/box/boxjavalibv2/BoxConfig;-><init>()V

    .line 10
    const-string v0, "BoxAndroidLibraryV2"

    iput-object v0, p0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->mUserAgent:Ljava/lang/String;

    .line 16
    return-void
.end method

.method public static getInstance()Lcom/box/boxandroidlibv2/BoxAndroidConfig;
    .locals 1

    .prologue
    .line 19
    sget-object v0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->config:Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    if-nez v0, :cond_0

    .line 20
    new-instance v0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    invoke-direct {v0}, Lcom/box/boxandroidlibv2/BoxAndroidConfig;-><init>()V

    sput-object v0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->config:Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    .line 22
    :cond_0
    sget-object v0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->config:Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    return-object v0
.end method

.method public static bridge synthetic getInstance()Lcom/box/boxjavalibv2/BoxConfig;
    .locals 1

    .prologue
    .line 1
    invoke-static {}, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->getInstance()Lcom/box/boxandroidlibv2/BoxAndroidConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .locals 0
    .param p1, "agent"    # Ljava/lang/String;

    .prologue
    .line 33
    iput-object p1, p0, Lcom/box/boxandroidlibv2/BoxAndroidConfig;->mUserAgent:Ljava/lang/String;

    .line 34
    return-void
.end method
