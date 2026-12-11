.class public Lcom/cerience/reader/cpdf/DrawingRenderer;
.super Lcom/cerience/reader/cpdf/AnnotRenderer;
.source "DrawingRenderer.java"


# static fields
.field private static final SHAPE_NONE:I = 0x1

.field private static final SHAPE_OVAL:I = 0x2

.field private static final SHAPE_RECT:I = 0x1


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 32
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/AnnotRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 33
    return-void
.end method


# virtual methods
.method protected getPathSegmentCount()I
    .locals 3

    .prologue
    const/16 v0, 0xc

    .line 79
    iget-object v1, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    if-ne v1, v0, :cond_1

    .line 80
    const/4 v0, 0x4

    .line 83
    :cond_0
    :goto_0
    return v0

    .line 81
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 83
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getShape()I
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 71
    iget-object v1, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/16 v2, 0xc

    if-ne v1, v2, :cond_1

    .line 75
    :cond_0
    :goto_0
    return v0

    .line 73
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 74
    const/4 v0, 0x2

    goto :goto_0
.end method

.method protected renderAppearanceStream(Ljava/io/DataOutputStream;)V
    .locals 8
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v7, 0xa

    .line 121
    iget-object v6, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserBorderWidth()F

    move-result v0

    .line 123
    .local v0, "borderWidth":F
    iget-object v6, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    .line 124
    .local v1, "fillColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 125
    const/4 v6, 0x0

    invoke-static {v1, v6}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 128
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    .line 129
    .local v2, "foreColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 130
    const/4 v6, 0x1

    invoke-static {v2, v6}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 133
    :cond_1
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, v0, v6

    if-eqz v6, :cond_2

    .line 134
    const/4 v6, 0x2

    invoke-static {v0, v6}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 135
    const-string v6, " w\n"

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 138
    :cond_2
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderOpacity(Ljava/io/DataOutputStream;)V

    .line 140
    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v6, v0

    float-to-int v4, v6

    .line 141
    .local v4, "strokeWidth":I
    div-int/lit8 v3, v4, 0x2

    .line 142
    .local v3, "halfStrokeWidth":I
    iget-object v6, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 143
    .local v5, "userRect":Lcom/cerience/reader/render/XYRect;
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v6, v3

    iput v6, v5, Lcom/cerience/reader/render/XYRect;->x:I

    .line 144
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v6, v3

    iput v6, v5, Lcom/cerience/reader/render/XYRect;->y:I

    .line 145
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v4

    iput v6, v5, Lcom/cerience/reader/render/XYRect;->width:I

    .line 146
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v6, v4

    iput v6, v5, Lcom/cerience/reader/render/XYRect;->height:I

    .line 149
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 150
    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderShape(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V

    .line 151
    const-string v6, "f\n"

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 155
    :cond_3
    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderBorderStyle(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V

    .line 158
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_4

    int-to-float v6, v4

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_4

    .line 159
    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderShape(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V

    .line 160
    const-string v6, "S\n"

    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 162
    :cond_4
    return-void
.end method

.method protected renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V
    .locals 0
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "clipBox"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "Lcom/cerience/reader/render/XYRect;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 118
    .local p3, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    return-void
.end method

.method protected renderBorderStyle(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "userR"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 255
    return-void
.end method

.method protected renderOpacity(Lcom/cerience/reader/render/RenderObj;)V
    .locals 4
    .param p1, "obj"    # Lcom/cerience/reader/render/RenderObj;

    .prologue
    .line 64
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getOpacity()I

    move-result v0

    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    .line 65
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getOpacity()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/cerience/reader/render/RenderObj;->setFillOpacity(D)V

    .line 66
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/cerience/reader/render/RenderObj;->setBlendMode(I)V

    .line 68
    :cond_0
    return-void
.end method

.method protected renderOpacity(Ljava/io/DataOutputStream;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 249
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getOpacity()I

    move-result v0

    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    .line 250
    const-string v0, "/R0 gs\n"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 251
    :cond_0
    return-void
.end method

.method protected renderPath(Lcom/cerience/reader/render/XYRect;F)Landroid/graphics/Path;
    .locals 24
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "strokeWidth"    # F

    .prologue
    .line 87
    const/high16 v6, 0x40000000    # 2.0f

    div-float v20, p2, v6

    .line 88
    .local v20, "halfStrokeWidth":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v6, v6

    add-float v2, v6, v20

    .line 89
    .local v2, "x1":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    add-float v3, v6, v20

    .line 90
    .local v3, "y1":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    sub-float v4, v6, v20

    .line 91
    .local v4, "x2":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    sub-float v5, v6, v20

    .line 93
    .local v5, "y2":F
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 94
    .local v1, "path":Landroid/graphics/Path;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->getShape()I

    move-result v21

    .line 95
    .local v21, "shape":I
    const/4 v6, 0x1

    move/from16 v0, v21

    if-ne v0, v6, :cond_1

    .line 96
    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 97
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 113
    :cond_0
    :goto_0
    return-object v1

    .line 98
    :cond_1
    const/4 v6, 0x2

    move/from16 v0, v21

    if-ne v0, v6, :cond_0

    .line 99
    add-float v6, v2, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float v18, v6, v7

    .line 100
    .local v18, "xMidpt":F
    add-float v6, v3, v5

    const/high16 v7, 0x40000000    # 2.0f

    div-float v12, v6, v7

    .line 102
    .local v12, "yMidpt":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v6, v6

    const v7, 0x3e8a3d71    # 0.27f

    mul-float v22, v6, v7

    .line 103
    .local v22, "xOffset":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v6, v6

    const v7, 0x3e8a3d71    # 0.27f

    mul-float v23, v6, v7

    .line 106
    .local v23, "yOffset":F
    move/from16 v0, v18

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 107
    add-float v7, v18, v22

    sub-float v10, v12, v23

    move-object v6, v1

    move v8, v3

    move v9, v4

    move v11, v4

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 108
    add-float v15, v12, v23

    add-float v16, v18, v22

    move-object v13, v1

    move v14, v4

    move/from16 v17, v5

    move/from16 v19, v5

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 109
    sub-float v7, v18, v22

    add-float v10, v12, v23

    move-object v6, v1

    move v8, v5

    move v9, v2

    move v11, v2

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 110
    sub-float v15, v12, v23

    sub-float v16, v18, v22

    move-object v13, v1

    move v14, v2

    move/from16 v17, v3

    move/from16 v19, v3

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 111
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto :goto_0
.end method

.method protected renderShape(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V
    .locals 13
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "userRect"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 165
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->getShape()I

    move-result v1

    .line 166
    .local v1, "shape":I
    const/4 v10, 0x1

    if-ne v1, v10, :cond_1

    .line 167
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->x:I

    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 168
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 169
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->y:I

    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 170
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 171
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->width:I

    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 172
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 173
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 174
    const-string v10, " re\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 246
    :cond_0
    :goto_0
    return-void

    .line 175
    :cond_1
    const/4 v10, 0x2

    if-ne v1, v10, :cond_0

    .line 176
    iget-object v10, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserBorderWidth()F

    move-result v0

    .line 178
    .local v0, "borderWidth":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v0, v11

    add-float v2, v10, v11

    .line 179
    .local v2, "x1":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v0, v11

    add-float v6, v10, v11

    .line 180
    .local v6, "y1":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v11, p2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v10, v11

    add-int/lit8 v10, v10, -0x1

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v0, v11

    sub-float v3, v10, v11

    .line 181
    .local v3, "x2":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v11, p2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v10, v11

    add-int/lit8 v10, v10, -0x1

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v0, v11

    sub-float v7, v10, v11

    .line 182
    .local v7, "y2":F
    add-float v10, v2, v3

    const/high16 v11, 0x40000000    # 2.0f

    div-float v4, v10, v11

    .line 183
    .local v4, "xMidpt":F
    add-float v10, v6, v7

    const/high16 v11, 0x40000000    # 2.0f

    div-float v8, v10, v11

    .line 185
    .local v8, "yMidpt":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const v11, 0x3e8a3d71    # 0.27f

    mul-float v5, v10, v11

    .line 186
    .local v5, "xOffset":F
    iget v10, p2, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v10, v10

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const v11, 0x3e8a3d71    # 0.27f

    mul-float v9, v10, v11

    .line 188
    .local v9, "yOffset":F
    const/4 v10, 0x4

    invoke-static {v4, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 189
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 190
    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 191
    const-string v10, " m\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 193
    add-float v10, v4, v5

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 194
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 195
    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 196
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 197
    const/4 v10, 0x4

    invoke-static {v3, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 198
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 199
    sub-float v10, v8, v9

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 200
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 201
    const/4 v10, 0x4

    invoke-static {v3, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 202
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 203
    const/4 v10, 0x4

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 204
    const-string v10, " c\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 206
    const/4 v10, 0x4

    invoke-static {v3, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 207
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 208
    add-float v10, v8, v9

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 209
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 210
    add-float v10, v4, v5

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 211
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 212
    const/4 v10, 0x4

    invoke-static {v7, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 213
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 214
    const/4 v10, 0x4

    invoke-static {v4, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 215
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 216
    const/4 v10, 0x4

    invoke-static {v7, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 217
    const-string v10, " c\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 219
    sub-float v10, v4, v5

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 220
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 221
    const/4 v10, 0x4

    invoke-static {v7, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 222
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 223
    const/4 v10, 0x4

    invoke-static {v2, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 224
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 225
    add-float v10, v8, v9

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 226
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 227
    const/4 v10, 0x4

    invoke-static {v2, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 228
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 229
    const/4 v10, 0x4

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 230
    const-string v10, " c\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 232
    const/4 v10, 0x4

    invoke-static {v2, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 233
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 234
    sub-float v10, v8, v9

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 235
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 236
    sub-float v10, v4, v5

    const/4 v11, 0x4

    invoke-static {v10, v11}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 237
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 238
    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 239
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 240
    const/4 v10, 0x4

    invoke-static {v4, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 241
    const/16 v10, 0x20

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->write(I)V

    .line 242
    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 243
    const-string v10, " c\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 244
    const-string v10, "h\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 13
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "rectIndex"    # I
    .param p3, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 36
    new-instance v11, Ljava/util/Vector;

    invoke-direct {v11}, Ljava/util/Vector;-><init>()V

    .line 37
    .local v11, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object v1, p1

    .line 38
    .local v1, "clipBox":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevBorderWidthF()F

    move-result v12

    .line 39
    .local v12, "strokeWidth":F
    iget-object v2, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v10

    .line 41
    .local v10, "fillColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v12

    invoke-virtual {p0, p1, v2}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderPath(Lcom/cerience/reader/render/XYRect;F)Landroid/graphics/Path;

    move-result-object v4

    .line 43
    .local v4, "path":Landroid/graphics/Path;
    new-instance v0, Lcom/cerience/reader/render/PathObj;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->getPathSegmentCount()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 44
    .local v0, "pathObj":Lcom/cerience/reader/render/PathObj;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 45
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderOpacity(Lcom/cerience/reader/render/RenderObj;)V

    .line 46
    invoke-virtual {v11, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 49
    .end local v0    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v4    # "path":Landroid/graphics/Path;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getBorderStyle()I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    const/4 v2, 0x0

    cmpl-float v2, v12, v2

    if-eqz v2, :cond_1

    .line 50
    invoke-virtual {p0, p1, v12}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderPath(Lcom/cerience/reader/render/XYRect;F)Landroid/graphics/Path;

    move-result-object v4

    .line 51
    .restart local v4    # "path":Landroid/graphics/Path;
    new-instance v0, Lcom/cerience/reader/render/PathObj;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/DrawingRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->getPathSegmentCount()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v3, v12

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 52
    .restart local v0    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 53
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderOpacity(Lcom/cerience/reader/render/RenderObj;)V

    .line 54
    invoke-virtual {v11, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 58
    .end local v0    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v4    # "path":Landroid/graphics/Path;
    :cond_1
    invoke-virtual {p0, p1, v1, v11}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V

    .line 60
    return-object v11
.end method
