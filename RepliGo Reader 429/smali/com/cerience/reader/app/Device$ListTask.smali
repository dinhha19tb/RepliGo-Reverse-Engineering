.class Lcom/cerience/reader/app/Device$ListTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Device;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "[",
        "Lcom/cerience/reader/app/FileItem;",
        ">;"
    }
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private dir:Ljava/lang/String;

.field private ext:Ljava/lang/String;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "ext"    # Ljava/lang/String;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 329
    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 330
    iput-object p1, p0, Lcom/cerience/reader/app/Device$ListTask;->ctx:Landroid/content/Context;

    .line 331
    iput-object p2, p0, Lcom/cerience/reader/app/Device$ListTask;->dir:Ljava/lang/String;

    .line 332
    iput-object p3, p0, Lcom/cerience/reader/app/Device$ListTask;->ext:Ljava/lang/String;

    .line 333
    iput-object p4, p0, Lcom/cerience/reader/app/Device$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 334
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Device$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 15
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 340
    new-instance v10, Lcom/cerience/reader/app/FileFilterer;

    iget-object v0, p0, Lcom/cerience/reader/app/Device$ListTask;->ext:Ljava/lang/String;

    invoke-direct {v10, v0}, Lcom/cerience/reader/app/FileFilterer;-><init>(Ljava/lang/String;)V

    .line 341
    .local v10, "filterer":Lcom/cerience/reader/app/FileFilterer;
    new-instance v7, Ljava/io/File;

    iget-object v0, p0, Lcom/cerience/reader/app/Device$ListTask;->dir:Ljava/lang/String;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 342
    .local v7, "file":Ljava/io/File;
    invoke-virtual {v7, v10}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v9

    .line 343
    .local v9, "files":[Ljava/io/File;
    const/4 v11, 0x0

    .line 344
    .local v11, "index":I
    iget-object v0, p0, Lcom/cerience/reader/app/Device$ListTask;->dir:Ljava/lang/String;

    invoke-static {}, Lcom/cerience/reader/app/Device;->getStorageRoot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 346
    if-eqz v9, :cond_1

    array-length v0, v9

    :goto_0
    new-array v8, v0, [Lcom/cerience/reader/app/FileItem;

    .line 357
    .local v8, "fileItems":[Lcom/cerience/reader/app/FileItem;
    :goto_1
    if-eqz v9, :cond_0

    .line 359
    new-instance v0, Lcom/cerience/reader/app/Device$ListTask$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/Device$ListTask$1;-><init>(Lcom/cerience/reader/app/Device$ListTask;)V

    invoke-static {v9, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 382
    const/4 v13, 0x0

    .local v13, "j":I
    :goto_2
    array-length v0, v9

    if-lt v13, v0, :cond_4

    .line 388
    .end local v13    # "j":I
    :cond_0
    return-object v8

    .line 346
    .end local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 349
    :cond_2
    if-eqz v9, :cond_3

    array-length v0, v9

    :goto_3
    add-int/lit8 v0, v0, 0x1

    new-array v8, v0, [Lcom/cerience/reader/app/FileItem;

    .line 352
    .restart local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v14, 0x0

    new-instance v0, Lcom/cerience/reader/app/FileItem;

    iget-object v1, p0, Lcom/cerience/reader/app/Device$ListTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0400ea

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 353
    const-wide/16 v2, -0x1

    const-wide/16 v4, -0x1

    const/4 v6, 0x3

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 352
    aput-object v0, v8, v14

    .line 354
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 349
    .end local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :cond_3
    const/4 v0, 0x0

    goto :goto_3

    .line 383
    .restart local v8    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v13    # "j":I
    :cond_4
    aget-object v7, v9, v13

    .line 384
    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .local v12, "index":I
    new-instance v0, Lcom/cerience/reader/app/FileItem;

    invoke-direct {v0, v7}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    aput-object v0, v8, v11

    .line 382
    add-int/lit8 v13, v13, 0x1

    move v11, v12

    .end local v12    # "index":I
    .restart local v11    # "index":I
    goto :goto_2
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Device$ListTask;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 3
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 393
    iget-object v0, p0, Lcom/cerience/reader/app/Device$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 394
    iget-object v0, p0, Lcom/cerience/reader/app/Device$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Device$ListTask;->dir:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 396
    :cond_0
    return-void
.end method
