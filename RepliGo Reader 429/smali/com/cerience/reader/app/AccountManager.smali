.class public Lcom/cerience/reader/app/AccountManager;
.super Ljava/lang/Object;
.source "AccountManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/AccountManager$AddAccountDialog;
    }
.end annotation


# static fields
.field private static instance:Lcom/cerience/reader/app/AccountManager;


# instance fields
.field private accounts:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Account;",
            ">;"
        }
    .end annotation
.end field

.field private authenticatingAccount:Lcom/cerience/reader/app/Account;

.field private ctx:Landroid/content/Context;


# direct methods
.method protected constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    .line 31
    invoke-direct {p0}, Lcom/cerience/reader/app/AccountManager;->load()Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    .line 32
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AccountManager;I)Lcom/cerience/reader/app/Account;
    .locals 1

    .prologue
    .line 41
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/AccountManager;->create(I)Lcom/cerience/reader/app/Account;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/AccountManager;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method private create(I)Lcom/cerience/reader/app/Account;
    .locals 11
    .param p1, "type"    # I

    .prologue
    const/4 v10, 0x7

    const/4 v9, 0x6

    const/4 v8, 0x5

    const/4 v7, 0x4

    .line 42
    const/4 v0, 0x0

    .line 43
    .local v0, "account":Lcom/cerience/reader/app/Account;
    const/4 v3, 0x0

    .line 44
    .local v3, "name":Ljava/lang/String;
    if-ne p1, v9, :cond_5

    .line 45
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v6, 0x7f040020

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 53
    :cond_0
    :goto_0
    if-eqz v3, :cond_4

    .line 54
    const/4 v1, 0x1

    .line 55
    .local v1, "attempt":I
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const-string v6, "cloud"

    invoke-static {v5, v6}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "cloudPath":Ljava/lang/String;
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 58
    .local v4, "pathName":Ljava/lang/String;
    const/4 v5, 0x1

    if-le v1, v5, :cond_2

    .line 60
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 62
    :cond_2
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v5

    if-nez v5, :cond_3

    .line 64
    if-ne p1, v9, :cond_8

    .line 65
    new-instance v0, Lcom/cerience/reader/app/Box;

    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v5, v4}, Lcom/cerience/reader/app/Box;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 76
    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 77
    if-eqz v0, :cond_1

    .line 79
    .end local v1    # "attempt":I
    .end local v2    # "cloudPath":Ljava/lang/String;
    .end local v4    # "pathName":Ljava/lang/String;
    :cond_4
    return-object v0

    .line 46
    :cond_5
    if-ne p1, v7, :cond_6

    .line 47
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v6, 0x7f040021

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 48
    goto :goto_0

    :cond_6
    if-ne p1, v8, :cond_7

    .line 49
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v6, 0x7f040022

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 50
    goto :goto_0

    :cond_7
    if-ne p1, v10, :cond_0

    .line 51
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v6, 0x7f040023

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 66
    .restart local v1    # "attempt":I
    .restart local v2    # "cloudPath":Ljava/lang/String;
    .restart local v4    # "pathName":Ljava/lang/String;
    :cond_8
    if-ne p1, v7, :cond_9

    .line 67
    new-instance v0, Lcom/cerience/reader/app/Dropbox;

    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v5, v4}, Lcom/cerience/reader/app/Dropbox;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 68
    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    goto :goto_1

    :cond_9
    if-ne p1, v8, :cond_a

    .line 69
    new-instance v0, Lcom/cerience/reader/app/GoogleDrive;

    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v5, v4}, Lcom/cerience/reader/app/GoogleDrive;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 70
    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    goto :goto_1

    :cond_a
    if-ne p1, v10, :cond_4

    .line 71
    new-instance v0, Lcom/cerience/reader/app/MicrosoftSkyDrive;

    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v5, v4}, Lcom/cerience/reader/app/MicrosoftSkyDrive;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    goto :goto_1
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 35
    sget-object v0, Lcom/cerience/reader/app/AccountManager;->instance:Lcom/cerience/reader/app/AccountManager;

    if-nez v0, :cond_0

    .line 36
    new-instance v0, Lcom/cerience/reader/app/AccountManager;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/AccountManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/cerience/reader/app/AccountManager;->instance:Lcom/cerience/reader/app/AccountManager;

    .line 38
    :cond_0
    sget-object v0, Lcom/cerience/reader/app/AccountManager;->instance:Lcom/cerience/reader/app/AccountManager;

    return-object v0
