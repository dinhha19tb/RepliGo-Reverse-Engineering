.class public Lcom/cerience/reader/render/PathObj;
.super Lcom/cerience/reader/render/RenderObj;
.source "PathObj.java"


# static fields
.field public static final PATHFLAG_FILLTYPE_EOFILL:S = 0x4s

.field public static final PATHFLAG_NONE:S = 0x0s

.field public static final PATHFLAG_STROKE_ROUNDED:S = 0x8s

.field public static final PATHFLAG_STYLE_FILL:S = 0x1s

.field public static final PATHFLAG_STYLE_STROKE:S = 0x2s

.field public static final SVGAVAILABLE:Z


# instance fields
.field public miterLimit:F

.field public numSegments:S

.field public pathFlags:S

.field public userLineWidth:F

.field public userPath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V
    .locals 6
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "colorA"    # I
    .param p3, "lineWidthA"    # F
    .param p4, "pathA"    # Landroid/graphics/Path;
    .param p5, "pathFlagsA"    # I
    .param p6, "numSegmentsA"    # I
    .param p7, "clipBoxA"    # Lcom/cerience/reader/render/XYRect;
    .param p8, "clipPathsA"    # [Landroid/graphics/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IF",
            "Landroid/graphics/Path;",
            "II",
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
    .line 58
    .local p9, "softMaskObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p7

    move-object v4, p8

    move-object v5, p9

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 59
    iput-object p4, p0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    .line 60
    int-to-short v0, p5

    iput-short v0, p0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    .line 61
    iput p3, p0, Lcom/cerience/reader/render/PathObj;->userLineWidth:F

    .line 62
    int-to-short v0, p6

    iput-short v0, p0, Lcom/cerience/reader/render/PathObj;->numSegments:S

    .line 63
    const/high16 v0, 0x41200000    # 10.0f

    iput v0, p0, Lcom/cerience/reader/render/PathObj;->miterLimit:F

    .line 64
    return-void
.end method

