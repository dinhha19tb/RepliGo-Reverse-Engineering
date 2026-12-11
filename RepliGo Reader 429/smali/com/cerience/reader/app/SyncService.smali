.class public Lcom/cerience/reader/app/SyncService;
.super Landroid/app/IntentService;
.source "SyncService.java"


# static fields
.field public static final ACTION_SYNC_SERVICE:Ljava/lang/String; = "SyncService"

.field public static final EXTRA_SYNC_TYPE:Ljava/lang/String; = "sync_type"

.field public static final EXTRA_TYPE_ACCOUNT_INFO:Ljava/lang/String; = "type_account_info"

.field public static final EXTRA_TYPE_FILES:Ljava/lang/String; = "type_files"

.field public static final EXTRA_UPLOAD_NAME:Ljava/lang/String; = "upload_name"

.field public static final EXTRA_UPLOAD_PROGRESS:Ljava/lang/String; = "upload_progress"

.field private static uploading:Z


# instance fields
.field public fileItem:Lcom/cerience/reader/app/FileItem;

.field public lastSize:J

.field public metadata:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public tempFile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 29
    const-string v0, "SyncService"

    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public static isUploading()Z
    .locals 1

    .prologue
    .line 103
    sget-boolean v0, Lcom/cerience/reader/app/SyncService;->uploading:Z

    return v0
.end method

.method public static syncAccountInfo(Landroid/content/Context;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 107
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cerience/reader/app/SyncService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 108
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "sync_type"

    const-string v2, "type_account_info"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 110
    return-void
.end method

.method public static syncFiles(Landroid/content/Context;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 113
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cerience/reader/app/SyncService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "sync_type"

    const-string v2, "type_files"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 116
    return-void
.end method


# virtual methods
.method public broadcastProgress(I)V
    .locals 3
    .param p1, "progress"    # I

    .prologue
    .line 33
    new-instance v0, Landroid/content/Intent;

    const-string v1, "SyncService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 34
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "sync_type"

    const-string v2, "type_files"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    const-string v1, "upload_name"

    iget-object v2, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2, p0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    const-string v1, "upload_progress"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 37
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 38
    return-void
.end method

.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 12
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 43
    const/4 v5, 0x0

    .line 44
    .local v5, "updatedAccountInfo":Z
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/app/AccountManager;->getAccounts()Ljava/util/Vector;

    move-result-object v1

    .line 45
    .local v1, "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    const-string v6, "sync_type"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 46
    .local v4, "type":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    .line 94
    :goto_1
    if-eqz v5, :cond_1

    .line 96
    new-instance p1, Landroid/content/Intent;

    .end local p1    # "intent":Landroid/content/Intent;
    const-string v6, "SyncService"

    invoke-direct {p1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 97
    .restart local p1    # "intent":Landroid/content/Intent;
    const-string v6, "sync_type"

    const-string v7, "type_account_info"

    invoke-virtual {p1, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 100
    :cond_1
    return-void

    .line 46
    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 47
    .local v0, "account":Lcom/cerience/reader/app/Account;
    const-string v7, "type_account_info"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 48
    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/Account;->getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 49
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v7

    invoke-virtual {v7, v0}, Lcom/cerience/reader/app/AccountManager;->update(Lcom/cerience/reader/app/Account;)V

    .line 50
    const/4 v5, 0x1

    .line 52
    goto :goto_0

    :cond_3
    const-string v7, "type_files"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 55
    const-class v7, Lcom/cerience/reader/app/Cache;

    monitor-enter v7

    .line 56
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 57
    .local v2, "dir":Ljava/io/File;
    invoke-static {p0, v2}, Lcom/cerience/reader/app/Cache;->getNextModifiedFileItem(Landroid/content/Context;Ljava/io/File;)Lcom/cerience/reader/app/FileItem;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 58
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    if-eqz v8, :cond_5

    .line 59
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8, p0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v8}, Lcom/cerience/reader/app/Device;->getTempFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    .line 60
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    iget-object v9, p0, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-static {v8, v9}, Lcom/cerience/reader/app/Device;->copy(Ljava/io/File;Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 61
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    iput-wide v8, p0, Lcom/cerience/reader/app/SyncService;->lastSize:J

    .line 62
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    invoke-static {v8}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    .line 55
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 73
    const/4 v7, 0x1

    sput-boolean v7, Lcom/cerience/reader/app/SyncService;->uploading:Z

    .line 74
    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/Account;->upload(Lcom/cerience/reader/app/SyncService;)Z

    move-result v3

    .line 75
    .local v3, "success":Z
    const/4 v7, 0x0

    sput-boolean v7, Lcom/cerience/reader/app/SyncService;->uploading:Z

    .line 76
    iget-object v7, p0, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 80
    const-class v7, Lcom/cerience/reader/app/Cache;

    monitor-enter v7

    .line 81
    if-eqz v3, :cond_6

    :try_start_1
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v8

    if-eqz v8, :cond_6

    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    iget-wide v10, p0, Lcom/cerience/reader/app/SyncService;->lastSize:J

    cmp-long v8, v8, v10

    if-nez v8, :cond_6

    .line 83
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v9, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v9, "lastSize"

    iget-wide v10, p0, Lcom/cerience/reader/app/SyncService;->lastSize:J

    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iget-object v8, p0, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    iget-object v9, p0, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    invoke-static {v8, v9}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V

    .line 80
    monitor-exit v7

    goto/16 :goto_0

    :catchall_0
    move-exception v6

    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v6

    .line 64
    .end local v3    # "success":Z
    :cond_4
    :try_start_2
    monitor-exit v7

    goto/16 :goto_0

    .line 55
    .end local v2    # "dir":Ljava/io/File;
    :catchall_1
    move-exception v6

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v6

    .line 68
    .restart local v2    # "dir":Ljava/io/File;
    :cond_5
    :try_start_3
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_0

    .line 88
    .restart local v3    # "success":Z
    :cond_6
    :try_start_4
    monitor-exit v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_1
.end method
