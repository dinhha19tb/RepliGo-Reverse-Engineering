.class public Lcom/cerience/reader/app/MicrosoftSkyDrive;
.super Lcom/cerience/reader/app/Account;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;,
        Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;,
        Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;,
        Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;,
        Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;
    }
.end annotation


# static fields
.field private static final CLIENT_ID:Ljava/lang/String; = "000000004C0E2E94"

.field private static final scopes:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private auth:Lcom/microsoft/live/LiveAuthClient;

.field private connect:Lcom/microsoft/live/LiveConnectClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 41
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "wl.emails"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "wl.offline_access"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "wl.skydrive_update"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->scopes:Ljava/lang/Iterable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 48
    const v0, 0x7f040023

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->accountName:Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->init(Landroid/content/Context;)V

    .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "values"    # [Ljava/lang/String;

    .prologue
    .line 53
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 54
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->init(Landroid/content/Context;)V

    .line 55
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 120
    invoke-direct {p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->getClient()Lcom/microsoft/live/LiveConnectClient;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/microsoft/live/LiveConnectClient;)V
    .locals 0

    .prologue
    .line 44
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->connect:Lcom/microsoft/live/LiveConnectClient;

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveAuthClient;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    return-object v0
.end method

.method private declared-synchronized getClient()Lcom/microsoft/live/LiveConnectClient;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 121
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->connect:Lcom/microsoft/live/LiveConnectClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 123
    :try_start_1
    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    sget-object v3, Lcom/cerience/reader/app/MicrosoftSkyDrive;->scopes:Ljava/lang/Iterable;

    invoke-virtual {v2, v3}, Lcom/microsoft/live/LiveAuthClient;->initialize(Ljava/lang/Iterable;)Lcom/microsoft/live/LiveConnectSession;

    move-result-object v1

    .line 124
    .local v1, "session":Lcom/microsoft/live/LiveConnectSession;
    new-instance v2, Lcom/microsoft/live/LiveConnectClient;

    invoke-direct {v2, v1}, Lcom/microsoft/live/LiveConnectClient;-><init>(Lcom/microsoft/live/LiveConnectSession;)V

    iput-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->connect:Lcom/microsoft/live/LiveConnectClient;
    :try_end_1
    .catch Lcom/microsoft/live/LiveAuthException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 135
    .end local v1    # "session":Lcom/microsoft/live/LiveConnectSession;
    :cond_0
    :try_start_2
    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->connect:Lcom/microsoft/live/LiveConnectClient;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v2

    .line 125
    :catch_0
    move-exception v0

    .line 126
    .local v0, "e":Lcom/microsoft/live/LiveAuthException;
    :try_start_3
    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Ljava/io/IOException;

    if-eqz v2, :cond_1

    .line 128
    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    check-cast v2, Ljava/io/IOException;

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 121
    .end local v0    # "e":Lcom/microsoft/live/LiveAuthException;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 131
    .restart local v0    # "e":Lcom/microsoft/live/LiveAuthException;
    :cond_1
    :try_start_4
    new-instance v2, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;)V

    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0
.end method