.end method

.method private load()Ljava/util/Vector;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Account;",
            ">;"
        }
    .end annotation

    .prologue
    .line 172
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 174
    .local v0, "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    monitor-enter v0

    .line 176
    :try_start_0
    iget-object v8, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-static {v8}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 179
    .local v4, "sp":Landroid/content/SharedPreferences;
    const/4 v1, 0x1

    .line 181
    .local v1, "i":I
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "cer_account_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 182
    .local v2, "key":Ljava/lang/String;
    invoke-interface {v4, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 183
    const-string v8, ""

    invoke-interface {v4, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 184
    .local v5, "str":Ljava/lang/String;
    const-string v8, "[|]"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 185
    .local v3, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v7

    .line 186
    .local v7, "values":[Ljava/lang/String;
    const/4 v8, 0x0

    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 187
    .local v6, "type":I
    const/4 v8, 0x6

    if-ne v6, v8, :cond_1

    .line 188
    new-instance v8, Lcom/cerience/reader/app/Box;

    iget-object v9, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9, v7}, Lcom/cerience/reader/app/Box;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 180
    goto :goto_0

    .line 189
    :cond_1
    const/4 v8, 0x4

    if-ne v6, v8, :cond_2

    .line 190
    new-instance v8, Lcom/cerience/reader/app/Dropbox;

    iget-object v9, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9, v7}, Lcom/cerience/reader/app/Dropbox;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 174
    .end local v1    # "i":I
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "pattern":Ljava/util/regex/Pattern;
    .end local v4    # "sp":Landroid/content/SharedPreferences;
    .end local v5    # "str":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v7    # "values":[Ljava/lang/String;
    :catchall_0
    move-exception v8

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v8

    .line 191
    .restart local v1    # "i":I
    .restart local v2    # "key":Ljava/lang/String;
    .restart local v3    # "pattern":Ljava/util/regex/Pattern;
    .restart local v4    # "sp":Landroid/content/SharedPreferences;
    .restart local v5    # "str":Ljava/lang/String;
    .restart local v6    # "type":I
    .restart local v7    # "values":[Ljava/lang/String;
    :cond_2
    const/4 v8, 0x5

    if-ne v6, v8, :cond_3

    .line 192
    :try_start_1
    new-instance v8, Lcom/cerience/reader/app/GoogleDrive;

    iget-object v9, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9, v7}, Lcom/cerience/reader/app/GoogleDrive;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 193
    :cond_3
    const/4 v8, 0x7

    if-ne v6, v8, :cond_0

    .line 194
    new-instance v8, Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v9, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9, v7}, Lcom/cerience/reader/app/MicrosoftSkyDrive;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 174
    .end local v3    # "pattern":Ljava/util/regex/Pattern;
    .end local v5    # "str":Ljava/lang/String;
    .end local v6    # "type":I
    .end local v7    # "values":[Ljava/lang/String;
    :cond_4
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 203
    return-object v0
.end method

