.class Lcom/microsoft/live/LiveAuthClient$SessionRefresher;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"

# interfaces
.implements Lcom/microsoft/live/OAuthResponseVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SessionRefresher"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final session:Lcom/microsoft/live/LiveConnectSession;

.field private visitedSuccessfulResponse:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 172
    const-class v0, Lcom/microsoft/live/LiveAuthClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;)V
    .locals 1
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;

    .prologue
    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    sget-boolean v0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 180
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->session:Lcom/microsoft/live/LiveConnectSession;

    .line 181
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->visitedSuccessfulResponse:Z

    .line 182
    return-void
.end method


# virtual methods
.method public visit(Lcom/microsoft/live/OAuthErrorResponse;)V
    .locals 1
    .param p1, "response"    # Lcom/microsoft/live/OAuthErrorResponse;

    .prologue
    .line 186
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->visitedSuccessfulResponse:Z

    .line 187
    return-void
.end method

.method public visit(Lcom/microsoft/live/OAuthSuccessfulResponse;)V
    .locals 1
    .param p1, "response"    # Lcom/microsoft/live/OAuthSuccessfulResponse;

    .prologue
    .line 191
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/LiveConnectSession;->loadFromOAuthResponse(Lcom/microsoft/live/OAuthSuccessfulResponse;)V

    .line 192
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->visitedSuccessfulResponse:Z

    .line 193
    return-void
.end method

.method public visitedSuccessfulResponse()Z
    .locals 1

    .prologue
    .line 196
    iget-boolean v0, p0, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->visitedSuccessfulResponse:Z

    return v0
.end method
