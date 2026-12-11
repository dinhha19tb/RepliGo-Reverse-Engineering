.class Lcom/microsoft/live/LiveConnectClient$1;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/LiveDownloadOperationListener;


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
    .line 369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onDownloadCompleted(Lcom/microsoft/live/LiveDownloadOperation;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;

    .prologue
    .line 372
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 373
    :cond_0
    return-void
.end method

.method public onDownloadFailed(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveDownloadOperation;)V
    .locals 1
    .param p1, "exception"    # Lcom/microsoft/live/LiveOperationException;
    .param p2, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;

    .prologue
    .line 378
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 379
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 380
    :cond_1
    return-void
.end method

.method public onDownloadProgress(IILcom/microsoft/live/LiveDownloadOperation;)V
    .locals 1
    .param p1, "totalBytes"    # I
    .param p2, "bytesRemaining"    # I
    .param p3, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;

    .prologue
    .line 386
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-gez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 387
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-gez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 388
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    if-ge p1, p2, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 389
    :cond_2
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_3

    if-nez p3, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 390
    :cond_3
    return-void
.end method
