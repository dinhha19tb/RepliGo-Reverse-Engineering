.class Lcom/cerience/reader/app/Dropbox$1;
.super Lcom/dropbox/client2/ProgressListener;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Dropbox;->upload(Lcom/cerience/reader/app/SyncService;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;

.field private final synthetic val$syncService:Lcom/cerience/reader/app/SyncService;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Dropbox;Lcom/cerience/reader/app/SyncService;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$1;->this$0:Lcom/cerience/reader/app/Dropbox;

    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$1;->val$syncService:Lcom/cerience/reader/app/SyncService;

    .line 203
    invoke-direct {p0}, Lcom/dropbox/client2/ProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 4
    .param p1, "bytes"    # J
    .param p3, "total"    # J

    .prologue
    .line 207
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$1;->val$syncService:Lcom/cerience/reader/app/SyncService;

    iget-object v0, v0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$1;->val$syncService:Lcom/cerience/reader/app/SyncService;

    iget-object v0, v0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$1;->val$syncService:Lcom/cerience/reader/app/SyncService;

    iget-wide v2, v2, Lcom/cerience/reader/app/SyncService;->lastSize:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$1;->val$syncService:Lcom/cerience/reader/app/SyncService;

    const-wide/16 v1, 0x64

    mul-long/2addr v1, p1

    div-long/2addr v1, p3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 213
    :goto_0
    return-void

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$1;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v0}, Lcom/cerience/reader/app/Dropbox;->access$1(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI$UploadRequest;

    move-result-object v0

    invoke-interface {v0}, Lcom/dropbox/client2/DropboxAPI$UploadRequest;->abort()V

    goto :goto_0
.end method
