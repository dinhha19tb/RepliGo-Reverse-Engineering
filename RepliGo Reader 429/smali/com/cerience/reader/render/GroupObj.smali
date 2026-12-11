.class public Lcom/cerience/reader/render/GroupObj;
.super Lcom/cerience/reader/render/RenderObj;
.source "GroupObj.java"


# static fields
.field public static final PATHFLAG_FILLTYPE_EOFILL:S = 0x4s

.field public static final PATHFLAG_NONE:S = 0x0s

.field public static final PATHFLAG_STROKE_ROUNDED:S = 0x8s

.field public static final PATHFLAG_STYLE_FILL:S = 0x1s

.field public static final PATHFLAG_STYLE_STROKE:S = 0x2s

.field public static final SVGAVAILABLE:Z


# instance fields
.field isolated:Z

.field knockout:Z

.field public objs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;IZZLcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V
    .locals 6
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "colorA"    # I
    .param p3, "isolatedA"    # Z
    .param p4, "knockoutA"    # Z
    .param p5, "clipBoxA"    # Lcom/cerience/reader/render/XYRect;
    .param p6, "clipPathsA"    # [Landroid/graphics/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZZ",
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
    .line 57
    .local p7, "softMaskObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p5

    move-object v4, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 58
    iput-boolean p3, p0, Lcom/cerience/reader/render/GroupObj;->isolated:Z

    .line 59
    iput-boolean p4, p0, Lcom/cerience/reader/render/GroupObj;->knockout:Z

    .line 60
    return-void
.end method