.method private renderSoftMask(Lcom/cerience/reader/render/RenderComps;Landroid/graphics/Path;Landroid/graphics/RectF;ZZLjava/util/Vector;)V
    .locals 41
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p2, "devPath"    # Landroid/graphics/Path;
    .param p3, "devClipBox"    # Landroid/graphics/RectF;
    .param p4, "bFill"    # Z
    .param p5, "bStroke"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/RenderComps;",
            "Landroid/graphics/Path;",
            "Landroid/graphics/RectF;",
            "ZZ",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 182
    .local p6, "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/render/PathObj;->calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;

    move-result-object v20

    .line 183
    .local v20, "devBBox":Landroid/graphics/RectF;
    new-instance v26, Landroid/graphics/RectF;

    move-object/from16 v0, v26

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 184
    .local v26, "paintBBoxF":Landroid/graphics/RectF;
    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v4

    move-object/from16 v0, v26

    invoke-virtual {v0, v4}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    .line 185
    if-eqz p3, :cond_0

    .line 186
    move-object/from16 v0, v26

    move-object/from16 v1, p3

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    .line 188
    :cond_0
    new-instance v25, Landroid/graphics/Rect;

    invoke-direct/range {v25 .. v25}, Landroid/graphics/Rect;-><init>()V

    .line 189
    .local v25, "paintBBox":Landroid/graphics/Rect;
    move-object/from16 v0, v26

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 192
    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->left:I

    if-le v4, v6, :cond_1

    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->top:I

    if-le v4, v6, :cond_1

    .line 193
    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->left:I

    sub-int v13, v4, v6

    .line 194
    .local v13, "paintBBoxWidth":I
    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->top:I

    sub-int v27, v4, v6

    .line 197
    .local v27, "paintBBoxHeight":I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v27

    invoke-static {v13, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v36

    .line 198
    .local v36, "softMaskBitmap":Landroid/graphics/Bitmap;
    new-instance v37, Landroid/graphics/Canvas;

    move-object/from16 v0, v37

    move-object/from16 v1, v36

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 199
    .local v37, "softMaskGraphics":Landroid/graphics/Canvas;
    new-instance v38, Landroid/graphics/Paint;

    invoke-direct/range {v38 .. v38}, Landroid/graphics/Paint;-><init>()V

    .line 200
    .local v38, "softMaskPaint":Landroid/graphics/Paint;
    new-instance v3, Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, v37

    move-object/from16 v1, v38

    move-object/from16 v2, v36

    invoke-direct {v3, v0, v1, v2}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 201
    .local v3, "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 202
    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->left:I

    neg-int v4, v4

    int-to-float v4, v4

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->top:I

    neg-int v6, v6

    int-to-float v6, v6

    move-object/from16 v0, v37

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 203
    invoke-virtual/range {p6 .. p6}, Ljava/util/Vector;->size()I

    move-result v24

    .line 204
    .local v24, "numObjs":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    move/from16 v0, v24

    if-lt v9, v0, :cond_2

    .line 225
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v27

    invoke-static {v13, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v28

    .line 226
    .local v28, "pathBitmap":Landroid/graphics/Bitmap;
    new-instance v29, Landroid/graphics/Canvas;

    move-object/from16 v0, v29

    move-object/from16 v1, v28

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 227
    .local v29, "pathGraphics":Landroid/graphics/Canvas;
    new-instance v31, Landroid/graphics/Paint;

    invoke-direct/range {v31 .. v31}, Landroid/graphics/Paint;-><init>()V

    .line 228
    .local v31, "pathPaint":Landroid/graphics/Paint;
    move-object/from16 v0, v25

    iget v4, v0, Landroid/graphics/Rect;->left:I

    neg-int v4, v4

    int-to-float v4, v4

    move-object/from16 v0, v25

    iget v6, v0, Landroid/graphics/Rect;->top:I

    neg-int v6, v6

    int-to-float v6, v6

    move-object/from16 v0, v29

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 229
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/PathObj;->color:I

    const/high16 v6, -0x1000000

    or-int/2addr v4, v6

    move-object/from16 v0, v31

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 231
    if-nez p5, :cond_5

    .line 232
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v31

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 247
    :goto_1
    move-object/from16 v0, v29

    move-object/from16 v1, p2

    move-object/from16 v2, v31

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 249
    new-array v5, v13, [I

    .line 250
    .local v5, "softMaskLine":[I
    new-array v0, v13, [I

    move-object/from16 v30, v0

    .line 251
    .local v30, "pathLine":[I
    const/4 v9, 0x0

    :goto_2
    move/from16 v0, v27

    if-lt v9, v0, :cond_8

    .line 264
    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    const/4 v6, 0x0

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v28

    move-object/from16 v1, v25

    invoke-virtual {v4, v0, v6, v1, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 265
    invoke-virtual/range {v36 .. v36}, Landroid/graphics/Bitmap;->recycle()V

    .line 266
    const/16 v36, 0x0

    .line 267
    invoke-virtual/range {v28 .. v28}, Landroid/graphics/Bitmap;->recycle()V

    .line 271
    .end local v3    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v5    # "softMaskLine":[I
    .end local v9    # "i":I
    .end local v13    # "paintBBoxWidth":I
    .end local v24    # "numObjs":I
    .end local v27    # "paintBBoxHeight":I
    .end local v28    # "pathBitmap":Landroid/graphics/Bitmap;
    .end local v29    # "pathGraphics":Landroid/graphics/Canvas;
    .end local v30    # "pathLine":[I
    .end local v31    # "pathPaint":Landroid/graphics/Paint;
    .end local v36    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v37    # "softMaskGraphics":Landroid/graphics/Canvas;
    .end local v38    # "softMaskPaint":Landroid/graphics/Paint;
    :cond_1
    return-void

    .line 205
    .restart local v3    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v9    # "i":I
    .restart local v13    # "paintBBoxWidth":I
    .restart local v24    # "numObjs":I
    .restart local v27    # "paintBBoxHeight":I
    .restart local v36    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v37    # "softMaskGraphics":Landroid/graphics/Canvas;
    .restart local v38    # "softMaskPaint":Landroid/graphics/Paint;
    :cond_2
    move-object/from16 v0, p6

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v33

    check-cast v33, Lcom/cerience/reader/render/RenderObj;

    .line 206
    .local v33, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v33

    instance-of v4, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v4, :cond_4

    move-object/from16 v22, v33

    .line 208
    check-cast v22, Lcom/cerience/reader/render/ImageObj;

    .line 209
    .local v22, "io":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v21, v0

    .line 210
    .local v21, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v21, :cond_3

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 211
    move-object/from16 v0, v22

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/render/PathObj;->calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;

    move-result-object v35

    .line 212
    .local v35, "softDevBBox":Landroid/graphics/RectF;
    new-instance v39, Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v8

    int-to-float v8, v8

    move-object/from16 v0, v39

    invoke-direct {v0, v4, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 213
    .local v39, "transBBox":Landroid/graphics/RectF;
    new-instance v40, Landroid/graphics/Matrix;

    invoke-direct/range {v40 .. v40}, Landroid/graphics/Matrix;-><init>()V

    .line 214
    .local v40, "transMatrix":Landroid/graphics/Matrix;
    sget-object v4, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    move-object/from16 v0, v40

    move-object/from16 v1, v39

    move-object/from16 v2, v35

    invoke-virtual {v0, v1, v2, v4}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 215
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    move-object/from16 v0, v37

    move-object/from16 v1, v40

    move-object/from16 v2, v38

    invoke-virtual {v0, v4, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 204
    .end local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v22    # "io":Lcom/cerience/reader/render/ImageObj;
    .end local v35    # "softDevBBox":Landroid/graphics/RectF;
    .end local v39    # "transBBox":Landroid/graphics/RectF;
    .end local v40    # "transMatrix":Landroid/graphics/Matrix;
    :cond_3
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 217
    :cond_4
    move-object/from16 v0, v33

    instance-of v4, v0, Lcom/cerience/reader/render/PathObj;

    if-eqz v4, :cond_3

    move-object/from16 v32, v33

    .line 219
    check-cast v32, Lcom/cerience/reader/render/PathObj;

    .line 220
    .local v32, "po":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v32

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PathObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_3

    .line 235
    .end local v32    # "po":Lcom/cerience/reader/render/PathObj;
    .end local v33    # "ro":Lcom/cerience/reader/render/RenderObj;
    .restart local v28    # "pathBitmap":Landroid/graphics/Bitmap;
    .restart local v29    # "pathGraphics":Landroid/graphics/Canvas;
    .restart local v31    # "pathPaint":Landroid/graphics/Paint;
    :cond_5
    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v4, v4

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v6, v6

    div-float v34, v4, v6

    .line 236
    .local v34, "scale":F
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/PathObj;->userLineWidth:F

    mul-float v18, v4, v34

    .line 237
    .local v18, "adjStrokeWidth":F
    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, v18, v4

    if-gez v4, :cond_6

    .line 238
    const/high16 v18, 0x3f800000    # 1.0f

    .line 240
    :cond_6
    move-object/from16 v0, v31

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 241
    if-nez p4, :cond_7

    .line 242
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v31

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto/16 :goto_1

    .line 244
    :cond_7
    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v31

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto/16 :goto_1

    .line 252
    .end local v18    # "adjStrokeWidth":F
    .end local v34    # "scale":F
    .restart local v5    # "softMaskLine":[I
    .restart local v30    # "pathLine":[I
    :cond_8
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    move-object/from16 v4, v36

    move v7, v13

    move v10, v13

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 253
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1

    move-object/from16 v10, v28

    move-object/from16 v11, v30

    move v15, v9

    move/from16 v16, v13

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 254
    const/16 v23, 0x0

    .local v23, "j":I
    :goto_4
    move/from16 v0, v23

    if-lt v0, v13, :cond_9

    .line 260
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1

    move-object/from16 v10, v28

    move-object/from16 v11, v30

    move v15, v9

    move/from16 v16, v13

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 251
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 255
    :cond_9
    aget v4, v5, v23

    const v6, 0xff00

    and-int v19, v4, v6

    .line 256
    .local v19, "b":I
    const v4, 0xff00

    move/from16 v0, v19

    if-eq v0, v4, :cond_a

    aget v4, v30, v23

    const/high16 v6, -0x1000000

    and-int/2addr v4, v6

    if-eqz v4, :cond_a

    .line 257
    aget v4, v30, v23

    const v6, 0xffffff

    and-int/2addr v4, v6

    shl-int/lit8 v6, v19, 0x10

    or-int/2addr v4, v6

    aput v4, v30, v23

    .line 254
    :cond_a
    add-int/lit8 v23, v23, 0x1

    goto :goto_4
.end method


# virtual methods
.method public getObjSize()I
    .locals 2

    .prologue
    .line 71
    invoke-super {p0}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v0

    .line 72
    .local v0, "size":I
    add-int/lit8 v0, v0, 0x8

    .line 73
    iget-object v1, p0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    if-eqz v1, :cond_0

    .line 74
    iget-short v1, p0, Lcom/cerience/reader/render/PathObj;->numSegments:S

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    .line 75
    :cond_0
    return v0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 20
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 80
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->userClip:Lcom/cerience/reader/render/XYRect;

    invoke-static {v3, v4}, Lcom/cerience/reader/render/XYRect;->intersects(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 178
    :cond_0
    :goto_0
    return-void

    .line 84
    :cond_1
    const/4 v6, 0x0

    .line 85
    .local v6, "devClipBox":Landroid/graphics/RectF;
    move-object/from16 v0, p1

    iget-object v12, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    .line 86
    .local v12, "c":Landroid/graphics/Canvas;
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v17, v0

    .line 88
    .local v17, "p":Landroid/graphics/Paint;
    const/4 v3, 0x0

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 89
    const/4 v3, 0x0

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 90
    const/16 v3, 0xff

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 91
    const/4 v3, 0x1

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 92
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/PathObj;->color:I

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 94
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/PathObj;->miterLimit:F

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    .line 95
    move-object/from16 v0, p0

    iget-short v3, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_7

    const/4 v7, 0x1

    .line 96
    .local v7, "bFill":Z
    :goto_1
    move-object/from16 v0, p0

    iget-short v3, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_8

    const/4 v8, 0x1

    .line 97
    .local v8, "bStroke":Z
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/PathObj;->hasTransparency()Z

    move-result v11

    .line 98
    .local v11, "bHasTransparency":Z
    move-object/from16 v0, p0

    iget-short v3, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_9

    .line 99
    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 100
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 105
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v3, :cond_3

    .line 106
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/PathObj;->setPaintExtraParms(Landroid/graphics/Paint;Lcom/cerience/reader/render/RenderComps;)V

    .line 107
    if-eqz v7, :cond_2

    const/4 v3, 0x4

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PathObj;->getFlag(C)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    if-eqz v8, :cond_0

    const/16 v3, 0x8

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PathObj;->getFlag(C)Z

    move-result v3

    if-nez v3, :cond_0

    .line 112
    :cond_3
    invoke-virtual {v12}, Landroid/graphics/Canvas;->save()I

    .line 114
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v4, v4

    div-float v19, v3, v4

    .line 115
    .local v19, "scale":F
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/render/RenderComps;->path:Landroid/graphics/Path;

    .line 116
    .local v5, "devPath":Landroid/graphics/Path;
    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    .line 117
    move-object/from16 v0, p1

    iget-object v15, v0, Lcom/cerience/reader/render/RenderComps;->matrix:Landroid/graphics/Matrix;

    .line 118
    .local v15, "matrix":Landroid/graphics/Matrix;
    invoke-virtual {v15}, Landroid/graphics/Matrix;->reset()V

    .line 119
    move/from16 v0, v19

    move/from16 v1, v19

    invoke-virtual {v15, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 120
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    invoke-virtual {v15, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 121
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    invoke-virtual {v3, v15, v5}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 122
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v3, :cond_4

    .line 123
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v3}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v6

    .line 124
    iget v3, v6, Landroid/graphics/RectF;->left:F

    mul-float v3, v3, v19

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->left:F

    .line 125
    iget v3, v6, Landroid/graphics/RectF;->top:F

    mul-float v3, v3, v19

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->top:F

    .line 126
    iget v3, v6, Landroid/graphics/RectF;->right:F

    mul-float v3, v3, v19

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->right:F

    .line 127
    iget v3, v6, Landroid/graphics/RectF;->bottom:F

    mul-float v3, v3, v19

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v6, Landroid/graphics/RectF;->bottom:F

    .line 128
    invoke-virtual {v12, v6}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 130
    :cond_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userClipPaths:[Landroid/graphics/Path;

    if-eqz v3, :cond_5

    .line 131
    new-instance v13, Landroid/graphics/Path;

    invoke-direct {v13}, Landroid/graphics/Path;-><init>()V

    .line 132
    .local v13, "devClipPath":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userClipPaths:[Landroid/graphics/Path;

    array-length v0, v3

    move/from16 v16, v0

    .line 133
    .local v16, "numPaths":I
    const/16 v18, 0x0

    .local v18, "pathCount":I
    :goto_4
    move/from16 v0, v18

    move/from16 v1, v16

    if-lt v0, v1, :cond_a

    .line 139
    .end local v13    # "devClipPath":Landroid/graphics/Path;
    .end local v16    # "numPaths":I
    .end local v18    # "pathCount":I
    :cond_5
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/PathObj;->getSoftMaskObjs()Ljava/util/Vector;

    move-result-object v9

    .line 140
    .local v9, "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz v9, :cond_b

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    .line 141
    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/render/PathObj;->renderSoftMask(Lcom/cerience/reader/render/RenderComps;Landroid/graphics/Path;Landroid/graphics/RectF;ZZLjava/util/Vector;)V
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 174
    .end local v9    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_6
    :goto_5
    invoke-virtual {v12}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_0

    .line 95
    .end local v5    # "devPath":Landroid/graphics/Path;
    .end local v7    # "bFill":Z
    .end local v8    # "bStroke":Z
    .end local v11    # "bHasTransparency":Z
    .end local v15    # "matrix":Landroid/graphics/Matrix;
    .end local v19    # "scale":F
    :cond_7
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 96
    .restart local v7    # "bFill":Z
    :cond_8
    const/4 v8, 0x0

    goto/16 :goto_2

    .line 102
    .restart local v8    # "bStroke":Z
    .restart local v11    # "bHasTransparency":Z
    :cond_9
    sget-object v3, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 103
    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto/16 :goto_3

    .line 134
    .restart local v5    # "devPath":Landroid/graphics/Path;
    .restart local v13    # "devClipPath":Landroid/graphics/Path;
    .restart local v15    # "matrix":Landroid/graphics/Matrix;
    .restart local v16    # "numPaths":I
    .restart local v18    # "pathCount":I
    .restart local v19    # "scale":F
    :cond_a
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userClipPaths:[Landroid/graphics/Path;

    aget-object v3, v3, v18

    invoke-virtual {v3, v15, v13}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 135
    invoke-virtual {v12, v13}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 133
    add-int/lit8 v18, v18, 0x1

    goto :goto_4

    .line 144
    .end local v13    # "devClipPath":Landroid/graphics/Path;
    .end local v16    # "numPaths":I
    .end local v18    # "pathCount":I
    .restart local v9    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_b
    :try_start_1
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget v3, v3, Lcom/cerience/reader/render/ColorMode;->backColor:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_c

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/PathObj;->color:I

    const v4, 0xffffff

    if-ne v3, v4, :cond_c

    .line 145
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget v3, v3, Lcom/cerience/reader/render/ColorMode;->backColor:I

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 148
    :cond_c
    if-eqz v7, :cond_e

    .line 149
    if-eqz v11, :cond_d

    .line 150
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v3, v3, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 152
    :cond_d
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 153
    move-object/from16 v0, v17

    invoke-virtual {v12, v5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 155
    :cond_e
    if-eqz v8, :cond_6

    .line 157
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/PathObj;->userLineWidth:F

    mul-float v10, v3, v19

    .line 158
    .local v10, "adjStrokeWidth":F
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v10, v3

    if-gez v3, :cond_f

    .line 159
    const/high16 v10, 0x3f800000    # 1.0f

    .line 161
    :cond_f
    move-object/from16 v0, v17

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 162
    if-eqz v11, :cond_10

    .line 163
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v3, v3, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 165
    :cond_10
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 166
    move-object/from16 v0, v17

    invoke-virtual {v12, v5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_5

    .line 169
    .end local v9    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v10    # "adjStrokeWidth":F
    :catch_0
    move-exception v14

    .line 170
    .local v14, "e":Ljava/lang/Error;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Error rendering path"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 171
    .end local v14    # "e":Ljava/lang/Error;
    :catch_1
    move-exception v14

    .line 172
    .local v14, "e":Ljava/lang/Exception;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Exception rendering path"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_5
.end method

.method public setMiterLimit(F)V
    .locals 0
    .param p1, "miterLimitA"    # F

    .prologue
    .line 67
    iput p1, p0, Lcom/cerience/reader/render/PathObj;->miterLimit:F

    .line 68
    return-void
.end method
