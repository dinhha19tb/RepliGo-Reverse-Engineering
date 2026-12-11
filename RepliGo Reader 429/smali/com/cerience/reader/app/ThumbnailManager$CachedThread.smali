.class Lcom/cerience/reader/app/ThumbnailManager$CachedThread;
.super Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CachedThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V
    .locals 0
    .param p2, "activity"    # Landroid/app/Activity;

    .prologue
    .line 416
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    .line 417
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V

    .line 418
    return-void
.end method


# virtual methods
.method protected process()V
    .locals 5

    .prologue
    .line 422
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iput-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 425
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 426
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-static {v3}, Lcom/cerience/reader/app/ThumbnailManager;->access$0(Lcom/cerience/reader/app/ThumbnailManager;)Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v4, v4, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->get(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 427
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_1

    .line 429
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v3, v3, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 430
    .local v1, "key":Ljava/lang/String;
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v4

    monitor-enter v4

    .line 431
    :try_start_1
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    .line 432
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Landroid/support/v4/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    :cond_0
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 436
    .end local v1    # "key":Ljava/lang/String;
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v3, v3, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isCanceled()Z

    move-result v3

    if-nez v3, :cond_2

    .line 437
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    .line 438
    .local v2, "request":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->activity:Landroid/app/Activity;

    new-instance v4, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;

    invoke-direct {v4, p0, v2, v0}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;-><init>(Lcom/cerience/reader/app/ThumbnailManager$CachedThread;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 445
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v2    # "request":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    :cond_2
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    .line 446
    return-void

    .line 430
    .restart local v0    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v1    # "key":Ljava/lang/String;
    :catchall_0
    move-exception v3

    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v3

    .line 423
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v1    # "key":Ljava/lang/String;
    :catch_0
    move-exception v3

    goto :goto_0
.end method
