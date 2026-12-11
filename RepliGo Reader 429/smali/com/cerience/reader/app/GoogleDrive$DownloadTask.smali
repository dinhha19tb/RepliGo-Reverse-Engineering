.class Lcom/cerience/reader/app/GoogleDrive$DownloadTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/GoogleDrive;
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

.field private intent:Landroid/content/Intent;

.field private is:Ljava/io/InputStream;

.field private openAfterDownload:Z

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 5
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "openAfterDownload"    # Z
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 444
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 445
    iput-object p2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    .line 446
    iput-object p3, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 447
    iput-boolean p4, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    .line 448
    iput-object p5, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 451
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-lt v0, v1, :cond_0

    .line 454
    return-void

    .line 452
    :cond_0
    iget-wide v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesTotal:J

    aget-object v3, p3, v0

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesTotal:J

    .line 451
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 23
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 484
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_0

    .line 486
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesTotal:J

    move-wide/from16 v20, v0

    invoke-static/range {v19 .. v21}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J

    .line 490
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/app/GoogleDrive;->access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v6

    .line 491
    .local v6, "drive":Lcom/google/api/services/drive/Drive;
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v19, v0

    move/from16 v0, v19

    if-ge v10, v0, :cond_1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    move/from16 v19, v0

    if-nez v19, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->isCancelled()Z

    move-result v19

    if-eqz v19, :cond_2

    .line 663
    :cond_1
    const/16 v19, 0x0

    :goto_1
    return-object v19

    .line 492
    :cond_2
    move-object/from16 v0, p0

    iput v10, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileIndex:I

    .line 493
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    move-object/from16 v19, v0

    aget-object v9, v19, v10

    .line 494
    .local v9, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v5

    .line 495
    .local v5, "cacheFile":Ljava/io/File;
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v18

    .line 498
    .local v18, "tempFile":Ljava/io/File;
    :try_start_0
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v13

    .line 499
    .local v13, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v19, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v19

    if-nez v19, :cond_16

    .line 508
    invoke-virtual {v6}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v19

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Lcom/google/api/services/drive/Drive$Files;->get(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Get;

    move-result-object v16

    .line 509
    .local v16, "request":Lcom/google/api/services/drive/Drive$Files$Get;
    const-string v19, "labels/trashed,md5Checksum,title"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/google/api/services/drive/Drive$Files$Get;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Get;

    .line 510
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/Drive$Files$Get;->execute()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/api/services/drive/model/File;

    .line 511
    .local v8, "file":Lcom/google/api/services/drive/model/File;
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getLabels()Lcom/google/api/services/drive/model/File$Labels;

    move-result-object v19

    if-eqz v19, :cond_d

    .line 512
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getLabels()Lcom/google/api/services/drive/model/File$Labels;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/google/api/services/drive/model/File$Labels;->getTrashed()Ljava/lang/Boolean;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v19

    if-nez v19, :cond_3

    .line 513
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v9, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_d

    .line 514
    :cond_3
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_8

    .line 515
    const v19, 0x7f040046

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    .line 627
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_4

    .line 629
    :try_start_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    :cond_4
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_5

    .line 639
    :try_start_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_5
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_6

    .line 649
    :try_start_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_6
    :goto_5
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_7

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 519
    :cond_7
    const/16 v19, 0x0

    goto/16 :goto_1

    .line 517
    :cond_8
    const v19, 0x7f04003b

    :try_start_4
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I
    :try_end_4
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_9
    .catchall {:try_start_4 .. :try_end_4} :catchall_f

    goto :goto_2

    .line 617
    .end local v8    # "file":Lcom/google/api/services/drive/model/File;
    .end local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    :catch_0
    move-exception v7

    .line 618
    .local v7, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    const v19, 0x7f040033

    :try_start_5
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    .line 619
    invoke-virtual {v7}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->intent:Landroid/content/Intent;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_f

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_9

    .line 629
    :try_start_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_a
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    .end local v7    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :cond_9
    :goto_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_a

    .line 639
    :try_start_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_b
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_a
    :goto_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_b

    .line 649
    :try_start_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_c
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_b
    :goto_8
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_c

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 491
    :cond_c
    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 630
    .restart local v8    # "file":Lcom/google/api/services/drive/model/File;
    .restart local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    :catch_1
    move-exception v7

    .line 631
    .local v7, "e":Ljava/io/IOException;
    :try_start_9
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_3

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_2
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_a
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_4

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_1
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_3
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_b
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_5

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_2
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 521
    :cond_d
    :try_start_c
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getMd5Checksum()Ljava/lang/String;

    move-result-object v15

    .line 522
    .local v15, "remoteMd5Checksum":Ljava/lang/String;
    if-eqz v15, :cond_e

    .line 523
    const-string v19, "md5Checksum"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v15}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    :cond_e
    const/4 v14, 0x1

    .line 567
    .end local v8    # "file":Lcom/google/api/services/drive/model/File;
    .end local v15    # "remoteMd5Checksum":Ljava/lang/String;
    .end local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    .local v14, "needToDownload":Z
    :goto_a
    if-eqz v14, :cond_26

    .line 569
    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 570
    .local v4, "cacheDir":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v19

    if-nez v19, :cond_f

    .line 571
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 575
    :cond_f
    invoke-virtual {v6}, Lcom/google/api/services/drive/Drive;->getRequestFactory()Lcom/google/api/client/http/HttpRequestFactory;

    move-result-object v19

    .line 576
    new-instance v20, Lcom/google/api/client/http/GenericUrl;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getUrl()Ljava/lang/String;

    move-result-object v21

    invoke-direct/range {v20 .. v21}, Lcom/google/api/client/http/GenericUrl;-><init>(Ljava/lang/String;)V

    .line 575
    invoke-virtual/range {v19 .. v20}, Lcom/google/api/client/http/HttpRequestFactory;->buildGetRequest(Lcom/google/api/client/http/GenericUrl;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v19

    .line 576
    invoke-virtual/range {v19 .. v19}, Lcom/google/api/client/http/HttpRequest;->execute()Lcom/google/api/client/http/HttpResponse;

    move-result-object v17

    .line 577
    .local v17, "response":Lcom/google/api/client/http/HttpResponse;
    invoke-virtual/range {v17 .. v17}, Lcom/google/api/client/http/HttpResponse;->getContent()Ljava/io/InputStream;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 578
    new-instance v19, Ljava/io/FileOutputStream;

    move-object/from16 v0, v19

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 579
    new-instance v19, Ljava/io/BufferedOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 580
    const/16 v19, 0x4000

    move/from16 v0, v19

    new-array v3, v0, [B

    .line 582
    .local v3, "buffer":[B
    :goto_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v11

    .local v11, "len":I
    if-gez v11, :cond_22

    .line 594
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->flush()V

    .line 595
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileDescriptor;->sync()V

    .line 596
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V

    .line 597
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 598
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V

    .line 599
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 601
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->isCancelled()Z

    move-result v19

    if-nez v19, :cond_11

    .line 603
    move-object/from16 v0, v18

    invoke-virtual {v0, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 606
    const-string v19, "lastSize"

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    .end local v3    # "buffer":[B
    .end local v4    # "cacheDir":Ljava/io/File;
    .end local v11    # "len":I
    .end local v17    # "response":Lcom/google/api/client/http/HttpResponse;
    :cond_11
    :goto_c
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->isCancelled()Z

    move-result v19

    if-nez v19, :cond_12

    .line 615
    invoke-static {v5, v13}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_c
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_c .. :try_end_c} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_c .. :try_end_c} :catch_8
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_9
    .catchall {:try_start_c .. :try_end_c} :catchall_f

    .line 627
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_13

    .line 629
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_16
    .catchall {:try_start_d .. :try_end_d} :catchall_13

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    :cond_13
    :goto_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_14

    .line 639
    :try_start_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_17
    .catchall {:try_start_e .. :try_end_e} :catchall_14

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_14
    :goto_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_15

    .line 649
    :try_start_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_18
    .catchall {:try_start_f .. :try_end_f} :catchall_15

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_15
    :goto_f
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_c

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto/16 :goto_9

    .line 528
    .end local v14    # "needToDownload":Z
    :cond_16
    :try_start_10
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z
    :try_end_10
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_10 .. :try_end_10} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_10 .. :try_end_10} :catch_8
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_9
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    move-result v19

    if-eqz v19, :cond_17

    .line 530
    const/4 v14, 0x0

    .line 531
    .restart local v14    # "needToDownload":Z
    goto/16 :goto_a

    .line 536
    .end local v14    # "needToDownload":Z
    :cond_17
    :try_start_11
    invoke-virtual {v6}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v19

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Lcom/google/api/services/drive/Drive$Files;->get(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Get;

    move-result-object v16

    .line 537
    .restart local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    const-string v19, "labels/trashed,md5Checksum,title"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/google/api/services/drive/Drive$Files$Get;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Get;

    .line 538
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/Drive$Files$Get;->execute()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/api/services/drive/model/File;

    .line 539
    .restart local v8    # "file":Lcom/google/api/services/drive/model/File;
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getLabels()Lcom/google/api/services/drive/model/File$Labels;

    move-result-object v19

    if-eqz v19, :cond_1e

    .line 540
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getLabels()Lcom/google/api/services/drive/model/File$Labels;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/google/api/services/drive/model/File$Labels;->getTrashed()Ljava/lang/Boolean;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v19

    if-nez v19, :cond_18

    .line 541
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v9, v0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_1e

    .line 542
    :cond_18
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    move/from16 v19, v0

    if-eqz v19, :cond_1d

    .line 543
    const v19, 0x7f040046

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_4
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_11 .. :try_end_11} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    .line 627
    :goto_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_19

    .line 629
    :try_start_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_5
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    :cond_19
    :goto_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_1a

    .line 639
    :try_start_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_1a
    :goto_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_1b

    .line 649
    :try_start_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_7
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_1b
    :goto_13
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_1c

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 547
    :cond_1c
    const/16 v19, 0x0

    goto/16 :goto_1

    .line 545
    :cond_1d
    const v19, 0x7f04003b

    :try_start_15
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_4
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_15 .. :try_end_15} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_15 .. :try_end_15} :catch_8
    .catchall {:try_start_15 .. :try_end_15} :catchall_f

    goto :goto_10

    .line 560
    .end local v8    # "file":Lcom/google/api/services/drive/model/File;
    .end local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    :catch_4
    move-exception v7

    .line 562
    .restart local v7    # "e":Ljava/io/IOException;
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_a

    .line 630
    .end local v7    # "e":Ljava/io/IOException;
    .end local v14    # "needToDownload":Z
    .restart local v8    # "file":Lcom/google/api/services/drive/model/File;
    .restart local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    :catch_5
    move-exception v7

    .line 631
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_16
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto :goto_11

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_3
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_6
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_17
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_4

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto :goto_12

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_4
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_7
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_18
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto :goto_13

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_5
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 549
    :cond_1e
    :try_start_19
    const-string v19, "md5Checksum"

    move-object/from16 v0, v19

    invoke-static {v5, v0}, Lcom/cerience/reader/app/Cache;->getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 550
    .local v12, "localMd5Checksum":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/google/api/services/drive/model/File;->getMd5Checksum()Ljava/lang/String;

    move-result-object v15

    .line 551
    .restart local v15    # "remoteMd5Checksum":Ljava/lang/String;
    if-eqz v12, :cond_1f

    if-eqz v15, :cond_1f

    .line 552
    invoke-virtual {v12, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_21

    .line 553
    :cond_1f
    if-eqz v15, :cond_20

    .line 554
    const-string v19, "md5Checksum"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v15}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_4
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_19 .. :try_end_19} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_19 .. :try_end_19} :catch_8
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    .line 556
    :cond_20
    const/4 v14, 0x1

    .line 557
    .restart local v14    # "needToDownload":Z
    goto/16 :goto_a

    .line 558
    .end local v14    # "needToDownload":Z
    :cond_21
    const/4 v14, 0x0

    .restart local v14    # "needToDownload":Z
    goto/16 :goto_a

    .line 583
    .end local v8    # "file":Lcom/google/api/services/drive/model/File;
    .end local v12    # "localMd5Checksum":Ljava/lang/String;
    .end local v15    # "remoteMd5Checksum":Ljava/lang/String;
    .end local v16    # "request":Lcom/google/api/services/drive/Drive$Files$Get;
    .restart local v3    # "buffer":[B
    .restart local v4    # "cacheDir":Ljava/io/File;
    .restart local v11    # "len":I
    .restart local v17    # "response":Lcom/google/api/client/http/HttpResponse;
    :cond_22
    :try_start_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v0, v3, v1, v11}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 584
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->isCancelled()Z

    move-result v19

    if-nez v19, :cond_10

    .line 587
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    move-wide/from16 v19, v0

    int-to-long v0, v11

    move-wide/from16 v21, v0

    add-long v19, v19, v21

    move-wide/from16 v0, v19

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    .line 588
    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_1a
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_1a .. :try_end_1a} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_1a .. :try_end_1a} :catch_8
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_9
    .catchall {:try_start_1a .. :try_end_1a} :catchall_f

    goto/16 :goto_b

    .line 620
    .end local v3    # "buffer":[B
    .end local v4    # "cacheDir":Ljava/io/File;
    .end local v11    # "len":I
    .end local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v14    # "needToDownload":Z
    .end local v17    # "response":Lcom/google/api/client/http/HttpResponse;
    :catch_8
    move-exception v7

    .line 621
    .local v7, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    const v19, 0x7f040038

    :try_start_1b
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    .line 622
    invoke-virtual {v7}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_f

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_23

    .line 629
    :try_start_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_d
    .catchall {:try_start_1c .. :try_end_1c} :catchall_9

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    .end local v7    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :cond_23
    :goto_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_24

    .line 639
    :try_start_1d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_e
    .catchall {:try_start_1d .. :try_end_1d} :catchall_a

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_24
    :goto_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_25

    .line 649
    :try_start_1e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_f
    .catchall {:try_start_1e .. :try_end_1e} :catchall_b

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_25
    :goto_16
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_c

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto/16 :goto_9

    .line 609
    .restart local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v14    # "needToDownload":Z
    :cond_26
    :try_start_1f
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    move-wide/from16 v19, v0

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v21

    add-long v19, v19, v21

    move-wide/from16 v0, v19

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    .line 610
    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_1f
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_1f .. :try_end_1f} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_1f .. :try_end_1f} :catch_8
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_1f} :catch_9
    .catchall {:try_start_1f .. :try_end_1f} :catchall_f

    goto/16 :goto_c

    .line 623
    .end local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v14    # "needToDownload":Z
    :catch_9
    move-exception v7

    .line 624
    .local v7, "e":Ljava/io/IOException;
    const v19, 0x7f040038

    :try_start_20
    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    .line 625
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_f

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_27

    .line 629
    :try_start_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_10
    .catchall {:try_start_21 .. :try_end_21} :catchall_c

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    :cond_27
    :goto_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_28

    .line 639
    :try_start_22
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_22} :catch_11
    .catchall {:try_start_22 .. :try_end_22} :catchall_d

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_28
    :goto_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    if-eqz v19, :cond_29

    .line 649
    :try_start_23
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_12
    .catchall {:try_start_23 .. :try_end_23} :catchall_e

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_29
    :goto_19
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v19

    if-eqz v19, :cond_c

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    goto/16 :goto_9

    .line 630
    .local v7, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :catch_a
    move-exception v7

    .line 631
    .local v7, "e":Ljava/io/IOException;
    :try_start_24
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_6

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_6

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_6
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_b
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_25
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_7

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_7

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_7
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_c
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_26
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_8

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_8

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_8
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 630
    .local v7, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_d
    move-exception v7

    .line 631
    .local v7, "e":Ljava/io/IOException;
    :try_start_27
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_9

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_14

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_9
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_e
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_28
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_a

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_15

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_a
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_f
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_29
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_b

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_16

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_b
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 630
    .restart local v7    # "e":Ljava/io/IOException;
    :catch_10
    move-exception v7

    .line 631
    :try_start_2a
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_c

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_17

    .line 632
    :catchall_c
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_11
    move-exception v7

    .line 641
    :try_start_2b
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_d

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_18

    .line 642
    :catchall_d
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_12
    move-exception v7

    .line 651
    :try_start_2c
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_e

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_19

    .line 652
    :catchall_e
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 626
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_f
    move-exception v19

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_2a

    .line 629
    :try_start_2d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_2d} :catch_13
    .catchall {:try_start_2d .. :try_end_2d} :catchall_10

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 637
    :cond_2a
    :goto_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_2b

    .line 639
    :try_start_2e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_2e} :catch_14
    .catchall {:try_start_2e .. :try_end_2e} :catchall_11

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 647
    :cond_2b
    :goto_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    if-eqz v20, :cond_2c

    .line 649
    :try_start_2f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/io/FileOutputStream;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_2f} :catch_15
    .catchall {:try_start_2f .. :try_end_2f} :catchall_12

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 658
    :cond_2c
    :goto_1c
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_2d

    .line 659
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    .line 661
    :cond_2d
    throw v19

    .line 630
    :catch_13
    move-exception v7

    .line 631
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_30
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_10

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto :goto_1a

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_10
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_14
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_31
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_11

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto :goto_1b

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_11
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_15
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_32
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_12

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto :goto_1c

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_12
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19

    .line 630
    .restart local v13    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v14    # "needToDownload":Z
    :catch_16
    move-exception v7

    .line 631
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_33
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_13

    .line 633
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    goto/16 :goto_d

    .line 632
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_13
    move-exception v19

    .line 633
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->is:Ljava/io/InputStream;

    .line 634
    throw v19

    .line 640
    :catch_17
    move-exception v7

    .line 641
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_34
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_14

    .line 643
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    goto/16 :goto_e

    .line 642
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_14
    move-exception v19

    .line 643
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bos:Ljava/io/BufferedOutputStream;

    .line 644
    throw v19

    .line 650
    :catch_18
    move-exception v7

    .line 651
    .restart local v7    # "e":Ljava/io/IOException;
    :try_start_35
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_15

    .line 653
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    goto/16 :goto_f

    .line 652
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_15
    move-exception v19

    .line 653
    const/16 v20, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fos:Ljava/io/FileOutputStream;

    .line 654
    throw v19
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 669
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 670
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 674
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 675
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 676
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    if-nez v0, :cond_1

    .line 677
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget-boolean v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V

    .line 684
    :cond_0
    :goto_0
    return-void

    .line 678
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 679
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->intent:Landroid/content/Intent;

    iget v3, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 681
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-boolean v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->openAfterDownload:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    :goto_1
    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->err:I

    invoke-interface {v1, v0, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method protected onPreExecute()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 458
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    .line 459
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 462
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    .line 464
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 465
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 466
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 467
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 468
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 469
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 470
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, -0x2

    .line 471
    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v3, 0x7f0400b4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 472
    new-instance v3, Lcom/cerience/reader/app/GoogleDrive$DownloadTask$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask$1;-><init>(Lcom/cerience/reader/app/GoogleDrive$DownloadTask;)V

    .line 470
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 478
    new-array v0, v4, [Ljava/lang/Void;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    .line 479
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 480
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 8
    .param p1, "values"    # [Ljava/lang/Void;

    .prologue
    const-wide/16 v6, 0x0

    .line 688
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileIndex:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 689
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v1, v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 690
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c1

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 691
    const-string v1, "%2"

    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileIndex:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 692
    const-string v1, "%3"

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 696
    :goto_0
    iget-wide v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->isIndeterminate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 697
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 699
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 700
    iget-wide v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesTotal:J

    cmp-long v1, v1, v6

    if-lez v1, :cond_1

    .line 701
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->dlg:Landroid/app/ProgressDialog;

    iget-wide v2, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesDownloaded:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v4, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->bytesTotal:J

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 703
    :cond_1
    return-void

    .line 694
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400c0

    const-string v3, "%1"

    iget-object v4, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    iget v5, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->fileIndex:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->ctx:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
