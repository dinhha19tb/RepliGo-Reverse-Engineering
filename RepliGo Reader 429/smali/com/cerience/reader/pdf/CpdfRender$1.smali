.class Lcom/cerience/reader/pdf/CpdfRender$1;
.super Ljava/lang/Thread;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/pdf/CpdfRender;->startLoaderThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/pdf/CpdfRender;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    .line 424
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 48

    .prologue
    .line 429
    const/16 v35, 0x0

    .line 433
    .local v35, "lastLoadPageNum":I
    :cond_0
    :goto_0
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    :goto_1
    :try_start_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bNewCommand:Z

    if-eqz v2, :cond_1

    .line 437
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    const/4 v7, 0x0

    iput-boolean v7, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bNewCommand:Z

    .line 438
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    const/4 v7, 0x1

    if-ne v2, v7, :cond_2

    .line 439
    monitor-exit v3

    .line 706
    :goto_2
    return-void

    .line 435
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    goto :goto_1

    .line 433
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 703
    :catch_0
    move-exception v2

    goto :goto_2

    .line 440
    :cond_2
    :try_start_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    const/4 v7, 0x3

    if-ne v2, v7, :cond_3

    .line 442
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPreviewImages()V

    .line 443
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$8(Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 444
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$9(Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 446
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v13, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    .line 447
    .local v13, "curPageNum":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v5, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    .line 448
    .local v5, "hUserDPI":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v6, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    .line 449
    .local v6, "vUserDPI":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget v15, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    .line 450
    .local v15, "hDevDPI":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget-boolean v0, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    move/from16 v25, v0

    .line 455
    .local v25, "bBlockPage":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v7

    iget v7, v7, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    invoke-static {v2, v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$10(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 456
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v7

    iget v7, v7, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    invoke-static {v2, v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$11(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 433
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 461
    :try_start_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_4

    .line 462
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/PageBitmapObj;->setFinished(Z)V

    .line 470
    :cond_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-lez v2, :cond_9

    .line 471
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$15(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$0(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-array v0, v2, [I

    move-object/from16 v45, v0

    .line 473
    .local v45, "pagesToLoad":[I
    :goto_3
    const/4 v2, 0x0

    aput v13, v45, v2

    .line 474
    move/from16 v37, v13

    .line 475
    .local v37, "newMinPageNum":I
    move/from16 v36, v13

    .line 476
    .local v36, "newMaxPageNum":I
    add-int/lit8 v46, v13, -0x1

    .line 477
    .local v46, "priorPageNum":I
    add-int/lit8 v38, v13, 0x1

    .line 478
    .local v38, "nextPageNum":I
    move/from16 v0, v35

    if-lt v13, v0, :cond_a

    const/16 v26, 0x1

    .line 479
    .local v26, "bDirectionForward":Z
    :goto_4
    move/from16 v35, v13

    .line 480
    const/16 v40, 0x0

    .line 481
    .local v40, "numPagesAhead":I
    const/16 v41, 0x0

    .line 482
    .local v41, "numPagesBehind":I
    const/16 v34, 0x1

    .local v34, "i":I
    move/from16 v39, v38

    .end local v38    # "nextPageNum":I
    .local v39, "nextPageNum":I
    move/from16 v47, v46

    .end local v46    # "priorPageNum":I
    .local v47, "priorPageNum":I
    :goto_5
    move-object/from16 v0, v45

    array-length v2, v0

    move/from16 v0, v34

    if-lt v0, v2, :cond_b

    .line 516
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    move/from16 v0, v37

    move/from16 v1, v36

    invoke-virtual {v2, v3, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->optimizeCache(III)V

    .line 518
    const/16 v44, 0x0

    .line 519
    .local v44, "pagesIndex":I
    const/4 v4, 0x0

    .line 520
    .local v4, "thumbPageNum":I
    :cond_5
    :goto_6
    move-object/from16 v0, v45

    array-length v2, v0

    move/from16 v0, v44

    if-lt v0, v2, :cond_6

    if-lez v4, :cond_0

    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bNewCommand:Z

    if-nez v2, :cond_0

    .line 521
    if-lez v4, :cond_17

    .line 524
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v4, v2, :cond_14

    const/4 v2, 0x5

    :goto_7
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/CpdfRender$1;->setPriority(I)V

    .line 527
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    .line 528
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 529
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v7

    const v8, 0x30d40

    sub-int/2addr v7, v8

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->optimizeCache(II)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 532
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v43

    .line 533
    .local v43, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-nez v43, :cond_15

    move/from16 v0, v37

    if-lt v4, v0, :cond_7

    move/from16 v0, v36

    if-le v4, v0, :cond_15

    .line 535
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$17(Lcom/cerience/reader/pdf/CpdfRender;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_3

    .line 537
    :try_start_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/PDFDoc;->displayPage(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZ)V

    .line 538
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v43

    .line 539
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v10

    .line 540
    .local v10, "pageWidth":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-result v11

    .line 542
    .local v11, "pageHeight":I
    :try_start_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$17(Lcom/cerience/reader/pdf/CpdfRender;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 555
    :goto_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v2, :cond_8

    .line 557
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$19(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$20(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v9

    .line 558
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;

    move-result-object v12

    move v8, v4

    .line 557
    invoke-virtual/range {v7 .. v12}, Lcom/cerience/reader/render/PageBitmapObj;->adjustBitmapSize(IIIILcom/cerience/reader/render/ColorMode;)V

    .line 559
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$19(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    move-object/from16 v0, v43

    invoke-virtual {v2, v0}, Lcom/cerience/reader/render/PageBitmapObj;->render(Ljava/util/Vector;)V

    .line 560
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$19(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v31

    .line 561
    .local v31, "bmOrig":Landroid/graphics/Bitmap;
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    move-object/from16 v0, v31

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v30

    .line 562
    .local v30, "bmCopy":Landroid/graphics/Bitmap;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v30

    invoke-static {v2, v4, v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$22(Lcom/cerience/reader/pdf/CpdfRender;ILandroid/graphics/Bitmap;)V

    .line 563
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0x13

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 567
    .end local v30    # "bmCopy":Landroid/graphics/Bitmap;
    .end local v31    # "bmOrig":Landroid/graphics/Bitmap;
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$23(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v4

    .line 568
    goto/16 :goto_6

    .line 472
    .end local v4    # "thumbPageNum":I
    .end local v10    # "pageWidth":I
    .end local v11    # "pageHeight":I
    .end local v26    # "bDirectionForward":Z
    .end local v34    # "i":I
    .end local v36    # "newMaxPageNum":I
    .end local v37    # "newMinPageNum":I
    .end local v39    # "nextPageNum":I
    .end local v40    # "numPagesAhead":I
    .end local v41    # "numPagesBehind":I
    .end local v43    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v44    # "pagesIndex":I
    .end local v45    # "pagesToLoad":[I
    .end local v47    # "priorPageNum":I
    :cond_9
    const/4 v2, 0x1

    new-array v0, v2, [I

    move-object/from16 v45, v0

    .restart local v45    # "pagesToLoad":[I
    goto/16 :goto_3

    .line 478
    .restart local v36    # "newMaxPageNum":I
    .restart local v37    # "newMinPageNum":I
    .restart local v38    # "nextPageNum":I
    .restart local v46    # "priorPageNum":I
    :cond_a
    const/16 v26, 0x0

    goto/16 :goto_4

    .line 483
    .end local v38    # "nextPageNum":I
    .end local v46    # "priorPageNum":I
    .restart local v26    # "bDirectionForward":Z
    .restart local v34    # "i":I
    .restart local v39    # "nextPageNum":I
    .restart local v40    # "numPagesAhead":I
    .restart local v41    # "numPagesBehind":I
    .restart local v47    # "priorPageNum":I
    :cond_b
    const/16 v29, 0x1

    .line 484
    .local v29, "bReadAhead":Z
    if-eqz v26, :cond_10

    .line 486
    const/4 v2, 0x2

    move/from16 v0, v34

    if-eq v0, v2, :cond_c

    mul-int/lit8 v2, v41, 0x2

    add-int/lit8 v2, v2, 0x2

    move/from16 v0, v40

    if-lt v0, v2, :cond_d

    .line 487
    :cond_c
    const/16 v29, 0x0

    .line 496
    :cond_d
    :goto_9
    if-eqz v29, :cond_12

    .line 498
    add-int/lit8 v40, v40, 0x1

    .line 499
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$0(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    move/from16 v0, v39

    if-gt v0, v2, :cond_11

    .line 500
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "nextPageNum":I
    .restart local v38    # "nextPageNum":I
    aput v39, v45, v34

    move/from16 v46, v47

    .line 509
    .end local v47    # "priorPageNum":I
    .restart local v46    # "priorPageNum":I
    :goto_a
    aget v2, v45, v34

    move/from16 v0, v37

    if-ge v2, v0, :cond_e

    .line 510
    aget v37, v45, v34

    .line 511
    :cond_e
    aget v2, v45, v34

    move/from16 v0, v36

    if-le v2, v0, :cond_f

    .line 512
    aget v36, v45, v34

    .line 482
    :cond_f
    add-int/lit8 v34, v34, 0x1

    move/from16 v39, v38

    .end local v38    # "nextPageNum":I
    .restart local v39    # "nextPageNum":I
    move/from16 v47, v46

    .end local v46    # "priorPageNum":I
    .restart local v47    # "priorPageNum":I
    goto/16 :goto_5

    .line 491
    :cond_10
    const/16 v29, 0x0

    .line 492
    move/from16 v0, v41

    move/from16 v1, v40

    if-le v0, v1, :cond_d

    .line 493
    const/16 v29, 0x1

    goto :goto_9

    .line 501
    :cond_11
    add-int/lit8 v46, v47, -0x1

    .end local v47    # "priorPageNum":I
    .restart local v46    # "priorPageNum":I
    aput v47, v45, v34

    move/from16 v38, v39

    .line 502
    .end local v39    # "nextPageNum":I
    .restart local v38    # "nextPageNum":I
    goto :goto_a

    .line 504
    .end local v38    # "nextPageNum":I
    .end local v46    # "priorPageNum":I
    .restart local v39    # "nextPageNum":I
    .restart local v47    # "priorPageNum":I
    :cond_12
    add-int/lit8 v41, v41, 0x1

    .line 505
    if-lez v47, :cond_13

    .line 506
    add-int/lit8 v46, v47, -0x1

    .end local v47    # "priorPageNum":I
    .restart local v46    # "priorPageNum":I
    aput v47, v45, v34

    move/from16 v38, v39

    .end local v39    # "nextPageNum":I
    .restart local v38    # "nextPageNum":I
    goto :goto_a

    .line 507
    .end local v38    # "nextPageNum":I
    .end local v46    # "priorPageNum":I
    .restart local v39    # "nextPageNum":I
    .restart local v47    # "priorPageNum":I
    :cond_13
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "nextPageNum":I
    .restart local v38    # "nextPageNum":I
    aput v39, v45, v34

    move/from16 v46, v47

    .end local v47    # "priorPageNum":I
    .restart local v46    # "priorPageNum":I
    goto :goto_a

    .line 524
    .end local v29    # "bReadAhead":Z
    .end local v38    # "nextPageNum":I
    .end local v46    # "priorPageNum":I
    .restart local v4    # "thumbPageNum":I
    .restart local v39    # "nextPageNum":I
    .restart local v44    # "pagesIndex":I
    .restart local v47    # "priorPageNum":I
    :cond_14
    const/4 v2, 0x1

    goto/16 :goto_7

    .line 541
    .restart local v43    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :catchall_1
    move-exception v2

    .line 542
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$17(Lcom/cerience/reader/pdf/CpdfRender;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 543
    throw v2
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_3

    .line 686
    .end local v4    # "thumbPageNum":I
    .end local v26    # "bDirectionForward":Z
    .end local v34    # "i":I
    .end local v36    # "newMaxPageNum":I
    .end local v37    # "newMinPageNum":I
    .end local v39    # "nextPageNum":I
    .end local v40    # "numPagesAhead":I
    .end local v41    # "numPagesBehind":I
    .end local v43    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v44    # "pagesIndex":I
    .end local v45    # "pagesToLoad":[I
    .end local v47    # "priorPageNum":I
    :catch_1
    move-exception v32

    .line 687
    .local v32, "e":Ljava/lang/OutOfMemoryError;
    :try_start_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0xe

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 688
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 689
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto/16 :goto_0

    .line 545
    .end local v32    # "e":Ljava/lang/OutOfMemoryError;
    .restart local v4    # "thumbPageNum":I
    .restart local v26    # "bDirectionForward":Z
    .restart local v34    # "i":I
    .restart local v36    # "newMaxPageNum":I
    .restart local v37    # "newMinPageNum":I
    .restart local v39    # "nextPageNum":I
    .restart local v40    # "numPagesAhead":I
    .restart local v41    # "numPagesBehind":I
    .restart local v43    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v44    # "pagesIndex":I
    .restart local v45    # "pagesToLoad":[I
    .restart local v47    # "priorPageNum":I
    :cond_15
    if-nez v43, :cond_16

    .line 548
    :try_start_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->access$18(Lcom/cerience/reader/pdf/CpdfRender;III)V

    .line 549
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v43

    .line 551
    :cond_16
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageWidth(I)I

    move-result v10

    .line 552
    .restart local v10    # "pageWidth":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageHeight(I)I

    move-result v11

    .restart local v11    # "pageHeight":I
    goto/16 :goto_8

    .line 572
    .end local v10    # "pageWidth":I
    .end local v11    # "pageHeight":I
    .end local v43    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_17
    move-object/from16 v0, v45

    array-length v2, v0

    move/from16 v0, v44

    if-ge v0, v2, :cond_0

    .line 573
    aget v13, v45, v44

    .line 577
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_22

    const/4 v2, 0x5

    :goto_b
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/CpdfRender$1;->setPriority(I)V

    .line 579
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 580
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageError(I)Z

    move-result v2

    if-nez v2, :cond_27

    .line 581
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    .line 583
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getTotalSize()I

    move-result v3

    sub-int v33, v2, v3

    .line 584
    .local v33, "free":I
    const/16 v27, 0x0

    .line 585
    .local v27, "bLoadObjs":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_23

    .line 586
    const/16 v27, 0x1

    .line 599
    :cond_18
    :goto_c
    if-eqz v27, :cond_20

    .line 600
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v7}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v7

    const v8, 0x30d40

    sub-int/2addr v7, v8

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->optimizeCache(II)Z

    move-result v28

    .line 601
    .local v28, "bOptimized":Z
    if-nez v28, :cond_19

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_1b

    .line 603
    :cond_19
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v2

    if-nez v2, :cond_25

    .line 605
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v13, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->access$18(Lcom/cerience/reader/pdf/CpdfRender;III)V

    .line 606
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x7

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 616
    :cond_1a
    :goto_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setScreenWidth(II)V

    .line 617
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$4(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setScreenHeight(II)V

    .line 619
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v2, :cond_1b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_1b

    if-eqz v25, :cond_1b

    .line 620
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageBlocks(I)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 621
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0xa

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 623
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v2, :cond_1b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_1b

    .line 625
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender;->access$25(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 630
    :cond_1b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v2, :cond_1e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_1e

    .line 631
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0xf

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 633
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->isBitmapCacheEnabled()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 634
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v2

    if-nez v2, :cond_1c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 636
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$26(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v18

    .line 637
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageWidth(I)I

    move-result v19

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageHeight(I)I

    move-result v20

    .line 638
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;

    move-result-object v21

    move/from16 v17, v13

    .line 636
    invoke-virtual/range {v16 .. v21}, Lcom/cerience/reader/render/PageBitmapObj;->adjustBitmapSize(IIIILcom/cerience/reader/render/ColorMode;)V

    .line 639
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/PageBitmapObj;->render(Ljava/util/Vector;)V

    .line 640
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/PageBitmapObj;->setFinished(Z)V

    .line 642
    :cond_1c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->isFinished()Z

    move-result v2

    if-eqz v2, :cond_1e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getPageNum()I

    move-result v2

    if-ne v13, v2, :cond_1e

    .line 643
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-lez v2, :cond_1e

    .line 645
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v16

    .line 646
    .local v16, "preview":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v16, :cond_1d

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/render/EncodedImage;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/ColorMode;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 647
    :cond_1d
    new-instance v16, Lcom/cerience/reader/render/EncodedImage;

    .end local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v17

    sget-object v18, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 648
    const/16 v19, 0x50

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getWidth()I

    move-result v20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getHeight()I

    move-result v21

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x0

    .line 647
    invoke-direct/range {v16 .. v24}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 649
    .restart local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/render/PageBitmapObj;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v3

    move-object/from16 v0, v16

    invoke-virtual {v2, v0, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPreviewImage(Lcom/cerience/reader/render/EncodedImage;Lcom/cerience/reader/render/ColorMode;I)V

    .line 656
    .end local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    :cond_1e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v2, :cond_20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->isBitmapCacheEnabled()Z

    move-result v2

    if-eqz v2, :cond_20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$14(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-lez v2, :cond_20

    .line 658
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v16

    .line 659
    .restart local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v16, :cond_1f

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/render/EncodedImage;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/ColorMode;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 660
    :cond_1f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v17

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$26(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v19

    .line 661
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageWidth(I)I

    move-result v20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageHeight(I)I

    move-result v21

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;

    move-result-object v22

    move/from16 v18, v13

    .line 660
    invoke-virtual/range {v17 .. v22}, Lcom/cerience/reader/render/PageBitmapObj;->adjustBitmapSize(IIIILcom/cerience/reader/render/ColorMode;)V

    .line 662
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/PageBitmapObj;->render(Ljava/util/Vector;)V

    .line 663
    new-instance v16, Lcom/cerience/reader/render/EncodedImage;

    .end local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v17

    sget-object v18, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 664
    const/16 v19, 0x50

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getWidth()I

    move-result v20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getHeight()I

    move-result v21

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x0

    .line 663
    invoke-direct/range {v16 .. v24}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 665
    .restart local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/render/PageBitmapObj;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v3

    move-object/from16 v0, v16

    invoke-virtual {v2, v0, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPreviewImage(Lcom/cerience/reader/render/EncodedImage;Lcom/cerience/reader/render/ColorMode;I)V

    .line 668
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-eq v13, v2, :cond_20

    .line 669
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0x10

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 677
    .end local v16    # "preview":Lcom/cerience/reader/render/EncodedImage;
    .end local v27    # "bLoadObjs":Z
    .end local v28    # "bOptimized":Z
    .end local v33    # "free":I
    :cond_20
    :goto_e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 678
    add-int/lit8 v44, v44, 0x1

    .line 682
    const/4 v2, 0x1

    move/from16 v0, v44

    if-gt v0, v2, :cond_21

    move-object/from16 v0, v45

    array-length v2, v0

    move/from16 v0, v44

    if-ne v0, v2, :cond_5

    .line 683
    :cond_21
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$23(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v4

    goto/16 :goto_6

    .line 577
    :cond_22
    const/4 v2, 0x1

    goto/16 :goto_b

    .line 587
    .restart local v27    # "bLoadObjs":Z
    .restart local v33    # "free":I
    :cond_23
    const v2, 0x7a120

    move/from16 v0, v33

    if-le v0, v2, :cond_24

    .line 588
    const/16 v27, 0x1

    .line 589
    goto/16 :goto_c

    .line 592
    :cond_24
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v2

    if-nez v2, :cond_18

    .line 593
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getNumPagesInCache()I

    move-result v42

    .line 594
    .local v42, "numPagesInCache":I
    add-int/lit8 v2, v44, 0x1

    move/from16 v0, v42

    if-lt v0, v2, :cond_18

    .line 595
    const/16 v27, 0x1

    goto/16 :goto_c

    .line 610
    .end local v42    # "numPagesInCache":I
    .restart local v28    # "bOptimized":Z
    :cond_25
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getScreenWidth(I)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    if-ne v2, v3, :cond_26

    .line 611
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getScreenHeight(I)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$4(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    if-eq v2, v3, :cond_1a

    .line 612
    :cond_26
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v16

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$4(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v17

    move v14, v5

    invoke-static/range {v12 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->access$24(Lcom/cerience/reader/pdf/CpdfRender;IIIII)Z

    .line 613
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v3, 0x9

    invoke-virtual {v2, v3, v13}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_8} :catch_3

    goto/16 :goto_d

    .line 690
    .end local v4    # "thumbPageNum":I
    .end local v26    # "bDirectionForward":Z
    .end local v27    # "bLoadObjs":Z
    .end local v28    # "bOptimized":Z
    .end local v33    # "free":I
    .end local v34    # "i":I
    .end local v36    # "newMaxPageNum":I
    .end local v37    # "newMinPageNum":I
    .end local v39    # "nextPageNum":I
    .end local v40    # "numPagesAhead":I
    .end local v41    # "numPagesBehind":I
    .end local v44    # "pagesIndex":I
    .end local v45    # "pagesToLoad":[I
    .end local v47    # "priorPageNum":I
    :catch_2
    move-exception v32

    .line 691
    .local v32, "e":Ljava/lang/Exception;
    :try_start_9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x5

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 692
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 693
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    goto/16 :goto_0

    .line 674
    .end local v32    # "e":Ljava/lang/Exception;
    .restart local v4    # "thumbPageNum":I
    .restart local v26    # "bDirectionForward":Z
    .restart local v34    # "i":I
    .restart local v36    # "newMaxPageNum":I
    .restart local v37    # "newMinPageNum":I
    .restart local v39    # "nextPageNum":I
    .restart local v40    # "numPagesAhead":I
    .restart local v41    # "numPagesBehind":I
    .restart local v44    # "pagesIndex":I
    .restart local v45    # "pagesToLoad":[I
    .restart local v47    # "priorPageNum":I
    :cond_27
    :try_start_a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v2

    if-ne v13, v2, :cond_20

    .line 675
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x5

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V
    :try_end_a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/lang/Error; {:try_start_a .. :try_end_a} :catch_3

    goto/16 :goto_e

    .line 694
    .end local v4    # "thumbPageNum":I
    .end local v26    # "bDirectionForward":Z
    .end local v34    # "i":I
    .end local v36    # "newMaxPageNum":I
    .end local v37    # "newMinPageNum":I
    .end local v39    # "nextPageNum":I
    .end local v40    # "numPagesAhead":I
    .end local v41    # "numPagesBehind":I
    .end local v44    # "pagesIndex":I
    .end local v45    # "pagesToLoad":[I
    .end local v47    # "priorPageNum":I
    :catch_3
    move-exception v32

    .line 695
    .local v32, "e":Ljava/lang/Error;
    :try_start_b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x5

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 696
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v2

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 697
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$1;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    goto/16 :goto_0
.end method
