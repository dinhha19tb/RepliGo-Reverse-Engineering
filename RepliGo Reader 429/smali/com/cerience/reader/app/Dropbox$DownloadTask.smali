.class Lcom/cerience/reader/app/Dropbox$DownloadTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Dropbox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private bytesDownloaded:J

.field private bytesLast:J

.field private bytesTotal:J

.field private ctx:Landroid/content/Context;

.field private dlg:Landroid/app/ProgressDialog;

.field private err:I

.field private fileIndex:I

.field private fileItems:[Lcom/cerience/reader/app/FileItem;

.field private fos:Ljava/io/FileOutputStream;

.field private openAfterDownload:Z

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 5
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "openAfterDownload"    # Z
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 401
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 402
    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    .line 403
    iput-object p3, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 404
    iput-boolean p4, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    .line 405
    iput-object p5, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 408
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-lt v0, v1, :cond_0

    .line 411
    return-void

    .line 409
    :cond_0
    iget-wide v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    aget-object v3, p3, v0

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    .line 408
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/Dropbox$DownloadTask;Ljava/io/FileOutputStream;)V
    .locals 0

    .prologue
    .line 394
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fos:Ljava/io/FileOutputStream;

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J
    .locals 2

    .prologue
    .line 396
    iget-wide v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesLast:J

    return-wide v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J
    .locals 2

    .prologue
    .line 397
    iget-wide v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    return-wide v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V
    .locals 0

    .prologue
    .line 397
    iput-wide p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    return-void
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/Dropbox$DownloadTask;)J
    .locals 2

    .prologue
    .line 395
    iget-wide v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    return-wide v0
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V
    .locals 0

    .prologue
    .line 395
    iput-wide p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    return-void
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/Dropbox$DownloadTask;J)V
    .locals 0

    .prologue
    .line 396
    iput-wide p1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesLast:J

    return-void
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/Dropbox$DownloadTask;)Ljava/io/FileOutputStream;
    .locals 1

    .prologue
    .line 394
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fos:Ljava/io/FileOutputStream;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 18
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 441
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    if-eqz v1, :cond_0

    .line 443
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-wide v3, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    invoke-static {v1, v3, v4}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J

    .line 447
    :cond_0
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v1, v1

    if-ge v12, v1, :cond_1

    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    if-nez v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 578
    :cond_1
    const/4 v1, 0x0

    :goto_1
    return-object v1

    .line 448
    :cond_2
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileIndex:I

    .line 449
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v11, v1, v12

    .line 450
    .local v11, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v11}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    .line 451
    .local v8, "cacheFile":Ljava/io/File;
    invoke-static {v8}, Lcom/cerience/reader/app/Cache;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v17

    .line 454
    .local v17, "tempFile":Ljava/io/File;
    :try_start_0
    invoke-static {v8}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v15

    .line 455
    .local v15, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-virtual {v11}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 460
    .local v2, "remotePath":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_b

    .line 464
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/dropbox/client2/DropboxAPI;->metadata(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)Lcom/dropbox/client2/DropboxAPI$Entry;

    move-result-object v10

    .line 465
    .local v10, "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    iget-boolean v1, v10, Lcom/dropbox/client2/DropboxAPI$Entry;->isDeleted:Z

    if-eqz v1, :cond_7

    .line 466
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    if-eqz v1, :cond_4

    .line 467
    const v1, 0x7f040046

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 573
    :goto_2
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 471
    :cond_3
    const/4 v1, 0x0

    goto :goto_1

    .line 469
    :cond_4
    const v1, 0x7f04003b

    :try_start_1
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I
    :try_end_1
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 554
    .end local v2    # "remotePath":Ljava/lang/String;
    .end local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v15    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_0
    move-exception v9

    .line 556
    .local v9, "e":Lcom/dropbox/client2/exception/DropboxPartialFileException;
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_5

    .line 557
    const v1, 0x7f040045

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    .line 558
    invoke-virtual {v9}, Lcom/dropbox/client2/exception/DropboxPartialFileException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 573
    :cond_5
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 447
    .end local v9    # "e":Lcom/dropbox/client2/exception/DropboxPartialFileException;
    :cond_6
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    .line 473
    .restart local v2    # "remotePath":Ljava/lang/String;
    .restart local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .restart local v15    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_7
    const/16 v16, 0x1

    .line 506
    .end local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .local v16, "needToDownload":Z
    :goto_4
    if-eqz v16, :cond_11

    .line 508
    :try_start_3
    invoke-virtual {v11}, Lcom/cerience/reader/app/FileItem;->getParentFile()Ljava/io/File;

    move-result-object v7

    .line 509
    .local v7, "cacheDir":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_8

    .line 510
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 514
    :cond_8
    const-wide/16 v3, 0x0

    move-object/from16 v0, p0

    iput-wide v3, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesLast:J

    .line 518
    new-instance v1, Ljava/io/FileOutputStream;

    move-object/from16 v0, v17

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 519
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v1

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fos:Ljava/io/FileOutputStream;

    new-instance v5, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;

    move-object/from16 v0, p0

    invoke-direct {v5, v0, v11}, Lcom/cerience/reader/app/Dropbox$DownloadTask$2;-><init>(Lcom/cerience/reader/app/Dropbox$DownloadTask;Lcom/cerience/reader/app/FileItem;)V

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/dropbox/client2/DropboxAPI;->getFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/OutputStream;Lcom/dropbox/client2/ProgressListener;)Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;

    move-result-object v13

    .line 535
    .local v13, "info":Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;, "Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;"
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_9

    .line 537
    move-object/from16 v0, v17

    invoke-virtual {v0, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 540
    const-string v1, "rev"

    invoke-virtual {v13}, Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;->getMetadata()Lcom/dropbox/client2/DropboxAPI$Entry;

    move-result-object v3

    iget-object v3, v3, Lcom/dropbox/client2/DropboxAPI$Entry;->rev:Ljava/lang/String;

    invoke-virtual {v15, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    const-string v1, "lastSize"

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    .end local v7    # "cacheDir":Ljava/io/File;
    .end local v13    # "info":Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;, "Lcom/dropbox/client2/DropboxAPI$DropboxFileInfo;"
    :cond_9
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_a

    .line 552
    invoke-static {v8, v15}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_3
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 573
    :cond_a
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    goto :goto_3

    .line 476
    .end local v16    # "needToDownload":Z
    :cond_b
    :try_start_4
    invoke-static {v8}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z
    :try_end_4
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-result v1

    if-eqz v1, :cond_c

    .line 478
    const/16 v16, 0x0

    .line 479
    .restart local v16    # "needToDownload":Z
    goto :goto_4

    .line 483
    .end local v16    # "needToDownload":Z
    :cond_c
    :try_start_5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/dropbox/client2/DropboxAPI;->metadata(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)Lcom/dropbox/client2/DropboxAPI$Entry;

    move-result-object v10

    .line 484
    .restart local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    iget-boolean v1, v10, Lcom/dropbox/client2/DropboxAPI$Entry;->isDeleted:Z

    if-eqz v1, :cond_f

    .line 485
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    if-eqz v1, :cond_e

    .line 486
    const v1, 0x7f040046

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I
    :try_end_5
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 573
    :goto_6
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 490
    :cond_d
    const/4 v1, 0x0

    goto/16 :goto_1

    .line 488
    :cond_e
    const v1, 0x7f04003b

    :try_start_6
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    goto :goto_6

    .line 499
    .end local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    :catch_1
    move-exception v9

    .line 501
    .local v9, "e":Lcom/dropbox/client2/exception/DropboxIOException;
    const/16 v16, 0x0

    .restart local v16    # "needToDownload":Z
    goto/16 :goto_4

    .line 492
    .end local v9    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    .end local v16    # "needToDownload":Z
    .restart local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    :cond_f
    const-string v1, "rev"

    invoke-virtual {v15, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 493
    .local v14, "localRev":Ljava/lang/String;
    iget-object v1, v10, Lcom/dropbox/client2/DropboxAPI$Entry;->rev:Ljava/lang/String;

    invoke-virtual {v1, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    :try_end_6
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_5
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result v1

    if-nez v1, :cond_10

    .line 494
    const/16 v16, 0x1

    .line 495
    .restart local v16    # "needToDownload":Z
    goto/16 :goto_4

    .line 496
    .end local v16    # "needToDownload":Z
    :cond_10
    const/16 v16, 0x0

    .restart local v16    # "needToDownload":Z
    goto/16 :goto_4

    .line 546
    .end local v10    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v14    # "localRev":Ljava/lang/String;
    :cond_11
    :try_start_7
    move-object/from16 v0, p0

    iget-wide v3, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    invoke-virtual {v11}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v5

    add-long/2addr v3, v5

    move-object/from16 v0, p0

    iput-wide v3, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    .line 547
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_7
    .catch Lcom/dropbox/client2/exception/DropboxPartialFileException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_5

    .line 560
    .end local v2    # "remotePath":Ljava/lang/String;
    .end local v15    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v16    # "needToDownload":Z
    :catch_2
    move-exception v9

    .line 561
    .restart local v9    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    const v1, 0x7f040038

    :try_start_8
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    .line 562
    invoke-virtual {v9}, Lcom/dropbox/client2/exception/DropboxIOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 573
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 563
    .end local v9    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    :catch_3
    move-exception v9

    .line 564
    .local v9, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    const v1, 0x7f040033

    :try_start_9
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 573
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 565
    .end local v9    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_4
    move-exception v9

    .line 566
    .local v9, "e":Lcom/dropbox/client2/exception/DropboxException;
    const v1, 0x7f040045

    :try_start_a
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    .line 567
    invoke-virtual {v9}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 573
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 568
    .end local v9    # "e":Lcom/dropbox/client2/exception/DropboxException;
    :catch_5
    move-exception v9

    .line 569
    .local v9, "e":Ljava/io/FileNotFoundException;
    const v1, 0x7f040045

    :try_start_b
    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    .line 570
    invoke-virtual {v9}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 573
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 571
    .end local v9    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v1

    .line 573
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 574
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 576
    :cond_12
    throw v1
.end method

.method protected onCancelled()V
    .locals 2

    .prologue
    .line 584
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 588
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask$3;-><init>(Lcom/cerience/reader/app/Dropbox$DownloadTask;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 602
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 603
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v0, 0x0

    .line 607
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 608
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v1, :cond_0

    .line 609
    iget v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    if-nez v1, :cond_1

    .line 610
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget-boolean v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V

    .line 617
    :cond_0
    :goto_0
    return-void

    .line 611
    :cond_1
    iget v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    const v2, 0x7f040033

    if-ne v1, v2, :cond_2

    .line 612
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget v3, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 614
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-boolean v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->openAfterDownload:Z

    if-eqz v2, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    :cond_3
    iget v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->err:I

    invoke-interface {v1, v0, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 415
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    .line 416
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 419
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 422
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 423
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 424
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 425
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 426
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 427
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, -0x2

    .line 428
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    const v3, 0x7f0400b4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 429
    new-instance v3, Lcom/cerience/reader/app/Dropbox$DownloadTask$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/Dropbox$DownloadTask$1;-><init>(Lcom/cerience/reader/app/Dropbox$DownloadTask;)V

    .line 427
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 435
    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    .line 436
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 437
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 8
    .param p1, "values"    # [Ljava/lang/Void;

    .prologue
    const-wide/16 v6, 0x0

    .line 621
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileIndex:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 622
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v1, v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 623
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c1

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 624
    const-string v1, "%2"

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileIndex:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 625
    const-string v1, "%3"

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 629
    :goto_0
    iget-wide v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->isIndeterminate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 630
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 632
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 633
    iget-wide v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_1

    .line 634
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    iget-wide v2, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesDownloaded:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v4, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->bytesTotal:J

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 636
    :cond_1
    return-void

    .line 627
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c0

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/Dropbox$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
