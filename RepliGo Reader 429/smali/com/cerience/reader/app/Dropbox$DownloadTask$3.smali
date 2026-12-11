.class Lcom/cerience/reader/app/Dropbox$DownloadTask$3;
.super Ljava/lang/Object;
.source "Dropbox.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Dropbox$DownloadTask;->onCancelled()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Dropbox$DownloadTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    .line 588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 592
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$9(Lcom/cerience/reader/app/Dropbox$DownloadTask;)Ljava/io/FileOutputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 594
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$9(Lcom/cerience/reader/app/Dropbox$DownloadTask;)Ljava/io/FileOutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v1, v3}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$10(Lcom/cerience/reader/app/Dropbox$DownloadTask;Ljava/io/FileOutputStream;)V

    .line 601
    :cond_0
    :goto_0
    return-void

    .line 595
    :catch_0
    move-exception v0

    .line 596
    .local v0, "e":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 598
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v1, v3}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$10(Lcom/cerience/reader/app/Dropbox$DownloadTask;Ljava/io/FileOutputStream;)V

    goto :goto_0

    .line 597
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v1

    .line 598
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;->this$1:Lcom/cerience/reader/app/Dropbox$DownloadTask;

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->access$10(Lcom/cerience/reader/app/Dropbox$DownloadTask;Ljava/io/FileOutputStream;)V

    .line 599
    throw v1
.end method
