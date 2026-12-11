.class Lcom/microsoft/live/LiveAuthClient$1;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"

# interfaces
.implements Lcom/microsoft/live/LiveAuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V
    .locals 0
    .param p1, "status"    # Lcom/microsoft/live/LiveStatus;
    .param p2, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p3, "sender"    # Ljava/lang/Object;

    .prologue
    .line 207
    return-void
.end method

.method public onAuthError(Lcom/microsoft/live/LiveAuthException;Ljava/lang/Object;)V
    .locals 0
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;
    .param p2, "sender"    # Ljava/lang/Object;

    .prologue
    .line 209
    return-void
.end method
