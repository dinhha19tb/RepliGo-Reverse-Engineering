.class Lcom/cerience/reader/app/Device$1;
.super Ljava/lang/Object;
.source "Device.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Device;->pruneTempFiles(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Device$1;->val$ctx:Landroid/content/Context;

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 210
    .local v0, "curTime":J
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/cerience/reader/app/Device$1;->val$ctx:Landroid/content/Context;

    const-string v7, "temp"

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 211
    .local v5, "tempDir":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 212
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 213
    .local v4, "list":[Ljava/io/File;
    if-eqz v4, :cond_0

    .line 214
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v6, v4

    if-lt v3, v6, :cond_1

    .line 224
    .end local v3    # "i":I
    .end local v4    # "list":[Ljava/io/File;
    :cond_0
    return-void

    .line 215
    .restart local v3    # "i":I
    .restart local v4    # "list":[Ljava/io/File;
    :cond_1
    aget-object v2, v4, v3

    .line 216
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 217
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/32 v8, 0xf731400

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    .line 218
    invoke-static {v2}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 214
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
