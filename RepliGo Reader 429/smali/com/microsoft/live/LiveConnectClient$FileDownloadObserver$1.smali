.class Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->doInBackground([Ljava/io/InputStream;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;


# direct methods
.method constructor <init>(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 195
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-static {v0}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->access$4(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperationListener;

    move-result-object v0

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;->this$1:Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-static {v1}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->access$5(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadCompleted(Lcom/microsoft/live/LiveDownloadOperation;)V

    .line 196
    return-void
.end method
