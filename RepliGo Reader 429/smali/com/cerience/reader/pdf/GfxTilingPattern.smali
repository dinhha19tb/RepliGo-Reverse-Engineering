.class Lcom/cerience/reader/pdf/GfxTilingPattern;
.super Lcom/cerience/reader/pdf/GfxPattern;
.source "GfxTilingPattern.java"


# instance fields
.field private bbox:[F

.field private contentStream:Lcom/cerience/reader/pdf/PDFStream;

.field private matrix:[F

.field private paintType:I

.field private resDict:Lcom/cerience/reader/pdf/PDFDict;

.field private tilingType:I

.field private xStep:F

.field private yStep:F


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 161
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxPattern;-><init>()V

    .line 23
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    .line 26
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    .line 161
    return-void
.end method

.method constructor <init>(II[FFFLcom/cerience/reader/pdf/PDFDict;[FLcom/cerience/reader/pdf/PDFStream;)V
    .locals 5
    .param p1, "paintTypeA"    # I
    .param p2, "tilingTypeA"    # I
    .param p3, "bboxA"    # [F
    .param p4, "xStepA"    # F
    .param p5, "yStepA"    # F
    .param p6, "resDictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p7, "matrixA"    # [F
    .param p8, "contentStreamA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v4, 0x6

    const/4 v3, 0x4

    .line 106
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/cerience/reader/pdf/GfxPattern;-><init>(I)V

    .line 23
    new-array v1, v3, [F

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    .line 26
    new-array v1, v4, [F

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    .line 110
    iput p1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->paintType:I

    .line 111
    iput p2, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->tilingType:I

    .line 112
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v3, :cond_0

    .line 115
    iput p4, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->xStep:F

    .line 116
    iput p5, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->yStep:F

    .line 117
    iput-object p6, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->resDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 118
    const/4 v0, 0x0

    :goto_1
    if-lt v0, v4, :cond_1

    .line 121
    iput-object p8, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->contentStream:Lcom/cerience/reader/pdf/PDFStream;

    .line 122
    return-void

    .line 113
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    aget v2, p3, v0

    aput v2, v1, v0

    .line 112
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 119
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    aget v2, p7, v0

    aput v2, v1, v0

    .line 118
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method static parse2(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxTilingPattern;
    .locals 14
    .param p0, "patObj"    # Ljava/lang/Object;

    .prologue
    .line 32
    const/4 v0, 0x4

    new-array v3, v0, [F

    .line 33
    .local v3, "bboxA":[F
    const/4 v0, 0x6

    new-array v7, v0, [F

    .line 39
    .local v7, "matrixA":[F
    instance-of v0, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v0, :cond_0

    .line 40
    const/4 v0, 0x0

    .line 98
    :goto_0
    return-object v0

    :cond_0
    move-object v0, p0

    .line 42
    check-cast v0, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v9

    .line 44
    .local v9, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v0, "/PaintType"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .local v11, "obj1":Ljava/lang/Object;
    instance-of v0, v11, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 45
    check-cast v11, Ljava/lang/Integer;

    .end local v11    # "obj1":Ljava/lang/Object;
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 50
    .local v1, "paintTypeA":I
    :goto_1
    const-string v0, "/TilingType"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "obj1":Ljava/lang/Object;
    instance-of v0, v11, Ljava/lang/Integer;

    if-eqz v0, :cond_3

    .line 51
    check-cast v11, Ljava/lang/Integer;

    .end local v11    # "obj1":Ljava/lang/Object;
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 56
    .local v2, "tilingTypeA":I
    :goto_2
    const/4 v0, 0x0

    const/4 v8, 0x1

    const/4 v13, 0x0

    aput v13, v3, v8

    aput v13, v3, v0

    .line 57
    const/4 v0, 0x2

    const/4 v8, 0x3

    const/high16 v13, 0x3f800000    # 1.0f

    aput v13, v3, v8

    aput v13, v3, v0

    .line 58
    const-string v0, "/BBox"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "obj1":Ljava/lang/Object;
    instance-of v0, v11, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_6

    move-object v0, v11

    .line 59
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v0

    const/4 v8, 0x4

    if-ne v0, v8, :cond_6

    .line 60
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_3
    const/4 v0, 0x4

    if-lt v10, v0, :cond_4

    .line 68
    .end local v10    # "i":I
    :goto_4
    const-string v0, "/XStep"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    instance-of v0, v11, Ljava/lang/Number;

    if-eqz v0, :cond_7

    .line 69
    check-cast v11, Ljava/lang/Number;

    .end local v11    # "obj1":Ljava/lang/Object;
    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 74
    .local v4, "xStepA":F
    :goto_5
    const-string v0, "/YStep"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "obj1":Ljava/lang/Object;
    instance-of v0, v11, Ljava/lang/Number;

    if-eqz v0, :cond_8

    .line 75
    check-cast v11, Ljava/lang/Number;

    .end local v11    # "obj1":Ljava/lang/Object;
    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v5

    .line 80
    .local v5, "yStepA":F
    :goto_6
    const-string v0, "/Resources"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "obj1":Ljava/lang/Object;
    instance-of v0, v11, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_9

    move-object v6, v11

    .line 81
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    .line 86
    .local v6, "resDictA":Lcom/cerience/reader/pdf/PDFDict;
    :goto_7
    const/4 v0, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v7, v0

    const/4 v0, 0x1

    const/4 v8, 0x0

    aput v8, v7, v0

    .line 87
    const/4 v0, 0x2

    const/4 v8, 0x0

    aput v8, v7, v0

    const/4 v0, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v7, v0

    .line 88
    const/4 v0, 0x4

    const/4 v8, 0x0

    aput v8, v7, v0

    const/4 v0, 0x5

    const/4 v8, 0x0

    aput v8, v7, v0

    .line 89
    const-string v0, "/Matrix"

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    instance-of v0, v11, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_1

    move-object v0, v11

    .line 90
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v0

    const/4 v8, 0x6

    if-ne v0, v8, :cond_1

    .line 91
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_8
    const/4 v0, 0x6

    if-lt v10, v0, :cond_a

    .line 98
    .end local v10    # "i":I
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/GfxTilingPattern;

    move-object v8, p0

    .line 99
    check-cast v8, Lcom/cerience/reader/pdf/PDFStream;

    .line 98
    invoke-direct/range {v0 .. v8}, Lcom/cerience/reader/pdf/GfxTilingPattern;-><init>(II[FFFLcom/cerience/reader/pdf/PDFDict;[FLcom/cerience/reader/pdf/PDFStream;)V

    goto/16 :goto_0

    .line 47
    .end local v1    # "paintTypeA":I
    .end local v2    # "tilingTypeA":I
    .end local v4    # "xStepA":F
    .end local v5    # "yStepA":F
    .end local v6    # "resDictA":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2
    const/4 v1, 0x1

    .line 48
    .restart local v1    # "paintTypeA":I
    const/4 v0, -0x1

    const-string v8, "Invalid or missing PaintType in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 53
    :cond_3
    const/4 v2, 0x1

    .line 54
    .restart local v2    # "tilingTypeA":I
    const/4 v0, -0x1

    const-string v8, "Invalid or missing TilingType in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .restart local v10    # "i":I
    :cond_4
    move-object v0, v11

    .line 61
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    .local v12, "obj2":Ljava/lang/Object;
    instance-of v0, v12, Ljava/lang/Number;

    if-eqz v0, :cond_5

    .line 62
    check-cast v12, Ljava/lang/Number;

    .end local v12    # "obj2":Ljava/lang/Object;
    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v0

    aput v0, v3, v10

    .line 60
    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    .line 66
    .end local v10    # "i":I
    :cond_6
    const/4 v0, -0x1

    const-string v8, "Invalid or missing BBox in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_4

    .line 71
    :cond_7
    const/high16 v4, 0x3f800000    # 1.0f

    .line 72
    .restart local v4    # "xStepA":F
    const/4 v0, -0x1

    const-string v8, "Invalid or missing XStep in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_5

    .line 77
    :cond_8
    const/high16 v5, 0x3f800000    # 1.0f

    .line 78
    .restart local v5    # "yStepA":F
    const/4 v0, -0x1

    const-string v8, "Invalid or missing YStep in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_6

    .line 83
    :cond_9
    const/4 v6, 0x0

    .line 84
    .restart local v6    # "resDictA":Lcom/cerience/reader/pdf/PDFDict;
    const/4 v0, -0x1

    const-string v8, "Invalid or missing Resources in pattern"

    invoke-static {v0, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_7

    .restart local v10    # "i":I
    :cond_a
    move-object v0, v11

    .line 92
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    .restart local v12    # "obj2":Ljava/lang/Object;
    instance-of v0, v12, Ljava/lang/Number;

    if-eqz v0, :cond_b

    .line 93
    check-cast v12, Ljava/lang/Number;

    .end local v12    # "obj2":Ljava/lang/Object;
    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v0

    aput v0, v7, v10

    .line 91
    :cond_b
    add-int/lit8 v10, v10, 0x1

    goto :goto_8
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 167
    new-instance v0, Lcom/cerience/reader/pdf/GfxTilingPattern;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxTilingPattern;-><init>()V

    .line 168
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxTilingPattern;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/GfxPattern;->clone(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 170
    iget v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->paintType:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->paintType:I

    .line 171
    iget v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->tilingType:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->tilingType:I

    .line 172
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    invoke-virtual {v1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    .line 173
    iget v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->xStep:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->xStep:F

    .line 174
    iget v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->yStep:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->yStep:F

    .line 175
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->resDict:Lcom/cerience/reader/pdf/PDFDict;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->resDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 176
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    invoke-virtual {v1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    .line 177
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->contentStream:Lcom/cerience/reader/pdf/PDFStream;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxTilingPattern;->contentStream:Lcom/cerience/reader/pdf/PDFStream;

    .line 179
    return-object v0
.end method

.method getBBox()[F
    .locals 1

    .prologue
    .line 134
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->bbox:[F

    return-object v0
.end method

.method getContentStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 154
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->contentStream:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method getMatrix()[F
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->matrix:[F

    return-object v0
.end method

.method getPaintType()I
    .locals 1

    .prologue
    .line 125
    iget v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->paintType:I

    return v0
.end method

.method getResDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->resDict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getTilingType()I
    .locals 1

    .prologue
    .line 129
    iget v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->tilingType:I

    return v0
.end method

.method getXStep()F
    .locals 1

    .prologue
    .line 138
    iget v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->xStep:F

    return v0
.end method

.method getYStep()F
    .locals 1

    .prologue
    .line 142
    iget v0, p0, Lcom/cerience/reader/pdf/GfxTilingPattern;->yStep:F

    return v0
.end method
