.class Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;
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
.field private bos:Ljava/io/BufferedOutputStream;

.field private bytesDownloaded:J

.field private bytesTotal:J

.field private ctx:Landroid/content/Context;

.field private dlg:Landroid/app/ProgressDialog;

.field private err:I

.field private fileIndex:I

.field private fileItems:[Lcom/cerience/reader/app/FileItem;

.field private fos:Ljava/io/FileOutputStream;

.field private is:Ljava/io/InputStream;

.field private openAfterDownload:Z

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 5
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "openAfterDownload"    # Z
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 333
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 334
    iput-object p2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    .line 335
    iput-object p3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 336
    iput-boolean p4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    .line 337
    iput-object p5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 340
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-lt v0, v1, :cond_0

    .line 343
    return-void

    .line 341
    :cond_0
    iget-wide v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesTotal:J

    aget-object v3, p3, v0

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesTotal:J

    .line 340
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 24
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 373
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v20, v0

    if-eqz v20, :cond_0

    .line 375
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesTotal:J

    move-wide/from16 v21, v0

    invoke-static/range {v20 .. v22}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J

    .line 379
    :cond_0
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    array-length v0, v0

    move/from16 v20, v0

    move/from16 v0, v20

    if-ge v8, v0, :cond_1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    move/from16 v20, v0

    if-nez v20, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->isCancelled()Z

    move-result v20

    if-eqz v20, :cond_2

    .line 545
    :cond_1
    const/16 v20, 0x0

    :goto_1
    return-object v20

    .line 380
    :cond_2
    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileIndex:I

    .line 381
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v20, v0

    aget-object v7, v20, v8

    .line 382
    .local v7, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 383
    .local v4, "cacheDir":Ljava/io/File;
    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v5

    .line 384
    .local v5, "cacheFile":Ljava/io/File;
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v19

    .line 388
    .local v19, "tempFile":Ljava/io/File;
    :try_start_0
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v12

    .line 389
    .local v12, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v20, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v12, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v20

    if-nez v20, :cond_19

    .line 398
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v20}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v20

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v18

    .line 399
    .local v18, "result":Lorg/json/JSONObject;
    const-string v20, "error"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_7

    .line 400
    new-instance v20, Ljava/lang/Exception;

    invoke-direct/range {v20 .. v20}, Ljava/lang/Exception;-><init>()V

    throw v20
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 503
    .end local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "result":Lorg/json/JSONObject;
    :catch_0
    move-exception v6

    .line 504
    .local v6, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    const v20, 0x7f040033

    :try_start_1
    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 509
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_3

    .line 511
    :try_start_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_9
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    .end local v6    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :cond_3
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_4

    .line 521
    :try_start_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_a
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_4
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_5

    .line 531
    :try_start_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_b
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_5
    :goto_4
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_6

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    .line 379
    :cond_6
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 402
    .restart local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "result":Lorg/json/JSONObject;
    :cond_7
    :try_start_5
    const-string v20, "name"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 403
    .local v13, "name":Ljava/lang/String;
    invoke-static {v4}, Lcom/cerience/reader/app/Cache;->getFileListId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    .line 404
    .local v10, "localParentId":Ljava/lang/String;
    const-string v20, "parent_id"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 405
    .local v16, "remoteParentId":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v7, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_8

    .line 406
    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_11

    .line 407
    :cond_8
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v20, v0

    if-eqz v20, :cond_d

    .line 408
    const v20, 0x7f040046

    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I
    :try_end_5
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 509
    :goto_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_9

    .line 511
    :try_start_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    :cond_9
    :goto_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_a

    .line 521
    :try_start_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_a
    :goto_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_b

    .line 531
    :try_start_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_b
    :goto_9
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_c

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    .line 412
    :cond_c
    const/16 v20, 0x0

    goto/16 :goto_1

    .line 410
    :cond_d
    const v20, 0x7f04003b

    :try_start_9
    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I
    :try_end_9
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_6

    .line 505
    .end local v10    # "localParentId":Ljava/lang/String;
    .end local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v13    # "name":Ljava/lang/String;
    .end local v16    # "remoteParentId":Ljava/lang/String;
    .end local v18    # "result":Lorg/json/JSONObject;
    :catch_1
    move-exception v6

    .line 506
    .local v6, "e":Ljava/lang/Exception;
    const v20, 0x7f040038

    :try_start_a
    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    .line 507
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 509
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_e

    .line 511
    :try_start_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_c
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    .end local v6    # "e":Ljava/lang/Exception;
    :cond_e
    :goto_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_f

    .line 521
    :try_start_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_d
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_f
    :goto_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_10

    .line 531
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_e
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_10
    :goto_c
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_6

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    goto/16 :goto_5

    .line 512
    .restart local v10    # "localParentId":Ljava/lang/String;
    .restart local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v13    # "name":Ljava/lang/String;
    .restart local v16    # "remoteParentId":Ljava/lang/String;
    .restart local v18    # "result":Lorg/json/JSONObject;
    :catch_2
    move-exception v6

    .line 513
    .local v6, "e":Ljava/io/IOException;
    :try_start_e
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_7

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_3
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_f
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_8

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_1
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_4
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_10
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_9

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_2
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20

    .line 414
    :cond_11
    const/4 v14, 0x1

    .line 455
    .end local v10    # "localParentId":Ljava/lang/String;
    .end local v13    # "name":Ljava/lang/String;
    .end local v16    # "remoteParentId":Ljava/lang/String;
    .end local v18    # "result":Lorg/json/JSONObject;
    .local v14, "needToDownload":Z
    :goto_d
    if-eqz v14, :cond_29

    .line 457
    :try_start_11
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v20

    if-nez v20, :cond_12

    .line 458
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 462
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v20}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v20

    new-instance v21, Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v22 .. v22}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v22, "/content"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Lcom/microsoft/live/LiveConnectClient;->download(Ljava/lang/String;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v15

    .line 463
    .local v15, "op":Lcom/microsoft/live/LiveDownloadOperation;
    invoke-virtual {v15}, Lcom/microsoft/live/LiveDownloadOperation;->getStream()Ljava/io/InputStream;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 464
    new-instance v20, Ljava/io/FileOutputStream;

    move-object/from16 v0, v20

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 465
    new-instance v20, Ljava/io/BufferedOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 466
    const/16 v20, 0x4000

    move/from16 v0, v20

    new-array v3, v0, [B

    .line 468
    .local v3, "buffer":[B
    :goto_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v9

    .local v9, "len":I
    if-gez v9, :cond_28

    .line 480
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->flush()V

    .line 481
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileDescriptor;->sync()V

    .line 482
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V

    .line 483
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 484
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V

    .line 485
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 487
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->isCancelled()Z

    move-result v20

    if-nez v20, :cond_14

    .line 489
    move-object/from16 v0, v19

    invoke-virtual {v0, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 492
    const-string v20, "lastSize"

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v12, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    .end local v3    # "buffer":[B
    .end local v9    # "len":I
    .end local v15    # "op":Lcom/microsoft/live/LiveDownloadOperation;
    :cond_14
    :goto_f
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->isCancelled()Z

    move-result v20

    if-nez v20, :cond_15

    .line 501
    invoke-static {v5, v12}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_11
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_11 .. :try_end_11} :catch_0
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    .line 509
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_16

    .line 511
    :try_start_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_10

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    :cond_16
    :goto_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_17

    .line 521
    :try_start_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_17
    :goto_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_18

    .line 531
    :try_start_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_12

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_18
    :goto_12
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_6

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    goto/16 :goto_5

    .line 417
    .end local v14    # "needToDownload":Z
    :cond_19
    :try_start_15
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z
    :try_end_15
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_15 .. :try_end_15} :catch_0
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_1
    .catchall {:try_start_15 .. :try_end_15} :catchall_3

    move-result v20

    if-eqz v20, :cond_1a

    .line 419
    const/4 v14, 0x0

    .line 420
    .restart local v14    # "needToDownload":Z
    goto/16 :goto_d

    .line 425
    .end local v14    # "needToDownload":Z
    :cond_1a
    :try_start_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v20}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v20

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v18

    .line 426
    .restart local v18    # "result":Lorg/json/JSONObject;
    const-string v20, "error"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_1b

    .line 427
    new-instance v20, Ljava/lang/Exception;

    invoke-direct/range {v20 .. v20}, Ljava/lang/Exception;-><init>()V

    throw v20

    .line 448
    .end local v18    # "result":Lorg/json/JSONObject;
    :catch_5
    move-exception v6

    .line 450
    .local v6, "e":Ljava/lang/Exception;
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_d

    .line 429
    .end local v6    # "e":Ljava/lang/Exception;
    .end local v14    # "needToDownload":Z
    .restart local v18    # "result":Lorg/json/JSONObject;
    :cond_1b
    const-string v20, "name"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 430
    .restart local v13    # "name":Ljava/lang/String;
    invoke-static {v4}, Lcom/cerience/reader/app/Cache;->getFileListId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    .line 431
    .restart local v10    # "localParentId":Ljava/lang/String;
    const-string v20, "parent_id"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 432
    .restart local v16    # "remoteParentId":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v7, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_1c

    .line 433
    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_26

    .line 434
    :cond_1c
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v20, v0

    if-eqz v20, :cond_21

    .line 435
    const v20, 0x7f040046

    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_5
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_16 .. :try_end_16} :catch_0
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    .line 509
    :goto_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_1d

    .line 511
    :try_start_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_6
    .catchall {:try_start_17 .. :try_end_17} :catchall_4

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    :cond_1d
    :goto_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_1e

    .line 521
    :try_start_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_7
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_1e
    :goto_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_1f

    .line 531
    :try_start_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_8
    .catchall {:try_start_19 .. :try_end_19} :catchall_6

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_1f
    :goto_16
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_20

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    .line 439
    :cond_20
    const/16 v20, 0x0

    goto/16 :goto_1

    .line 437
    :cond_21
    const v20, 0x7f04003b

    :try_start_1a
    move/from16 v0, v20

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_5
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_1a .. :try_end_1a} :catch_0
    .catchall {:try_start_1a .. :try_end_1a} :catchall_3

    goto :goto_13

    .line 508
    .end local v10    # "localParentId":Ljava/lang/String;
    .end local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v13    # "name":Ljava/lang/String;
    .end local v16    # "remoteParentId":Ljava/lang/String;
    .end local v18    # "result":Lorg/json/JSONObject;
    :catchall_3
    move-exception v20

    .line 509
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v21, v0

    if-eqz v21, :cond_22

    .line 511
    :try_start_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_f
    .catchall {:try_start_1b .. :try_end_1b} :catchall_d

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 519
    :cond_22
    :goto_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v21, v0

    if-eqz v21, :cond_23

    .line 521
    :try_start_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_10
    .catchall {:try_start_1c .. :try_end_1c} :catchall_e

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 529
    :cond_23
    :goto_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v21, v0

    if-eqz v21, :cond_24

    .line 531
    :try_start_1d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_11
    .catchall {:try_start_1d .. :try_end_1d} :catchall_f

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 540
    :cond_24
    :goto_19
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v21

    if-eqz v21, :cond_25

    .line 541
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    .line 543
    :cond_25
    throw v20

    .line 512
    .restart local v10    # "localParentId":Ljava/lang/String;
    .restart local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v13    # "name":Ljava/lang/String;
    .restart local v16    # "remoteParentId":Ljava/lang/String;
    .restart local v18    # "result":Lorg/json/JSONObject;
    :catch_6
    move-exception v6

    .line 513
    .local v6, "e":Ljava/io/IOException;
    :try_start_1e
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_4

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_14

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_4
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_7
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_1f
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_5

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_15

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_5
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_8
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_20
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_6

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_16

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_6
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20

    .line 441
    :cond_26
    :try_start_21
    const-string v20, "lastSize"

    move-object/from16 v0, v20

    invoke-virtual {v12, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 442
    .local v11, "localSize":Ljava/lang/String;
    const-string v20, "size"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 443
    .local v17, "remoteSize":Ljava/lang/String;
    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_5
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_21 .. :try_end_21} :catch_0
    .catchall {:try_start_21 .. :try_end_21} :catchall_3

    move-result v20

    if-nez v20, :cond_27

    .line 444
    const/4 v14, 0x1

    .line 445
    .restart local v14    # "needToDownload":Z
    goto/16 :goto_d

    .line 446
    .end local v14    # "needToDownload":Z
    :cond_27
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_d

    .line 469
    .end local v10    # "localParentId":Ljava/lang/String;
    .end local v11    # "localSize":Ljava/lang/String;
    .end local v13    # "name":Ljava/lang/String;
    .end local v16    # "remoteParentId":Ljava/lang/String;
    .end local v17    # "remoteSize":Ljava/lang/String;
    .end local v18    # "result":Lorg/json/JSONObject;
    .restart local v3    # "buffer":[B
    .restart local v9    # "len":I
    .restart local v15    # "op":Lcom/microsoft/live/LiveDownloadOperation;
    :cond_28
    :try_start_22
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    const/16 v21, 0x0

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-virtual {v0, v3, v1, v9}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 470
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->isCancelled()Z

    move-result v20

    if-nez v20, :cond_13

    .line 473
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    move-wide/from16 v20, v0

    int-to-long v0, v9

    move-wide/from16 v22, v0

    add-long v20, v20, v22

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    .line 474
    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->publishProgress([Ljava/lang/Object;)V

    goto/16 :goto_e

    .line 495
    .end local v3    # "buffer":[B
    .end local v9    # "len":I
    .end local v15    # "op":Lcom/microsoft/live/LiveDownloadOperation;
    :cond_29
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    move-wide/from16 v20, v0

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v22

    add-long v20, v20, v22

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    .line 496
    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_22
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_22 .. :try_end_22} :catch_0
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_1
    .catchall {:try_start_22 .. :try_end_22} :catchall_3

    goto/16 :goto_f

    .line 512
    .end local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v14    # "needToDownload":Z
    .local v6, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_9
    move-exception v6

    .line 513
    .local v6, "e":Ljava/io/IOException;
    :try_start_23
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_7

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_2

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_7
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_a
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_24
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_8

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_3

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_8
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_b
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_25
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_9

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_4

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_9
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20

    .line 512
    .local v6, "e":Ljava/lang/Exception;
    :catch_c
    move-exception v6

    .line 513
    .local v6, "e":Ljava/io/IOException;
    :try_start_26
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_a

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_a

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_a
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_d
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_27
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_b

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_b

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_b
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_e
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_28
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_c

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_c

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_c
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20

    .line 512
    :catch_f
    move-exception v6

    .line 513
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_29
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_d

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_17

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_d
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_10
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_2a
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_e

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_18

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_e
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_11
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_2b
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_f

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_19

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_f
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20

    .line 512
    .restart local v12    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v14    # "needToDownload":Z
    :catch_12
    move-exception v6

    .line 513
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_2c
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_10

    .line 515
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_10

    .line 514
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_10
    move-exception v20

    .line 515
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 516
    throw v20

    .line 522
    :catch_13
    move-exception v6

    .line 523
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_2d
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_11

    .line 525
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_11

    .line 524
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_11
    move-exception v20

    .line 525
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 526
    throw v20

    .line 532
    :catch_14
    move-exception v6

    .line 533
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_2e
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_12

    .line 535
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_12

    .line 534
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_12
    move-exception v20

    .line 535
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 536
    throw v20
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 551
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 552
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v0, 0x0

    .line 556
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 557
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v1, :cond_0

    .line 558
    iget v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    if-nez v1, :cond_1

    .line 559
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget-boolean v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V

    .line 566
    :cond_0
    :goto_0
    return-void

    .line 560
    :cond_1
    iget v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    const v2, 0x7f040033

    if-ne v1, v2, :cond_2

    .line 561
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget v3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 563
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-boolean v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->openAfterDownload:Z

    if-eqz v2, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    :cond_3
    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->err:I

    invoke-interface {v1, v0, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 347
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    .line 348
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 351
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    .line 353
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 354
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 355
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 356
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 357
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 358
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 359
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, -0x2

    .line 360
    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v3, 0x7f0400b4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 361
    new-instance v3, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask$1;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;)V

    .line 359
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 367
    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    .line 368
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 369
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 8
    .param p1, "values"    # [Ljava/lang/Void;

    .prologue
    const-wide/16 v6, 0x0

    .line 570
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileIndex:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 571
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v1, v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 572
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c1

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 573
    const-string v1, "%2"

    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileIndex:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 574
    const-string v1, "%3"

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 578
    :goto_0
    iget-wide v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->isIndeterminate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 579
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 581
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 582
    iget-wide v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesTotal:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_1

    .line 583
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    iget-wide v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesDownloaded:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->bytesTotal:J

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 585
    :cond_1
    return-void

    .line 576
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c0

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
