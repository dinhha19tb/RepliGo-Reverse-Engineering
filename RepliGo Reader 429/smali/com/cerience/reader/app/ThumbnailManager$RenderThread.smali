.class Lcom/cerience/reader/app/ThumbnailManager$RenderThread;
.super Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;
.source "ThumbnailManager.java"

# interfaces
.implements Lcom/cerience/reader/render/PDFObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RenderThread"
.end annotation


# static fields
.field private static final USER_DPI:I = 0x12c


# instance fields
.field private loading:Z

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;

.field private thumbSize:I

.field private watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V
    .locals 1
    .param p2, "activity"    # Landroid/app/Activity;

    .prologue
    .line 258
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    .line 259
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V

    .line 260
    invoke-static {p2}, Lcom/cerience/reader/app/Utils;->getThumbSize(Landroid/app/Activity;)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->thumbSize:I

    .line 261
    return-void
.end method


# virtual methods
.method protected cancelProcess()V
    .locals 2

    .prologue
    .line 265
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->setLoadPageCancelled(I)V

    .line 268
    :cond_0
    return-void
.end method

.method public pdfCancelled()Z
    .locals 1

    .prologue
    .line 388
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->updateCurTime()V

    .line 389
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->hasError()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public pdfUpdate(II)V
    .locals 2
    .param p1, "status"    # I
    .param p2, "progressOrError"    # I

    .prologue
    const/16 v1, 0xf

    .line 394
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->updateCurTime()V

    .line 395
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 396
    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 397
    if-eq p1, v1, :cond_0

    .line 398
    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    .line 399
    const/16 v0, 0xe

    if-ne p1, v0, :cond_2

    .line 400
    :cond_0
    monitor-enter p0

    .line 401
    if-eq p1, v1, :cond_1

    .line 402
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->setStatus(I)V

    .line 404
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->loading:Z

    .line 405
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 400
    monitor-exit p0

    .line 408
    :cond_2
    return-void

    .line 400
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected process()V
    .locals 26

    .prologue
    .line 277
    :try_start_0
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v5}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 280
    :goto_0
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    if-eqz v5, :cond_8

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 281
    new-instance v5, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {v5, v6}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;-><init>(Lcom/cerience/reader/app/ThumbnailManager;)V

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    .line 282
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-static {v5}, Lcom/cerience/reader/app/ThumbnailManager;->access$0(Lcom/cerience/reader/app/ThumbnailManager;)Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v6, v6, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->get(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 283
    .local v13, "bitmap":Landroid/graphics/Bitmap;
    if-nez v13, :cond_5

    .line 286
    :try_start_1
    monitor-enter p0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 287
    :try_start_2
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 288
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->loading:Z

    .line 289
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    move-object/from16 v0, p0

    invoke-virtual {v5, v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->start(Lcom/cerience/reader/app/ThumbnailManager$RenderThread;)V

    .line 291
    new-instance v2, Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v8}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/CpdfRender;-><init>(IIIIZLcom/cerience/reader/render/ColorMode;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 292
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v6, v6, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v5, v6, v7, v0}, Lcom/cerience/reader/pdf/CpdfRender;->loadFile(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/render/PDFObserver;)V

    .line 293
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x1

    const/16 v4, 0x12c

    const/16 v5, 0x12c

    const/16 v6, 0x12c

    const/16 v7, 0x12c

    .line 294
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->thumbSize:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->thumbSize:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 293
    invoke-virtual/range {v2 .. v11}, Lcom/cerience/reader/pdf/CpdfRender;->loadPdfPage(IIIIIIIZZ)V

    .line 295
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->loading:Z

    if-eqz v5, :cond_0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-nez v5, :cond_9

    .line 298
    :cond_0
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->cancel()V

    .line 286
    :cond_1
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 302
    :try_start_3
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 304
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v6, 0x1

    const/16 v7, 0x12c

    const/16 v9, 0x12c

    invoke-virtual {v5, v6, v7, v9}, Lcom/cerience/reader/pdf/CpdfRender;->getPageDimensions(III)Lcom/cerience/reader/render/XYDimension;

    move-result-object v19

    .line 305
    .local v19, "pageDims":Lcom/cerience/reader/render/XYDimension;
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->thumbSize:I

    mul-int/lit16 v6, v6, 0x12c

    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/render/XYDimension;->width:I

    div-int/2addr v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->thumbSize:I

    mul-int/lit16 v7, v7, 0x12c

    move-object/from16 v0, v19

    iget v9, v0, Lcom/cerience/reader/render/XYDimension;->height:I

    div-int/2addr v7, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 306
    .local v3, "scaleNum":I
    const/16 v4, 0x12c

    .line 307
    .local v4, "scaleDenom":I
    move-object/from16 v0, v19

    iget v5, v0, Lcom/cerience/reader/render/XYDimension;->width:I

    mul-int/2addr v5, v3

    div-int v24, v5, v4

    .line 308
    .local v24, "width":I
    move-object/from16 v0, v19

    iget v5, v0, Lcom/cerience/reader/render/XYDimension;->height:I

    mul-int/2addr v5, v3

    div-int v16, v5, v4

    .line 311
    .local v16, "height":I
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v24

    move/from16 v1, v16

    invoke-static {v0, v1, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 312
    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v13}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 313
    .local v15, "canvas":Landroid/graphics/Canvas;
    new-instance v20, Landroid/graphics/Paint;

    invoke-direct/range {v20 .. v20}, Landroid/graphics/Paint;-><init>()V

    .line 314
    .local v20, "paint":Landroid/graphics/Paint;
    const/4 v5, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 315
    const/4 v5, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 318
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v8

    .line 319
    .local v8, "colorMode":Lcom/cerience/reader/render/ColorMode;
    iget v5, v8, Lcom/cerience/reader/render/ColorMode;->backColor:I

    invoke-virtual {v15, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 322
    new-instance v2, Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, v20

    invoke-direct {v2, v15, v0, v13}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 323
    .local v2, "renderComps":Lcom/cerience/reader/render/RenderComps;
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 324
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x2710

    const/16 v25, 0x2710

    move/from16 v0, v25

    invoke-direct {v7, v9, v10, v11, v0}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 323
    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 325
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->getObjs(I)Ljava/util/Vector;

    move-result-object v18

    .line 326
    .local v18, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 327
    if-eqz v18, :cond_2

    .line 329
    invoke-virtual/range {v18 .. v18}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_b

    .line 334
    :cond_2
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getRenderObjs(I)Ljava/util/Vector;

    move-result-object v12

    .line 335
    .local v12, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v12}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result v6

    if-nez v6, :cond_e

    .line 345
    .end local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v3    # "scaleNum":I
    .end local v4    # "scaleDenom":I
    .end local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    .end local v12    # "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v15    # "canvas":Landroid/graphics/Canvas;
    .end local v16    # "height":I
    .end local v18    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "pageDims":Lcom/cerience/reader/render/XYDimension;
    .end local v20    # "paint":Landroid/graphics/Paint;
    .end local v24    # "width":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-nez v5, :cond_4

    if-eqz v13, :cond_4

    .line 347
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 348
    const/4 v13, 0x0

    .line 350
    :cond_4
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v5, :cond_5

    .line 351
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->close()V

    .line 352
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 356
    :cond_5
    :goto_4
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isCanceled()Z

    move-result v5

    if-nez v5, :cond_8

    .line 358
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-static {v5}, Lcom/cerience/reader/app/ThumbnailManager;->access$0(Lcom/cerience/reader/app/ThumbnailManager;)Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v6, v6, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5, v6, v13}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->put(Lcom/cerience/reader/app/FileItem;Landroid/graphics/Bitmap;)V

    .line 360
    if-eqz v13, :cond_7

    .line 361
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v5, v5, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v17

    .line 362
    .local v17, "key":Ljava/lang/String;
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v6

    monitor-enter v6

    .line 363
    :try_start_4
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v5

    move-object/from16 v0, v17

    invoke-virtual {v5, v0}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_6

    .line 364
    invoke-static {}, Lcom/cerience/reader/app/ThumbnailManager;->access$1()Landroid/support/v4/util/LruCache;

    move-result-object v5

    move-object/from16 v0, v17

    invoke-virtual {v5, v0, v13}, Landroid/support/v4/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    :cond_6
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 368
    .end local v17    # "key":Ljava/lang/String;
    :cond_7
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v5, v5, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    if-eqz v5, :cond_8

    .line 369
    move-object v14, v13

    .line 370
    .local v14, "bmp":Landroid/graphics/Bitmap;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    move-object/from16 v21, v0

    .line 371
    .local v21, "request":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->activity:Landroid/app/Activity;

    new-instance v6, Lcom/cerience/reader/app/ThumbnailManager$RenderThread$1;

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-direct {v6, v0, v1, v14}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread$1;-><init>(Lcom/cerience/reader/app/ThumbnailManager$RenderThread;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 379
    .end local v13    # "bitmap":Landroid/graphics/Bitmap;
    .end local v14    # "bmp":Landroid/graphics/Bitmap;
    .end local v21    # "request":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    :cond_8
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    .line 380
    return-void

    .line 296
    .restart local v13    # "bitmap":Landroid/graphics/Bitmap;
    :cond_9
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->wait()V

    goto/16 :goto_1

    .line 286
    :catchall_0
    move-exception v5

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v5
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 340
    :catch_0
    move-exception v23

    .line 341
    .local v23, "t":Ljava/lang/Throwable;
    :try_start_7
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->setStatus(I)V

    .line 342
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->cancel()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 345
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v5

    if-nez v5, :cond_a

    if-eqz v13, :cond_a

    .line 347
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 348
    const/4 v13, 0x0

    .line 350
    :cond_a
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v5, :cond_5

    .line 351
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->close()V

    .line 352
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    goto/16 :goto_4

    .line 329
    .end local v23    # "t":Ljava/lang/Throwable;
    .restart local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v3    # "scaleNum":I
    .restart local v4    # "scaleDenom":I
    .restart local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    .restart local v15    # "canvas":Landroid/graphics/Canvas;
    .restart local v16    # "height":I
    .restart local v18    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v19    # "pageDims":Lcom/cerience/reader/render/XYDimension;
    .restart local v20    # "paint":Landroid/graphics/Paint;
    .restart local v24    # "width":I
    :cond_b
    :try_start_8
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Lcom/cerience/reader/render/RenderObj;

    .line 330
    .local v22, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_2

    .line 344
    .end local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v3    # "scaleNum":I
    .end local v4    # "scaleDenom":I
    .end local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    .end local v15    # "canvas":Landroid/graphics/Canvas;
    .end local v16    # "height":I
    .end local v18    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "pageDims":Lcom/cerience/reader/render/XYDimension;
    .end local v20    # "paint":Landroid/graphics/Paint;
    .end local v22    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v24    # "width":I
    :catchall_1
    move-exception v5

    .line 345
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    invoke-virtual {v6}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->isValid()Z

    move-result v6

    if-nez v6, :cond_c

    if-eqz v13, :cond_c

    .line 347
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 348
    const/4 v13, 0x0

    .line 350
    :cond_c
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v6, :cond_d

    .line 351
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/CpdfRender;->close()V

    .line 352
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-object v6, v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 354
    :cond_d
    throw v5

    .line 335
    .restart local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v3    # "scaleNum":I
    .restart local v4    # "scaleDenom":I
    .restart local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    .restart local v12    # "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v15    # "canvas":Landroid/graphics/Canvas;
    .restart local v16    # "height":I
    .restart local v18    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v19    # "pageDims":Lcom/cerience/reader/render/XYDimension;
    .restart local v20    # "paint":Landroid/graphics/Paint;
    .restart local v24    # "width":I
    :cond_e
    :try_start_9
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Lcom/cerience/reader/render/RenderObj;

    .line 336
    .restart local v22    # "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto/16 :goto_3

    .line 362
    .end local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v3    # "scaleNum":I
    .end local v4    # "scaleDenom":I
    .end local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    .end local v12    # "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v15    # "canvas":Landroid/graphics/Canvas;
    .end local v16    # "height":I
    .end local v18    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "pageDims":Lcom/cerience/reader/render/XYDimension;
    .end local v20    # "paint":Landroid/graphics/Paint;
    .end local v22    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v24    # "width":I
    .restart local v17    # "key":Ljava/lang/String;
    :catchall_2
    move-exception v5

    :try_start_a
    monitor-exit v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    throw v5

    .line 278
    .end local v13    # "bitmap":Landroid/graphics/Bitmap;
    .end local v17    # "key":Ljava/lang/String;
    :catch_1
    move-exception v5

    goto/16 :goto_0
.end method

.method protected stopProcess()V
    .locals 1

    .prologue
    .line 272
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 273
    return-void
.end method
