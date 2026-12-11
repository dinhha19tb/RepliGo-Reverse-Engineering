.class Lcom/cerience/reader/app/Box$DownloadTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Box.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Box;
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
        ">;",
        "Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;"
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

.field private openAfterDownload:Z

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Box;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 5
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "openAfterDownload"    # Z
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 396
    iput-object p1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 397
    iput-object p2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    .line 398
    iput-object p3, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 399
    iput-boolean p4, p0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    .line 400
    iput-object p5, p0, Lcom/cerience/reader/app/Box$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 403
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-lt v0, v1, :cond_0

    .line 406
    return-void

    .line 404
    :cond_0
    iget-wide v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesTotal:J

    aget-object v3, p3, v0

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesTotal:J

    .line 403
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$DownloadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 23
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 436
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_0

    .line 438
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesTotal:J

    move-wide/from16 v20, v0

    invoke-static/range {v19 .. v21}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J

    .line 442
    :cond_0
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v19, v0

    move/from16 v0, v19

    if-ge v11, v0, :cond_1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    move/from16 v19, v0

    if-nez v19, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Box$DownloadTask;->isCancelled()Z

    move-result v19

    if-eqz v19, :cond_2

    .line 571
    :cond_1
    const/16 v19, 0x0

    :goto_1
    return-object v19

    .line 443
    :cond_2
    move-object/from16 v0, p0

    iput v11, v0, Lcom/cerience/reader/app/Box$DownloadTask;->fileIndex:I

    .line 444
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v19, v0

    aget-object v10, v19, v11

    .line 445
    .local v10, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v10}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v9

    .line 446
    .local v9, "fileId":Ljava/lang/String;
    invoke-virtual {v10}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v7

    .line 447
    .local v7, "cacheFile":Ljava/io/File;
    invoke-static {v7}, Lcom/cerience/reader/app/Cache;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v18

    .line 450
    .local v18, "tempFile":Ljava/io/File;
    :try_start_0
    invoke-static {v7}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v13

    .line 451
    .local v13, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v19, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v19

    if-nez v19, :cond_b

    .line 459
    new-instance v16, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    invoke-direct/range {v16 .. v16}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 460
    .local v16, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    const-string v19, "name"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 461
    const-string v19, "sha1"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 462
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v19

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v9, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;

    move-result-object v4

    .line 465
    .local v4, "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->getName()Ljava/lang/String;

    move-result-object v5

    .line 466
    .local v5, "boxFileName":Ljava/lang/String;
    if-eqz v5, :cond_6

    .line 467
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_6

    .line 468
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_4

    .line 469
    const v19, 0x7f040046

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    :goto_2
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_3

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 473
    :cond_3
    const/16 v19, 0x0

    goto/16 :goto_1

    .line 471
    :cond_4
    const v19, 0x7f04003b

    :try_start_1
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I
    :try_end_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 553
    .end local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v5    # "boxFileName":Ljava/lang/String;
    .end local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    :catch_0
    move-exception v8

    .line 554
    .local v8, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    const v19, 0x7f040033

    :try_start_2
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    .line 555
    invoke-virtual {v8}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 566
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_5

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 442
    .end local v8    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :cond_5
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 477
    .restart local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .restart local v5    # "boxFileName":Ljava/lang/String;
    .restart local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    :cond_6
    :try_start_3
    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->getSha1()Ljava/lang/String;

    move-result-object v17

    .line 478
    .local v17, "sha1":Ljava/lang/String;
    if-eqz v17, :cond_7

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_7

    .line 479
    const-string v19, "sha1"

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-virtual {v13, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    :cond_7
    const/4 v14, 0x1

    .line 526
    .end local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v5    # "boxFileName":Ljava/lang/String;
    .end local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .end local v17    # "sha1":Ljava/lang/String;
    .local v14, "needToDownload":Z
    :goto_4
    if-eqz v14, :cond_11

    .line 528
    invoke-virtual {v10}, Lcom/cerience/reader/app/FileItem;->getParentFile()Ljava/io/File;

    move-result-object v6

    .line 529
    .local v6, "cacheDir":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v19

    if-nez v19, :cond_8

    .line 530
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 534
    :cond_8
    const-wide/16 v19, 0x0

    move-wide/from16 v0, v19

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/Box$DownloadTask;->bytesLast:J

    .line 535
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v19

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, v18

    move-object/from16 v2, p0

    move-object/from16 v3, v20

    invoke-virtual {v0, v9, v1, v2, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->downloadFile(Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 537
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Box$DownloadTask;->isCancelled()Z

    move-result v19

    if-nez v19, :cond_9

    .line 539
    move-object/from16 v0, v18

    invoke-virtual {v0, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 542
    const-string v19, "lastSize"

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    .end local v6    # "cacheDir":Ljava/io/File;
    :cond_9
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/Box$DownloadTask;->isCancelled()Z

    move-result v19

    if-nez v19, :cond_a

    .line 551
    invoke-static {v7, v13}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_3
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 566
    :cond_a
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_5

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto :goto_3

    .line 484
    .end local v14    # "needToDownload":Z
    :cond_b
    :try_start_4
    invoke-static {v7}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z
    :try_end_4
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-result v19

    if-eqz v19, :cond_c

    .line 486
    const/4 v14, 0x0

    .line 487
    .restart local v14    # "needToDownload":Z
    goto :goto_4

    .line 491
    .end local v14    # "needToDownload":Z
    :cond_c
    :try_start_5
    new-instance v16, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    invoke-direct/range {v16 .. v16}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 492
    .restart local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    const-string v19, "name"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 493
    const-string v19, "sha1"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 494
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v19

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v9, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;

    move-result-object v4

    .line 497
    .restart local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->getName()Ljava/lang/String;

    move-result-object v5

    .line 498
    .restart local v5    # "boxFileName":Ljava/lang/String;
    if-eqz v5, :cond_f

    .line 499
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_f

    .line 500
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_e

    .line 501
    const v19, 0x7f040046

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I
    :try_end_5
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 566
    :goto_6
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_d

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 505
    :cond_d
    const/16 v19, 0x0

    goto/16 :goto_1

    .line 503
    :cond_e
    const v19, 0x7f04003b

    :try_start_6
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    goto :goto_6

    .line 519
    .end local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v5    # "boxFileName":Ljava/lang/String;
    .end local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    :catch_1
    move-exception v8

    .line 521
    .local v8, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_4

    .line 509
    .end local v8    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    .end local v14    # "needToDownload":Z
    .restart local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .restart local v5    # "boxFileName":Ljava/lang/String;
    .restart local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    :cond_f
    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxFile;->getSha1()Ljava/lang/String;

    move-result-object v15

    .line 510
    .local v15, "remoteSha1":Ljava/lang/String;
    const-string v19, "sha1"

    move-object/from16 v0, v19

    invoke-static {v7, v0}, Lcom/cerience/reader/app/Cache;->getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 511
    .local v12, "localSha1":Ljava/lang/String;
    if-eqz v15, :cond_10

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_10

    .line 512
    if-eqz v12, :cond_10

    .line 513
    invoke-virtual {v12, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_10

    .line 514
    const-string v19, "sha1"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v15}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 515
    const/4 v14, 0x1

    .line 516
    .restart local v14    # "needToDownload":Z
    goto/16 :goto_4

    .line 517
    .end local v14    # "needToDownload":Z
    :cond_10
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_4

    .line 545
    .end local v4    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v5    # "boxFileName":Ljava/lang/String;
    .end local v12    # "localSha1":Ljava/lang/String;
    .end local v15    # "remoteSha1":Ljava/lang/String;
    .end local v16    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    :cond_11
    :try_start_7
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    move-wide/from16 v19, v0

    invoke-virtual {v10}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v21

    add-long v19, v19, v21

    move-wide/from16 v0, v19

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    .line 546
    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$DownloadTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_7
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_5

    .line 556
    .end local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v14    # "needToDownload":Z
    :catch_2
    move-exception v8

    .line 558
    .local v8, "e":Ljava/lang/InterruptedException;
    :try_start_8
    invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 566
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_5

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 559
    .end local v8    # "e":Ljava/lang/InterruptedException;
    :catch_3
    move-exception v8

    .line 560
    .local v8, "e":Ljava/lang/Exception;
    :try_start_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v19

    if-nez v19, :cond_12

    .line 561
    const v19, 0x7f040033

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    .line 563
    :goto_7
    invoke-virtual {v8}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 566
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_5

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto/16 :goto_3

    .line 562
    :cond_12
    const v19, 0x7f040038

    :try_start_a
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/Box$DownloadTask;->err:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_7

    .line 564
    .end local v8    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v19

    .line 566
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_13

    .line 567
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 569
    :cond_13
    throw v19
.end method

.method public onCanceled()V
    .locals 0

    .prologue
    .line 622
    return-void
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 577
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 578
    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
    .locals 0
    .param p1, "status"    # Ljava/lang/String;

    .prologue
    .line 616
    return-void
.end method

.method public onIOException(Ljava/io/IOException;)V
    .locals 1
    .param p1, "e"    # Ljava/io/IOException;

    .prologue
    .line 633
    invoke-virtual {p0}, Lcom/cerience/reader/app/Box$DownloadTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 634
    const v0, 0x7f040038

    iput v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    .line 635
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 637
    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$DownloadTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v0, 0x0

    .line 582
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 583
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v1, :cond_0

    .line 584
    iget v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    if-nez v1, :cond_1

    .line 585
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget-boolean v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V

    .line 592
    :cond_0
    :goto_0
    return-void

    .line 586
    :cond_1
    iget v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    const v2, 0x7f040033

    if-ne v1, v2, :cond_2

    .line 587
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->this$0:Lcom/cerience/reader/app/Box;

    iget v3, p0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 589
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-boolean v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->openAfterDownload:Z

    if-eqz v2, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    :cond_3
    iget v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->err:I

    invoke-interface {v1, v0, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 410
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    .line 411
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 414
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    .line 416
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 417
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 418
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 419
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 420
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 421
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 422
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, -0x2

    .line 423
    iget-object v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    const v3, 0x7f0400b4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 424
    new-instance v3, Lcom/cerience/reader/app/Box$DownloadTask$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/Box$DownloadTask$1;-><init>(Lcom/cerience/reader/app/Box$DownloadTask;)V

    .line 422
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 430
    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/Box$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    .line 431
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 432
    return-void
.end method

.method public onProgress(J)V
    .locals 4
    .param p1, "bytesTransferred"    # J

    .prologue
    .line 626
    iget-wide v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    iget-wide v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesLast:J

    sub-long v2, p1, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    .line 627
    iget-wide v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    iput-wide v0, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesLast:J

    .line 628
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/Box$DownloadTask;->publishProgress([Ljava/lang/Object;)V

    .line 629
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 8
    .param p1, "values"    # [Ljava/lang/Void;

    .prologue
    const-wide/16 v6, 0x0

    .line 596
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileIndex:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 597
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v1, v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 598
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c1

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 599
    const-string v1, "%2"

    iget v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileIndex:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 600
    const-string v1, "%3"

    iget-object v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 604
    :goto_0
    iget-wide v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->isIndeterminate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 605
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 607
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 608
    iget-wide v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesTotal:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_1

    .line 609
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    iget-wide v2, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesDownloaded:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v4, p0, Lcom/cerience/reader/app/Box$DownloadTask;->bytesTotal:J

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 611
    :cond_1
    return-void

    .line 602
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c0

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/Box$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/Box$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
