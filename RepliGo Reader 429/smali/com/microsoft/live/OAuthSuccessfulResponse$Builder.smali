.class public Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
.super Ljava/lang/Object;
.source "OAuthSuccessfulResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OAuthSuccessfulResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final accessToken:Ljava/lang/String;

.field private authenticationToken:Ljava/lang/String;

.field private expiresIn:I

.field private refreshToken:Ljava/lang/String;

.field private scope:Ljava/lang/String;

.field private final tokenType:Lcom/microsoft/live/OAuth$TokenType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 27
    const-class v0, Lcom/microsoft/live/OAuthSuccessfulResponse;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/microsoft/live/OAuth$TokenType;)V
    .locals 1
    .param p1, "accessToken"    # Ljava/lang/String;
    .param p2, "tokenType"    # Lcom/microsoft/live/OAuth$TokenType;

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, -0x1

    iput v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->expiresIn:I

    .line 36
    sget-boolean v0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 37
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 38
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    if-nez p2, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 40
    :cond_2
    iput-object p1, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->accessToken:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->tokenType:Lcom/microsoft/live/OAuth$TokenType;

    .line 42
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->authenticationToken:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Lcom/microsoft/live/OAuth$TokenType;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->tokenType:Lcom/microsoft/live/OAuth$TokenType;

    return-object v0
.end method

.method static synthetic access$3(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->refreshToken:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)I
    .locals 1

    .prologue
    .line 30
    iget v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->expiresIn:I

    return v0
.end method

.method static synthetic access$5(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->scope:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public authenticationToken(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .locals 0
    .param p1, "authenticationToken"    # Ljava/lang/String;

    .prologue
    .line 45
    iput-object p1, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->authenticationToken:Ljava/lang/String;

    .line 46
    return-object p0
.end method

.method public build()Lcom/microsoft/live/OAuthSuccessfulResponse;
    .locals 2

    .prologue
    .line 54
    new-instance v0, Lcom/microsoft/live/OAuthSuccessfulResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/microsoft/live/OAuthSuccessfulResponse;-><init>(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;Lcom/microsoft/live/OAuthSuccessfulResponse;)V

    return-object v0
.end method

.method public expiresIn(I)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .locals 0
    .param p1, "expiresIn"    # I

    .prologue
    .line 58
    iput p1, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->expiresIn:I

    .line 59
    return-object p0
.end method

.method public refreshToken(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .locals 0
    .param p1, "refreshToken"    # Ljava/lang/String;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->refreshToken:Ljava/lang/String;

    .line 64
    return-object p0
.end method

.method public scope(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .locals 0
    .param p1, "scope"    # Ljava/lang/String;

    .prologue
    .line 68
    iput-object p1, p0, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->scope:Ljava/lang/String;

    .line 69
    return-object p0
.end method
