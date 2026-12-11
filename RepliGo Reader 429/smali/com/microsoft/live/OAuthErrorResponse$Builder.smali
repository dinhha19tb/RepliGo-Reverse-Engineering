.class public Lcom/microsoft/live/OAuthErrorResponse$Builder;
.super Ljava/lang/Object;
.source "OAuthErrorResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OAuthErrorResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final error:Lcom/microsoft/live/OAuth$ErrorType;

.field private errorDescription:Ljava/lang/String;

.field private errorUri:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 24
    const-class v0, Lcom/microsoft/live/OAuthErrorResponse;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/OAuth$ErrorType;)V
    .locals 1
    .param p1, "error"    # Lcom/microsoft/live/OAuth$ErrorType;

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    sget-boolean v0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 32
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->error:Lcom/microsoft/live/OAuth$ErrorType;

    .line 33
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Lcom/microsoft/live/OAuth$ErrorType;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->error:Lcom/microsoft/live/OAuth$ErrorType;

    return-object v0
.end method

.method static synthetic access$1(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorDescription:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorUri:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public build()Lcom/microsoft/live/OAuthErrorResponse;
    .locals 2

    .prologue
    .line 40
    new-instance v0, Lcom/microsoft/live/OAuthErrorResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/microsoft/live/OAuthErrorResponse;-><init>(Lcom/microsoft/live/OAuthErrorResponse$Builder;Lcom/microsoft/live/OAuthErrorResponse;)V

    return-object v0
.end method

.method public errorDescription(Ljava/lang/String;)Lcom/microsoft/live/OAuthErrorResponse$Builder;
    .locals 0
    .param p1, "errorDescription"    # Ljava/lang/String;

    .prologue
    .line 44
    iput-object p1, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorDescription:Ljava/lang/String;

    .line 45
    return-object p0
.end method

.method public errorUri(Ljava/lang/String;)Lcom/microsoft/live/OAuthErrorResponse$Builder;
    .locals 0
    .param p1, "errorUri"    # Ljava/lang/String;

    .prologue
    .line 49
    iput-object p1, p0, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorUri:Ljava/lang/String;

    .line 50
    return-object p0
.end method
