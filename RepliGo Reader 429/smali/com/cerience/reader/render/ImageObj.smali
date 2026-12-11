.class public Lcom/cerience/reader/render/ImageObj;
.super Lcom/cerience/reader/render/RenderObj;
.source "ImageObj.java"


# static fields
.field public static final IF_FAILEDLOAD:I = 0x1

.field public static final IF_TILED:I = 0x2

.field public static final IF_UPDATED:I = 0x4

.field public static final RM_MIRHOR:I = 0x4

.field public static final RM_MIRVERT:I = 0x3

.field public static final RM_NONE:I = 0x0

.field public static final RM_OTHER:I = 0x5

.field public static final RM_ROT270:I = 0x2

.field public static final RM_ROT90:I = 0x1


# instance fields
.field public encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

.field public flags:B

.field public transform:[F

.field public ulx:F

.field public uly:F


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V
    .locals 6
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "ulxA"    # F
    .param p3, "ulyA"    # F
    .param p4, "encImgObjA"    # Lcom/cerience/reader/pdf/EncImageObj;
    .param p5, "transformA"    # [I
    .param p6, "clipBoxA"    # Lcom/cerience/reader/render/XYRect;
    .param p7, "clipPathsA"    # [Landroid/graphics/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "FF",
            "Lcom/cerience/reader/pdf/EncImageObj;",
            "[I",
            "Lcom/cerience/reader/render/XYRect;",
            "[",
            "Landroid/graphics/Path;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 56
    .local p8, "softMaskObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/high16 v2, -0x10000

    move-object v0, p0

    move-object v1, p1

    move-object v3, p6

    move-object v4, p7

    move-object v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 53
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    .line 57
    iput p2, p0, Lcom/cerience/reader/render/ImageObj;->ulx:F

    .line 58
    iput p3, p0, Lcom/cerience/reader/render/ImageObj;->uly:F

    .line 59
    iput-object p4, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 60
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aget v2, p5, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 61
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x1

    const/4 v2, 0x1

    aget v2, p5, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 62
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x2

    const/4 v2, 0x2

    aget v2, p5, v2

    neg-int v2, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 63
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x3

    const/4 v2, 0x3

    aget v2, p5, v2

    neg-int v2, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 64
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x4

    const/4 v2, 0x4

    aget v2, p5, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 65
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    const/4 v1, 0x5

    const/4 v2, 0x5

    aget v2, p5, v2

    int-to-float v2, v2

    aput v2, v0, v1

    .line 66
    return-void
.end method

.method private calcMatrix(Lcom/cerience/reader/pdf/EncImageObj;Landroid/graphics/RectF;[FLcom/cerience/reader/render/RenderComps;Landroid/graphics/Matrix;)V
    .locals 10
    .param p1, "encImgObj"    # Lcom/cerience/reader/pdf/EncImageObj;
    .param p2, "devBBox"    # Landroid/graphics/RectF;
    .param p3, "transform"    # [F
    .param p4, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p5, "matrix"    # Landroid/graphics/Matrix;

    .prologue
    .line 292
    iget v6, p4, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v6, v6

    iget v7, p4, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v7, v7

    div-float v0, v6, v7

    .line 293
    .local v0, "scale":F
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 294
    .local v1, "tempMatrix":Landroid/graphics/Matrix;
    iget v6, p1, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    const/4 v7, 0x5

    if-ne v6, v7, :cond_0

    .line 298
    const/16 v6, 0x9

    new-array v5, v6, [F

    .line 299
    .local v5, "values":[F
    const/4 v6, 0x0

    const/4 v7, 0x0

    aget v7, p3, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v7, v0

    aput v7, v5, v6

    .line 300
    const/4 v6, 0x3

    const/4 v7, 0x1

    aget v7, p3, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v7, v0

    aput v7, v5, v6

    .line 301
    const/4 v6, 0x1

    const/4 v7, 0x2

    aget v7, p3, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v7, v0

    aput v7, v5, v6

    .line 302
    const/4 v6, 0x4

    const/4 v7, 0x3

    aget v7, p3, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v7, v0

    aput v7, v5, v6

    .line 303
    const/4 v6, 0x2

    iget v7, p0, Lcom/cerience/reader/render/ImageObj;->ulx:F

    mul-float/2addr v7, v0

    iget v8, p4, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v8, v8

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 304
    const/4 v6, 0x5

    iget v7, p0, Lcom/cerience/reader/render/ImageObj;->uly:F

    mul-float/2addr v7, v0

    iget v8, p4, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v8, v8

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 305
    const/16 v6, 0x8

    const/high16 v7, 0x3f800000    # 1.0f

    aput v7, v5, v6

    .line 306
    invoke-virtual {p5, v5}, Landroid/graphics/Matrix;->setValues([F)V

    .line 328
    .end local v5    # "values":[F
    :goto_0
    return-void

    .line 308
    :cond_0
    iget v6, p1, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    .line 309
    const/high16 v6, 0x42b40000    # 90.0f

    invoke-virtual {v1, v6}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 317
    :cond_1
    :goto_1
    new-instance v4, Landroid/graphics/RectF;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v4, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 318
    .local v4, "transBBox":Landroid/graphics/RectF;
    invoke-virtual {v1, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 319
    invoke-virtual {p0}, Lcom/cerience/reader/render/ImageObj;->getTileSize()Lcom/cerience/reader/render/XYDimension;

    move-result-object v3

    .line 320
    .local v3, "tileSize":Lcom/cerience/reader/render/XYDimension;
    if-eqz v3, :cond_5

    .line 321
    new-instance v2, Landroid/graphics/RectF;

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget v8, v3, Lcom/cerience/reader/render/XYDimension;->width:I

    int-to-float v8, v8

    mul-float/2addr v8, v0

    iget v9, v3, Lcom/cerience/reader/render/XYDimension;->height:I

    int-to-float v9, v9

    mul-float/2addr v9, v0

    invoke-direct {v2, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 322
    .local v2, "tileBBox":Landroid/graphics/RectF;
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p5, v4, v2, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 326
    .end local v2    # "tileBBox":Landroid/graphics/RectF;
    :goto_2
    invoke-virtual {p5, v1}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    goto :goto_0

    .line 310
    .end local v3    # "tileSize":Lcom/cerience/reader/render/XYDimension;
    .end local v4    # "transBBox":Landroid/graphics/RectF;
    :cond_2
    iget v6, p1, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_3

    .line 311
    const/high16 v6, 0x43870000    # 270.0f

    invoke-virtual {v1, v6}, Landroid/graphics/Matrix;->setRotate(F)V

    goto :goto_1

    .line 312
    :cond_3
    iget v6, p1, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_4

    .line 313
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, -0x40800000    # -1.0f

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Matrix;->setScale(FF)V

    goto :goto_1

    .line 314
    :cond_4
    iget v6, p1, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    const/4 v7, 0x4

    if-ne v6, v7, :cond_1

    .line 315
    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Matrix;->setScale(FF)V

    goto :goto_1

    .line 324
    .restart local v3    # "tileSize":Lcom/cerience/reader/render/XYDimension;
    .restart local v4    # "transBBox":Landroid/graphics/RectF;
    :cond_5
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p5, v4, p2, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_2
.end method

.method private renderSoftMask(Lcom/cerience/reader/render/RenderComps;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Path;Lcom/cerience/reader/render/ImageObj;)V
    .locals 44
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p2, "devBBox"    # Landroid/graphics/RectF;
    .param p3, "devClipBox"    # Landroid/graphics/RectF;
    .param p4, "devClipPath"    # Landroid/graphics/Path;
    .param p5, "softMaskImageObj"    # Lcom/cerience/reader/render/ImageObj;

    .prologue
    .line 203
    move-object/from16 v0, p5

    iget-object v9, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 204
    .local v9, "softEncImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 205
    .local v7, "imageMatrix":Landroid/graphics/Matrix;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v2, p0

    move-object/from16 v4, p2

    move-object/from16 v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/render/ImageObj;->calcMatrix(Lcom/cerience/reader/pdf/EncImageObj;Landroid/graphics/RectF;[FLcom/cerience/reader/render/RenderComps;Landroid/graphics/Matrix;)V

    .line 206
    new-instance v13, Landroid/graphics/Matrix;

    invoke-direct {v13}, Landroid/graphics/Matrix;-><init>()V

    .line 207
    .local v13, "softMatrix":Landroid/graphics/Matrix;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v8, p0

    move-object/from16 v10, p2

    move-object/from16 v12, p1

    invoke-direct/range {v8 .. v13}, Lcom/cerience/reader/render/ImageObj;->calcMatrix(Lcom/cerience/reader/pdf/EncImageObj;Landroid/graphics/RectF;[FLcom/cerience/reader/render/RenderComps;Landroid/graphics/Matrix;)V

    .line 209
    new-instance v37, Landroid/graphics/RectF;

    move-object/from16 v0, v37

    move-object/from16 v1, p2

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 210
    .local v37, "paintBBoxF":Landroid/graphics/RectF;
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v2}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v2

    move-object/from16 v0, v37

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    .line 211
    const/16 v29, 0x1

    .line 212
    .local v29, "bPaint":Z
    if-eqz p3, :cond_0

    .line 213
    move-object/from16 v0, v37

    move-object/from16 v1, p3

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v29

    .line 215
    :cond_0
    if-eqz v29, :cond_4

    .line 216
    new-instance v36, Landroid/graphics/Rect;

    invoke-direct/range {v36 .. v36}, Landroid/graphics/Rect;-><init>()V

    .line 217
    .local v36, "paintBBox":Landroid/graphics/Rect;
    move-object/from16 v0, v37

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 218
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->left:I

    if-le v2, v3, :cond_4

    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->top:I

    if-le v2, v3, :cond_4

    .line 219
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int v17, v2, v3

    .line 220
    .local v17, "paintBBoxWidth":I
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int v38, v2, v3

    .line 221
    .local v38, "paintBBoxHeight":I
    const/16 v2, 0x8

    move/from16 v0, v38

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v42

    .line 222
    .local v42, "stripHeight":I
    move/from16 v30, v42

    .line 225
    .local v30, "bitmapHeight":I
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    move/from16 v1, v30

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 226
    .local v14, "softMaskBitmap":Landroid/graphics/Bitmap;
    new-instance v39, Landroid/graphics/Canvas;

    move-object/from16 v0, v39

    invoke-direct {v0, v14}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 227
    .local v39, "softMaskCanvas":Landroid/graphics/Canvas;
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->top:I

    neg-int v3, v3

    int-to-float v3, v3

    move-object/from16 v0, v39

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 228
    new-instance v40, Landroid/graphics/Paint;

    invoke-direct/range {v40 .. v40}, Landroid/graphics/Paint;-><init>()V

    .line 229
    .local v40, "softPaint":Landroid/graphics/Paint;
    move-object/from16 v0, p5

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v2

    if-eqz v2, :cond_1

    .line 230
    move-object/from16 v0, p5

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, v40

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/render/ImageObj;->setColorMatrix(Landroid/graphics/Paint;[F)V

    .line 234
    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    move/from16 v1, v30

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v31

    .line 235
    .local v31, "imageBitmap":Landroid/graphics/Bitmap;
    new-instance v32, Landroid/graphics/Canvas;

    move-object/from16 v0, v32

    move-object/from16 v1, v31

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 236
    .local v32, "imageCanvas":Landroid/graphics/Canvas;
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    move-object/from16 v0, v36

    iget v3, v0, Landroid/graphics/Rect;->top:I

    neg-int v3, v3

    int-to-float v3, v3

    move-object/from16 v0, v32

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 237
    new-instance v34, Landroid/graphics/Paint;

    invoke-direct/range {v34 .. v34}, Landroid/graphics/Paint;-><init>()V

    .line 238
    .local v34, "imagePaint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v2

    if-eqz v2, :cond_2

    .line 239
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, v34

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/render/ImageObj;->setColorMatrix(Landroid/graphics/Paint;[F)V

    .line 242
    :cond_2
    const/16 v43, 0x0

    .line 243
    .local v43, "stripOffset":I
    new-instance v41, Landroid/graphics/Rect;

    move-object/from16 v0, v41

    move-object/from16 v1, v36

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 244
    .local v41, "stripBBox":Landroid/graphics/Rect;
    move/from16 v0, v17

    new-array v15, v0, [I

    .line 245
    .local v15, "softMaskLine":[I
    move/from16 v0, v17

    new-array v0, v0, [I

    move-object/from16 v33, v0

    .line 246
    .local v33, "imageLine":[I
    :cond_3
    move/from16 v0, v43

    move/from16 v1, v38

    if-lt v0, v1, :cond_5

    .line 285
    :goto_0
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 286
    invoke-virtual/range {v31 .. v31}, Landroid/graphics/Bitmap;->recycle()V

    .line 289
    .end local v14    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v15    # "softMaskLine":[I
    .end local v17    # "paintBBoxWidth":I
    .end local v30    # "bitmapHeight":I
    .end local v31    # "imageBitmap":Landroid/graphics/Bitmap;
    .end local v32    # "imageCanvas":Landroid/graphics/Canvas;
    .end local v33    # "imageLine":[I
    .end local v34    # "imagePaint":Landroid/graphics/Paint;
    .end local v36    # "paintBBox":Landroid/graphics/Rect;
    .end local v38    # "paintBBoxHeight":I
    .end local v39    # "softMaskCanvas":Landroid/graphics/Canvas;
    .end local v40    # "softPaint":Landroid/graphics/Paint;
    .end local v41    # "stripBBox":Landroid/graphics/Rect;
    .end local v42    # "stripHeight":I
    .end local v43    # "stripOffset":I
    :cond_4
    return-void

    .line 247
    .restart local v14    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v15    # "softMaskLine":[I
    .restart local v17    # "paintBBoxWidth":I
    .restart local v30    # "bitmapHeight":I
    .restart local v31    # "imageBitmap":Landroid/graphics/Bitmap;
    .restart local v32    # "imageCanvas":Landroid/graphics/Canvas;
    .restart local v33    # "imageLine":[I
    .restart local v34    # "imagePaint":Landroid/graphics/Paint;
    .restart local v36    # "paintBBox":Landroid/graphics/Rect;
    .restart local v38    # "paintBBoxHeight":I
    .restart local v39    # "softMaskCanvas":Landroid/graphics/Canvas;
    .restart local v40    # "softPaint":Landroid/graphics/Paint;
    .restart local v41    # "stripBBox":Landroid/graphics/Rect;
    .restart local v42    # "stripHeight":I
    .restart local v43    # "stripOffset":I
    :cond_5
    sub-int v2, v38, v43

    move/from16 v0, v42

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v42

    .line 248
    move-object/from16 v0, v36

    iget v2, v0, Landroid/graphics/Rect;->top:I

    add-int v2, v2, v43

    move-object/from16 v0, v41

    iput v2, v0, Landroid/graphics/Rect;->top:I

    .line 249
    move-object/from16 v0, v41

    iget v2, v0, Landroid/graphics/Rect;->top:I

    add-int v2, v2, v42

    move-object/from16 v0, v41

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    .line 251
    move/from16 v0, v30

    move/from16 v1, v42

    if-eq v0, v1, :cond_6

    .line 252
    move/from16 v30, v42

    .line 253
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 255
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    move/from16 v1, v30

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 256
    move-object/from16 v0, v39

    invoke-virtual {v0, v14}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 257
    invoke-virtual/range {v31 .. v31}, Landroid/graphics/Bitmap;->recycle()V

    .line 259
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    move/from16 v1, v30

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v31

    .line 260
    move-object/from16 v0, v32

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 262
    :cond_6
    const/4 v2, 0x0

    invoke-virtual {v14, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 263
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    move-object/from16 v0, v39

    move-object/from16 v1, v40

    invoke-virtual {v0, v2, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 264
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    move-object/from16 v0, v32

    move-object/from16 v1, v34

    invoke-virtual {v0, v2, v7, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 265
    const/16 v19, 0x0

    .local v19, "i":I
    :goto_1
    move/from16 v0, v19

    move/from16 v1, v42

    if-lt v0, v1, :cond_8

    .line 278
    :cond_7
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    const/4 v3, 0x0

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v31

    move-object/from16 v1, v41

    invoke-virtual {v2, v0, v3, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 280
    const/4 v2, 0x0

    move/from16 v0, v42

    neg-int v3, v0

    int-to-float v3, v3

    move-object/from16 v0, v39

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 281
    const/4 v2, 0x0

    move/from16 v0, v42

    neg-int v3, v0

    int-to-float v3, v3

    move-object/from16 v0, v32

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 282
    add-int v43, v43, v42

    .line 283
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v2, :cond_3

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_0

    .line 266
    :cond_8
    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x1

    move/from16 v20, v17

    invoke-virtual/range {v14 .. v21}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 267
    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v27, 0x1

    move-object/from16 v20, v31

    move-object/from16 v21, v33

    move/from16 v23, v17

    move/from16 v25, v19

    move/from16 v26, v17

    invoke-virtual/range {v20 .. v27}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 268
    const/16 v35, 0x0

    .local v35, "j":I
    :goto_2
    move/from16 v0, v35

    move/from16 v1, v17

    if-lt v0, v1, :cond_a

    .line 274
    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v27, 0x1

    move-object/from16 v20, v31

    move-object/from16 v21, v33

    move/from16 v23, v17

    move/from16 v25, v19

    move/from16 v26, v17

    invoke-virtual/range {v20 .. v27}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 275
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v2, :cond_9

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_7

    .line 265
    :cond_9
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_1

    .line 269
    :cond_a
    aget v2, v15, v35

    const v3, 0xff00

    and-int v28, v2, v3

    .line 270
    .local v28, "b":I
    const v2, 0xff00

    move/from16 v0, v28

    if-eq v0, v2, :cond_b

    .line 271
    aget v2, v33, v35

    const v3, 0xffffff

    and-int/2addr v2, v3

    shl-int/lit8 v3, v28, 0x10

    or-int/2addr v2, v3

    aput v2, v33, v35

    .line 268
    :cond_b
    add-int/lit8 v35, v35, 0x1

    goto :goto_2
.end method

.method private setColorMatrix(Landroid/graphics/Paint;[F)V
    .locals 1
    .param p1, "pA"    # Landroid/graphics/Paint;
    .param p2, "colorMatrixArrayA"    # [F

    .prologue
    .line 89
    if-eqz p2, :cond_0

    .line 90
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p2}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 94
    :goto_0
    return-void

    .line 92
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_0
.end method


# virtual methods
.method public clearBitmaps()V
    .locals 2

    .prologue
    .line 80
    invoke-super {p0}, Lcom/cerience/reader/render/RenderObj;->clearBitmaps()V

    .line 81
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/EncImageObj;->clearEncodedImage()V

    .line 83
    iget-object v0, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 85
    :cond_0
    return-void
.end method

.method public getObjSize()I
    .locals 2

    .prologue
    .line 69
    invoke-super {p0}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v0

    .line 70
    .local v0, "size":I
    add-int/lit8 v0, v0, 0x59

    .line 71
    add-int/lit16 v0, v0, 0x1388

    .line 72
    iget-object v1, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v1, :cond_0

    .line 74
    iget-object v1, p0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/EncImageObj;->getSize()I

    move-result v1

    add-int/2addr v0, v1

    .line 76
    :cond_0
    return v0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 29
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 98
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->userClip:Lcom/cerience/reader/render/XYRect;

    invoke-static {v3, v4}, Lcom/cerience/reader/render/XYRect;->intersects(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 200
    :cond_0
    :goto_0
    return-void

    .line 102
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/render/ImageObj;->calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;

    move-result-object v5

    .line 103
    .local v5, "devBBox":Landroid/graphics/RectF;
    const/4 v6, 0x0

    .line 104
    .local v6, "devClipBox":Landroid/graphics/RectF;
    const/4 v7, 0x0

    .line 105
    .local v7, "devClipPath":Landroid/graphics/Path;
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    move-object/from16 v21, v0

    .line 106
    .local v21, "c":Landroid/graphics/Canvas;
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v20, v0

    .line 108
    .local v20, "p":Landroid/graphics/Paint;
    const/4 v3, 0x0

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 109
    const/4 v3, 0x0

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 110
    const/16 v3, 0xff

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 111
    const/4 v3, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 113
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v3, :cond_2

    .line 114
    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/ImageObj;->setPaintExtraParms(Landroid/graphics/Paint;Lcom/cerience/reader/render/RenderComps;)V

    .line 115
    const/4 v3, 0x4

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/ImageObj;->getFlag(C)Z

    move-result v3

    if-nez v3, :cond_0

    .line 120
    :cond_2
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Canvas;->save()I

    .line 122
    :try_start_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v3, :cond_a

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 123
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v4, v4

    div-float v26, v3, v4

    .line 124
    .local v26, "scale":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v3, :cond_3

    .line 125
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v3}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v6

    .line 126
    iget v3, v6, Landroid/graphics/RectF;->left:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->left:F

    .line 127
    iget v3, v6, Landroid/graphics/RectF;->top:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->top:F

    .line 128
    iget v3, v6, Landroid/graphics/RectF;->right:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->right:F

    .line 129
    iget v3, v6, Landroid/graphics/RectF;->bottom:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->bottom:F

    .line 131
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userClipPaths:[Landroid/graphics/Path;

    if-eqz v3, :cond_4

    .line 132
    new-instance v23, Landroid/graphics/Matrix;

    invoke-direct/range {v23 .. v23}, Landroid/graphics/Matrix;-><init>()V

    .line 133
    .local v23, "matrix":Landroid/graphics/Matrix;
    move-object/from16 v0, v23

    move/from16 v1, v26

    move/from16 v2, v26

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 134
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    move-object/from16 v0, v23

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 135
    new-instance v22, Landroid/graphics/Path;

    invoke-direct/range {v22 .. v22}, Landroid/graphics/Path;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    .end local v7    # "devClipPath":Landroid/graphics/Path;
    .local v22, "devClipPath":Landroid/graphics/Path;
    :try_start_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userClipPaths:[Landroid/graphics/Path;

    array-length v0, v3

    move/from16 v24, v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 137
    .local v24, "numPaths":I
    const/16 v25, 0x0

    .local v25, "pathCount":I
    :goto_1
    move/from16 v0, v25

    move/from16 v1, v24

    if-lt v0, v1, :cond_5

    move-object/from16 v7, v22

    .line 144
    .end local v22    # "devClipPath":Landroid/graphics/Path;
    .end local v23    # "matrix":Landroid/graphics/Matrix;
    .end local v24    # "numPaths":I
    .end local v25    # "pathCount":I
    .restart local v7    # "devClipPath":Landroid/graphics/Path;
    :cond_4
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/ImageObj;->getSoftMaskImageObj()Lcom/cerience/reader/render/ImageObj;

    move-result-object v8

    .line 145
    .local v8, "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    if-eqz v8, :cond_6

    iget-object v3, v8, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v3, :cond_6

    .line 146
    iget-object v3, v8, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v3, :cond_6

    iget-object v3, v8, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_6

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    .line 147
    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/render/ImageObj;->renderSoftMask(Lcom/cerience/reader/render/RenderComps;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Path;Lcom/cerience/reader/render/ImageObj;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 199
    .end local v8    # "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v26    # "scale":F
    :goto_2
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_0

    .line 138
    .end local v7    # "devClipPath":Landroid/graphics/Path;
    .restart local v22    # "devClipPath":Landroid/graphics/Path;
    .restart local v23    # "matrix":Landroid/graphics/Matrix;
    .restart local v24    # "numPaths":I
    .restart local v25    # "pathCount":I
    .restart local v26    # "scale":F
    :cond_5
    :try_start_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userClipPaths:[Landroid/graphics/Path;

    aget-object v3, v3, v25

    move-object/from16 v0, v23

    move-object/from16 v1, v22

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 139
    invoke-virtual/range {v21 .. v22}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 137
    add-int/lit8 v25, v25, 0x1

    goto :goto_1

    .line 149
    .end local v22    # "devClipPath":Landroid/graphics/Path;
    .end local v23    # "matrix":Landroid/graphics/Matrix;
    .end local v24    # "numPaths":I
    .end local v25    # "pathCount":I
    .restart local v7    # "devClipPath":Landroid/graphics/Path;
    .restart local v8    # "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    :cond_6
    :try_start_4
    new-instance v14, Landroid/graphics/Matrix;

    invoke-direct {v14}, Landroid/graphics/Matrix;-><init>()V

    .line 150
    .local v14, "matrix2":Landroid/graphics/Matrix;
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v9, p0

    move-object v11, v5

    move-object/from16 v13, p1

    invoke-direct/range {v9 .. v14}, Lcom/cerience/reader/render/ImageObj;->calcMatrix(Lcom/cerience/reader/pdf/EncImageObj;Landroid/graphics/RectF;[FLcom/cerience/reader/render/RenderComps;Landroid/graphics/Matrix;)V

    .line 151
    if-eqz v6, :cond_7

    .line 152
    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 154
    :cond_7
    move-object/from16 v0, p0

    iget-byte v3, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    and-int/lit8 v3, v3, 0x2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_8

    .line 156
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v12

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v13

    const/4 v15, 0x1

    invoke-static/range {v9 .. v15}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v27

    .line 157
    .local v27, "scaledBitmap":Landroid/graphics/Bitmap;
    new-instance v28, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    move-object/from16 v0, v28

    move-object/from16 v1, v27

    invoke-direct {v0, v1, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 158
    .local v28, "shader":Landroid/graphics/BitmapShader;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 159
    move-object/from16 v0, v20

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 160
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 161
    const/4 v3, 0x0

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 162
    invoke-virtual/range {v27 .. v27}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_2

    .line 194
    .end local v8    # "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v14    # "matrix2":Landroid/graphics/Matrix;
    .end local v26    # "scale":F
    .end local v27    # "scaledBitmap":Landroid/graphics/Bitmap;
    .end local v28    # "shader":Landroid/graphics/BitmapShader;
    :catch_0
    move-exception v3

    goto/16 :goto_2

    .line 164
    .restart local v8    # "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v14    # "matrix2":Landroid/graphics/Matrix;
    .restart local v26    # "scale":F
    :cond_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v3

    if-eqz v3, :cond_9

    .line 165
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getColorMatrixArray()[F

    move-result-object v3

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-direct {v0, v1, v3}, Lcom/cerience/reader/render/ImageObj;->setColorMatrix(Landroid/graphics/Paint;[F)V

    .line 166
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v3, v14, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 167
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-direct {v0, v1, v3}, Lcom/cerience/reader/render/ImageObj;->setColorMatrix(Landroid/graphics/Paint;[F)V

    goto/16 :goto_2

    .line 169
    :cond_9
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v3, v14, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 175
    .end local v8    # "softMaskImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v14    # "matrix2":Landroid/graphics/Matrix;
    .end local v26    # "scale":F
    :cond_a
    move-object/from16 v0, p0

    iget-byte v3, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_b

    .line 176
    const v3, -0x333334

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 178
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 182
    :cond_b
    const/4 v3, -0x1

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 183
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 185
    const v3, -0x777778

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 186
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 187
    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 188
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 189
    const/high16 v3, -0x10000

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 190
    iget v3, v5, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v16, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v17, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v18, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v19, v3, v4

    move-object/from16 v15, v21

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 191
    iget v3, v5, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v16, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v17, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v18, v3, v4

    iget v3, v5, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v19, v3, v4

    move-object/from16 v15, v21

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_2

    .line 194
    .end local v7    # "devClipPath":Landroid/graphics/Path;
    .restart local v22    # "devClipPath":Landroid/graphics/Path;
    .restart local v23    # "matrix":Landroid/graphics/Matrix;
    .restart local v26    # "scale":F
    :catch_1
    move-exception v3

    move-object/from16 v7, v22

    .end local v22    # "devClipPath":Landroid/graphics/Path;
    .restart local v7    # "devClipPath":Landroid/graphics/Path;
    goto/16 :goto_2
.end method
