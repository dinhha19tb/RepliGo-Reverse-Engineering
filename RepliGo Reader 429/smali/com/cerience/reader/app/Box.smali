.class public Lcom/cerience/reader/app/Box;
.super Lcom/cerience/reader/app/Account;
.source "Box.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/Box$AuthTask;,
        Lcom/cerience/reader/app/Box$DeleteTask;,
        Lcom/cerience/reader/app/Box$DownloadTask;,
        Lcom/cerience/reader/app/Box$ListTask;,
        Lcom/cerience/reader/app/Box$RenameTask;
    }
.end annotation


# static fields
.field private static final CLIENT_ID:Ljava/lang/String; = "bjk76h7fbjkdzpujsp7z7hf8eblzpq13"

.field private static final CLIENT_SECRET:Ljava/lang/String; = "t4irwgbg9t3bSk0qzXNtTSuBfwsT1jos"


# instance fields
.field private authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

.field private boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    .line 49
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 50
    const v0, 0x7f040020

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Box;->accountName:Ljava/lang/String;

    .line 51
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/Box;->init(Landroid/content/Context;)V

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 8
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "values"    # [Ljava/lang/String;

    .prologue
    const/16 v7, 0x9

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/Account;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 60
    :try_start_0
    array-length v6, p2

    if-ge v7, v6, :cond_0

    .line 62
    new-instance v0, Ljava/lang/String;

    const/4 v6, 0x6

    aget-object v6, p2, v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/String;-><init>([B)V

    .line 63
    .local v0, "accessToken":Ljava/lang/String;
    const/4 v6, 0x7

    aget-object v6, p2, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 64
    .local v2, "expiresIn":Ljava/lang/Integer;
    new-instance v4, Ljava/lang/String;

    const/16 v6, 0x8

    aget-object v6, p2, v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/String;-><init>([B)V

    .line 65
    .local v4, "refreshToken":Ljava/lang/String;
    new-instance v5, Ljava/lang/String;

    const/16 v6, 0x9

    aget-object v6, p2, v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    .line 67
    .local v5, "tokenType":Ljava/lang/String;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 68
    .local v3, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v6, "access_token"

    invoke-virtual {v3, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    const-string v6, "expires_in"

    invoke-virtual {v3, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    const-string v6, "refresh_token"

    invoke-virtual {v3, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    const-string v6, "token_type"

    invoke-virtual {v3, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    new-instance v6, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-direct {v6, v3}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;-><init>(Ljava/util/Map;)V

    iput-object v6, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .end local v0    # "accessToken":Ljava/lang/String;
    .end local v2    # "expiresIn":Ljava/lang/Integer;
    .end local v3    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v4    # "refreshToken":Ljava/lang/String;
    .end local v5    # "tokenType":Ljava/lang/String;
    :cond_0
    :goto_0
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/Box;->init(Landroid/content/Context;)V

    .line 79
    return-void

    .line 75
    :catch_0
    move-exception v1

    .line 76
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .locals 4
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    .line 126
    new-instance v0, Lcom/box/boxandroidlibv2/BoxAndroidClient;

    const-string v1, "bjk76h7fbjkdzpujsp7z7hf8eblzpq13"

    const-string v2, "t4irwgbg9t3bSk0qzXNtTSuBfwsT1jos"

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/box/boxandroidlibv2/BoxAndroidClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    .line 127
    iget-object v0, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    iget-object v1, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v0, v1}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    new-instance v1, Lcom/cerience/reader/app/Box$1;

    invoke-direct {v1, p0, p1}, Lcom/cerience/reader/app/Box$1;-><init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->addOAuthRefreshListener(Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;)V

    .line 141
    return-void
.end method


# virtual methods
.method public delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 83
    new-instance v0, Lcom/cerience/reader/app/Box$DeleteTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/Box$DeleteTask;-><init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 84
    .local v0, "dft":Lcom/cerience/reader/app/Box$DeleteTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$DeleteTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 85
    return-void
.end method

.method public download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "openAfterDownload"    # Z
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 89
    new-instance v0, Lcom/cerience/reader/app/Box$DownloadTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/Box$DownloadTask;-><init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V

    .line 90
    .local v0, "downloadTask":Lcom/cerience/reader/app/Box$DownloadTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$DownloadTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 91
    return-void
.end method

.method public getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z
    .locals 7
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    .line 98
    const/4 v2, 0x0

    .line 100
    .local v2, "updated":Z
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v3}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getUsersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getCurrentUser(Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;

    move-result-object v0

    .line 101
    .local v0, "boxUser":Lcom/box/boxjavalibv2/dao/BoxUser;
    iget-object v3, p0, Lcom/cerience/reader/app/Box;->userName:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/Box;->userName:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getLogin()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 102
    :cond_0
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getLogin()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/app/Box;->userName:Ljava/lang/String;

    .line 103
    const/4 v2, 0x1

    .line 105
    :cond_1
    iget-wide v3, p0, Lcom/cerience/reader/app/Box;->quotaUsed:J

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceUsed()Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Double;->longValue()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    .line 106
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceUsed()Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->longValue()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/cerience/reader/app/Box;->quotaUsed:J

    .line 107
    const/4 v2, 0x1

    .line 109
    :cond_2
    iget-wide v3, p0, Lcom/cerience/reader/app/Box;->quotaTotal:J

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceAmount()Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Double;->longValue()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    .line 110
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceAmount()Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->longValue()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/cerience/reader/app/Box;->quotaTotal:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    const/4 v2, 0x1

    .line 116
    .end local v0    # "boxUser":Lcom/box/boxjavalibv2/dao/BoxUser;
    :cond_3
    :goto_0
    return v2

    .line 113
    :catch_0
    move-exception v1

    .line 114
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 121
    const/4 v0, 0x6

    return v0
.end method

.method public list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 145
    new-instance v0, Lcom/cerience/reader/app/Box$ListTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/Box$ListTask;-><init>(Lcom/cerience/reader/app/Box;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 146
    .local v0, "listTask":Lcom/cerience/reader/app/Box$ListTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$ListTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 147
    return-void
.end method

.method public rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "newPath"    # Ljava/lang/String;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 151
    new-instance v0, Lcom/cerience/reader/app/Box$RenameTask;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/Box$RenameTask;-><init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 152
    .local v0, "renameTask":Lcom/cerience/reader/app/Box$RenameTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$RenameTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 153
    return-void
.end method

.method public resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 157
    if-eqz p2, :cond_0

    .line 159
    const-string v1, "boxAndroidClient_oauth"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    iput-object v1, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .line 160
    iget-object v1, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    iget-object v2, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v1, v2}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 163
    new-instance v0, Lcom/cerience/reader/app/Box$AuthTask;

    invoke-direct {v0, p0, p1, p3}, Lcom/cerience/reader/app/Box$AuthTask;-><init>(Lcom/cerience/reader/app/Box;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    .line 164
    .local v0, "authTask":Lcom/cerience/reader/app/Box$AuthTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$AuthTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 166
    .end local v0    # "authTask":Lcom/cerience/reader/app/Box$AuthTask;
    :cond_0
    return-void
.end method

.method public startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 170
    const-string v0, "bjk76h7fbjkdzpujsp7z7hf8eblzpq13"

    const-string v1, "t4irwgbg9t3bSk0qzXNtTSuBfwsT1jos"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->createOAuthActivityIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    .line 171
    const/16 v0, 0x2711

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 172
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 225
    invoke-super {p0}, Lcom/cerience/reader/app/Account;->toString()Ljava/lang/String;

    move-result-object v0

    .line 229
    .local v0, "str":Ljava/lang/String;
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getExpiresIn()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 231
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/Box;->authData:Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getTokenType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 235
    :goto_0
    return-object v0

    .line 233
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public upload(Lcom/cerience/reader/app/SyncService;)Z
    .locals 10
    .param p1, "syncService"    # Lcom/cerience/reader/app/SyncService;

    .prologue
    const/16 v9, 0x64

    .line 180
    const/4 v6, 0x0

    .line 182
    .local v6, "success":Z
    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {p1, v7}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 184
    iget-object v7, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 185
    .local v2, "fileId":Ljava/lang/String;
    iget-object v7, p1, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7, p1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 187
    .local v3, "name":Ljava/lang/String;
    iget-object v7, p1, Lcom/cerience/reader/app/SyncService;->tempFile:Ljava/io/File;

    invoke-static {v3, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->uploadNewVersionRequestObject(Ljava/lang/String;Ljava/io/File;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    move-result-object v4

    .line 188
    .local v4, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    new-instance v7, Lcom/cerience/reader/app/Box$2;

    invoke-direct {v7, p0, p1}, Lcom/cerience/reader/app/Box$2;-><init>(Lcom/cerience/reader/app/Box;Lcom/cerience/reader/app/SyncService;)V

    invoke-virtual {v4, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    .line 208
    iget-object v7, p0, Lcom/cerience/reader/app/Box;->boxClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v7}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v7

    invoke-virtual {v7, v2, v4}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->uploadNewVersion(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;

    move-result-object v0

    .line 210
    .local v0, "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxFile;->getSha1()Ljava/lang/String;

    move-result-object v5

    .line 211
    .local v5, "sha1":Ljava/lang/String;
    if-eqz v5, :cond_0

    .line 212
    iget-object v7, p1, Lcom/cerience/reader/app/SyncService;->metadata:Ljava/util/Hashtable;

    const-string v8, "sha1"

    invoke-virtual {v7, v8, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    const/4 v6, 0x1

    .line 218
    :cond_0
    invoke-virtual {p1, v9}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 220
    .end local v0    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v2    # "fileId":Ljava/lang/String;
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .end local v5    # "sha1":Ljava/lang/String;
    :goto_0
    return v6

    .line 215
    :catch_0
    move-exception v1

    .line 216
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 218
    invoke-virtual {p1, v9}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    goto :goto_0

    .line 217
    .end local v1    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v7

    .line 218
    invoke-virtual {p1, v9}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 219
    throw v7
.end method
