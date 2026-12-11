.class public Lcom/cerience/reader/app/GoogleDrive;
.super Lcom/cerience/reader/app/Account;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/GoogleDrive$AuthTask;,
        Lcom/cerience/reader/app/GoogleDrive$DeleteTask;,
        Lcom/cerience/reader/app/GoogleDrive$DownloadTask;,
        Lcom/cerience/reader/app/GoogleDrive$ListTask;,
        Lcom/cerience/reader/app/GoogleDrive$RenameTask;
    }
.end annotation


# static fields
.field private static final MIME_TYPE_FOLDER:Ljava/lang/String; = "application/vnd.google-apps.folder"

.field private static final MIME_TYPE_PDF:Ljava/lang/String; = "application/pdf"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    .line 54
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 55
    const v0, 0x7f040022

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/GoogleDrive;->accountName:Ljava/lang/String;

    .line 56
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "values"    # [Ljava/lang/String;

    .prologue
    .line 59
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 60
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;
    .locals 1

    .prologue
    .line 74
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/GoogleDrive;->getDrive(Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v0

    return-object v0
.end method

.method private getDrive(Landroid/content/Context;)Lcom/google/api/services/drive/Drive;
    .locals 14
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v9, 0x0

    const/4 v13, 0x0

    .line 75
    const-string v10, "https://www.googleapis.com/auth/drive"

    new-array v11, v13, [Ljava/lang/String;

    invoke-static {p1, v10, v11}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->usingOAuth2(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;

    move-result-object v3

    .line 76
    .local v3, "credential":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;
    iget-object v10, p0, Lcom/cerience/reader/app/GoogleDrive;->userName:Ljava/lang/String;

    invoke-virtual {v3, v10}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->setSelectedAccountName(Ljava/lang/String;)Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;

    .line 78
    instance-of v10, p1, Lcom/cerience/reader/app/SyncService;

    if-eqz v10, :cond_0

    .line 86
    :try_start_0
    invoke-virtual {v3}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAccountCredential;->getToken()Ljava/lang/String;
    :try_end_0
    .catch Lcom/google/android/gms/auth/UserRecoverableAuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 115
    :cond_0
    new-instance v2, Lcom/google/api/services/drive/Drive$Builder;

    invoke-static {}, Lcom/google/api/client/extensions/android/http/AndroidHttp;->newCompatibleTransport()Lcom/google/api/client/http/HttpTransport;

    move-result-object v9

    .line 116
    new-instance v10, Lcom/google/api/client/json/gson/GsonFactory;

    invoke-direct {v10}, Lcom/google/api/client/json/gson/GsonFactory;-><init>()V

    .line 115
    invoke-direct {v2, v9, v10, v3}, Lcom/google/api/services/drive/Drive$Builder;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/http/HttpRequestInitializer;)V

    .line 117
    .local v2, "builder":Lcom/google/api/services/drive/Drive$Builder;
    new-instance v9, Ljava/lang/StringBuilder;

    const v10, 0x7f040025

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    .local v0, "appName":Ljava/lang/String;
    invoke-virtual {v2, v0}, Lcom/google/api/services/drive/Drive$Builder;->setApplicationName(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Builder;

    .line 119
    invoke-virtual {v2}, Lcom/google/api/services/drive/Drive$Builder;->build()Lcom/google/api/services/drive/Drive;

    move-result-object v9

    .end local v0    # "appName":Ljava/lang/String;
    .end local v2    # "builder":Lcom/google/api/services/drive/Drive$Builder;
    :goto_0
    return-object v9

    .line 87
    :catch_0
    move-exception v4

    .line 89
    .local v4, "e":Lcom/google/android/gms/auth/UserRecoverableAuthException;
    const-string v10, "notification"

    invoke-virtual {p1, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 88
    check-cast v6, Landroid/app/NotificationManager;

    .line 90
    .local v6, "notificationManager":Landroid/app/NotificationManager;
    invoke-virtual {v4}, Lcom/google/android/gms/auth/UserRecoverableAuthException;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 91
    .local v1, "authorizationIntent":Landroid/content/Intent;
    const/high16 v10, 0x10000000

    invoke-virtual {v1, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v10

    .line 92
    const/4 v11, 0x4

    invoke-virtual {v10, v11}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 93
    invoke-static {p1, v13, v1, v13}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 96
    .local v7, "pendingIntent":Landroid/app/PendingIntent;
    const v10, 0x7f04004e

    const-string v11, "%1"

    iget-object v12, p0, Lcom/cerience/reader/app/GoogleDrive;->userName:Ljava/lang/String;

    .line 95
    invoke-static {p1, v10, v11, v12}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 97
    .local v8, "title":Ljava/lang/String;
    new-instance v10, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-direct {v10, p1}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 99
    const v11, 0x1080027

    invoke-virtual {v10, v11}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v10

    .line 100
    invoke-virtual {v10, v8}, Landroid/support/v4/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v10

    .line 101
    invoke-virtual {v10, v8}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v10

    .line 103
    const v11, 0x7f04004f

    invoke-virtual {p1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 102
    invoke-virtual {v10, v11}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v10

    .line 104
    invoke-virtual {v10, v7}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v10

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/support/v4/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    .line 105
    .local v2, "builder":Landroid/support/v4/app/NotificationCompat$Builder;
    invoke-virtual {v2}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v5

    .line 106
    .local v5, "notification":Landroid/app/Notification;
    invoke-virtual {v6, v13, v5}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    .line 108
    .end local v1    # "authorizationIntent":Landroid/content/Intent;
    .end local v2    # "builder":Landroid/support/v4/app/NotificationCompat$Builder;
    .end local v4    # "e":Lcom/google/android/gms/auth/UserRecoverableAuthException;
    .end local v5    # "notification":Landroid/app/Notification;
    .end local v6    # "notificationManager":Landroid/app/NotificationManager;
    .end local v7    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v8    # "title":Ljava/lang/String;
    :catch_1
    move-exception v4

    .line 109
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 64
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;-><init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 65
    .local v0, "dft":Lcom/cerience/reader/app/GoogleDrive$DeleteTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 66
    return-void
.end method

.method public download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "openAfterDownload"    # Z
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 70
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;-><init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V

    .line 71
    .local v0, "downloadTask":Lcom/cerience/reader/app/GoogleDrive$DownloadTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 72
    return-void
.end method

.method public getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z
    .locals 8
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    .line 127
    const/4 v3, 0x0

    .line 128
    .local v3, "updated":Z
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/GoogleDrive;->getDrive(Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v1

    .line 129
    .local v1, "drive":Lcom/google/api/services/drive/Drive;
    if-eqz v1, :cond_1

    .line 132
    :try_start_0
    invoke-virtual {v1}, Lcom/google/api/services/drive/Drive;->about()Lcom/google/api/services/drive/Drive$About;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/api/services/drive/Drive$About;->get()Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/api/services/drive/Drive$About$Get;->execute()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/model/About;

    .line 135
    .local v0, "about":Lcom/google/api/services/drive/model/About;
    iget-wide v4, p0, Lcom/cerience/reader/app/GoogleDrive;->quotaUsed:J

    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesUsed()Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-eqz v4, :cond_0

    .line 136
    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesUsed()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/cerience/reader/app/GoogleDrive;->quotaUsed:J

    .line 137
    const/4 v3, 0x1

    .line 139
    :cond_0
    iget-wide v4, p0, Lcom/cerience/reader/app/GoogleDrive;->quotaTotal:J

    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesTotal()Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-eqz v4, :cond_1

    .line 140
    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesTotal()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/cerience/reader/app/GoogleDrive;->quotaTotal:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    const/4 v3, 0x1

    .line 147
    .end local v0    # "about":Lcom/google/api/services/drive/model/About;
    :cond_1
    :goto_0
    return v3

    .line 143
    :catch_0
    move-exception v2

    .line 144
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 152
    const/4 v0, 0x5

    return v0
.end method

.method public list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 157
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/GoogleDrive$ListTask;-><init>(Lcom/cerience/reader/app/GoogleDrive;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 158
    .local v0, "listTask":Lcom/cerience/reader/app/GoogleDrive$ListTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$ListTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 159
    return-void
.end method

.method public rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "newPath"    # Ljava/lang/String;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 163
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/GoogleDrive$RenameTask;-><init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 164
    .local v0, "renameTask":Lcom/cerience/reader/app/GoogleDrive$RenameTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 165
    return-void
.end method

.method public resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 171
    if-eqz p2, :cond_0

    .line 172
    const-string v1, "authAccount"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/GoogleDrive;->userName:Ljava/lang/String;

    .line 175
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;

    invoke-direct {v0, p0, p1, p3}, Lcom/cerience/reader/app/GoogleDrive$AuthTask;-><init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    .line 176
    .local v0, "authTask":Lcom/cerience/reader/app/GoogleDrive$AuthTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 178
    .end local v0    # "authTask":Lcom/cerience/reader/app/GoogleDrive$AuthTask;
    :cond_0
    return-void
.end method

.method public startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
    .locals 16
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 183
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v12

    .line 184
    .local v12, "errorCode":I
    if-nez v12, :cond_1

    .line 187
    if-nez p2, :cond_0

    .line 188
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 189
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "com.google"

    aput-object v6, v4, v5

    .line 190
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 188
    invoke-static/range {v2 .. v9}, Lcom/google/android/gms/common/AccountPicker;->newChooseAccountIntent(Landroid/accounts/Account;Ljava/util/ArrayList;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p2

    .line 212
    :goto_0
    const/16 v2, 0x2711

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 213
    const/4 v2, 0x1

    .line 241
    :goto_1
    return v2

    .line 195
    :cond_0
    new-instance v10, Lcom/cerience/reader/app/GoogleDrive$1;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v10, v0, v1}, Lcom/cerience/reader/app/GoogleDrive$1;-><init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)V

    .line 208
    .local v10, "dlg":Landroid/app/ProgressDialog;
    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 209
    const v2, 0x7f0400d7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 210
    invoke-virtual {v10}, Landroid/app/ProgressDialog;->show()V

    goto :goto_0

    .line 214
    .end local v10    # "dlg":Landroid/app/ProgressDialog;
    :cond_1
    invoke-static {v12}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isUserRecoverableError(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 215
    const/4 v2, 0x1

    if-ne v12, v2, :cond_2

    .line 220
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v15

    .line 221
    .local v15, "pm":Landroid/content/pm/PackageManager;
    const-string v2, "com.android.vending"

    const/4 v3, 0x0

    invoke-virtual {v15, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v14

    .line 222
    .local v14, "pi":Landroid/content/pm/PackageInfo;
    iget-object v2, v14, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v2, v15}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v13

    .line 223
    .local v13, "label":Ljava/lang/CharSequence;
    if-eqz v13, :cond_2

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Market"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 224
    const v2, 0x7f04003d

    const/4 v3, 0x0

    move-object/from16 v0, p1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 225
    const/4 v2, 0x0

    goto :goto_1

    .line 227
    .end local v13    # "label":Ljava/lang/CharSequence;
    .end local v14    # "pi":Landroid/content/pm/PackageInfo;
    .end local v15    # "pm":Landroid/content/pm/PackageManager;
    :catch_0
    move-exception v11

    .line 228
    .local v11, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v11}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 233
    .end local v11    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_2
    const/16 v2, 0x2711

    move-object/from16 v0, p1

    invoke-static {v12, v0, v2}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->getErrorDialog(ILandroid/app/Activity;I)Landroid/app/Dialog;

    move-result-object v10

    .line 234
    .local v10, "dlg":Landroid/app/Dialog;
    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    .line 236
    const/4 v2, 0x1

    goto :goto_1

    .line 240
    .end local v10    # "dlg":Landroid/app/Dialog;
    :cond_3
    const v2, 0x7f040040

    const/4 v3, 0x0

    move-object/from16 v0, p1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 241
    const/4 v2, 0x0

    goto :goto_1
.end method

.method public upload(Lcom/cerience/reader/app/SyncService;)Z
    .locals 11
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    const/16 v10, 0x64

    .line 249
    const/4 v6, 0x0

    .line 250
    .local v6, "success":Z
    const/4 v7, 0x0

    .line 253
    .local v7, "updatedFile":Lcom/google/api/services/drive/model/File;
    :try_start_0
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/GoogleDrive;->getDrive(Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v1

    .line 254
    .local v1, "drive":Lcom/google/api/services/drive/Drive;
    if-eqz v1, :cond_0

    .line 255
    const/4 v8, -0x1

    invoke-virtual {p1, v8}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 256
    invoke-virtual {v1}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v8

    iget-object v9, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/google/api/services/drive/Drive$Files;->get(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Get;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/api/services/drive/Drive$Files$Get;->execute()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/api/services/drive/model/File;

    .line 257
    .local v3, "file":Lcom/google/api/services/drive/model/File;
    new-instance v4, Lcom/google/api/client/http/FileContent;

    const-string v8, "application/pdf"

    iget-object v9, p1, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-direct {v4, v8, v9}, Lcom/google/api/client/http/FileContent;-><init>(Ljava/lang/String;Ljava/io/File;)V

    .line 258
    .local v4, "fileContent":Lcom/google/api/client/http/FileContent;
    invoke-virtual {v1}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v8

    iget-object v9, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9, v3, v4}, Lcom/google/api/services/drive/Drive$Files;->update(Ljava/lang/String;Lcom/google/api/services/drive/model/File;Lcom/google/api/client/http/AbstractInputStreamContent;)Lcom/google/api/services/drive/Drive$Files$Update;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/api/services/drive/Drive$Files$Update;->execute()Ljava/lang/Object;

    move-result-object v8

    move-object v0, v8

    check-cast v0, Lcom/google/api/services/drive/model/File;

    move-object v7, v0
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    .end local v3    # "file":Lcom/google/api/services/drive/model/File;
    .end local v4    # "fileContent":Lcom/google/api/client/http/FileContent;
    :cond_0
    invoke-virtual {p1, v10}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 271
    .end local v1    # "drive":Lcom/google/api/services/drive/Drive;
    :goto_0
    if-eqz v7, :cond_2

    .line 272
    invoke-virtual {v7}, Lcom/google/api/services/drive/model/File;->getMd5Checksum()Ljava/lang/String;

    move-result-object v5

    .line 273
    .local v5, "remoteMd5Checksum":Ljava/lang/String;
    if-eqz v5, :cond_1

    .line 274
    iget-object v8, p1, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v9, "md5Checksum"

    invoke-virtual {v8, v9, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :cond_1
    const/4 v6, 0x1

    .line 278
    .end local v5    # "remoteMd5Checksum":Ljava/lang/String;
    :cond_2
    return v6

    .line 260
    :catch_0
    move-exception v2

    .line 263
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :try_start_1
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 269
    invoke-virtual {p1, v10}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 264
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :catch_1
    move-exception v2

    .line 265
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :try_start_2
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 269
    invoke-virtual {p1, v10}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 266
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_2
    move-exception v2

    .line 267
    .local v2, "e":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 269
    invoke-virtual {p1, v10}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 268
    .end local v2    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v8

    .line 269
    invoke-virtual {p1, v10}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 270
    throw v8
.end method
