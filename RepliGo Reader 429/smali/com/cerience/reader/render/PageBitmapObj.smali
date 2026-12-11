.class public Lcom/cerience/reader/render/PageBitmapObj;
.super Ljava/lang/Object;
.source "PageBitmapObj.java"


# instance fields
.field private colorMode:Lcom/cerience/reader/render/ColorMode;

.field private finished:Z

.field private height:I

.field private pageNum:I

.field private renderComps:Lcom/cerience/reader/render/RenderComps;

.field private scale:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v0}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 41
    return-void
.end method

.method public static calculateScaling(III)[I
    .locals 9
    .param p0, "pageWidthA"    # I
    .param p1, "pageHeightA"    # I
    .param p2, "maxImageSizeA"    # I

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 86
    const/4 v2, 0x3

    new-array v0, v2, [I

    .line 87
    .local v0, "scaling":[I
    div-int/lit8 v2, p0, 0x64

    div-int/lit8 v3, p1, 0x64

    mul-int v1, v2, v3

    .line 88
    .local v1, "size":I
    const/16 v2, 0xc8

    int-to-double v3, p2

    int-to-double v5, v1

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    const-wide v5, 0x4072c00000000000L    # 300.0

    mul-double/2addr v3, v5

    double-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v0, v7

    .line 89
    aget v2, v0, v7

    mul-int/2addr v2, p0

    div-int/lit16 v2, v2, 0x7530

    aput v2, v0, v8

    .line 90
    const/4 v2, 0x2

    aget v3, v0, v7

    mul-int/2addr v3, p1

    div-int/lit16 v3, v3, 0x7530

    aput v3, v0, v2

    .line 91
    return-object v0
.end method


# virtual methods
.method public adjustBitmapSize(IIIILcom/cerience/reader/render/ColorMode;)V
    .locals 15
    .param p1, "pageNumA"    # I
    .param p2, "maxPageBitmapSize"    # I
    .param p3, "pageWidthA"    # I
    .param p4, "pageHeightA"    # I
    .param p5, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    .line 48
    move/from16 v0, p1

    iput v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->pageNum:I

    .line 49
    const/4 v2, 0x1

    .line 50
    .local v2, "bRetry":Z
    const/4 v8, 0x0

    .line 51
    .local v8, "retryCount":I
    move/from16 v4, p2

    .line 52
    .local v4, "maxImageSize":I
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    const/4 v12, 0x5

    if-lt v8, v12, :cond_2

    .line 81
    :cond_1
    move-object/from16 v0, p5

    iput-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 82
    invoke-virtual {p0}, Lcom/cerience/reader/render/PageBitmapObj;->clearPageBitmap()V

    .line 83
    return-void

    .line 53
    :cond_2
    const/4 v2, 0x0

    .line 55
    :try_start_0
    move/from16 v0, p3

    move/from16 v1, p4

    invoke-static {v0, v1, v4}, Lcom/cerience/reader/render/PageBitmapObj;->calculateScaling(III)[I

    move-result-object v11

    .line 56
    .local v11, "scaling":[I
    const/4 v12, 0x0

    aget v12, v11, v12

    iput v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->scale:I

    .line 57
    const/4 v12, 0x1

    aget v10, v11, v12

    .line 58
    .local v10, "scaledWidth":I
    const/4 v12, 0x2

    aget v9, v11, v12

    .line 59
    .local v9, "scaledHeight":I
    iget-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    if-eqz v12, :cond_4

    iget-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    if-eqz v12, :cond_3

    iget-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v12, v12, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v12, :cond_4

    .line 60
    :cond_3
    iget v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->width:I

    if-ne v10, v12, :cond_4

    iget v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->height:I

    if-eq v9, v12, :cond_0

    .line 61
    :cond_4
    iget-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    if-eqz v12, :cond_5

    .line 62
    iget-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    invoke-virtual {v12}, Lcom/cerience/reader/render/RenderComps;->recycleObjs()V

    .line 64
    :cond_5
    iput v10, p0, Lcom/cerience/reader/render/PageBitmapObj;->width:I

    .line 65
    iput v9, p0, Lcom/cerience/reader/render/PageBitmapObj;->height:I

    .line 66
    iget v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->width:I

    iget v13, p0, Lcom/cerience/reader/render/PageBitmapObj;->height:I

    sget-object v14, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v12, v13, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 67
    .local v5, "pageBitmap":Landroid/graphics/Bitmap;
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 68
    .local v6, "pageCanvas":Landroid/graphics/Canvas;
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 69
    .local v7, "pagePaint":Landroid/graphics/Paint;
    new-instance v12, Lcom/cerience/reader/render/RenderComps;

    invoke-direct {v12, v6, v7, v5}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    iput-object v12, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 71
    .end local v5    # "pageBitmap":Landroid/graphics/Bitmap;
    .end local v6    # "pageCanvas":Landroid/graphics/Canvas;
    .end local v7    # "pagePaint":Landroid/graphics/Paint;
    .end local v9    # "scaledHeight":I
    .end local v10    # "scaledWidth":I
    .end local v11    # "scaling":[I
    :catch_0
    move-exception v12

    goto :goto_0

    .line 73
    :catch_1
    move-exception v3

    .line 74
    .local v3, "e":Ljava/lang/OutOfMemoryError;
    const/4 v2, 0x1

    .line 75
    add-int/lit8 v8, v8, 0x1

    .line 76
    mul-int/lit8 v12, v4, 0x3

    div-int/lit8 v4, v12, 0x4

    goto :goto_0
.end method

.method public clearPageBitmap()V
    .locals 2

    .prologue
    .line 95
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget v1, v1, Lcom/cerience/reader/render/ColorMode;->backColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 98
    :cond_0
    return-void
.end method

.method public getColorMode()Lcom/cerience/reader/render/ColorMode;
    .locals 1

    .prologue
    .line 195
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 211
    iget v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->height:I

    return v0
.end method

.method public getPageBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    .line 103
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getPageNum()I
    .locals 1

    .prologue
    .line 107
    iget v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->pageNum:I

    return v0
.end method

.method public getRenderComps()Lcom/cerience/reader/render/RenderComps;
    .locals 1

    .prologue
    .line 203
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    return-object v0
.end method

.method public getScale()I
    .locals 1

    .prologue
    .line 215
    iget v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->scale:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 207
    iget v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->width:I

    return v0
.end method

.method public isFinished()Z
    .locals 1

    .prologue
    .line 219
    iget-boolean v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->finished:Z

    return v0
.end method

.method public render(Lcom/cerience/reader/render/PageBitmapObj;)V
    .locals 7
    .param p1, "pageBitmapObjA"    # Lcom/cerience/reader/render/PageBitmapObj;

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 115
    iget-object v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    .line 116
    iget-object v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 117
    iget-object v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 118
    invoke-virtual {p1}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 119
    .local v2, "srcBitmap":Landroid/graphics/Bitmap;
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 120
    .local v3, "srcRect":Landroid/graphics/RectF;
    new-instance v0, Landroid/graphics/RectF;

    iget v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->width:I

    int-to-float v4, v4

    iget v5, p0, Lcom/cerience/reader/render/PageBitmapObj;->height:I

    int-to-float v5, v5

    invoke-direct {v0, v6, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 121
    .local v0, "dstRect":Landroid/graphics/RectF;
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 122
    .local v1, "matrix":Landroid/graphics/Matrix;
    sget-object v4, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v3, v0, v4}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 123
    iget-object v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v5, v5, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2, v1, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 124
    iget-object v4, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V

    .line 125
    return-void
.end method

.method public render(Ljava/util/Vector;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 132
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :try_start_0
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v2, v2, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v3, v3, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v5, v0, v1, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 133
    .local v5, "clipRect":Lcom/cerience/reader/render/XYRect;
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget v1, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v2, v5, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit16 v2, v2, 0x12c

    iget v3, p0, Lcom/cerience/reader/render/PageBitmapObj;->scale:I

    div-int/2addr v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v6, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 134
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v8

    .line 135
    .local v8, "numObjs":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-lt v7, v8, :cond_0

    .line 142
    .end local v5    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "i":I
    .end local v8    # "numObjs":I
    :goto_1
    return-void

    .line 136
    .restart local v5    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .restart local v7    # "i":I
    .restart local v8    # "numObjs":I
    :cond_0
    invoke-virtual {p1, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/render/RenderObj;

    .line 137
    .local v9, "ro":Lcom/cerience/reader/render/RenderObj;
    iget-object v0, p0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    invoke-virtual {v9, v0}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 139
    .end local v5    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "i":I
    .end local v8    # "numObjs":I
    .end local v9    # "ro":Lcom/cerience/reader/render/RenderObj;
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public render(Ljava/util/Vector;IIZLcom/cerience/reader/render/PDFObserver;)V
    .locals 20
    .param p2, "firstObj"    # I
    .param p3, "lastObj"    # I
    .param p4, "bDumpAll"    # Z
    .param p5, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;IIZ",
            "Lcom/cerience/reader/render/PDFObserver;",
            ")V"
        }
    .end annotation

    .prologue
    .line 150
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :try_start_0
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget-object v5, v5, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v7, v2, v3, v4, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 151
    .local v7, "clipRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    iget v3, v7, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, v7, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit16 v4, v4, 0x12c

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/PageBitmapObj;->scale:I

    div-int/2addr v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 152
    move/from16 v17, p2

    .local v17, "i":I
    :goto_0
    move/from16 v0, v17

    move/from16 v1, p3

    if-le v0, v1, :cond_0

    .line 192
    .end local v7    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .end local v17    # "i":I
    :goto_1
    return-void

    .line 153
    .restart local v7    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .restart local v17    # "i":I
    :cond_0
    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/RenderObj;

    .line 154
    .local v19, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v19

    instance-of v2, v0, Lcom/cerience/reader/render/ImageObj;

    if-nez v2, :cond_2

    .line 155
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 157
    if-eqz p4, :cond_1

    .line 158
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/RenderObj;->clearBitmaps()V

    .line 152
    :cond_1
    :goto_2
    add-int/lit8 v17, v17, 0x1

    goto :goto_0

    .line 161
    :cond_2
    move-object/from16 v0, v19

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v18, v0

    .line 162
    .local v18, "imageObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v2, :cond_1

    .line 163
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    if-nez v2, :cond_3

    .line 164
    if-eqz p4, :cond_3

    .line 167
    :try_start_1
    move-object/from16 v0, v18

    iget-object v8, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v10, v2, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v2, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v9, p5

    invoke-virtual/range {v8 .. v15}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v16

    .line 168
    .local v16, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 169
    if-nez v16, :cond_3

    .line 170
    move-object/from16 v0, v18

    iget-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    or-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    move-object/from16 v0, v18

    iput-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 176
    .end local v16    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_3
    :goto_3
    :try_start_2
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 177
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/PageBitmapObj;->renderComps:Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 179
    if-eqz p4, :cond_1

    .line 180
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/RenderObj;->clearBitmaps()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 189
    .end local v7    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .end local v17    # "i":I
    .end local v18    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v19    # "ro":Lcom/cerience/reader/render/RenderObj;
    :catch_0
    move-exception v2

    goto/16 :goto_1

    .line 172
    .restart local v7    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .restart local v17    # "i":I
    .restart local v18    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v19    # "ro":Lcom/cerience/reader/render/RenderObj;
    :catch_1
    move-exception v2

    goto :goto_3
.end method

.method public setColorMode(Lcom/cerience/reader/render/ColorMode;)V
    .locals 0
    .param p1, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    .line 199
    iput-object p1, p0, Lcom/cerience/reader/render/PageBitmapObj;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 200
    return-void
.end method

.method public setFinished(Z)V
    .locals 0
    .param p1, "finishedA"    # Z

    .prologue
    .line 223
    iput-boolean p1, p0, Lcom/cerience/reader/render/PageBitmapObj;->finished:Z

    .line 224
    return-void
.end method