.method private save()V
    .locals 10

    .prologue
    .line 240
    iget-object v6, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 241
    .local v3, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 244
    .local v4, "spe":Landroid/content/SharedPreferences$Editor;
    const/4 v1, 0x1

    .line 246
    .local v1, "i":I
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cer_account_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 247
    .local v2, "key":Ljava/lang/String;
    invoke-interface {v3, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 248
    invoke-interface {v4, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 249
    add-int/lit8 v1, v1, 0x1

    .line 245
    goto :goto_0

    .line 255
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v7

    .line 257
    const/4 v1, 0x1

    .line 258
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_1

    .line 255
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 267
    return-void

    .line 258
    :cond_1
    :try_start_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 259
    .local v0, "account":Lcom/cerience/reader/app/Account;
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "cer_account_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 260
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->toString()Ljava/lang/String;

    move-result-object v5

    .line 261
    .local v5, "value":Ljava/lang/String;
    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 262
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 255
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    .end local v5    # "value":Ljava/lang/String;
    :catchall_0
    move-exception v6

    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v6
.end method


# virtual methods
.method public find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;
    .locals 4
    .param p1, "pathName"    # Ljava/lang/String;

    .prologue
    .line 83
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v2

    .line 84
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 83
    monitor-exit v2

    .line 90
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 84
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 85
    .local v0, "account":Lcom/cerience/reader/app/Account;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/Account;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 86
    monitor-exit v2

    goto :goto_0

    .line 83
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public finishAuthentication(Lcom/cerience/reader/app/Account;)V
    .locals 5
    .param p1, "account"    # Lcom/cerience/reader/app/Account;

    .prologue
    .line 94
    if-eqz p1, :cond_1

    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    if-eqz v3, :cond_1

    .line 95
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 96
    iget-object v4, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v4

    .line 100
    const/4 v2, 0x0

    .line 101
    .local v2, "replaced":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-lt v1, v3, :cond_2

    .line 110
    :goto_1
    if-nez v2, :cond_0

    .line 112
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v3, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 114
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/app/AccountManager;->save()V

    .line 96
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    .end local v1    # "i":I
    .end local v2    # "replaced":Z
    :cond_1
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    .line 118
    return-void

    .line 102
    .restart local v1    # "i":I
    .restart local v2    # "replaced":Z
    :cond_2
    :try_start_1
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 103
    .local v0, "existingAccount":Lcom/cerience/reader/app/Account;
    invoke-virtual {p1}, Lcom/cerience/reader/app/Account;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/Account;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 104
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v3, p1, v1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 105
    const/4 v2, 0x1

    .line 106
    goto :goto_1

    .line 101
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    .end local v0    # "existingAccount":Lcom/cerience/reader/app/Account;
    :catchall_0
    move-exception v3

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public getAccounts()Ljava/util/Vector;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Account;",
            ">;"
        }
    .end annotation

    .prologue
    .line 121
    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v1

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    monitor-exit v1

    return-object v0

    .line 121
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getFileItems(Z)[Lcom/cerience/reader/app/FileItem;
    .locals 14
    .param p1, "addable"    # Z

    .prologue
    const/4 v13, 0x4

    const-wide/16 v2, -0x1

    .line 131
    if-eqz p1, :cond_2

    .line 133
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/cerience/reader/app/Utils;->isMarketAvailable(Landroid/content/Context;)Z

    move-result v12

    .line 134
    .local v12, "marketAvailable":Z
    if-eqz v12, :cond_1

    move v0, v13

    :goto_0
    new-array v8, v0, [Lcom/cerience/reader/app/FileItem;

    .line 135
    .local v8, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v10, 0x0

    .line 136
    .local v10, "index":I
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .local v11, "index":I
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v4, 0x7f040020

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 137
    const/4 v6, 0x6

    move-wide v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 136
    aput-object v0, v8, v10

    .line 138
    add-int/lit8 v10, v11, 0x1

    .end local v11    # "index":I
    .restart local v10    # "index":I
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v4, 0x7f040021

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-wide v4, v2

    move v6, v13

    .line 139
    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 138
    aput-object v0, v8, v11

    .line 140
    if-eqz v12, :cond_0

    .line 141
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .restart local v11    # "index":I
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v4, 0x7f040022

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 142
    const/4 v6, 0x5

    move-wide v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 141
    aput-object v0, v8, v10

    move v10, v11

    .line 144
    .end local v11    # "index":I
    .restart local v10    # "index":I
    :cond_0
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .restart local v11    # "index":I
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->ctx:Landroid/content/Context;

    const v4, 0x7f040023

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 145
    const/4 v6, 0x7

    move-wide v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 144
    aput-object v0, v8, v10

    .line 157
    .end local v11    # "index":I
    .end local v12    # "marketAvailable":Z
    :goto_1
    new-instance v0, Lcom/cerience/reader/app/AccountManager$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/AccountManager$1;-><init>(Lcom/cerience/reader/app/AccountManager;)V

    invoke-static {v8, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 167
    return-object v8

    .line 134
    .end local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v12    # "marketAvailable":Z
    :cond_1
    const/4 v0, 0x3

    goto :goto_0

    .line 147
    .end local v12    # "marketAvailable":Z
    :cond_2
    iget-object v13, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v13

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v8, v0, [Lcom/cerience/reader/app/FileItem;

    .line 149
    .restart local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    array-length v0, v8

    if-lt v9, v0, :cond_3

    .line 147
    monitor-exit v13

    goto :goto_1

    .end local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .end local v9    # "i":I
    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 150
    .restart local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v9    # "i":I
    :cond_3
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v0, v9}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/app/Account;

    .line 151
    .local v7, "account":Lcom/cerience/reader/app/Account;
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/Account;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 152
    const-wide/16 v2, -0x1

    const-wide/16 v4, -0x1

    .line 153
    invoke-virtual {v7}, Lcom/cerience/reader/app/Account;->getType()I

    move-result v6

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 151
    aput-object v0, v8, v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    add-int/lit8 v9, v9, 0x1

    goto :goto_2
.end method

.method public remove(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 3
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 207
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v2

    .line 208
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 209
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_0

    .line 210
    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 211
    invoke-virtual {v0, p2}, Lcom/cerience/reader/app/Account;->remove(Lcom/cerience/reader/app/OperationListener;)V

    .line 212
    invoke-direct {p0}, Lcom/cerience/reader/app/AccountManager;->save()V

    .line 207
    :cond_0
    monitor-exit v2

    .line 215
    return-void

    .line 207
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 220
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    instance-of v0, v0, Lcom/cerience/reader/app/Dropbox;

    if-eqz v0, :cond_1

    .line 224
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/app/Account;->resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V

    .line 236
    :cond_0
    :goto_0
    return-void

    .line 225
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    instance-of v0, v0, Lcom/cerience/reader/app/Box;

    if-nez v0, :cond_2

    .line 226
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    instance-of v0, v0, Lcom/cerience/reader/app/GoogleDrive;

    if-eqz v0, :cond_0

    .line 231
    :cond_2
    if-eqz p2, :cond_0

    .line 232
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/app/Account;->resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V

    goto :goto_0
.end method

.method public showAddAccountDialog(Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 270
    new-instance v0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;-><init>(Lcom/cerience/reader/app/AccountManager;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    .line 271
    .local v0, "dlg":Lcom/cerience/reader/app/AccountManager$AddAccountDialog;
    invoke-virtual {v0}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->show()V

    .line 272
    return-void
.end method

.method public startAuthentication(Landroid/app/Activity;Lcom/cerience/reader/app/Account;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "account"    # Lcom/cerience/reader/app/Account;
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 277
    invoke-virtual {p2, p1, p3, p4}, Lcom/cerience/reader/app/Account;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 278
    iput-object p2, p0, Lcom/cerience/reader/app/AccountManager;->authenticatingAccount:Lcom/cerience/reader/app/Account;

    .line 279
    const/4 v0, 0x1

    .line 281
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public update(Lcom/cerience/reader/app/Account;)V
    .locals 4
    .param p1, "account"    # Lcom/cerience/reader/app/Account;

    .prologue
    .line 285
    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    monitor-enter v3

    .line 287
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 285
    :goto_1
    monitor-exit v3

    .line 296
    return-void

    .line 288
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 289
    .local v0, "existingAccount":Lcom/cerience/reader/app/Account;
    invoke-virtual {p1}, Lcom/cerience/reader/app/Account;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/Account;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 290
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager;->accounts:Ljava/util/Vector;

    invoke-virtual {v2, p1, v1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 291
    invoke-direct {p0}, Lcom/cerience/reader/app/AccountManager;->save()V

    goto :goto_1

    .line 285
    .end local v0    # "existingAccount":Lcom/cerience/reader/app/Account;
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 287
    .restart local v0    # "existingAccount":Lcom/cerience/reader/app/Account;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
