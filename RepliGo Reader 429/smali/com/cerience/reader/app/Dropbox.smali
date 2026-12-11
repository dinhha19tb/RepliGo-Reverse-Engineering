.class public Lcom/cerience/reader/app/Dropbox;
.super Lcom/cerience/reader/app/Account;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/Dropbox$AuthTask;,
        Lcom/cerience/reader/app/Dropbox$DeleteTask;,
        Lcom/cerience/reader/app/Dropbox$DownloadTask;,
        Lcom/cerience/reader/app/Dropbox$ListTask;,
        Lcom/cerience/reader/app/Dropbox$RenameTask;
    }
.end annotation


# static fields
.field private static final APP_KEY:Ljava/lang/String; = "88d1zlbx2no3o2d"

.field private static final APP_SECRET:Ljava/lang/String; = "7m6g31a5lkbqrox"


# instance fields
.field private api:Lcom/dropbox/client2/DropboxAPI;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/dropbox/client2/DropboxAPI",
            "<",
            "Lcom/dropbox/client2/android/AndroidAuthSession;",
            ">;"
        }
    .end annotation
.end field

.field private request:Lcom/dropbox/client2/DropboxAPI$UploadRequest;

.field private tokens:Lcom/dropbox/client2/session/AccessTokenPair;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 50
    const v0, 0x7f040021

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox;->accountName:Ljava/lang/String;

    .line 51
    invoke-direct {p0, v1, v1}, Lcom/cerience/reader/app/Dropbox;->init(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "values"    # [Ljava/lang/String;

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 59
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v3, p2, v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    .line 60
    .local v1, "tokenKey":Ljava/lang/String;
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x7

    aget-object v3, p2, v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    .line 61
    .local v2, "tokenSecret":Ljava/lang/String;
    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/app/Dropbox;->init(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    .end local v1    # "tokenKey":Ljava/lang/String;
    .end local v2    # "tokenSecret":Ljava/lang/String;
    :goto_0
    return-void

    .line 62
    :catch_0
    move-exception v0

    .line 63
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI$UploadRequest;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox;->request:Lcom/dropbox/client2/DropboxAPI$UploadRequest;

    return-object v0
.end method

.method private init(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "tokenKey"    # Ljava/lang/String;
    .param p2, "tokenSecret"    # Ljava/lang/String;

    .prologue
    .line 114
    new-instance v0, Lcom/dropbox/client2/session/AppKeyPair;

    const-string v2, "88d1zlbx2no3o2d"

    const-string v3, "7m6g31a5lkbqrox"

    invoke-direct {v0, v2, v3}, Lcom/dropbox/client2/session/AppKeyPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .local v0, "appKeyPair":Lcom/dropbox/client2/session/AppKeyPair;
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 116
    new-instance v2, Lcom/dropbox/client2/session/AccessTokenPair;

    invoke-direct {v2, p1, p2}, Lcom/dropbox/client2/session/AccessTokenPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    .line 117
    new-instance v1, Lcom/dropbox/client2/android/AndroidAuthSession;

    sget-object v2, Lcom/dropbox/client2/session/Session$AccessType;->DROPBOX:Lcom/dropbox/client2/session/Session$AccessType;

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    invoke-direct {v1, v0, v2, v3}, Lcom/dropbox/client2/android/AndroidAuthSession;-><init>(Lcom/dropbox/client2/session/AppKeyPair;Lcom/dropbox/client2/session/Session$AccessType;Lcom/dropbox/client2/session/AccessTokenPair;)V

    .line 122
    .local v1, "session":Lcom/dropbox/client2/android/AndroidAuthSession;
    :goto_0
    new-instance v2, Lcom/dropbox/client2/DropboxAPI;

    invoke-direct {v2, v1}, Lcom/dropbox/client2/DropboxAPI;-><init>(Lcom/dropbox/client2/session/Session;)V

    iput-object v2, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    .line 123
    return-void

    .line 119
    .end local v1    # "session":Lcom/dropbox/client2/android/AndroidAuthSession;
    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    .line 120
    new-instance v1, Lcom/dropbox/client2/android/AndroidAuthSession;

    sget-object v2, Lcom/dropbox/client2/session/Session$AccessType;->DROPBOX:Lcom/dropbox/client2/session/Session$AccessType;

    invoke-direct {v1, v0, v2}, Lcom/dropbox/client2/android/AndroidAuthSession;-><init>(Lcom/dropbox/client2/session/AppKeyPair;Lcom/dropbox/client2/session/Session$AccessType;)V

    .restart local v1    # "session":Lcom/dropbox/client2/android/AndroidAuthSession;
    goto :goto_0
.end method


# virtual methods
.method public delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 69
    new-instance v0, Lcom/cerience/reader/app/Dropbox$DeleteTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/Dropbox$DeleteTask;-><init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 70
    .local v0, "dft":Lcom/cerience/reader/app/Dropbox$DeleteTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$DeleteTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 71
    return-void
.end method

.method public download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "openAfterDownload"    # Z
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 76
    new-instance v0, Lcom/cerience/reader/app/Dropbox$DownloadTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/Dropbox$DownloadTask;-><init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V

    .line 77
    .local v0, "downloadTask":Lcom/cerience/reader/app/Dropbox$DownloadTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$DownloadTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 78
    return-void
.end method

.method public getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z
    .locals 7
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    .line 85
    const/4 v2, 0x0

    .line 88
    .local v2, "updated":Z
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    invoke-virtual {v3}, Lcom/dropbox/client2/DropboxAPI;->accountInfo()Lcom/dropbox/client2/DropboxAPI$Account;

    move-result-object v0

    .line 89
    .local v0, "account":Lcom/dropbox/client2/DropboxAPI$Account;, "Lcom/dropbox/client2/DropboxAPI$Account;"
    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->userName:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->userName:Ljava/lang/String;

    iget-object v4, v0, Lcom/dropbox/client2/DropboxAPI$Account;->displayName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 90
    :cond_0
    iget-object v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->displayName:Ljava/lang/String;

    iput-object v3, p0, Lcom/cerience/reader/app/Dropbox;->userName:Ljava/lang/String;

    .line 91
    const/4 v2, 0x1

    .line 93
    :cond_1
    iget-wide v3, p0, Lcom/cerience/reader/app/Dropbox;->quotaUsed:J

    iget-wide v5, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quotaNormal:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    .line 94
    iget-wide v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quotaNormal:J

    iput-wide v3, p0, Lcom/cerience/reader/app/Dropbox;->quotaUsed:J

    .line 95
    const/4 v2, 0x1

    .line 97
    :cond_2
    iget-wide v3, p0, Lcom/cerience/reader/app/Dropbox;->quotaTotal:J

    iget-wide v5, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quota:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    .line 98
    iget-wide v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quota:J

    iput-wide v3, p0, Lcom/cerience/reader/app/Dropbox;->quotaTotal:J
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    const/4 v2, 0x1

    .line 104
    .end local v0    # "account":Lcom/dropbox/client2/DropboxAPI$Account;, "Lcom/dropbox/client2/DropboxAPI$Account;"
    :cond_3
    :goto_0
    return v2

    .line 101
    :catch_0
    move-exception v1

    .line 102
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxException;
    invoke-virtual {v1}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V

    goto :goto_0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 109
    const/4 v0, 0x4

    return v0
.end method

.method public list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 127
    new-instance v0, Lcom/cerience/reader/app/Dropbox$ListTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/Dropbox$ListTask;-><init>(Lcom/cerience/reader/app/Dropbox;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 128
    .local v0, "listTask":Lcom/cerience/reader/app/Dropbox$ListTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$ListTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 129
    return-void
.end method

.method public remove(Lcom/cerience/reader/app/OperationListener;)V
    .locals 1
    .param p1, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 133
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    invoke-virtual {v0}, Lcom/dropbox/client2/DropboxAPI;->getSession()Lcom/dropbox/client2/session/Session;

    move-result-object v0

    check-cast v0, Lcom/dropbox/client2/android/AndroidAuthSession;

    invoke-virtual {v0}, Lcom/dropbox/client2/android/AndroidAuthSession;->unlink()V

    .line 134
    invoke-super {p0, p1}, Lcom/cerience/reader/app/Account;->remove(Lcom/cerience/reader/app/OperationListener;)V

    .line 135
    return-void
.end method

.method public rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "newPath"    # Ljava/lang/String;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 139
    new-instance v0, Lcom/cerience/reader/app/Dropbox$RenameTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/Dropbox$RenameTask;-><init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 140
    .local v0, "renameTask":Lcom/cerience/reader/app/Dropbox$RenameTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$RenameTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 141
    return-void
.end method

.method public resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 147
    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    invoke-virtual {v3}, Lcom/dropbox/client2/DropboxAPI;->getSession()Lcom/dropbox/client2/session/Session;

    move-result-object v2

    check-cast v2, Lcom/dropbox/client2/android/AndroidAuthSession;

    .line 148
    .local v2, "session":Lcom/dropbox/client2/android/AndroidAuthSession;
    invoke-virtual {v2}, Lcom/dropbox/client2/android/AndroidAuthSession;->authenticationSuccessful()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 151
    :try_start_0
    invoke-virtual {v2}, Lcom/dropbox/client2/android/AndroidAuthSession;->finishAuthentication()Ljava/lang/String;

    .line 154
    invoke-virtual {v2}, Lcom/dropbox/client2/android/AndroidAuthSession;->getAccessTokenPair()Lcom/dropbox/client2/session/AccessTokenPair;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    .line 157
    new-instance v0, Lcom/cerience/reader/app/Dropbox$AuthTask;

    invoke-direct {v0, p0, p1, p3}, Lcom/cerience/reader/app/Dropbox$AuthTask;-><init>(Lcom/cerience/reader/app/Dropbox;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    .line 158
    .local v0, "authTask":Lcom/cerience/reader/app/Dropbox$AuthTask;
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/Dropbox$AuthTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    .end local v0    # "authTask":Lcom/cerience/reader/app/Dropbox$AuthTask;
    :cond_0
    :goto_0
    return-void

    .line 159
    :catch_0
    move-exception v1

    .line 160
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 168
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    invoke-virtual {v1}, Lcom/dropbox/client2/DropboxAPI;->getSession()Lcom/dropbox/client2/session/Session;

    move-result-object v1

    check-cast v1, Lcom/dropbox/client2/android/AndroidAuthSession;

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/dropbox/client2/android/AndroidAuthSession;->startAuthentication(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    const/4 v1, 0x1

    :goto_0
    return v1

    .line 169
    :catch_0
    move-exception v0

    .line 170
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 171
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .prologue
    .line 178
    invoke-super {p0}, Lcom/cerience/reader/app/Account;->toString()Ljava/lang/String;

    move-result-object v1

    .line 182
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    iget-object v3, v3, Lcom/dropbox/client2/session/AccessTokenPair;->key:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 183
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/Dropbox;->tokens:Lcom/dropbox/client2/session/AccessTokenPair;

    iget-object v3, v3, Lcom/dropbox/client2/session/AccessTokenPair;->secret:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 187
    :goto_0
    return-object v1

    .line 184
    :catch_0
    move-exception v0

    .line 185
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public upload(Lcom/cerience/reader/app/SyncService;)Z
    .locals 12
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    const/16 v11, 0x64

    .line 194
    const/4 v10, 0x0

    .line 195
    .local v10, "success":Z
    const/4 v8, 0x0

    .line 196
    .local v8, "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    const/4 v9, 0x0

    .line 199
    .local v9, "is":Ljava/io/BufferedInputStream;
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 200
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p1, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .local v2, "is":Ljava/io/BufferedInputStream;
    :try_start_1
    iget-object v0, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 202
    .local v1, "remotePath":Ljava/lang/String;
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox;->api:Lcom/dropbox/client2/DropboxAPI;

    iget-object v3, p1, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    .line 203
    iget-object v5, p1, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v6, "rev"

    invoke-virtual {v5, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Lcom/cerience/reader/app/Dropbox$1;

    invoke-direct {v6, p0, p1}, Lcom/cerience/reader/app/Dropbox$1;-><init>(Lcom/cerience/reader/app/Dropbox;Lcom/cerience/reader/app/SyncService;)V

    .line 202
    invoke-virtual/range {v0 .. v6}, Lcom/dropbox/client2/DropboxAPI;->putFileRequest(Ljava/lang/String;Ljava/io/InputStream;JLjava/lang/String;Lcom/dropbox/client2/ProgressListener;)Lcom/dropbox/client2/DropboxAPI$UploadRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox;->request:Lcom/dropbox/client2/DropboxAPI$UploadRequest;

    .line 215
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox;->request:Lcom/dropbox/client2/DropboxAPI$UploadRequest;

    invoke-interface {v0}, Lcom/dropbox/client2/DropboxAPI$UploadRequest;->upload()Lcom/dropbox/client2/DropboxAPI$Entry;
    :try_end_1
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_1 .. :try_end_1} :catch_d
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_1 .. :try_end_1} :catch_c
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_b
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_a
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v8

    .line 226
    if-eqz v2, :cond_0

    .line 228
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_9

    .line 233
    :cond_0
    :goto_0
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 235
    .end local v1    # "remotePath":Ljava/lang/String;
    :goto_1
    if-eqz v8, :cond_1

    .line 237
    iget-object v0, p1, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v3, "rev"

    iget-object v4, v8, Lcom/dropbox/client2/DropboxAPI$Entry;->rev:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    const/4 v10, 0x1

    .line 240
    :cond_1
    return v10

    .line 216
    .end local v2    # "is":Ljava/io/BufferedInputStream;
    .restart local v9    # "is":Ljava/io/BufferedInputStream;
    :catch_0
    move-exception v7

    move-object v2, v9

    .line 217
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .restart local v2    # "is":Ljava/io/BufferedInputStream;
    .local v7, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :goto_2
    :try_start_3
    invoke-virtual {v7}, Lcom/dropbox/client2/exception/DropboxUnlinkedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 226
    if-eqz v2, :cond_2

    .line 228
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 233
    .end local v7    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :cond_2
    :goto_3
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_1

    .line 229
    .restart local v7    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_1
    move-exception v7

    .line 230
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 218
    .end local v2    # "is":Ljava/io/BufferedInputStream;
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v9    # "is":Ljava/io/BufferedInputStream;
    :catch_2
    move-exception v7

    move-object v2, v9

    .line 219
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .restart local v2    # "is":Ljava/io/BufferedInputStream;
    .local v7, "e":Lcom/dropbox/client2/exception/DropboxException;
    :goto_4
    :try_start_5
    invoke-virtual {v7}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 226
    if-eqz v2, :cond_3

    .line 228
    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 233
    .end local v7    # "e":Lcom/dropbox/client2/exception/DropboxException;
    :cond_3
    :goto_5
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_1

    .line 229
    .restart local v7    # "e":Lcom/dropbox/client2/exception/DropboxException;
    :catch_3
    move-exception v7

    .line 230
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5

    .line 220
    .end local v2    # "is":Ljava/io/BufferedInputStream;
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v9    # "is":Ljava/io/BufferedInputStream;
    :catch_4
    move-exception v7

    move-object v2, v9

    .line 221
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .restart local v2    # "is":Ljava/io/BufferedInputStream;
    .local v7, "e":Ljava/io/FileNotFoundException;
    :goto_6
    :try_start_7
    invoke-virtual {v7}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 226
    if-eqz v2, :cond_4

    .line 228
    :try_start_8
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    .line 233
    .end local v7    # "e":Ljava/io/FileNotFoundException;
    :cond_4
    :goto_7
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_1

    .line 229
    .restart local v7    # "e":Ljava/io/FileNotFoundException;
    :catch_5
    move-exception v7

    .line 230
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_7

    .line 222
    .end local v2    # "is":Ljava/io/BufferedInputStream;
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v9    # "is":Ljava/io/BufferedInputStream;
    :catch_6
    move-exception v7

    move-object v2, v9

    .line 224
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .restart local v2    # "is":Ljava/io/BufferedInputStream;
    .local v7, "e":Ljava/lang/IllegalStateException;
    :goto_8
    :try_start_9
    invoke-virtual {v7}, Ljava/lang/IllegalStateException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 226
    if-eqz v2, :cond_5

    .line 228
    :try_start_a
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7

    .line 233
    .end local v7    # "e":Ljava/lang/IllegalStateException;
    :cond_5
    :goto_9
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_1

    .line 229
    .restart local v7    # "e":Ljava/lang/IllegalStateException;
    :catch_7
    move-exception v7

    .line 230
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    .line 225
    .end local v2    # "is":Ljava/io/BufferedInputStream;
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v9    # "is":Ljava/io/BufferedInputStream;
    :catchall_0
    move-exception v0

    move-object v2, v9

    .line 226
    .end local v9    # "is":Ljava/io/BufferedInputStream;
    .restart local v2    # "is":Ljava/io/BufferedInputStream;
    :goto_a
    if-eqz v2, :cond_6

    .line 228
    :try_start_b
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_8

    .line 233
    :cond_6
    :goto_b
    invoke-virtual {p1, v11}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 234
    throw v0

    .line 229
    :catch_8
    move-exception v7

    .line 230
    .restart local v7    # "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b

    .line 229
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v1    # "remotePath":Ljava/lang/String;
    :catch_9
    move-exception v7

    .line 230
    .restart local v7    # "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 225
    .end local v1    # "remotePath":Ljava/lang/String;
    .end local v7    # "e":Ljava/io/IOException;
    :catchall_1
    move-exception v0

    goto :goto_a

    .line 222
    :catch_a
    move-exception v7

    goto :goto_8

    .line 220
    :catch_b
    move-exception v7

    goto :goto_6

    .line 218
    :catch_c
    move-exception v7

    goto :goto_4

    .line 216
    :catch_d
    move-exception v7

    goto :goto_2
.end method
