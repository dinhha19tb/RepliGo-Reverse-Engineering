.class Lcom/microsoft/live/LiveConnectClient$DownloadObserver;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/ApiRequestAsync$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DownloadObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/microsoft/live/ApiRequestAsync$Observer",
        "<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final listener:Lcom/microsoft/live/LiveDownloadOperationListener;

.field private final operation:Lcom/microsoft/live/LiveDownloadOperation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 96
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveDownloadOperation;Lcom/microsoft/live/LiveDownloadOperationListener;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;
    .param p2, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;

    .prologue
    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 103
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 105
    :cond_1
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    .line 106
    iput-object p2, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    .line 107
    return-void
.end method


# virtual methods
.method public onComplete(Ljava/io/InputStream;)V
    .locals 2
    .param p1, "result"    # Ljava/io/InputStream;

    .prologue
    .line 111
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/LiveDownloadOperation;->setStream(Ljava/io/InputStream;)V

    .line 112
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-interface {v0, v1}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadCompleted(Lcom/microsoft/live/LiveDownloadOperation;)V

    .line 113
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->onComplete(Ljava/io/InputStream;)V

    return-void
.end method

.method public onError(Lcom/microsoft/live/LiveOperationException;)V
    .locals 2
    .param p1, "e"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 117
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-interface {v0, p1, v1}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadFailed(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveDownloadOperation;)V

    .line 118
    return-void
.end method
