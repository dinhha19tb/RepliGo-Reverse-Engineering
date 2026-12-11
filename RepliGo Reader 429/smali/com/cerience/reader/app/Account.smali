.class public abstract Lcom/cerience/reader/app/Account;
.super Ljava/lang/Object;
.source "Account.java"


# static fields
.field public static final ACCOUNT_VALUES:I = 0x6

.field public static final DIR_ROOT:Ljava/lang/String; = "/"

.field public static final QUOTA_UNKNOWN:I = -0x1


# instance fields
.field protected accountName:Ljava/lang/String;

.field protected ctx:Landroid/content/Context;

.field protected path:Ljava/lang/String;

.field protected quotaTotal:J

.field protected quotaUsed:J

.field protected userName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    const-wide/16 v0, -0x1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide v0, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    .line 22
    iput-wide v0, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Account;->ctx:Landroid/content/Context;

    .line 27
    iput-object p2, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 4
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "values"    # [Ljava/lang/String;

    .prologue
    const-wide/16 v1, -0x1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide v1, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    .line 22
    iput-wide v1, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/Account;->ctx:Landroid/content/Context;

    .line 36
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v2, p2, v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    .line 37
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v2, p2, v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p0, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    .line 38
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v2, p2, v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p0, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :goto_0
    const/4 v1, 0x4

    aget-object v1, p2, v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    .line 44
    const/4 v1, 0x5

    aget-object v1, p2, v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    .line 45
    return-void

    .line 39
    :catch_0
    move-exception v0

    .line 40
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .locals 3
    .param p1, "pathName"    # Ljava/lang/String;

    .prologue
    .line 48
    iget-object v1, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 49
    const/4 v1, 0x1

    .line 54
    :goto_0
    return v1

    .line 50
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 52
    .local v0, "temp":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    .line 54
    .end local v0    # "temp":Ljava/lang/String;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public abstract delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
.end method

.method public abstract download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V
.end method

.method public abstract getAccountInfo(Lcom/cerience/reader/app/SyncService;)Z
.end method

.method public getAccountName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    return-object v0
.end method

.method public getCachePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "remotePath"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 65
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 66
    .local v0, "cachePath":Ljava/lang/String;
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v2

    .line 67
    .local v1, "sepCount":I
    :goto_0
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v2

    :cond_0
    add-int/2addr v1, v3

    .line 68
    if-nez v1, :cond_2

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 79
    :goto_1
    return-object v2

    .end local v1    # "sepCount":I
    :cond_1
    move v1, v3

    .line 66
    goto :goto_0

    .line 71
    .restart local v1    # "sepCount":I
    :cond_2
    if-ne v1, v2, :cond_3

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 74
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_4

    .line 76
    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 79
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    goto :goto_1
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getQuotaTotal()J
    .locals 2

    .prologue
    .line 92
    iget-wide v0, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    return-wide v0
.end method

.method public getQuotaUsed()J
    .locals 2

    .prologue
    .line 96
    iget-wide v0, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    return-wide v0
.end method

.method public getRemotePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "cachePath"    # Ljava/lang/String;

    .prologue
    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    const-string v0, "/"

    .line 103
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public abstract getType()I
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public abstract list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
.end method

.method public remove(Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p1, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 117
    new-instance v0, Lcom/cerience/reader/app/Account$1;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/Account$1;-><init>(Lcom/cerience/reader/app/Account;Lcom/cerience/reader/app/OperationListener;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 145
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Account$1;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 146
    return-void
.end method

.method public abstract rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
.end method

.method public abstract resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
.end method

.method public setAccountName(Ljava/lang/String;)V
    .locals 0
    .param p1, "accountName"    # Ljava/lang/String;

    .prologue
    .line 155
    iput-object p1, p0, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    .line 156
    return-void
.end method

.method public setQuotaTotal(J)V
    .locals 0
    .param p1, "quotaTotal"    # J

    .prologue
    .line 159
    iput-wide p1, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    .line 160
    return-void
.end method

.method public setQuotaUsed(J)V
    .locals 0
    .param p1, "quotaUsed"    # J

    .prologue
    .line 163
    iput-wide p1, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    .line 164
    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0
    .param p1, "userName"    # Ljava/lang/String;

    .prologue
    .line 167
    iput-object p1, p0, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    .line 168
    return-void
.end method

.method public abstract startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 176
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 179
    .local v1, "sb":Ljava/lang/StringBuffer;
    instance-of v2, p0, Lcom/cerience/reader/app/Box;

    if-eqz v2, :cond_3

    .line 180
    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 191
    :cond_0
    :goto_0
    :try_start_0
    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 192
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 193
    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 195
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 197
    :cond_1
    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 198
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 199
    iget-object v2, p0, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 201
    :cond_2
    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 202
    iget-wide v2, p0, Lcom/cerience/reader/app/Account;->quotaUsed:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    .line 203
    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 204
    iget-wide v2, p0, Lcom/cerience/reader/app/Account;->quotaTotal:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 208
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 181
    :cond_3
    instance-of v2, p0, Lcom/cerience/reader/app/Dropbox;

    if-eqz v2, :cond_4

    .line 182
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 183
    :cond_4
    instance-of v2, p0, Lcom/cerience/reader/app/GoogleDrive;

    if-eqz v2, :cond_5

    .line 184
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 185
    :cond_5
    instance-of v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive;

    if-eqz v2, :cond_0

    .line 186
    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 205
    :catch_0
    move-exception v0

    .line 206
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public abstract upload(Lcom/cerience/reader/app/SyncService;)Z
.end method