.method private init(Landroid/content/Context;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 144
    new-instance v0, Lcom/microsoft/live/LiveAuthClient;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "000000004C0E2E94"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/LiveAuthClient;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    .line 145
    return-void
.end method


# virtual methods
.method public delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 60
    new-instance v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 61
    .local v0, "dft":Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 62
    return-void
.end method

.method public download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "openAfterDownload"    # Z
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 68
    new-instance v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V

    .line 69
    .local v0, "downloadTask":Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DownloadTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 70
    return-void
.end method

.method public getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z
    .locals 13
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    .line 77
    const/4 v5, 0x0

    .line 79
    .local v5, "updated":Z
    :try_start_0
    invoke-direct {p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->getClient()Lcom/microsoft/live/LiveConnectClient;

    move-result-object v1

    .line 80
    .local v1, "client":Lcom/microsoft/live/LiveConnectClient;
    const-string v8, "me"

    invoke-virtual {v1, v8}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v8

    invoke-virtual {v8}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v4

    .line 81
    .local v4, "result":Lorg/json/JSONObject;
    const-string v8, "error"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 85
    const-string v8, "emails"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 86
    .local v3, "emails":Lorg/json/JSONObject;
    const-string v8, "account"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    .local v0, "account":Ljava/lang/String;
    iget-object v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->userName:Ljava/lang/String;

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->userName:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 88
    :cond_0
    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->userName:Ljava/lang/String;

    .line 89
    const/4 v5, 0x1

    .line 91
    :cond_1
    const-string v8, "me/skydrive/quota"

    invoke-virtual {v1, v8}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v8

    invoke-virtual {v8}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v4

    .line 92
    const-string v8, "error"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 93
    const-string v8, "quota"

    const-wide/16 v9, 0x0

    invoke-virtual {v4, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 94
    .local v6, "value":J
    iget-wide v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->quotaTotal:J

    cmp-long v8, v8, v6

    if-eqz v8, :cond_2

    .line 95
    iput-wide v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->quotaTotal:J

    .line 96
    const/4 v5, 0x1

    .line 98
    :cond_2
    iget-wide v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->quotaTotal:J

    const-string v10, "available"

    const-wide/16 v11, 0x0

    invoke-virtual {v4, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    sub-long v6, v8, v10

    .line 99
    iget-wide v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->quotaUsed:J

    cmp-long v8, v8, v6

    if-eqz v8, :cond_3

    .line 100
    iput-wide v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->quotaUsed:J
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 101
    const/4 v5, 0x1

    .line 112
    .end local v0    # "account":Ljava/lang/String;
    .end local v1    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v3    # "emails":Lorg/json/JSONObject;
    .end local v4    # "result":Lorg/json/JSONObject;
    .end local v6    # "value":J
    :cond_3
    :goto_0
    return v5

    .line 105
    :catch_0
    move-exception v2

    .line 108
    .local v2, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    invoke-virtual {v2}, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;->printStackTrace()V

    goto :goto_0

    .line 109
    .end local v2    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_1
    move-exception v2

    .line 110
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 140
    const/4 v0, 0x7

    return v0
.end method

.method public list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 149
    new-instance v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 150
    .local v0, "listTask":Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 151
    return-void
.end method

.method public remove(Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 155
    invoke-super {p0, p1}, Lcom/cerience/reader/app/Account;->remove(Lcom/cerience/reader/app/OperationListener;)V

    .line 156
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/microsoft/live/LiveAuthClient;->logout(Lcom/microsoft/live/LiveAuthListener;)V

    .line 157
    return-void
.end method

.method public rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "newPath"    # Ljava/lang/String;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 162
    new-instance v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 163
    .local v0, "renameTask":Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 164
    return-void
.end method

.method public resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 169
    return-void
.end method

.method public startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 177
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/microsoft/live/LiveAuthClient;->logout(Lcom/microsoft/live/LiveAuthListener;)V

    .line 179
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;->auth:Lcom/microsoft/live/LiveAuthClient;

    sget-object v1, Lcom/cerience/reader/app/MicrosoftSkyDrive;->scopes:Ljava/lang/Iterable;

    new-instance v2, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;

    invoke-direct {v2, p0, p3}, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/cerience/reader/app/OperationListener;)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/microsoft/live/LiveAuthClient;->login(Landroid/app/Activity;Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;)V

    .line 212
    const/4 v0, 0x1

    return v0
.end method

.method public upload(Lcom/cerience/reader/app/SyncService;)Z
    .locals 9
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    const/16 v8, 0x64

    .line 220
    const/4 v4, 0x0

    .line 223
    .local v4, "success":Z
    const/4 v5, -0x1

    :try_start_0
    invoke-virtual {p1, v5}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 224
    invoke-direct {p0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->getClient()Lcom/microsoft/live/LiveConnectClient;

    move-result-object v1

    .line 225
    .local v1, "client":Lcom/microsoft/live/LiveConnectClient;
    iget-object v5, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FileItem;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 226
    .local v0, "cacheDir":Ljava/io/File;
    invoke-static {v0}, Lcom/cerience/reader/app/Cache;->getFileListId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 227
    .local v3, "localParentId":Ljava/lang/String;
    iget-object v5, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 228
    iget-object v6, p1, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    sget-object v7, Lcom/microsoft/live/OverwriteOption;->Overwrite:Lcom/microsoft/live/OverwriteOption;

    .line 227
    invoke-virtual {v1, v3, v5, v6, v7}, Lcom/microsoft/live/LiveConnectClient;->upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/LiveOperation;
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    const/4 v4, 0x1

    .line 237
    invoke-virtual {p1, v8}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 239
    .end local v0    # "cacheDir":Ljava/io/File;
    .end local v1    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v3    # "localParentId":Ljava/lang/String;
    :goto_0
    return v4

    .line 230
    :catch_0
    move-exception v2

    .line 233
    .local v2, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :try_start_1
    invoke-virtual {v2}, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 237
    invoke-virtual {p1, v8}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 234
    .end local v2    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_1
    move-exception v2

    .line 235
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 237
    invoke-virtual {p1, v8}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 236
    .end local v2    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v5

    .line 237
    invoke-virtual {p1, v8}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 238
    throw v5
.end method
