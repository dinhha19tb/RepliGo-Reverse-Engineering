.class Lcom/cerience/reader/app/Dropbox$DownloadTask$2;
.super Lcom/dropbox/client2/ProgressListener;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Dropbox$DownloadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Dropbox$DownloadTask;Lcom/cerience/reader/app/FileItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    .line 519
    invoke-direct {p0}, Lcom/dropbox/client2/ProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 5
    .param p1, "bytes"    # J
    .param p3, "total"    # J

    .prologue
    .line 522
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$3(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 525
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$4(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    sub-long v3, p3, v3

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$5(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V

    .line 527
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$6(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v3}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$3(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J

    move-result-wide v3

    sub-long v3, p1, v3

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$7(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V

    .line 528
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v0, p1, p2}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$8(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V

    .line 529
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->publishProgress([Ljava/lang/Object;)V

    .line 530
    return-void
.end method
