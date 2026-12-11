.class Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/ApiRequestAsync$Observer;
.implements Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UploadRequestListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/microsoft/live/ApiRequestAsync$Observer",
        "<",
        "Lorg/json/JSONObject;",
        ">;",
        "Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final listener:Lcom/microsoft/live/LiveUploadOperationListener;

.field private final operation:Lcom/microsoft/live/LiveOperation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 294
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveUploadOperationListener;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveOperation;
    .param p2, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;

    .prologue
    .line 300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 303
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 305
    :cond_1
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->operation:Lcom/microsoft/live/LiveOperation;

    .line 306
    iput-object p2, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->listener:Lcom/microsoft/live/LiveUploadOperationListener;

    .line 307
    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->onComplete(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onComplete(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "result"    # Lorg/json/JSONObject;

    .prologue
    .line 311
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/LiveOperation;->setResult(Lorg/json/JSONObject;)V

    .line 312
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->listener:Lcom/microsoft/live/LiveUploadOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-interface {v0, v1}, Lcom/microsoft/live/LiveUploadOperationListener;->onUploadCompleted(Lcom/microsoft/live/LiveOperation;)V

    .line 313
    return-void
.end method

.method public onError(Lcom/microsoft/live/LiveOperationException;)V
    .locals 2
    .param p1, "e"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 317
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->listener:Lcom/microsoft/live/LiveUploadOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-interface {v0, p1, v1}, Lcom/microsoft/live/LiveUploadOperationListener;->onUploadFailed(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperation;)V

    .line 320
    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 10
    .param p1, "values"    # [Ljava/lang/Long;

    .prologue
    const-wide/16 v7, 0x0

    .line 324
    const/4 v6, 0x0

    aget-object v6, p1, v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 325
    .local v4, "totalBytes":J
    const/4 v6, 0x1

    aget-object v6, p1, v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 327
    .local v2, "numBytesWritten":J
    sget-boolean v6, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v6, :cond_0

    cmp-long v6, v4, v7

    if-gez v6, :cond_0

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 328
    :cond_0
    sget-boolean v6, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v6, :cond_1

    cmp-long v6, v2, v7

    if-gez v6, :cond_1

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 329
    :cond_1
    sget-boolean v6, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->$assertionsDisabled:Z

    if-nez v6, :cond_2

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 331
    :cond_2
    sub-long v0, v4, v2

    .line 332
    .local v0, "bytesRemaining":J
    iget-object v6, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->listener:Lcom/microsoft/live/LiveUploadOperationListener;

    long-to-int v7, v4

    long-to-int v8, v0

    iget-object v9, p0, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-interface {v6, v7, v8, v9}, Lcom/microsoft/live/LiveUploadOperationListener;->onUploadProgress(IILcom/microsoft/live/LiveOperation;)V

    .line 333
    return-void
.end method
