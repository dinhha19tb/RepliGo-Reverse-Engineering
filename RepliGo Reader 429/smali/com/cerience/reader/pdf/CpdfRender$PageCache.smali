.class Lcom/cerience/reader/pdf/CpdfRender$PageCache;
.super Ljava/lang/Object;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/CpdfRender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PageCache"
.end annotation


# instance fields
.field private maxPageNum:I

.field private minPageNum:I

.field private pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field private totalSize:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 3
    .param p1, "pdfRenderA"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    const/4 v2, 0x0

    .line 1998
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1999
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 2000
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$0(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    .line 2001
    iput v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2002
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, v1, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/XRef;->getNumObjects()I

    move-result v1

    mul-int/lit8 v1, v1, 0x7

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2003
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v1}, Lcom/cerience/reader/pdf/CpdfRender;->access$0(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v1

    mul-int/lit16 v1, v1, 0x4b0

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2004
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$0(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .line 2005
    iput v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    .line 2006
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/CpdfRender$PageCache;Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;IIIIIII)Z
    .locals 1

    .prologue
    .line 2357
    invoke-direct/range {p0 .. p9}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->loadImage(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;IIIIIII)Z

    move-result v0

    return v0
.end method

.method private getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2300
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    .line 2301
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    new-instance v1, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;-><init>()V

    aput-object v1, v0, p1

    .line 2303
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    aget-object v0, v0, p1

    return-object v0
.end method

.method private loadImage(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;IIIIIII)Z
    .locals 26
    .param p1, "imageObj"    # Lcom/cerience/reader/render/ImageObj;
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p3, "pageNumA"    # I
    .param p4, "userDPI"    # I
    .param p5, "devDPI"    # I
    .param p6, "screenWidth"    # I
    .param p7, "screenHeight"    # I
    .param p8, "startPercent"    # I
    .param p9, "stopPercent"    # I

    .prologue
    .line 2359
    const/4 v9, 0x0

    .line 2360
    .local v9, "bLoadedImage":Z
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 2361
    .local v1, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v1, :cond_2

    .line 2363
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v15

    .line 2364
    .local v15, "encImgObjWidth":I
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v10

    .line 2367
    .local v10, "bitmapWidth":I
    if-lez v10, :cond_3

    int-to-float v2, v15

    int-to-float v3, v10

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 2368
    .local v13, "curScaleFactor":I
    :goto_0
    move/from16 v0, p5

    int-to-float v2, v0

    move/from16 v0, p4

    int-to-float v3, v0

    div-float v24, v2, v3

    .line 2370
    .local v24, "pageScale":F
    const/4 v6, 0x1

    .line 2371
    .local v6, "newScaleFactor":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bReadMode:Z

    if-eqz v2, :cond_4

    .line 2373
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2374
    .local v19, "maxScreenDim":I
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 2375
    .local v21, "minScreenDim":I
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 2376
    .local v17, "maxImageDim":I
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 2377
    .local v20, "minImageDim":I
    div-int v2, v17, v19

    div-int v3, v20, v21

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2381
    .end local v17    # "maxImageDim":I
    .end local v19    # "maxScreenDim":I
    .end local v20    # "minImageDim":I
    .end local v21    # "minScreenDim":I
    :goto_1
    const/16 v2, 0x8

    if-le v6, v2, :cond_5

    const/16 v6, 0x8

    .line 2385
    :cond_0
    :goto_2
    const v18, 0x2625a0

    .line 2386
    .local v18, "maxImageSize":I
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v3

    mul-int v22, v2, v3

    .line 2387
    .local v22, "numPixels":I
    move/from16 v0, v18

    int-to-float v2, v0

    move/from16 v0, v22

    int-to-float v3, v0

    div-float v25, v2, v3

    .line 2388
    .local v25, "pixelScaleFactor":F
    const/high16 v2, 0x3f800000    # 1.0f

    div-float v2, v2, v25

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v5, v2

    .line 2390
    .local v5, "minScaleFactor":I
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 2391
    if-le v13, v6, :cond_2

    .line 2392
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getSize()I

    move-result v23

    .line 2394
    .local v23, "oldSize":I
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getCmpImageWidth()I

    move-result v11

    .line 2397
    .local v11, "cmpImageWidth":I
    if-lez v11, :cond_6

    int-to-float v2, v15

    int-to-float v3, v11

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 2398
    .local v12, "curCmpScaleFactor":I
    :goto_3
    if-le v12, v6, :cond_1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getMinCmpImageScaleFactor()I

    move-result v2

    if-gt v12, v2, :cond_7

    .line 2399
    :cond_1
    if-le v13, v12, :cond_2

    .line 2401
    div-int v2, v6, v12

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/EncImageObj;->adjustBitmapSize(I)V

    .line 2402
    const/4 v9, 0x1

    .line 2425
    .end local v5    # "minScaleFactor":I
    .end local v6    # "newScaleFactor":I
    .end local v10    # "bitmapWidth":I
    .end local v11    # "cmpImageWidth":I
    .end local v12    # "curCmpScaleFactor":I
    .end local v13    # "curScaleFactor":I
    .end local v15    # "encImgObjWidth":I
    .end local v18    # "maxImageSize":I
    .end local v22    # "numPixels":I
    .end local v23    # "oldSize":I
    .end local v24    # "pageScale":F
    .end local v25    # "pixelScaleFactor":F
    :cond_2
    :goto_4
    return v9

    .line 2367
    .restart local v10    # "bitmapWidth":I
    .restart local v15    # "encImgObjWidth":I
    :cond_3
    const/16 v13, 0x64

    goto/16 :goto_0

    .line 2379
    .restart local v6    # "newScaleFactor":I
    .restart local v13    # "curScaleFactor":I
    .restart local v24    # "pageScale":F
    :cond_4
    int-to-float v2, v15

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v3, v3

    mul-float v3, v3, v24

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v6, v2

    goto :goto_1

    .line 2382
    :cond_5
    const/4 v2, 0x1

    if-ge v6, v2, :cond_0

    const/4 v6, 0x1

    goto :goto_2

    .line 2397
    .restart local v5    # "minScaleFactor":I
    .restart local v11    # "cmpImageWidth":I
    .restart local v18    # "maxImageSize":I
    .restart local v22    # "numPixels":I
    .restart local v23    # "oldSize":I
    .restart local v25    # "pixelScaleFactor":F
    :cond_6
    const/16 v12, 0x64

    goto :goto_3

    .line 2407
    .restart local v12    # "curCmpScaleFactor":I
    :cond_7
    :try_start_0
    iget-object v2, v1, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_2

    .line 2408
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v2, Lcom/cerience/reader/render/XYRect;->height:I

    move-object/from16 v2, p2

    move/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v1 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v14

    .line 2409
    .local v14, "encImg":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v14, :cond_8

    .line 2410
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2, v14}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 2412
    invoke-virtual {v14}, Lcom/cerience/reader/render/EncodedImage;->getSize()I

    move-result v16

    .line 2413
    .local v16, "encImgSize":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    sub-int v3, v16, v23

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2414
    const/4 v9, 0x1

    .line 2415
    goto :goto_4

    .end local v16    # "encImgSize":I
    :cond_8
    invoke-interface/range {p2 .. p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 2417
    move-object/from16 v0, p1

    iget-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    or-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    move-object/from16 v0, p1

    iput-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 2420
    .end local v14    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_0
    move-exception v2

    goto :goto_4
.end method


# virtual methods
.method addToCache(Lcom/cerience/reader/render/ImageObj;IZLcom/cerience/reader/render/PDFObserver;)V
    .locals 22
    .param p1, "imageObj"    # Lcom/cerience/reader/render/ImageObj;
    .param p2, "pageNumA"    # I
    .param p3, "bIsFocusPageNum"    # Z
    .param p4, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2309
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v17

    .line 2310
    .local v17, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$1(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Ljava/util/Vector;

    move-result-object v3

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2311
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 2312
    .local v2, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v2, :cond_2

    .line 2313
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getEncodedImage()Lcom/cerience/reader/render/EncodedImage;

    move-result-object v10

    .line 2314
    .local v10, "encImg":Lcom/cerience/reader/render/EncodedImage;
    if-nez v10, :cond_2

    .line 2316
    const/4 v7, 0x1

    .line 2317
    .local v7, "maxScaleFactor":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    move-result-object v3

    iget-boolean v3, v3, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    if-eqz v3, :cond_3

    .line 2319
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$4(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 2320
    .local v13, "maxScreenDim":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$4(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 2321
    .local v15, "minScreenDim":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 2322
    .local v11, "maxImageDim":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 2323
    .local v14, "minImageDim":I
    div-int v3, v11, v13

    div-int v4, v14, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 2330
    .end local v11    # "maxImageDim":I
    .end local v13    # "maxScreenDim":I
    .end local v14    # "minImageDim":I
    .end local v15    # "minScreenDim":I
    :goto_0
    const/16 v3, 0x8

    if-le v7, v3, :cond_4

    const/16 v7, 0x8

    .line 2334
    :cond_0
    :goto_1
    const v12, 0x2625a0

    .line 2335
    .local v12, "maxImageSize":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v4

    mul-int v16, v3, v4

    .line 2336
    .local v16, "numPixels":I
    int-to-float v3, v12

    move/from16 v0, v16

    int-to-float v4, v0

    div-float v20, v3, v4

    .line 2337
    .local v20, "pixelScaleFactor":F
    const/high16 v3, 0x3f800000    # 1.0f

    div-float v3, v3, v20

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v6, v3

    .line 2339
    .local v6, "minScaleFactor":I
    if-ge v7, v6, :cond_1

    .line 2340
    move v7, v6

    .line 2343
    :cond_1
    :try_start_0
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v3, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v3, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v3, p4

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v10

    .line 2344
    if-eqz v10, :cond_5

    .line 2345
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3, v10}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2353
    .end local v6    # "minScaleFactor":I
    .end local v7    # "maxScaleFactor":I
    .end local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v12    # "maxImageSize":I
    .end local v16    # "numPixels":I
    .end local v20    # "pixelScaleFactor":F
    :cond_2
    :goto_2
    return-void

    .line 2325
    .restart local v7    # "maxScaleFactor":I
    .restart local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x64

    const/16 v4, 0x64

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2326
    .local v19, "pageWidth":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$3(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    int-to-float v3, v3

    move/from16 v0, v19

    int-to-float v4, v0

    div-float v18, v3, v4

    .line 2327
    .local v18, "pageScale":F
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v3, v3

    mul-float v3, v3, v18

    float-to-int v3, v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v21

    .line 2328
    .local v21, "scaledWidth":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v3

    div-int v7, v3, v21

    goto :goto_0

    .line 2331
    .end local v18    # "pageScale":F
    .end local v19    # "pageWidth":I
    .end local v21    # "scaledWidth":I
    :cond_4
    const/4 v3, 0x1

    if-ge v7, v3, :cond_0

    const/4 v7, 0x1

    goto :goto_1

    .line 2346
    .restart local v6    # "minScaleFactor":I
    .restart local v12    # "maxImageSize":I
    .restart local v16    # "numPixels":I
    .restart local v20    # "pixelScaleFactor":F
    :cond_5
    :try_start_1
    invoke-interface/range {p4 .. p4}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-nez v3, :cond_2

    .line 2347
    move-object/from16 v0, p1

    iget-byte v3, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    or-int/lit8 v3, v3, 0x1

    int-to-byte v3, v3

    move-object/from16 v0, p1

    iput-byte v3, v0, Lcom/cerience/reader/render/ImageObj;->flags:B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 2349
    :catch_0
    move-exception v3

    goto :goto_2
.end method

.method clearBlocker(I)V
    .locals 3
    .param p1, "pageNum"    # I

    .prologue
    .line 2291
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2292
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->blocker:Lcom/cerience/reader/blocker/Blocker;

    .line 2293
    .local v1, "tempBlocker":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v1, :cond_0

    .line 2294
    invoke-virtual {v1}, Lcom/cerience/reader/blocker/Blocker;->recycleObjs()V

    .line 2295
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->blocker:Lcom/cerience/reader/blocker/Blocker;

    .line 2297
    :cond_0
    return-void
.end method

.method public clearImageObjs(I)V
    .locals 4
    .param p1, "pageNumA"    # I

    .prologue
    .line 2233
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getImageObjs(I)Ljava/util/Vector;

    move-result-object v2

    .line 2234
    .local v2, "imageObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/ImageObj;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2238
    invoke-virtual {v2}, Ljava/util/Vector;->removeAllElements()V

    .line 2239
    return-void

    .line 2235
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/ImageObj;

    .line 2236
    .local v1, "imageObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual {v1}, Lcom/cerience/reader/render/ImageObj;->clearBitmaps()V

    goto :goto_0
.end method

.method clearObjs(I)V
    .locals 3
    .param p1, "pageNum"    # I

    .prologue
    .line 2173
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2174
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getRenderOutputDev()Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v1

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objs:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->recycleObjs(Ljava/util/Vector;)V

    .line 2175
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objsSize:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2176
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objs:Ljava/util/Vector;

    .line 2177
    const/4 v1, 0x0

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objsSize:I

    .line 2178
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$1(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    .line 2179
    return-void
.end method

.method clearPage(I)V
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 2144
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2145
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    if-eqz v0, :cond_0

    .line 2146
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearObjs(I)V

    .line 2147
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearImageObjs(I)V

    .line 2148
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearBlocker(I)V

    .line 2149
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPreviewImage(I)V

    .line 2152
    :cond_0
    return-void
.end method

.method clearPages()V
    .locals 3

    .prologue
    .line 2045
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le v0, v2, :cond_0

    .line 2052
    return-void

    .line 2046
    :cond_0
    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v1

    .line 2047
    .local v1, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    if-eqz v1, :cond_1

    .line 2049
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPage(I)V

    .line 2045
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public clearPreviewImage(I)V
    .locals 4
    .param p1, "pageNumA"    # I

    .prologue
    const/4 v3, 0x0

    .line 2259
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v0

    .line 2260
    .local v0, "preview":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v0, :cond_0

    .line 2261
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getSize()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2262
    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->clearBitmap()V

    .line 2264
    :cond_0
    invoke-virtual {p0, v3, v3, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPreviewImage(Lcom/cerience/reader/render/EncodedImage;Lcom/cerience/reader/render/ColorMode;I)V

    .line 2265
    return-void
.end method

.method clearPreviewImages()V
    .locals 3

    .prologue
    .line 2056
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le v0, v2, :cond_0

    .line 2063
    return-void

    .line 2057
    :cond_0
    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v1

    .line 2058
    .local v1, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    if-eqz v1, :cond_1

    .line 2060
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPreviewImage(I)V

    .line 2056
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method getBlocker(I)Lcom/cerience/reader/blocker/Blocker;
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2281
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2282
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->blocker:Lcom/cerience/reader/blocker/Blocker;

    return-object v1
.end method

.method getDefCTM(I)[F
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2268
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2269
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$13(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)[F

    move-result-object v1

    return-object v1
.end method

.method public getDrawWithBitmap(I)Z
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 2198
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2199
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$5(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z

    move-result v1

    return v1
.end method

.method public getImageObjs(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNumA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/ImageObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2208
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2209
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$1(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Ljava/util/Vector;

    move-result-object v1

    return-object v1
.end method

.method getNumPagesInCache()I
    .locals 4

    .prologue
    .line 2031
    const/4 v1, 0x0

    .line 2032
    .local v1, "numPages":I
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .local v0, "i":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le v0, v3, :cond_0

    .line 2040
    return v1

    .line 2033
    :cond_0
    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v2

    .line 2034
    .local v2, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    if-eqz v2, :cond_1

    .line 2035
    iget v3, v2, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objsSize:I

    if-eqz v3, :cond_1

    .line 2036
    add-int/lit8 v1, v1, 0x1

    .line 2032
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method getObjs(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2155
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2156
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objs:Ljava/util/Vector;

    return-object v1
.end method

.method getPageBlank(I)Z
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2182
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2183
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$2(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z

    move-result v1

    return v1
.end method

.method getPageError(I)Z
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2187
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2188
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$3(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z

    move-result v1

    return v1
.end method

.method getPageHeight(I)I
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2139
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2140
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->height:I

    return v1
.end method

.method getPageWidth(I)I
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2134
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2135
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iget v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->width:I

    return v1
.end method

.method public getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 2242
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2243
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$11(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v1

    return-object v1
.end method

.method public getScreenHeight(I)I
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 2218
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2219
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$8(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)I

    move-result v1

    return v1
.end method

.method public getScreenWidth(I)I
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 2213
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2214
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$7(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)I

    move-result v1

    return v1
.end method

.method getTotalSize()I
    .locals 8

    .prologue
    .line 2009
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v7, v7, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v6

    .line 2010
    .local v6, "xref":Lcom/cerience/reader/pdf/XRef;
    iget v5, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2011
    .local v5, "size":I
    invoke-virtual {v6}, Lcom/cerience/reader/pdf/XRef;->getObjCache()Ljava/util/Hashtable;

    move-result-object v3

    .line 2012
    .local v3, "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    invoke-virtual {v3}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_1

    .line 2026
    return v5

    .line 2013
    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    .line 2014
    .local v4, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    .line 2015
    .local v2, "obj":Ljava/lang/Object;
    if-eqz v2, :cond_0

    .line 2016
    instance-of v7, v2, Lcom/cerience/reader/pdf/GfxFont;

    if-eqz v7, :cond_2

    .line 2019
    add-int/lit16 v5, v5, 0x2800

    .line 2020
    goto :goto_0

    :cond_2
    instance-of v7, v2, Lcom/cerience/reader/fofi/FoFiBase;

    if-eqz v7, :cond_0

    move-object v1, v2

    .line 2021
    check-cast v1, Lcom/cerience/reader/fofi/FoFiBase;

    .line 2022
    .local v1, "ff":Lcom/cerience/reader/fofi/FoFiBase;
    invoke-virtual {v1}, Lcom/cerience/reader/fofi/FoFiBase;->getSize()I

    move-result v7

    add-int/2addr v5, v7

    goto :goto_0
.end method

.method isPageCached(I)Z
    .locals 3
    .param p1, "pageNum"    # I

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2066
    if-lt p1, v0, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    array-length v2, v2

    if-gt p1, v2, :cond_1

    .line 2067
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    aget-object v2, v2, p1

    if-eqz v2, :cond_1

    .line 2068
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2070
    :goto_0
    return v0

    :cond_0
    move v0, v1

    .line 2068
    goto :goto_0

    :cond_1
    move v0, v1

    .line 2070
    goto :goto_0
.end method

.method optimizeCache(III)V
    .locals 3
    .param p1, "focusPageNumA"    # I
    .param p2, "minPageNumA"    # I
    .param p3, "maxPageNumA"    # I

    .prologue
    .line 2074
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le v0, v2, :cond_0

    .line 2089
    iput p2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .line 2090
    iput p3, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    .line 2091
    return-void

    .line 2075
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$1(Lcom/cerience/reader/pdf/CpdfRender;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2074
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2076
    :cond_2
    if-lt v0, p2, :cond_3

    if-le v0, p3, :cond_4

    .line 2078
    :cond_3
    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v1

    .line 2079
    .local v1, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    if-eqz v1, :cond_1

    .line 2081
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPage(I)V

    goto :goto_1

    .line 2083
    .end local v1    # "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    :cond_4
    if-eq v0, p1, :cond_1

    .line 2086
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearBlocker(I)V

    goto :goto_1
.end method

.method optimizeCache(II)Z
    .locals 10
    .param p1, "focusPageNumA"    # I
    .param p2, "maxSizeA"    # I

    .prologue
    const/4 v8, 0x1

    .line 2095
    const/4 v0, 0x0

    .line 2096
    .local v0, "bDone":Z
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getTotalSize()I

    move-result v7

    .line 2097
    .local v7, "totalSize":I
    :cond_0
    :goto_0
    if-le v7, p2, :cond_1

    if-eqz v0, :cond_2

    .line 2130
    :cond_1
    if-gt v7, p2, :cond_9

    :goto_1
    return v8

    .line 2098
    :cond_2
    const/4 v0, 0x1

    .line 2100
    const/4 v5, 0x0

    .line 2101
    .local v5, "maxDistance":I
    const/4 v6, 0x0

    .line 2102
    .local v6, "pageToClear":I
    move v2, p1

    .line 2103
    .local v2, "firstPageWithObjs":I
    move v4, p1

    .line 2104
    .local v4, "lastPageWithObjs":I
    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .local v3, "i":I
    :goto_2
    iget v9, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le v3, v9, :cond_3

    .line 2121
    iput v2, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .line 2122
    iput v4, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    .line 2123
    if-eqz v6, :cond_0

    .line 2125
    invoke-virtual {p0, v6}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPage(I)V

    .line 2126
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getTotalSize()I

    move-result v7

    .line 2127
    const/4 v0, 0x0

    goto :goto_0

    .line 2105
    :cond_3
    iget-object v9, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v9, v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$1(Lcom/cerience/reader/pdf/CpdfRender;I)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 2104
    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2106
    :cond_5
    iget-object v9, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    aget-object v9, v9, v3

    if-eqz v9, :cond_4

    .line 2107
    iget-object v9, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->pageCacheInfoArray:[Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    aget-object v9, v9, v3

    iget v9, v9, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objsSize:I

    if-lez v9, :cond_4

    .line 2109
    sub-int v9, v3, p1

    if-ltz v9, :cond_7

    sub-int v1, v3, p1

    .line 2110
    .local v1, "distance":I
    :goto_4
    if-le v1, v5, :cond_6

    .line 2111
    move v5, v1

    .line 2112
    move v6, v3

    .line 2114
    :cond_6
    move v4, v3

    .line 2115
    if-ge v3, v2, :cond_4

    .line 2116
    move v2, v3

    goto :goto_3

    .line 2109
    .end local v1    # "distance":I
    :cond_7
    sub-int v9, p1, v3

    if-ne v9, v8, :cond_8

    move v1, v8

    goto :goto_4

    :cond_8
    sub-int v9, p1, v3

    mul-int/lit8 v1, v9, 0x3

    goto :goto_4

    .line 2130
    .end local v2    # "firstPageWithObjs":I
    .end local v3    # "i":I
    .end local v4    # "lastPageWithObjs":I
    .end local v5    # "maxDistance":I
    .end local v6    # "pageToClear":I
    :cond_9
    const/4 v8, 0x0

    goto :goto_1
.end method

.method setBlocker(Lcom/cerience/reader/blocker/Blocker;I)V
    .locals 1
    .param p1, "blockerA"    # Lcom/cerience/reader/blocker/Blocker;
    .param p2, "pageNum"    # I

    .prologue
    .line 2286
    invoke-direct {p0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2287
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iput-object p1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->blocker:Lcom/cerience/reader/blocker/Blocker;

    .line 2288
    return-void
.end method

.method setDefCTM([FI)V
    .locals 4
    .param p1, "defCTMA"    # [F
    .param p2, "pageNum"    # I

    .prologue
    .line 2273
    invoke-direct {p0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v2

    .line 2274
    .local v2, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v2}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$13(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)[F

    move-result-object v0

    .line 2275
    .local v0, "ctm":[F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v3, 0x6

    if-lt v1, v3, :cond_0

    .line 2278
    return-void

    .line 2276
    :cond_0
    aget v3, p1, v1

    aput v3, v0, v1

    .line 2275
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public setDrawWithBitmap(I)V
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 2203
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2204
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$6(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V

    .line 2205
    return-void
.end method

.method setObjs(Ljava/util/Vector;IIII)V
    .locals 2
    .param p2, "objsSizeA"    # I
    .param p3, "widthA"    # I
    .param p4, "heightA"    # I
    .param p5, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;IIII)V"
        }
    .end annotation

    .prologue
    .line 2160
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-direct {p0, p5}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2161
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    iput-object p1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objs:Ljava/util/Vector;

    .line 2162
    iput p2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->objsSize:I

    .line 2163
    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    .line 2164
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$0(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V

    .line 2165
    :cond_0
    iput p3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->width:I

    .line 2166
    iput p4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->height:I

    .line 2167
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    add-int/2addr v1, p2

    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2168
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    if-ge p5, v1, :cond_1

    iput p5, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->minPageNum:I

    .line 2169
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    if-le p5, v1, :cond_2

    iput p5, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->maxPageNum:I

    .line 2170
    :cond_2
    return-void
.end method

.method setPageError(I)V
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 2192
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearObjs(I)V

    .line 2193
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2194
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$4(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V

    .line 2195
    return-void
.end method

.method public setPreviewImage(Lcom/cerience/reader/render/EncodedImage;Lcom/cerience/reader/render/ColorMode;I)V
    .locals 3
    .param p1, "previewA"    # Lcom/cerience/reader/render/EncodedImage;
    .param p2, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;
    .param p3, "pageNumA"    # I

    .prologue
    .line 2247
    invoke-direct {p0, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2248
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$11(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2249
    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$11(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/render/EncodedImage;->clearBitmap()V

    .line 2251
    :cond_0
    invoke-static {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$12(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Lcom/cerience/reader/render/EncodedImage;)V

    .line 2252
    if-eqz p1, :cond_1

    .line 2253
    invoke-virtual {p1, p2}, Lcom/cerience/reader/render/EncodedImage;->setColorMode(Lcom/cerience/reader/render/ColorMode;)V

    .line 2254
    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    invoke-virtual {p1}, Lcom/cerience/reader/render/EncodedImage;->getSize()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->totalSize:I

    .line 2256
    :cond_1
    return-void
.end method

.method public setScreenHeight(II)V
    .locals 1
    .param p1, "screenHeightA"    # I
    .param p2, "pageNumA"    # I

    .prologue
    .line 2228
    invoke-direct {p0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2229
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$10(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;I)V

    .line 2230
    return-void
.end method

.method public setScreenWidth(II)V
    .locals 1
    .param p1, "screenWidthA"    # I
    .param p2, "pageNumA"    # I

    .prologue
    .line 2223
    invoke-direct {p0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageCacheInfo(I)Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;

    move-result-object v0

    .line 2224
    .local v0, "pageCacheInfo":Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
    invoke-static {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->access$9(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;I)V

    .line 2225
    return-void
.end method
