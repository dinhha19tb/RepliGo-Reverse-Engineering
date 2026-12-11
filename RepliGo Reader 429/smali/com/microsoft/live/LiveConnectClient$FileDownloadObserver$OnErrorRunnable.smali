.class Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnErrorRunnable"
.end annotation


# instance fields
.field private final exception:Lcom/microsoft/live/LiveOperationException;

.field final synthetic this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;Lcom/microsoft/live/LiveOperationException;)V
    .locals 0
    .param p2, "exception"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 131
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p2, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;->exception:Lcom/microsoft/live/LiveOperationException;

    .line 133
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 137
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-static {v0}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->access$4(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperationListener;

    move-result-object v0

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;->exception:Lcom/microsoft/live/LiveOperationException;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-static {v2}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->access$5(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadFailed(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveDownloadOperation;)V

    .line 138
    return-void
.end method