# virtual methods
.method public getObjSize()I
    .locals 5

    .prologue
    .line 63
    const/4 v3, 0x0

    .line 64
    .local v3, "size":I
    iget-object v4, p0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    if-eqz v4, :cond_0

    .line 65
    iget-object v4, p0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v1

    .line 66
    .local v1, "numObjs":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_1

    .line 71
    .end local v0    # "i":I
    .end local v1    # "numObjs":I
    :cond_0
    return v3

    .line 67
    .restart local v0    # "i":I
    .restart local v1    # "numObjs":I
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v4, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/RenderObj;

    .line 68
    .local v2, "ro":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v4

    add-int/2addr v3, v4

    .line 66
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 59
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 80
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/RenderComps;->userClip:Lcom/cerience/reader/render/XYRect;

    invoke-static {v8, v9}, Lcom/cerience/reader/render/XYRect;->intersects(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 288
    :goto_0
    return-void

    .line 84
    :cond_0
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    move-object/from16 v23, v0

    .line 85
    .local v23, "c":Landroid/graphics/Canvas;
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v40, v0

    .line 87
    .local v40, "p":Landroid/graphics/Paint;
    const/4 v8, 0x0

    move-object/from16 v0, v40

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 88
    const/16 v8, 0xff

    move-object/from16 v0, v40

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 89
    const/4 v8, 0x1

    move-object/from16 v0, v40

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 90
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/render/GroupObj;->color:I

    const/high16 v9, -0x1000000

    or-int/2addr v8, v9

    move-object/from16 v0, v40

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 91
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v8, :cond_1

    .line 92
    move-object/from16 v0, p0

    move-object/from16 v1, v40

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/GroupObj;->setPaintExtraParms(Landroid/graphics/Paint;Lcom/cerience/reader/render/RenderComps;)V

    .line 94
    :cond_1
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Canvas;->save()I

    .line 96
    const/16 v24, 0x0

    .line 97
    .local v24, "devClipBox":Landroid/graphics/RectF;
    const/16 v25, 0x0

    .line 98
    .local v25, "devClipPath":Landroid/graphics/Path;
    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v8, v8

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v9, v9

    div-float v48, v8, v9

    .line 99
    .local v48, "scale":F
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->matrix:Landroid/graphics/Matrix;

    move-object/from16 v35, v0

    .line 100
    .local v35, "matrix":Landroid/graphics/Matrix;
    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Matrix;->reset()V

    .line 101
    move-object/from16 v0, v35

    move/from16 v1, v48

    move/from16 v2, v48

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 102
    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v8, v8

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v9, v9

    move-object/from16 v0, v35

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 103
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v8, :cond_2

    .line 104
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v8}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v24

    .line 105
    move-object/from16 v0, v24

    iget v8, v0, Landroid/graphics/RectF;->left:F

    mul-float v8, v8, v48

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    move-object/from16 v0, v24

    iput v8, v0, Landroid/graphics/RectF;->left:F

    .line 106
    move-object/from16 v0, v24

    iget v8, v0, Landroid/graphics/RectF;->top:F

    mul-float v8, v8, v48

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    move-object/from16 v0, v24

    iput v8, v0, Landroid/graphics/RectF;->top:F

    .line 107
    move-object/from16 v0, v24

    iget v8, v0, Landroid/graphics/RectF;->right:F

    mul-float v8, v8, v48

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    move-object/from16 v0, v24

    iput v8, v0, Landroid/graphics/RectF;->right:F

    .line 108
    move-object/from16 v0, v24

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    mul-float v8, v8, v48

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    move-object/from16 v0, v24

    iput v8, v0, Landroid/graphics/RectF;->bottom:F

    .line 109
    invoke-virtual/range {v23 .. v24}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 111
    :cond_2
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userClipPaths:[Landroid/graphics/Path;

    if-eqz v8, :cond_3

    .line 112
    new-instance v25, Landroid/graphics/Path;

    .end local v25    # "devClipPath":Landroid/graphics/Path;
    invoke-direct/range {v25 .. v25}, Landroid/graphics/Path;-><init>()V

    .line 113
    .restart local v25    # "devClipPath":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userClipPaths:[Landroid/graphics/Path;

    array-length v0, v8

    move/from16 v38, v0

    .line 114
    .local v38, "numPaths":I
    const/16 v44, 0x0

    .local v44, "pathCount":I
    :goto_1
    move/from16 v0, v44

    move/from16 v1, v38

    if-lt v0, v1, :cond_9

    .line 119
    .end local v38    # "numPaths":I
    .end local v44    # "pathCount":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    if-eqz v8, :cond_8

    .line 122
    :try_start_0
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v8, v1}, Lcom/cerience/reader/render/GroupObj;->calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;

    move-result-object v42

    .line 123
    .local v42, "paintBBoxF":Landroid/graphics/RectF;
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v8}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v8

    move-object/from16 v0, v42

    invoke-virtual {v0, v8}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    .line 124
    if-eqz v24, :cond_4

    .line 125
    move-object/from16 v0, v42

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    .line 127
    :cond_4
    new-instance v41, Landroid/graphics/Rect;

    invoke-direct/range {v41 .. v41}, Landroid/graphics/Rect;-><init>()V

    .line 128
    .local v41, "paintBBox":Landroid/graphics/Rect;
    move-object/from16 v0, v42

    move-object/from16 v1, v41

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 129
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->left:I

    if-le v8, v9, :cond_8

    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->top:I

    if-le v8, v9, :cond_8

    .line 130
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_1b

    .line 131
    const/16 v21, 0x0

    .line 133
    .local v21, "bCancelled":Z
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->right:I

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->left:I

    sub-int v15, v8, v9

    .line 134
    .local v15, "paintBBoxWidth":I
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->top:I

    sub-int v43, v8, v9

    .line 136
    .local v43, "paintBBoxHeight":I
    const v8, 0x3d090

    div-int v36, v8, v15

    .line 137
    .local v36, "maxHeight":I
    move/from16 v0, v36

    move/from16 v1, v43

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v55

    .line 138
    .local v55, "stripHeight":I
    move/from16 v22, v55

    .line 140
    .local v22, "bitmapHeight":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/GroupObj;->getSoftMaskObjs()Ljava/util/Vector;

    move-result-object v52

    .line 141
    .local v52, "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v6, 0x0

    .line 142
    .local v6, "softMaskBitmap":Landroid/graphics/Bitmap;
    const/16 v51, 0x0

    .line 143
    .local v51, "softMaskCanvas":Landroid/graphics/Canvas;
    const/16 v53, 0x0

    .line 144
    .local v53, "softMaskPaint":Landroid/graphics/Paint;
    const/4 v4, 0x0

    .line 145
    .local v4, "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    if-eqz v52, :cond_1e

    .line 146
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v22

    invoke-static {v15, v0, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v50

    .line 147
    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .local v50, "softMaskBitmap":Landroid/graphics/Bitmap;
    new-instance v51, Landroid/graphics/Canvas;

    .end local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    move-object/from16 v0, v51

    move-object/from16 v1, v50

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 148
    .restart local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    new-instance v53, Landroid/graphics/Paint;

    .end local v53    # "softMaskPaint":Landroid/graphics/Paint;
    invoke-direct/range {v53 .. v53}, Landroid/graphics/Paint;-><init>()V

    .line 149
    .restart local v53    # "softMaskPaint":Landroid/graphics/Paint;
    new-instance v4, Lcom/cerience/reader/render/RenderComps;

    .end local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    move-object/from16 v0, v51

    move-object/from16 v1, v53

    move-object/from16 v2, v50

    invoke-direct {v4, v0, v1, v2}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 150
    .restart local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v10, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual/range {v4 .. v10}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 151
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->left:I

    neg-int v8, v8

    int-to-float v8, v8

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->top:I

    neg-int v9, v9

    int-to-float v9, v9

    move-object/from16 v0, v51

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 154
    :goto_2
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v22

    invoke-static {v15, v0, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v28

    .line 155
    .local v28, "groupBitmap":Landroid/graphics/Bitmap;
    new-instance v29, Landroid/graphics/Canvas;

    move-object/from16 v0, v29

    move-object/from16 v1, v28

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 156
    .local v29, "groupCanvas":Landroid/graphics/Canvas;
    new-instance v31, Landroid/graphics/Paint;

    invoke-direct/range {v31 .. v31}, Landroid/graphics/Paint;-><init>()V

    .line 157
    .local v31, "groupPaint":Landroid/graphics/Paint;
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v46, v0

    .line 158
    .local v46, "rc":Lcom/cerience/reader/render/RenderContext;
    new-instance v5, Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, v29

    move-object/from16 v1, v31

    move-object/from16 v2, v28

    move-object/from16 v3, v46

    invoke-direct {v5, v0, v1, v2, v3}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Lcom/cerience/reader/render/RenderContext;)V

    .line 159
    .local v5, "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p1

    iget-object v10, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual/range {v5 .. v11}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 160
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->left:I

    neg-int v8, v8

    int-to-float v8, v8

    move-object/from16 v0, v41

    iget v9, v0, Landroid/graphics/Rect;->top:I

    neg-int v9, v9

    int-to-float v9, v9

    move-object/from16 v0, v29

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 162
    const/16 v56, 0x0

    .line 163
    .local v56, "stripOffset":I
    new-instance v54, Landroid/graphics/Rect;

    move-object/from16 v0, v54

    move-object/from16 v1, v41

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .local v54, "stripBBox":Landroid/graphics/Rect;
    move-object/from16 v6, v50

    .line 164
    .end local v50    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    :cond_5
    :goto_3
    move/from16 v0, v56

    move/from16 v1, v43

    if-ge v0, v1, :cond_6

    if-eqz v21, :cond_a

    .line 253
    :cond_6
    if-eqz v6, :cond_7

    .line 254
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 255
    const/4 v6, 0x0

    .line 257
    :cond_7
    invoke-virtual/range {v28 .. v28}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1

    .line 287
    .end local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v15    # "paintBBoxWidth":I
    .end local v21    # "bCancelled":Z
    .end local v22    # "bitmapHeight":I
    .end local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .end local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .end local v31    # "groupPaint":Landroid/graphics/Paint;
    .end local v36    # "maxHeight":I
    .end local v41    # "paintBBox":Landroid/graphics/Rect;
    .end local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .end local v43    # "paintBBoxHeight":I
    .end local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .end local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .end local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .end local v54    # "stripBBox":Landroid/graphics/Rect;
    .end local v55    # "stripHeight":I
    .end local v56    # "stripOffset":I
    :cond_8
    :goto_4
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_0

    .line 115
    .restart local v38    # "numPaths":I
    .restart local v44    # "pathCount":I
    :cond_9
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->userClipPaths:[Landroid/graphics/Path;

    aget-object v8, v8, v44

    move-object/from16 v0, v35

    move-object/from16 v1, v25

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 116
    move-object/from16 v0, v23

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 114
    add-int/lit8 v44, v44, 0x1

    goto/16 :goto_1

    .line 165
    .end local v38    # "numPaths":I
    .end local v44    # "pathCount":I
    .restart local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v15    # "paintBBoxWidth":I
    .restart local v21    # "bCancelled":Z
    .restart local v22    # "bitmapHeight":I
    .restart local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .restart local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .restart local v31    # "groupPaint":Landroid/graphics/Paint;
    .restart local v36    # "maxHeight":I
    .restart local v41    # "paintBBox":Landroid/graphics/Rect;
    .restart local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .restart local v43    # "paintBBoxHeight":I
    .restart local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .restart local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .restart local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .restart local v54    # "stripBBox":Landroid/graphics/Rect;
    .restart local v55    # "stripHeight":I
    .restart local v56    # "stripOffset":I
    :cond_a
    sub-int v8, v43, v56

    :try_start_1
    move/from16 v0, v55

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v55

    .line 166
    move-object/from16 v0, v41

    iget v8, v0, Landroid/graphics/Rect;->top:I

    add-int v8, v8, v56

    move-object/from16 v0, v54

    iput v8, v0, Landroid/graphics/Rect;->top:I

    .line 167
    move-object/from16 v0, v54

    iget v8, v0, Landroid/graphics/Rect;->top:I

    add-int v8, v8, v55

    move-object/from16 v0, v54

    iput v8, v0, Landroid/graphics/Rect;->bottom:I

    .line 169
    move/from16 v0, v22

    move/from16 v1, v55

    if-eq v0, v1, :cond_c

    .line 170
    move/from16 v22, v55

    .line 171
    if-eqz v52, :cond_b

    .line 172
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 173
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v22

    invoke-static {v15, v0, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 174
    move-object/from16 v0, v51

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 176
    :cond_b
    invoke-virtual/range {v28 .. v28}, Landroid/graphics/Bitmap;->recycle()V

    .line 177
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v22

    invoke-static {v15, v0, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v28

    .line 178
    move-object/from16 v0, v29

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 181
    :cond_c
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v8, v8, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/4 v9, 0x1

    if-ne v8, v9, :cond_10

    .line 182
    const/4 v8, -0x1

    move-object/from16 v0, v28

    invoke-virtual {v0, v8}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 194
    :goto_5
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v37

    .line 195
    .local v37, "numObjs":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_6
    move/from16 v0, v37

    if-ge v11, v0, :cond_d

    if-eqz v21, :cond_13

    .line 202
    :cond_d
    if-nez v21, :cond_5

    .line 204
    if-eqz v52, :cond_e

    .line 206
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 207
    invoke-virtual/range {v52 .. v52}, Ljava/util/Vector;->size()I

    move-result v39

    .line 208
    .local v39, "numSoftMaskObjs":I
    const/4 v11, 0x0

    :goto_7
    move/from16 v0, v39

    if-lt v11, v0, :cond_15

    .line 228
    new-array v7, v15, [I

    .line 229
    .local v7, "softMaskLine":[I
    new-array v0, v15, [I

    move-object/from16 v30, v0

    .line 230
    .local v30, "groupLine":[I
    const/4 v11, 0x0

    :goto_8
    move/from16 v0, v55

    if-lt v11, v0, :cond_18

    .line 243
    .end local v7    # "softMaskLine":[I
    .end local v30    # "groupLine":[I
    .end local v39    # "numSoftMaskObjs":I
    :cond_e
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    const/4 v9, 0x0

    move-object/from16 v0, p1

    iget-object v10, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, v28

    move-object/from16 v1, v54

    invoke-virtual {v8, v0, v9, v1, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 245
    if-eqz v51, :cond_f

    .line 246
    const/4 v8, 0x0

    move/from16 v0, v55

    neg-int v9, v0

    int-to-float v9, v9

    move-object/from16 v0, v51

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 248
    :cond_f
    const/4 v8, 0x0

    move/from16 v0, v55

    neg-int v9, v0

    int-to-float v9, v9

    move-object/from16 v0, v29

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 249
    add-int v56, v56, v55

    goto/16 :goto_3

    .line 183
    .end local v11    # "i":I
    .end local v37    # "numObjs":I
    :cond_10
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/render/GroupObj;->isolated:Z

    if-nez v8, :cond_11

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    if-nez v8, :cond_12

    .line 185
    :cond_11
    const/4 v8, 0x0

    move-object/from16 v0, v28

    invoke-virtual {v0, v8}, Landroid/graphics/Bitmap;->eraseColor(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    .line 279
    .end local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v15    # "paintBBoxWidth":I
    .end local v21    # "bCancelled":Z
    .end local v22    # "bitmapHeight":I
    .end local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .end local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .end local v31    # "groupPaint":Landroid/graphics/Paint;
    .end local v36    # "maxHeight":I
    .end local v41    # "paintBBox":Landroid/graphics/Rect;
    .end local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .end local v43    # "paintBBoxHeight":I
    .end local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .end local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .end local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .end local v54    # "stripBBox":Landroid/graphics/Rect;
    .end local v55    # "stripHeight":I
    .end local v56    # "stripOffset":I
    :catch_0
    move-exception v26

    .line 281
    .local v26, "e":Ljava/lang/Exception;
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "GroupObj: Rendering Exception"

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 189
    .end local v26    # "e":Ljava/lang/Exception;
    .restart local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v15    # "paintBBoxWidth":I
    .restart local v21    # "bCancelled":Z
    .restart local v22    # "bitmapHeight":I
    .restart local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .restart local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .restart local v31    # "groupPaint":Landroid/graphics/Paint;
    .restart local v36    # "maxHeight":I
    .restart local v41    # "paintBBox":Landroid/graphics/Rect;
    .restart local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .restart local v43    # "paintBBoxHeight":I
    .restart local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .restart local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .restart local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .restart local v54    # "stripBBox":Landroid/graphics/Rect;
    .restart local v55    # "stripHeight":I
    .restart local v56    # "stripOffset":I
    :cond_12
    :try_start_2
    new-instance v32, Landroid/graphics/Matrix;

    invoke-direct/range {v32 .. v32}, Landroid/graphics/Matrix;-><init>()V

    .line 190
    .local v32, "inverse":Landroid/graphics/Matrix;
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v8

    move-object/from16 v0, v32

    invoke-virtual {v8, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 191
    iget-object v8, v5, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    const/4 v10, 0x0

    move-object/from16 v0, v32

    invoke-virtual {v8, v9, v0, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_5

    .line 282
    .end local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v15    # "paintBBoxWidth":I
    .end local v21    # "bCancelled":Z
    .end local v22    # "bitmapHeight":I
    .end local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .end local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .end local v31    # "groupPaint":Landroid/graphics/Paint;
    .end local v32    # "inverse":Landroid/graphics/Matrix;
    .end local v36    # "maxHeight":I
    .end local v41    # "paintBBox":Landroid/graphics/Rect;
    .end local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .end local v43    # "paintBBoxHeight":I
    .end local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .end local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .end local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .end local v54    # "stripBBox":Landroid/graphics/Rect;
    .end local v55    # "stripHeight":I
    .end local v56    # "stripOffset":I
    :catch_1
    move-exception v26

    .line 284
    .local v26, "e":Ljava/lang/Error;
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "GroupObj: Rendering Error"

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 196
    .end local v26    # "e":Ljava/lang/Error;
    .restart local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v11    # "i":I
    .restart local v15    # "paintBBoxWidth":I
    .restart local v21    # "bCancelled":Z
    .restart local v22    # "bitmapHeight":I
    .restart local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .restart local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .restart local v31    # "groupPaint":Landroid/graphics/Paint;
    .restart local v36    # "maxHeight":I
    .restart local v37    # "numObjs":I
    .restart local v41    # "paintBBox":Landroid/graphics/Rect;
    .restart local v42    # "paintBBoxF":Landroid/graphics/RectF;
    .restart local v43    # "paintBBoxHeight":I
    .restart local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .restart local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .restart local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .restart local v54    # "stripBBox":Landroid/graphics/Rect;
    .restart local v55    # "stripHeight":I
    .restart local v56    # "stripOffset":I
    :cond_13
    :try_start_3
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v8, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Lcom/cerience/reader/render/RenderObj;

    .line 197
    .local v47, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v47

    invoke-virtual {v0, v5}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 198
    if-eqz v46, :cond_14

    .line 199
    invoke-virtual/range {v46 .. v46}, Lcom/cerience/reader/render/RenderContext;->isCancelled()Z

    move-result v21

    .line 195
    :cond_14
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_6

    .line 209
    .end local v47    # "ro":Lcom/cerience/reader/render/RenderObj;
    .restart local v39    # "numSoftMaskObjs":I
    :cond_15
    move-object/from16 v0, v52

    invoke-virtual {v0, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Lcom/cerience/reader/render/RenderObj;

    .line 210
    .restart local v47    # "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v47

    instance-of v8, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v8, :cond_17

    .line 212
    move-object/from16 v0, v47

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v33, v0

    .line 213
    .local v33, "io":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v33

    iget-object v0, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v27, v0

    .line 214
    .local v27, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v27, :cond_16

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_16

    .line 215
    move-object/from16 v0, v33

    iget-object v8, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v8, v1}, Lcom/cerience/reader/render/GroupObj;->calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;

    move-result-object v49

    .line 216
    .local v49, "softDevBBox":Landroid/graphics/RectF;
    new-instance v57, Landroid/graphics/RectF;

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapWidth()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmapHeight()I

    move-result v12

    int-to-float v12, v12

    move-object/from16 v0, v57

    invoke-direct {v0, v8, v9, v10, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 217
    .local v57, "transBBox":Landroid/graphics/RectF;
    new-instance v58, Landroid/graphics/Matrix;

    invoke-direct/range {v58 .. v58}, Landroid/graphics/Matrix;-><init>()V

    .line 218
    .local v58, "transMatrix":Landroid/graphics/Matrix;
    sget-object v8, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    move-object/from16 v0, v58

    move-object/from16 v1, v57

    move-object/from16 v2, v49

    invoke-virtual {v0, v1, v2, v8}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 219
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    move-object/from16 v0, v51

    move-object/from16 v1, v58

    move-object/from16 v2, v53

    invoke-virtual {v0, v8, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 208
    .end local v27    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v33    # "io":Lcom/cerience/reader/render/ImageObj;
    .end local v49    # "softDevBBox":Landroid/graphics/RectF;
    .end local v57    # "transBBox":Landroid/graphics/RectF;
    .end local v58    # "transMatrix":Landroid/graphics/Matrix;
    :cond_16
    :goto_9
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_7

    .line 221
    :cond_17
    move-object/from16 v0, v47

    instance-of v8, v0, Lcom/cerience/reader/render/PathObj;

    if-eqz v8, :cond_16

    .line 223
    move-object/from16 v0, v47

    check-cast v0, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v45, v0

    .line 224
    .local v45, "po":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v45

    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PathObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_9

    .line 231
    .end local v45    # "po":Lcom/cerience/reader/render/PathObj;
    .end local v47    # "ro":Lcom/cerience/reader/render/RenderObj;
    .restart local v7    # "softMaskLine":[I
    .restart local v30    # "groupLine":[I
    :cond_18
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x1

    move v9, v15

    move v12, v15

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 232
    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x1

    move-object/from16 v12, v28

    move-object/from16 v13, v30

    move/from16 v17, v11

    move/from16 v18, v15

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 233
    const/16 v34, 0x0

    .local v34, "j":I
    :goto_a
    move/from16 v0, v34

    if-lt v0, v15, :cond_19

    .line 239
    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x1

    move-object/from16 v12, v28

    move-object/from16 v13, v30

    move/from16 v17, v11

    move/from16 v18, v15

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 230
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_8

    .line 234
    :cond_19
    aget v8, v7, v34

    const v9, 0xff00

    and-int v20, v8, v9

    .line 235
    .local v20, "b":I
    const v8, 0xff00

    move/from16 v0, v20

    if-eq v0, v8, :cond_1a

    aget v8, v30, v34

    const/high16 v9, -0x1000000

    and-int/2addr v8, v9

    if-eqz v8, :cond_1a

    .line 236
    aget v8, v30, v34

    const v9, 0xffffff

    and-int/2addr v8, v9

    shl-int/lit8 v9, v20, 0x10

    or-int/2addr v8, v9

    aput v8, v30, v34

    .line 233
    :cond_1a
    add-int/lit8 v34, v34, 0x1

    goto :goto_a

    .line 263
    .end local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v5    # "groupRenderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .end local v7    # "softMaskLine":[I
    .end local v11    # "i":I
    .end local v15    # "paintBBoxWidth":I
    .end local v20    # "b":I
    .end local v21    # "bCancelled":Z
    .end local v22    # "bitmapHeight":I
    .end local v28    # "groupBitmap":Landroid/graphics/Bitmap;
    .end local v29    # "groupCanvas":Landroid/graphics/Canvas;
    .end local v30    # "groupLine":[I
    .end local v31    # "groupPaint":Landroid/graphics/Paint;
    .end local v34    # "j":I
    .end local v36    # "maxHeight":I
    .end local v37    # "numObjs":I
    .end local v39    # "numSoftMaskObjs":I
    .end local v43    # "paintBBoxHeight":I
    .end local v46    # "rc":Lcom/cerience/reader/render/RenderContext;
    .end local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .end local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .end local v54    # "stripBBox":Landroid/graphics/Rect;
    .end local v55    # "stripHeight":I
    .end local v56    # "stripOffset":I
    :cond_1b
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v37

    .line 264
    .restart local v37    # "numObjs":I
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_b
    move/from16 v0, v37

    if-ge v11, v0, :cond_8

    .line 265
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {v8, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Lcom/cerience/reader/render/RenderObj;

    .line 266
    .restart local v47    # "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v8, v8, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/4 v9, 0x1

    if-ne v8, v9, :cond_1d

    .line 267
    const/4 v8, 0x1

    move-object/from16 v0, v47

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/RenderObj;->setBlendMode(I)V

    .line 268
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, v47

    invoke-virtual {v0, v8, v9}, Lcom/cerience/reader/render/RenderObj;->setFillOpacity(D)V

    .line 269
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, v47

    invoke-virtual {v0, v8, v9}, Lcom/cerience/reader/render/RenderObj;->setStrokeOpacity(D)V

    .line 274
    :cond_1c
    :goto_c
    move-object/from16 v0, v47

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 264
    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    .line 270
    :cond_1d
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v8, v8, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    const/16 v9, 0xff

    if-eq v8, v9, :cond_1c

    .line 271
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v8, v8, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    int-to-double v8, v8

    const-wide v12, 0x406fe00000000000L    # 255.0

    div-double/2addr v8, v12

    move-object/from16 v0, v47

    invoke-virtual {v0, v8, v9}, Lcom/cerience/reader/render/RenderObj;->setFillOpacity(D)V

    .line 272
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/render/GroupObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v8, v8, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    int-to-double v8, v8

    const-wide v12, 0x406fe00000000000L    # 255.0

    div-double/2addr v8, v12

    move-object/from16 v0, v47

    invoke-virtual {v0, v8, v9}, Lcom/cerience/reader/render/RenderObj;->setStrokeOpacity(D)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_c

    .end local v11    # "i":I
    .end local v37    # "numObjs":I
    .end local v47    # "ro":Lcom/cerience/reader/render/RenderObj;
    .restart local v4    # "softMaskRenderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v15    # "paintBBoxWidth":I
    .restart local v21    # "bCancelled":Z
    .restart local v22    # "bitmapHeight":I
    .restart local v36    # "maxHeight":I
    .restart local v43    # "paintBBoxHeight":I
    .restart local v51    # "softMaskCanvas":Landroid/graphics/Canvas;
    .restart local v52    # "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v53    # "softMaskPaint":Landroid/graphics/Paint;
    .restart local v55    # "stripHeight":I
    :cond_1e
    move-object/from16 v50, v6

    .end local v6    # "softMaskBitmap":Landroid/graphics/Bitmap;
    .restart local v50    # "softMaskBitmap":Landroid/graphics/Bitmap;
    goto/16 :goto_2
.end method

.method public setObjs(Ljava/util/Vector;)V
    .locals 0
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
    .line 75
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iput-object p1, p0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    .line 76
    return-void
.end method
