.class Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThumbnailCache"
.end annotation


# instance fields
.field private bmpPDF:Landroid/graphics/Bitmap;

.field private cachePath:Ljava/lang/String;

.field private cacheSize:I

.field private final maxCacheSize:I

.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/content/Context;)V
    .locals 3
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 496
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    invoke-direct {p0, p2}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getCachePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cachePath:Ljava/lang/String;

    .line 498
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cachePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 499
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 500
    invoke-direct {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getCacheSize()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    .line 501
    invoke-direct {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getMaxCacheSize()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->maxCacheSize:I

    .line 502
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020048

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->bmpPDF:Landroid/graphics/Bitmap;

    .line 503
    return-void
.end method

.method private getCachePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 620
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 621
    .local v0, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 622
    const-string v1, "/cache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 623
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getCacheSize()I
    .locals 10

    .prologue
    .line 585
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cachePath:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 586
    .local v0, "cacheRoot":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 587
    .local v2, "files":[Ljava/io/File;
    const/4 v3, 0x0

    .line 588
    .local v3, "totalSize":I
    array-length v5, v2

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v5, :cond_0

    .line 591
    return v3

    .line 588
    :cond_0
    aget-object v1, v2, v4

    .line 589
    .local v1, "file":Ljava/io/File;
    int-to-long v6, v3

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v6, v8

    long-to-int v3, v6

    .line 588
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method private getFileName(Lcom/cerience/reader/app/FileItem;)Ljava/lang/String;
    .locals 4
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 627
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 628
    .local v1, "sb":Ljava/lang/StringBuffer;
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cachePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 629
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 630
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 631
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v0

    .line 632
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 633
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 635
    :cond_0
    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 636
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getMaxCacheSize()I
    .locals 8

    .prologue
    .line 611
    new-instance v1, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 612
    .local v1, "statFs":Landroid/os/StatFs;
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v6

    int-to-long v6, v6

    mul-long v2, v4, v6

    .line 613
    .local v2, "totalInternalStorage":J
    const-wide/16 v4, 0x64

    div-long v4, v2, v4

    long-to-int v0, v4

    .line 614
    .local v0, "maxSize":I
    return v0
.end method

.method private purge()V
    .locals 10

    .prologue
    .line 596
    iget v5, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->maxCacheSize:I

    mul-int/lit8 v5, v5, 0x8

    div-int/lit8 v4, v5, 0xa

    .line 597
    .local v4, "targetSize":I
    new-instance v0, Ljava/io/File;

    iget-object v5, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cachePath:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 598
    .local v0, "cacheRoot":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 599
    .local v2, "files":[Ljava/io/File;
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->sortByDate(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    .line 600
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 608
    :goto_0
    return-void

    .line 600
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 602
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    .line 603
    iget v6, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    int-to-long v6, v6

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    sub-long/2addr v6, v8

    long-to-int v6, v6

    iput v6, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    .line 604
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 606
    :cond_2
    iget v6, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    if-ge v6, v4, :cond_0

    goto :goto_0
.end method

.method private sortByDate(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .prologue
    .line 640
    .local p1, "files":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache$1;-><init>(Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 647
    return-object p1
.end method


# virtual methods
.method availableSpace()I
    .locals 2

    .prologue
    .line 511
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->maxCacheSize:I

    iget v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    sub-int/2addr v0, v1

    return v0
.end method

.method contains(Lcom/cerience/reader/app/FileItem;)Z
    .locals 2
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 506
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getFileName(Lcom/cerience/reader/app/FileItem;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 507
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    return v1
.end method

.method get(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;
    .locals 5
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 515
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getFileName(Lcom/cerience/reader/app/FileItem;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 516
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 517
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 519
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->bmpPDF:Landroid/graphics/Bitmap;

    .line 527
    :goto_0
    return-object v1

    .line 522
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    goto :goto_0

    .line 524
    :catch_0
    move-exception v1

    .line 527
    :cond_1
    :goto_1
    const/4 v1, 0x0

    goto :goto_0

    .line 523
    :catch_1
    move-exception v1

    goto :goto_1
.end method

.method put(Lcom/cerience/reader/app/FileItem;Landroid/graphics/Bitmap;)V
    .locals 8
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 531
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getFileName(Lcom/cerience/reader/app/FileItem;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 532
    .local v0, "file":Ljava/io/File;
    if-nez p2, :cond_1

    .line 535
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 562
    :cond_0
    :goto_0
    return-void

    .line 538
    :cond_1
    const/4 v3, 0x0

    .line 539
    .local v3, "success":Z
    const/4 v1, 0x0

    .line 541
    .local v1, "fos":Ljava/io/FileOutputStream;
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 542
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .local v2, "fos":Ljava/io/FileOutputStream;
    :try_start_2
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x55

    invoke-virtual {p2, v4, v5, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 543
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 544
    const/4 v3, 0x1

    .line 551
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V

    .line 552
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object v1, v2

    .line 555
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    :goto_1
    if-eqz v3, :cond_0

    .line 556
    iget v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    int-to-long v4, v4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    long-to-int v4, v4

    iput v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    .line 557
    iget v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    iget v5, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->maxCacheSize:I

    if-le v4, v5, :cond_0

    .line 558
    invoke-direct {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->purge()V

    goto :goto_0

    .line 545
    :catch_0
    move-exception v4

    .line 551
    :goto_2
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V

    .line 552
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    .line 553
    :catch_1
    move-exception v4

    goto :goto_1

    .line 547
    :catchall_0
    move-exception v4

    .line 551
    :goto_3
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V

    .line 552
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 554
    :goto_4
    throw v4

    .line 553
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    :catch_2
    move-exception v4

    move-object v1, v2

    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    goto :goto_1

    .line 536
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local v3    # "success":Z
    :catch_3
    move-exception v4

    goto :goto_0

    .line 553
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v3    # "success":Z
    :catch_4
    move-exception v5

    goto :goto_4

    .line 547
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    :catchall_1
    move-exception v4

    move-object v1, v2

    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    goto :goto_3

    .line 545
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    :catch_5
    move-exception v4

    move-object v1, v2

    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    goto :goto_2
.end method

.method remove(Lcom/cerience/reader/app/FileItem;)V
    .locals 8
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 565
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 567
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v0

    .line 568
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 569
    .local v2, "files":[Ljava/io/File;
    if-eqz v2, :cond_0

    .line 570
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-lt v3, v4, :cond_1

    .line 582
    .end local v0    # "dir":Ljava/io/File;
    .end local v2    # "files":[Ljava/io/File;
    .end local v3    # "i":I
    :cond_0
    :goto_1
    return-void

    .line 571
    .restart local v0    # "dir":Ljava/io/File;
    .restart local v2    # "files":[Ljava/io/File;
    .restart local v3    # "i":I
    :cond_1
    new-instance v4, Lcom/cerience/reader/app/FileItem;

    aget-object v5, v2, v3

    invoke-direct {v4, v5}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->remove(Lcom/cerience/reader/app/FileItem;)V

    .line 570
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 576
    .end local v0    # "dir":Ljava/io/File;
    .end local v2    # "files":[Ljava/io/File;
    .end local v3    # "i":I
    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->getFileName(Lcom/cerience/reader/app/FileItem;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 577
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 578
    iget v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    int-to-long v4, v4

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    sub-long/2addr v4, v6

    long-to-int v4, v4

    iput v4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->cacheSize:I

    .line 579
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_1
.end method
