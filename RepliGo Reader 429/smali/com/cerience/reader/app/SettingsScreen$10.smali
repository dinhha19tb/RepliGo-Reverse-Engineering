.class Lcom/cerience/reader/app/SettingsScreen$10;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "SettingsScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SettingsScreen;->updateCache(Landroid/preference/ListPreference;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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
.field private cacheUsed:J

.field private spaceAvailable:J

.field private spaceTotal:J

.field final synthetic this$0:Lcom/cerience/reader/app/SettingsScreen;

.field private final synthetic val$cacheNeeded:J

.field private final synthetic val$cacheSizePref:Landroid/preference/ListPreference;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SettingsScreen;JLandroid/preference/ListPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    iput-wide p2, p0, Lcom/cerience/reader/app/SettingsScreen$10;->val$cacheNeeded:J

    iput-object p4, p0, Lcom/cerience/reader/app/SettingsScreen$10;->val$cacheSizePref:Landroid/preference/ListPreference;

    .line 376
    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/SettingsScreen$10;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 8
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const/4 v7, 0x0

    .line 383
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    iget-wide v4, p0, Lcom/cerience/reader/app/SettingsScreen$10;->val$cacheNeeded:J

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->cacheUsed:J

    .line 387
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 388
    .local v0, "cachePath":Ljava/lang/String;
    new-instance v2, Landroid/os/StatFs;

    invoke-direct {v2, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 389
    .local v2, "stats":Landroid/os/StatFs;
    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v5

    int-to-long v5, v5

    mul-long/2addr v3, v5

    iput-wide v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->spaceAvailable:J

    .line 390
    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockCount()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v5

    int-to-long v5, v5

    mul-long/2addr v3, v5

    iput-wide v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->spaceTotal:J
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 394
    .end local v0    # "cachePath":Ljava/lang/String;
    .end local v2    # "stats":Landroid/os/StatFs;
    :goto_0
    return-object v7

    .line 391
    :catch_0
    move-exception v1

    .line 392
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/SettingsScreen$10;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 9
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v8, 0x1

    .line 399
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    invoke-virtual {v3}, Lcom/cerience/reader/app/SettingsScreen;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 400
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getCacheSize(Landroid/content/Context;)J

    move-result-wide v0

    .line 401
    .local v0, "cacheSize":J
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    .line 402
    const v4, 0x7f0400fe

    const-string v5, "%1"

    .line 403
    iget-wide v6, p0, Lcom/cerience/reader/app/SettingsScreen$10;->cacheUsed:J

    invoke-static {v6, v7, v8}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v6

    .line 401
    invoke-static {v3, v4, v5, v6}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 404
    .local v2, "summary":Ljava/lang/String;
    const-string v3, "%2"

    const/4 v4, 0x0

    invoke-static {v0, v1, v4}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 405
    const-string v3, "%3"

    iget-wide v4, p0, Lcom/cerience/reader/app/SettingsScreen$10;->spaceAvailable:J

    invoke-static {v4, v5, v8}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 406
    const-string v3, "%4"

    iget-wide v4, p0, Lcom/cerience/reader/app/SettingsScreen$10;->spaceTotal:J

    invoke-static {v4, v5, v8}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 407
    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$10;->val$cacheSizePref:Landroid/preference/ListPreference;

    invoke-virtual {v3, v2}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 409
    .end local v0    # "cacheSize":J
    .end local v2    # "summary":Ljava/lang/String;
    :cond_0
    return-void
.end method
