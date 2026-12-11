.class public Lcom/cerience/reader/app/Device;
.super Ljava/lang/Object;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/Device$DeleteTask;,
        Lcom/cerience/reader/app/Device$ListTask;
    }
.end annotation


# static fields
.field public static final CACHE_DIR_CLOUD:Ljava/lang/String; = "cloud"

.field public static final CACHE_DIR_TEMP:Ljava/lang/String; = "temp"

.field private static final CACHE_TIMEOUT_TEMP:J = 0xf731400L

.field private static cacheRoot:Ljava/lang/String;

.field private static storageRoot:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static append(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Z)V
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "file1"    # Ljava/io/File;
    .param p2, "file2"    # Ljava/io/File;
    .param p3, "displayErrors"    # Z

    .prologue
    const/4 v6, 0x0

    .line 61
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x1

    invoke-direct {v4, p1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 62
    .local v4, "out":Ljava/io/OutputStream;
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 63
    .local v2, "in":Ljava/io/InputStream;
    const/16 v5, 0x400

    new-array v0, v5, [B

    .line 65
    .local v0, "buf":[B
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .local v3, "len":I
    if-gtz v3, :cond_1

    .line 68
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 69
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 74
    .end local v0    # "buf":[B
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v3    # "len":I
    .end local v4    # "out":Ljava/io/OutputStream;
    :cond_0
    :goto_1
    return-void

    .line 66
    .restart local v0    # "buf":[B
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local v3    # "len":I
    .restart local v4    # "out":Ljava/io/OutputStream;
    :cond_1
    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 70
    .end local v0    # "buf":[B
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v3    # "len":I
    .end local v4    # "out":Ljava/io/OutputStream;
    :catch_0
    move-exception v1

    .line 71
    .local v1, "e":Ljava/lang/Exception;
    if-eqz p3, :cond_0

    .line 72
    const v5, 0x7f040045

    invoke-static {p0, v5, v6}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_1
.end method

.method public static copy(Ljava/io/File;Ljava/io/File;)Z
    .locals 7
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dst"    # Ljava/io/File;

    .prologue
    const/4 v5, 0x0

    .line 36
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 37
    .local v2, "in":Ljava/io/InputStream;
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 38
    .local v4, "out":Ljava/io/OutputStream;
    const/16 v6, 0x1000

    new-array v0, v6, [B

    .line 40
    .local v0, "buf":[B
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .local v3, "len":I
    if-gtz v3, :cond_1

    .line 43
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 44
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 45
    const/4 v5, 0x1

    .line 54
    .end local v0    # "buf":[B
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v3    # "len":I
    .end local v4    # "out":Ljava/io/OutputStream;
    :cond_0
    :goto_1
    return v5

    .line 41
    .restart local v0    # "buf":[B
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local v3    # "len":I
    .restart local v4    # "out":Ljava/io/OutputStream;
    :cond_1
    const/4 v6, 0x0

    invoke-virtual {v4, v0, v6, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 46
    .end local v0    # "buf":[B
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v3    # "len":I
    .end local v4    # "out":Ljava/io/OutputStream;
    :catch_0
    move-exception v1

    .line 47
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 49
    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 50
    :catch_1
    move-exception v6

    goto :goto_1
.end method

.method public static delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 77
    new-instance v0, Lcom/cerience/reader/app/Device$DeleteTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/Device$DeleteTask;-><init>(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 78
    .local v0, "dft":Lcom/cerience/reader/app/Device$DeleteTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Device$DeleteTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 79
    return-void
.end method

.method public static deleteDirectory(Ljava/io/File;)Z
    .locals 3
    .param p0, "dir"    # Ljava/io/File;

    .prologue
    .line 87
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 88
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 89
    .local v1, "list":[Ljava/io/File;
    if-eqz v1, :cond_0

    .line 90
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, v1

    if-lt v0, v2, :cond_1

    .line 99
    .end local v0    # "i":I
    .end local v1    # "list":[Ljava/io/File;
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v2

    return v2

    .line 91
    .restart local v0    # "i":I
    .restart local v1    # "list":[Ljava/io/File;
    :cond_1
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 92
    aget-object v2, v1, v0

    invoke-static {v2}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 90
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 94
    :cond_2
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_1
.end method

.method public static getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "subDir"    # Ljava/lang/String;

    .prologue
    .line 103
    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    if-nez v4, :cond_1

    .line 104
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x8

    if-lt v4, v5, :cond_4

    .line 105
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    .line 106
    .local v1, "externalCacheDir":Ljava/io/File;
    if-eqz v1, :cond_0

    .line 107
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    .line 124
    .end local v1    # "externalCacheDir":Ljava/io/File;
    :cond_0
    :goto_0
    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    if-nez v4, :cond_1

    .line 126
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    .line 130
    :cond_1
    new-instance v0, Ljava/lang/String;

    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 131
    .local v0, "cachePath":Ljava/lang/String;
    if-eqz p1, :cond_3

    .line 133
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 134
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 141
    :cond_3
    return-object v0

    .line 110
    .end local v0    # "cachePath":Ljava/lang/String;
    :cond_4
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v3

    .line 111
    .local v3, "state":Ljava/lang/String;
    const-string v4, "mounted"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 112
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    .line 113
    .local v2, "externalStorageDir":Ljava/io/File;
    if-eqz v2, :cond_0

    .line 114
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    .line 115
    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 116
    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    .line 119
    :cond_5
    sget-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "Android/data/"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/files"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/cerience/reader/app/Device;->cacheRoot:Ljava/lang/String;

    goto/16 :goto_0
.end method

.method public static getStorageRoot()Ljava/lang/String;
    .locals 2

    .prologue
    .line 139
    sget-object v0, Lcom/cerience/reader/app/Device;->storageRoot:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 141
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cerience/reader/app/Device;->storageRoot:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cerience/reader/app/Device;->storageRoot:Ljava/lang/String;

    :goto_0
    nop

    .line 143
    :cond_1
    sget-object v0, Lcom/cerience/reader/app/Device;->storageRoot:Ljava/lang/String;

    return-object v0
.end method

.method public static getTempFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 171
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 172
    .local v0, "curTime":J
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "temp"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 175
    .local v3, "tempPath":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 176
    .local v2, "tempDir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 177
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    .line 179
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p1}, Lcom/cerience/reader/app/Device;->sanitizeFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 180
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v4
.end method

.method public static isReadOnly(Ljava/io/File;)Z
    .locals 6
    .param p0, "file"    # Ljava/io/File;

    .prologue
    const/4 v3, 0x1

    .line 185
    invoke-virtual {p0}, Ljava/io/File;->canWrite()Z

    move-result v4

    if-nez v4, :cond_0

    .line 197
    :goto_0
    return v3

    .line 189
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, ".tmp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 191
    .local v2, "temp":Ljava/io/File;
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 192
    .local v0, "fos":Ljava/io/FileOutputStream;
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 193
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 197
    const/4 v3, 0x0

    goto :goto_0

    .line 194
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v1

    .line 195
    .local v1, "t":Ljava/lang/Throwable;
    goto :goto_0
.end method

.method public static list(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "ext"    # Ljava/lang/String;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 201
    new-instance v0, Lcom/cerience/reader/app/Device$ListTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/Device$ListTask;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 202
    .local v0, "listTask":Lcom/cerience/reader/app/Device$ListTask;
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Device$ListTask;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 203
    return-void
.end method

.method public static pruneTempFiles(Landroid/content/Context;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 206
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cerience/reader/app/Device$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/Device$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 225
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 226
    return-void
.end method

.method public static rename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 5
    .param p0, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p1, "newPath"    # Ljava/lang/String;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 229
    const/4 v2, 0x0

    .line 230
    .local v2, "success":Z
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    .line 231
    .local v1, "srcFile":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 232
    .local v0, "dstFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 233
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    .line 235
    :cond_0
    if-eqz p2, :cond_1

    .line 236
    if-eqz v2, :cond_2

    .line 237
    invoke-interface {p2, p0, p1}, Lcom/cerience/reader/app/OperationListener;->onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 242
    :cond_1
    :goto_0
    return-void

    .line 239
    :cond_2
    const/4 v3, 0x0

    const v4, 0x7f04004d

    invoke-interface {p2, v3, v4}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method public static sanitizeFilename(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 252
    const-string v0, "[:\\\\/*?|<>]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
