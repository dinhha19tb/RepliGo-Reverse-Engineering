.class Lcom/microsoft/live/LiveConnectClient$2;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/LiveOperationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onComplete(Lcom/microsoft/live/LiveOperation;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveOperation;

    .prologue
    .line 396
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 397
    :cond_0
    return-void
.end method

.method public onError(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperation;)V
    .locals 1
    .param p1, "exception"    # Lcom/microsoft/live/LiveOperationException;
    .param p2, "operation"    # Lcom/microsoft/live/LiveOperation;

    .prologue
    .line 401
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 402
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 403
    :cond_1
    return-void
.end method
