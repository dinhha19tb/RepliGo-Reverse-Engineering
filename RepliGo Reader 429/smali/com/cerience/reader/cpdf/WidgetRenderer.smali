.class public Lcom/cerience/reader/cpdf/WidgetRenderer;
.super Ljava/lang/Object;
.source "WidgetRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    }
.end annotation


# static fields
.field protected static final DARK_GRAY:I = -0x7f7f80

.field protected static final DARK_RED:I = -0x410000

.field protected static final LIGHT_GRAY:I = -0x373738


# instance fields
.field widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 46
    return-void
.end method


# virtual methods
.method allowTextInput()Z
    .locals 1

    .prologue
    .line 49
    const/4 v0, 0x1

    return v0
.end method

.method protected calcAutoFontSize()F
    .locals 1

    .prologue
    .line 53
    const/4 v0, 0x0

    return v0
.end method

.method getFontRsrcName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    const/4 v0, 0x0

    return-object v0
.end method

.method protected renderAppearanceStream(Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    .locals 1
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 144
    const/4 v0, 0x0

    return-object v0
.end method

.method protected renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V
    .locals 23
    .param p1, "clipBox"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "devR"    # Lcom/cerience/reader/render/XYRect;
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
    .line 97
    .local p3, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v17

    .line 98
    .local v17, "borderStyle":I
    const/4 v3, 0x5

    move/from16 v0, v17

    if-ne v0, v3, :cond_1

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 100
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v5

    .line 101
    .local v5, "strokeWidth":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v3

    move/from16 v18, v0

    .line 102
    .local v18, "x1":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p2

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v0, v3

    move/from16 v19, v0

    .line 103
    .local v19, "x2":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p2

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v5, v7

    sub-float v20, v3, v7

    .line 105
    .local v20, "y":F
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 106
    .local v6, "path":Landroid/graphics/Path;
    move/from16 v0, v18

    move/from16 v1, v20

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 107
    move/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 108
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v4

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 109
    .local v2, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 141
    .end local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v5    # "strokeWidth":F
    .end local v6    # "path":Landroid/graphics/Path;
    .end local v18    # "x1":F
    .end local v19    # "x2":F
    .end local v20    # "y":F
    :cond_0
    :goto_0
    return-void

    .line 110
    :cond_1
    const/4 v3, 0x4

    move/from16 v0, v17

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    move/from16 v0, v17

    if-ne v0, v3, :cond_0

    .line 111
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v5

    .line 112
    .restart local v5    # "strokeWidth":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    add-float v18, v3, v5

    .line 113
    .restart local v18    # "x1":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v3, v3

    add-float v21, v3, v5

    .line 114
    .local v21, "y1":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p2

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    sub-float v19, v3, v5

    .line 115
    .restart local v19    # "x2":F
    move-object/from16 v0, p2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p2

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    sub-float v22, v3, v5

    .line 117
    .local v22, "y2":F
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 118
    .restart local v6    # "path":Landroid/graphics/Path;
    move/from16 v0, v18

    move/from16 v1, v22

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 119
    move/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 120
    move/from16 v0, v19

    move/from16 v1, v21

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 121
    sub-float v3, v19, v5

    add-float v7, v21, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 122
    add-float v3, v18, v5

    add-float v7, v21, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 123
    add-float v3, v18, v5

    sub-float v7, v22, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 124
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 125
    const/4 v3, 0x4

    move/from16 v0, v17

    if-ne v0, v3, :cond_3

    const v4, -0x7f7f80

    .line 126
    .local v4, "upperColor":I
    :goto_1
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    const/4 v7, 0x1

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 127
    .restart local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 129
    new-instance v6, Landroid/graphics/Path;

    .end local v6    # "path":Landroid/graphics/Path;
    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 130
    .restart local v6    # "path":Landroid/graphics/Path;
    move/from16 v0, v18

    move/from16 v1, v22

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 131
    move/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 132
    move/from16 v0, v19

    move/from16 v1, v21

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 133
    sub-float v3, v19, v5

    add-float v7, v21, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 134
    sub-float v3, v19, v5

    sub-float v7, v22, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 135
    add-float v3, v18, v5

    sub-float v7, v22, v5

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 136
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 137
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    .end local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const v9, -0x373738

    const/4 v12, 0x1

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v7, v2

    move-object/from16 v8, p1

    move v10, v5

    move-object v11, v6

    invoke-direct/range {v7 .. v16}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 138
    .restart local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 125
    .end local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v4    # "upperColor":I
    :cond_3
    const/4 v4, -0x1

    goto :goto_1
.end method

.method protected renderBorderStyle(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V
    .locals 10
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "userR"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 202
    iget-object v8, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    .line 203
    .local v0, "borderStyle":I
    const/4 v8, 0x5

    if-ne v0, v8, :cond_1

    iget-object v8, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 205
    iget-object v8, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v1

    .line 206
    .local v1, "strokeWidth":F
    const/4 v3, 0x0

    .line 207
    .local v3, "x1":F
    const/high16 v8, 0x40000000    # 2.0f

    div-float v5, v1, v8

    .line 208
    .local v5, "y":F
    iget v8, p2, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v8, v8

    const/high16 v9, 0x42c80000    # 100.0f

    div-float v4, v8, v9

    .line 210
    .local v4, "x2":F
    iget-object v8, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 211
    const/16 v8, 0xa

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 212
    const/4 v8, 0x4

    invoke-static {v3, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 213
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 214
    const/4 v8, 0x4

    invoke-static {v5, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 215
    const-string v8, " m\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 216
    const/4 v8, 0x4

    invoke-static {v4, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 217
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 218
    const/4 v8, 0x4

    invoke-static {v5, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 219
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 284
    .end local v1    # "strokeWidth":F
    .end local v3    # "x1":F
    .end local v4    # "x2":F
    .end local v5    # "y":F
    :cond_0
    :goto_0
    return-void

    .line 220
    :cond_1
    const/4 v8, 0x4

    if-eq v0, v8, :cond_2

    const/4 v8, 0x3

    if-ne v0, v8, :cond_0

    .line 221
    :cond_2
    iget-object v8, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserBorderWidth()F

    move-result v1

    .line 222
    .restart local v1    # "strokeWidth":F
    move v3, v1

    .line 223
    .restart local v3    # "x1":F
    move v6, v1

    .line 224
    .local v6, "y1":F
    iget v8, p2, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v8, v8

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v8, v9

    sub-float v4, v8, v1

    .line 225
    .restart local v4    # "x2":F
    iget v8, p2, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v8, v8

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v8, v9

    sub-float v7, v8, v1

    .line 227
    .local v7, "y2":F
    const/4 v8, 0x4

    if-ne v0, v8, :cond_3

    const v2, -0x7f7f80

    .line 228
    .local v2, "upperColor":I
    :goto_1
    new-instance v8, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v8, v2}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 229
    const/16 v8, 0xa

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 230
    const/4 v8, 0x4

    invoke-static {v3, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 231
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 232
    const/4 v8, 0x4

    invoke-static {v6, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 233
    const-string v8, " m\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 234
    const/4 v8, 0x4

    invoke-static {v3, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 235
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 236
    const/4 v8, 0x4

    invoke-static {v7, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 237
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 238
    const/4 v8, 0x4

    invoke-static {v4, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 239
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 240
    const/4 v8, 0x4

    invoke-static {v7, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 241
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 242
    sub-float v8, v4, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 243
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 244
    sub-float v8, v7, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 245
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 246
    add-float v8, v3, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 247
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 248
    sub-float v8, v7, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 249
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 250
    add-float v8, v3, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 251
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 252
    add-float v8, v6, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 253
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 254
    const-string v8, "f\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 256
    new-instance v8, Lcom/cerience/reader/cpdf/PdfColor;

    const v9, -0x373738

    invoke-direct {v8, v9}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 257
    const/16 v8, 0xa

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 258
    const/4 v8, 0x4

    invoke-static {v3, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 259
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 260
    const/4 v8, 0x4

    invoke-static {v6, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 261
    const-string v8, " m\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 262
    const/4 v8, 0x4

    invoke-static {v4, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 263
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 264
    const/4 v8, 0x4

    invoke-static {v6, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 265
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 266
    const/4 v8, 0x4

    invoke-static {v4, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 267
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 268
    const/4 v8, 0x4

    invoke-static {v7, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 269
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 270
    sub-float v8, v4, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 271
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 272
    sub-float v8, v7, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 273
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 274
    sub-float v8, v4, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 275
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 276
    add-float v8, v6, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 277
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 278
    add-float v8, v3, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 279
    const/16 v8, 0x20

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 280
    add-float v8, v6, v1

    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 281
    const-string v8, " l\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 282
    const-string v8, "f\n"

    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 227
    .end local v2    # "upperColor":I
    :cond_3
    const/4 v2, -0x1

    goto/16 :goto_1
.end method

.method protected renderBorders(Ljava/io/DataOutputStream;)V
    .locals 11
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v10, 0x64

    const/16 v6, 0xa

    const/high16 v9, 0x42c80000    # 100.0f

    const/16 v8, 0x20

    const/4 v7, 0x4

    .line 148
    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserBorderWidth()F

    move-result v3

    .line 150
    .local v3, "strokeWidth":F
    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v0

    .line 151
    .local v0, "fillColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 152
    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->write(I)V

    .line 155
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    .line 156
    .local v1, "foreColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 157
    const/4 v5, 0x1

    invoke-static {v1, v5}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p1, v6}, Ljava/io/DataOutputStream;->write(I)V

    .line 160
    :cond_1
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v3, v5

    if-eqz v5, :cond_2

    .line 161
    const/4 v5, 0x2

    invoke-static {v3, v5}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 162
    const-string v5, " w\n"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 165
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 168
    .local v4, "userRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 169
    const-string v5, "0 0 "

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 170
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    invoke-static {v5, v7, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 171
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 172
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-static {v5, v7, v10}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 173
    const-string v5, " re\n"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 174
    const-string v5, "f\n"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 178
    :cond_3
    invoke-virtual {p0, p1, v4}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderBorderStyle(Ljava/io/DataOutputStream;Lcom/cerience/reader/render/XYRect;)V

    .line 181
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v5

    if-eqz v5, :cond_5

    const/4 v5, 0x0

    cmpl-float v5, v3, v5

    if-eqz v5, :cond_5

    .line 182
    const/high16 v5, 0x40000000    # 2.0f

    div-float v2, v3, v5

    .line 183
    .local v2, "halfStrokeWidth":F
    invoke-static {v2, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 185
    invoke-static {v2, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 187
    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v6, 0x5a

    if-eq v5, v6, :cond_4

    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v6, 0x10e

    if-eq v5, v6, :cond_4

    iget-object v5, p0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v6, -0x5a

    if-ne v5, v6, :cond_6

    .line 188
    :cond_4
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v5, v5

    div-float/2addr v5, v9

    sub-float/2addr v5, v3

    invoke-static {v5, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 189
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 190
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v5, v5

    div-float/2addr v5, v9

    sub-float/2addr v5, v3

    invoke-static {v5, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 196
    :goto_0
    const-string v5, " re\n"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 197
    const-string v5, "S\n"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 199
    .end local v2    # "halfStrokeWidth":F
    :cond_5
    return-void

    .line 192
    .restart local v2    # "halfStrokeWidth":F
    :cond_6
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v5, v5

    div-float/2addr v5, v9

    sub-float/2addr v5, v3

    invoke-static {v5, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 193
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 194
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v5, v5

    div-float/2addr v5, v9

    sub-float/2addr v5, v3

    invoke-static {v5, v7}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 24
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
    .line 61
    new-instance v23, Ljava/util/Vector;

    invoke-direct/range {v23 .. v23}, Ljava/util/Vector;-><init>()V

    .line 62
    .local v23, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v21, p1

    .line 64
    .local v21, "clipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 65
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 66
    .local v4, "path":Landroid/graphics/Path;
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v5, v6

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v12, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, -0x1

    int-to-float v7, v11

    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v12, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, -0x1

    int-to-float v8, v11

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 67
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 68
    new-instance v5, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v7

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v6, v21

    move-object v9, v4

    invoke-direct/range {v5 .. v14}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 69
    .local v5, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v23

    invoke-virtual {v0, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 71
    .end local v4    # "path":Landroid/graphics/Path;
    .end local v5    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_0
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_1

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v6

    const/4 v11, 0x5

    if-eq v6, v11, :cond_1

    .line 72
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v14

    .line 73
    .local v14, "strokeWidth":F
    const/high16 v6, 0x40000000    # 2.0f

    div-float v22, v14, v6

    .line 74
    .local v22, "halfStrokeWidth":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v6, v6

    add-float v7, v6, v22

    .line 75
    .local v7, "x1":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    add-float v8, v6, v22

    .line 76
    .local v8, "y1":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v11

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    sub-float v9, v6, v22

    .line 77
    .local v9, "x2":F
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v11

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    sub-float v10, v6, v22

    .line 79
    .local v10, "y2":F
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 80
    .restart local v4    # "path":Landroid/graphics/Path;
    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v6, v4

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 81
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 82
    new-instance v5, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/WidgetRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v13

    const/16 v16, 0x2

    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v11, v5

    move-object/from16 v12, v21

    move-object v15, v4

    invoke-direct/range {v11 .. v20}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 83
    .restart local v5    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v23

    invoke-virtual {v0, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 87
    .end local v4    # "path":Landroid/graphics/Path;
    .end local v5    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v7    # "x1":F
    .end local v8    # "y1":F
    .end local v9    # "x2":F
    .end local v10    # "y2":F
    .end local v14    # "strokeWidth":F
    .end local v22    # "halfStrokeWidth":F
    :cond_1
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-object/from16 v2, p1

    move-object/from16 v3, v23

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V

    .line 89
    return-object v23
.end method

.method public renderToStream(Lcom/cerience/reader/render/XYRect;)[B
    .locals 1
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 93
    const/4 v0, 0x0

    return-object v0
.end method
