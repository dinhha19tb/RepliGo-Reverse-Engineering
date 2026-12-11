.class Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;
.super Lcom/cerience/reader/pdf/GfxShading;
.source "GfxGouraudTriangleShading.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;
    }
.end annotation


# instance fields
.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field private nFuncs:I

.field private triangles:[Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private vertices:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 270
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxShading;-><init>()V

    return-void
.end method

.method constructor <init>(ILjava/util/Vector;[Ljava/util/Vector;[Lcom/cerience/reader/pdf/Function;I)V
    .locals 0
    .param p1, "typeA"    # I
    .param p3, "trianglesA"    # [Ljava/util/Vector;
    .param p4, "funcsA"    # [Lcom/cerience/reader/pdf/Function;
    .param p5, "nFuncsA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;",
            ">;[",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;[",
            "Lcom/cerience/reader/pdf/Function;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 36
    .local p2, "verticesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;>;"
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/GfxShading;-><init>(I)V

    .line 37
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    .line 38
    iput-object p3, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    .line 39
    iput-object p4, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 40
    iput p5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    .line 41
    return-void
.end method

.method static parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;
    .locals 42
    .param p0, "typeA"    # I
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "str"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 46
    const/16 v3, 0x20

    new-array v6, v3, [Lcom/cerience/reader/pdf/Function;

    .line 50
    .local v6, "funcsA":[Lcom/cerience/reader/pdf/Function;
    const/16 v3, 0x20

    new-array v12, v3, [F

    .line 51
    .local v12, "cMin":[F
    const/16 v3, 0x20

    new-array v11, v3, [F

    .line 53
    .local v11, "cMax":[F
    const/16 v3, 0x20

    new-array v13, v3, [F

    .line 55
    .local v13, "cMul":[F
    const/4 v3, 0x3

    new-array v5, v3, [Ljava/util/Vector;

    .line 58
    .local v5, "trianglesA":[Ljava/util/Vector;
    const/16 v3, 0x20

    new-array v9, v3, [I

    .line 65
    .local v9, "c":[I
    const-string v3, "/BitsPerCoordinate"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .local v23, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    .line 66
    check-cast v23, Ljava/lang/Integer;

    .end local v23    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 71
    .local v15, "coordBits":I
    const-string v3, "/BitsPerComponent"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    .line 72
    check-cast v23, Ljava/lang/Integer;

    .end local v23    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 77
    .local v14, "compBits":I
    const/16 v27, 0x0

    .local v27, "vertsPerRow":I
    move/from16 v17, v27

    .line 78
    .local v17, "flagBits":I
    const/4 v3, 0x4

    move/from16 v0, p0

    if-ne v0, v3, :cond_5

    .line 79
    const-string v3, "/BitsPerFlag"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    move-object/from16 v3, v23

    .line 80
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 93
    :goto_0
    const-string v3, "/Decode"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v0, v23

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_8

    move-object/from16 v3, v23

    .line 94
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    const/16 v36, 0x6

    move/from16 v0, v36

    if-lt v3, v0, :cond_8

    move-object/from16 v3, v23

    .line 95
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x0

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v30

    .local v30, "xMin":F
    move-object/from16 v3, v23

    .line 96
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x1

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v29

    .line 97
    .local v29, "xMax":F
    sub-float v3, v29, v30

    float-to-double v0, v3

    move-wide/from16 v36, v0

    const-wide/high16 v38, 0x4000000000000000L    # 2.0

    int-to-double v0, v15

    move-wide/from16 v40, v0

    invoke-static/range {v38 .. v41}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v38

    const-wide/high16 v40, 0x3ff0000000000000L    # 1.0

    sub-double v38, v38, v40

    div-double v36, v36, v38

    move-wide/from16 v0, v36

    double-to-float v0, v0

    move/from16 v31, v0

    .local v31, "xMul":F
    move-object/from16 v3, v23

    .line 98
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x2

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v34

    .local v34, "yMin":F
    move-object/from16 v3, v23

    .line 99
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x3

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v33

    .line 100
    .local v33, "yMax":F
    sub-float v3, v33, v34

    float-to-double v0, v3

    move-wide/from16 v36, v0

    const-wide/high16 v38, 0x4000000000000000L    # 2.0

    int-to-double v0, v15

    move-wide/from16 v40, v0

    invoke-static/range {v38 .. v41}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v38

    const-wide/high16 v40, 0x3ff0000000000000L    # 1.0

    sub-double v38, v38, v40

    div-double v36, v36, v38

    move-wide/from16 v0, v36

    double-to-float v0, v0

    move/from16 v35, v0

    .line 101
    .local v35, "yMul":F
    const/16 v19, 0x0

    .line 102
    .local v19, "i":I
    :goto_1
    mul-int/lit8 v3, v19, 0x2

    add-int/lit8 v36, v3, 0x5

    move-object/from16 v3, v23

    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    move/from16 v0, v36

    if-ge v0, v3, :cond_0

    const/16 v3, 0x20

    .line 101
    move/from16 v0, v19

    if-lt v0, v3, :cond_7

    .line 108
    :cond_0
    move/from16 v21, v19

    .line 114
    .local v21, "nComps":I
    const-string v3, "/Function"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    if-eqz v23, :cond_11

    .line 115
    move-object/from16 v0, v23

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_10

    move-object/from16 v3, v23

    .line 116
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    .line 117
    .local v7, "nFuncsA":I
    const/16 v3, 0x20

    if-le v7, v3, :cond_9

    .line 118
    const/4 v3, -0x1

    const-string v36, "Invalid Function array in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 119
    const/4 v2, 0x0

    .line 218
    .end local v7    # "nFuncsA":I
    .end local v14    # "compBits":I
    .end local v15    # "coordBits":I
    .end local v17    # "flagBits":I
    .end local v19    # "i":I
    .end local v21    # "nComps":I
    .end local v27    # "vertsPerRow":I
    .end local v29    # "xMax":F
    .end local v30    # "xMin":F
    .end local v31    # "xMul":F
    .end local v33    # "yMax":F
    .end local v34    # "yMin":F
    .end local v35    # "yMul":F
    :cond_1
    :goto_2
    return-object v2

    .line 68
    :cond_2
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerCoordinate in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 69
    const/4 v2, 0x0

    goto :goto_2

    .line 74
    .restart local v15    # "coordBits":I
    :cond_3
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerComponent in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 75
    const/4 v2, 0x0

    goto :goto_2

    .line 82
    .restart local v14    # "compBits":I
    .restart local v17    # "flagBits":I
    .restart local v27    # "vertsPerRow":I
    :cond_4
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerFlag in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 83
    const/4 v2, 0x0

    goto :goto_2

    .line 86
    .end local v23    # "obj1":Ljava/lang/Object;
    :cond_5
    const-string v3, "/VerticesPerRow"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_6

    move-object/from16 v3, v23

    .line 87
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v27

    .line 88
    goto/16 :goto_0

    .line 89
    :cond_6
    const/4 v3, -0x1

    const-string v36, "Missing or invalid VerticesPerRow in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 90
    const/4 v2, 0x0

    goto :goto_2

    .restart local v19    # "i":I
    .restart local v29    # "xMax":F
    .restart local v30    # "xMin":F
    .restart local v31    # "xMul":F
    .restart local v33    # "yMax":F
    .restart local v34    # "yMin":F
    .restart local v35    # "yMul":F
    :cond_7
    move-object/from16 v3, v23

    .line 104
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    mul-int/lit8 v36, v19, 0x2

    add-int/lit8 v36, v36, 0x4

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    aput v3, v12, v19

    move-object/from16 v3, v23

    .line 105
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    mul-int/lit8 v36, v19, 0x2

    add-int/lit8 v36, v36, 0x5

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    aput v3, v11, v19

    .line 106
    aget v3, v11, v19

    aget v36, v12, v19

    sub-float v3, v3, v36

    const/16 v36, 0x1

    shl-int v36, v36, v14

    add-int/lit8 v36, v36, -0x1

    move/from16 v0, v36

    int-to-float v0, v0

    move/from16 v36, v0

    div-float v3, v3, v36

    aput v3, v13, v19

    .line 103
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_1

    .line 110
    .end local v19    # "i":I
    .end local v29    # "xMax":F
    .end local v30    # "xMin":F
    .end local v31    # "xMul":F
    .end local v33    # "yMax":F
    .end local v34    # "yMin":F
    .end local v35    # "yMul":F
    :cond_8
    const/4 v3, -0x1

    const-string v36, "Missing or invalid Decode array in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 111
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 121
    .restart local v7    # "nFuncsA":I
    .restart local v19    # "i":I
    .restart local v21    # "nComps":I
    .restart local v29    # "xMax":F
    .restart local v30    # "xMin":F
    .restart local v31    # "xMul":F
    .restart local v33    # "yMax":F
    .restart local v34    # "yMin":F
    .restart local v35    # "yMul":F
    :cond_9
    const/16 v19, 0x0

    :goto_3
    move/from16 v0, v19

    if-lt v0, v7, :cond_e

    .line 137
    :cond_a
    :goto_4
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 138
    .local v4, "verticesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;>;"
    const/4 v3, 0x0

    new-instance v36, Ljava/util/Vector;

    invoke-direct/range {v36 .. v36}, Ljava/util/Vector;-><init>()V

    aput-object v36, v5, v3

    .line 139
    const/4 v3, 0x1

    new-instance v36, Ljava/util/Vector;

    invoke-direct/range {v36 .. v36}, Ljava/util/Vector;-><init>()V

    aput-object v36, v5, v3

    .line 140
    const/4 v3, 0x2

    new-instance v36, Ljava/util/Vector;

    invoke-direct/range {v36 .. v36}, Ljava/util/Vector;-><init>()V

    aput-object v36, v5, v3

    .line 141
    const/16 v25, 0x0

    .line 142
    .local v25, "state":I
    const/16 v16, 0x0

    .line 143
    .local v16, "flag":I
    new-instance v8, Lcom/cerience/reader/pdf/GfxShadingBitBuf;

    move-object/from16 v0, p2

    invoke-direct {v8, v0}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 145
    .local v8, "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    :cond_b
    :goto_5
    const/4 v3, 0x4

    move/from16 v0, p0

    if-ne v0, v3, :cond_13

    .line 146
    move/from16 v0, v17

    invoke-virtual {v8, v0}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v18

    .local v18, "flagI":Ljava/lang/Long;
    if-nez v18, :cond_12

    .line 198
    .end local v18    # "flagI":Ljava/lang/Long;
    :cond_c
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->close()V

    .line 199
    const/4 v3, 0x5

    move/from16 v0, p0

    if-ne v0, v3, :cond_d

    .line 200
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    div-int v22, v3, v27

    .line 201
    .local v22, "nRows":I
    const/16 v19, 0x0

    :goto_6
    add-int/lit8 v3, v22, -0x1

    move/from16 v0, v19

    if-lt v0, v3, :cond_1d

    .line 213
    .end local v22    # "nRows":I
    :cond_d
    new-instance v2, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    move/from16 v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;-><init>(ILjava/util/Vector;[Ljava/util/Vector;[Lcom/cerience/reader/pdf/Function;I)V

    .line 215
    .local v2, "shading":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;
    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 216
    const/4 v2, 0x0

    goto/16 :goto_2

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;
    .end local v4    # "verticesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;>;"
    .end local v8    # "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    .end local v16    # "flag":I
    .end local v25    # "state":I
    :cond_e
    move-object/from16 v3, v23

    .line 122
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v0, v19

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    .line 123
    .local v24, "obj2":Ljava/lang/Object;
    invoke-static/range {v24 .. v24}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v3

    aput-object v3, v6, v19

    if-nez v3, :cond_f

    .line 124
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 121
    :cond_f
    add-int/lit8 v19, v19, 0x1

    goto :goto_3

    .line 128
    .end local v7    # "nFuncsA":I
    .end local v24    # "obj2":Ljava/lang/Object;
    :cond_10
    const/4 v7, 0x1

    .line 129
    .restart local v7    # "nFuncsA":I
    const/4 v3, 0x0

    invoke-static/range {v23 .. v23}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v36

    aput-object v36, v6, v3

    if-nez v36, :cond_a

    .line 130
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 134
    .end local v7    # "nFuncsA":I
    :cond_11
    const/4 v7, 0x0

    .restart local v7    # "nFuncsA":I
    goto/16 :goto_4

    .line 149
    .restart local v4    # "verticesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;>;"
    .restart local v8    # "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    .restart local v16    # "flag":I
    .restart local v18    # "flagI":Ljava/lang/Long;
    .restart local v25    # "state":I
    :cond_12
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v36

    move-wide/from16 v0, v36

    long-to-int v0, v0

    move/from16 v16, v0

    .line 152
    .end local v18    # "flagI":Ljava/lang/Long;
    :cond_13
    invoke-virtual {v8, v15}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v28

    .local v28, "xI":Ljava/lang/Long;
    if-eqz v28, :cond_c

    .line 153
    invoke-virtual {v8, v15}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v32

    .local v32, "yI":Ljava/lang/Long;
    if-eqz v32, :cond_c

    .line 156
    const/16 v19, 0x0

    :goto_7
    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_16

    .line 163
    :cond_14
    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_c

    .line 166
    new-instance v26, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;

    invoke-direct/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;-><init>()V

    .line 167
    .local v26, "v":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Long;->floatValue()F

    move-result v3

    mul-float v3, v3, v31

    add-float v3, v3, v30

    move-object/from16 v0, v26

    iput v3, v0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->x:F

    .line 168
    invoke-virtual/range {v32 .. v32}, Ljava/lang/Long;->floatValue()F

    move-result v3

    mul-float v3, v3, v35

    add-float v3, v3, v34

    move-object/from16 v0, v26

    iput v3, v0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->y:F

    .line 169
    new-instance v3, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    move-object/from16 v0, v26

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->color:Lcom/cerience/reader/pdf/GfxColor;

    .line 170
    const/16 v19, 0x0

    :goto_8
    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_17

    .line 173
    move-object/from16 v0, v26

    invoke-virtual {v4, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 174
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->flushBits()V

    .line 175
    const/4 v3, 0x4

    move/from16 v0, p0

    if-ne v0, v3, :cond_b

    .line 176
    if-eqz v25, :cond_15

    const/4 v3, 0x1

    move/from16 v0, v25

    if-ne v0, v3, :cond_18

    .line 177
    :cond_15
    add-int/lit8 v25, v25, 0x1

    .line 178
    goto/16 :goto_5

    .line 157
    .end local v26    # "v":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;
    :cond_16
    invoke-virtual {v8, v14}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v10

    .local v10, "cI":Ljava/lang/Long;
    if-eqz v10, :cond_14

    .line 160
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v36

    move-wide/from16 v0, v36

    long-to-int v3, v0

    aput v3, v9, v19

    .line 156
    add-int/lit8 v19, v19, 0x1

    goto :goto_7

    .line 171
    .end local v10    # "cI":Ljava/lang/Long;
    .restart local v26    # "v":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;
    :cond_17
    move-object/from16 v0, v26

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->color:Lcom/cerience/reader/pdf/GfxColor;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v36, v12, v19

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aget v38, v13, v19

    move/from16 v0, v38

    float-to-double v0, v0

    move-wide/from16 v38, v0

    aget v40, v9, v19

    move/from16 v0, v40

    int-to-double v0, v0

    move-wide/from16 v40, v0

    mul-double v38, v38, v40

    add-double v36, v36, v38

    invoke-static/range {v36 .. v37}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v36

    aput v36, v3, v19

    .line 170
    add-int/lit8 v19, v19, 0x1

    goto :goto_8

    .line 178
    :cond_18
    const/4 v3, 0x2

    move/from16 v0, v25

    if-eq v0, v3, :cond_19

    if-lez v16, :cond_1c

    .line 179
    :cond_19
    const/4 v3, 0x2

    move/from16 v0, v25

    if-ne v0, v3, :cond_1a

    .line 180
    const/4 v3, 0x0

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x3

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 181
    const/4 v3, 0x1

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x2

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 182
    const/4 v3, 0x2

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 183
    add-int/lit8 v25, v25, 0x1

    .line 184
    goto/16 :goto_5

    :cond_1a
    const/4 v3, 0x1

    move/from16 v0, v16

    if-ne v0, v3, :cond_1b

    .line 185
    const/4 v3, 0x0

    aget-object v36, v5, v3

    const/4 v3, 0x1

    aget-object v3, v5, v3

    const/16 v37, 0x2

    aget-object v37, v5, v37

    invoke-virtual/range {v37 .. v37}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    move/from16 v0, v37

    invoke-virtual {v3, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 186
    const/4 v3, 0x1

    aget-object v36, v5, v3

    const/4 v3, 0x2

    aget-object v3, v5, v3

    const/16 v37, 0x2

    aget-object v37, v5, v37

    invoke-virtual/range {v37 .. v37}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    move/from16 v0, v37

    invoke-virtual {v3, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 187
    const/4 v3, 0x2

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 189
    :cond_1b
    const/4 v3, 0x0

    aget-object v36, v5, v3

    const/4 v3, 0x0

    aget-object v3, v5, v3

    const/16 v37, 0x2

    aget-object v37, v5, v37

    invoke-virtual/range {v37 .. v37}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    move/from16 v0, v37

    invoke-virtual {v3, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 190
    const/4 v3, 0x1

    aget-object v36, v5, v3

    const/4 v3, 0x2

    aget-object v3, v5, v3

    const/16 v37, 0x2

    aget-object v37, v5, v37

    invoke-virtual/range {v37 .. v37}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    move/from16 v0, v37

    invoke-virtual {v3, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 191
    const/4 v3, 0x2

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v37

    add-int/lit8 v37, v37, -0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 194
    :cond_1c
    const/16 v25, 0x1

    .line 144
    goto/16 :goto_5

    .line 202
    .end local v26    # "v":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;
    .end local v28    # "xI":Ljava/lang/Long;
    .end local v32    # "yI":Ljava/lang/Long;
    .restart local v22    # "nRows":I
    :cond_1d
    const/16 v20, 0x0

    .local v20, "j":I
    :goto_9
    add-int/lit8 v3, v27, -0x1

    move/from16 v0, v20

    if-lt v0, v3, :cond_1e

    .line 201
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_6

    .line 203
    :cond_1e
    const/4 v3, 0x0

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    mul-int v37, v19, v27

    add-int v37, v37, v20

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 204
    const/4 v3, 0x1

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    mul-int v37, v19, v27

    add-int v37, v37, v20

    add-int/lit8 v37, v37, 0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 205
    const/4 v3, 0x2

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    add-int/lit8 v37, v19, 0x1

    mul-int v37, v37, v27

    add-int v37, v37, v20

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 206
    const/4 v3, 0x0

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    mul-int v37, v19, v27

    add-int v37, v37, v20

    add-int/lit8 v37, v37, 0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 207
    const/4 v3, 0x1

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    add-int/lit8 v37, v19, 0x1

    mul-int v37, v37, v27

    add-int v37, v37, v20

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 208
    const/4 v3, 0x2

    aget-object v3, v5, v3

    new-instance v36, Ljava/lang/Integer;

    add-int/lit8 v37, v19, 0x1

    mul-int v37, v37, v27

    add-int v37, v37, v20

    add-int/lit8 v37, v37, 0x1

    invoke-direct/range {v36 .. v37}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v36

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 202
    add-int/lit8 v20, v20, 0x1

    goto :goto_9
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 9

    .prologue
    .line 276
    new-instance v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;-><init>()V

    .line 277
    .local v3, "newObj":Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;
    invoke-super {p0, v3}, Lcom/cerience/reader/pdf/GfxShading;->clone(Lcom/cerience/reader/pdf/GfxShading;)V

    .line 279
    new-instance v7, Ljava/util/Vector;

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->capacity()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/Vector;-><init>(I)V

    iput-object v7, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    .line 280
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v2

    .line 281
    .local v2, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v2, :cond_0

    .line 285
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    array-length v7, v7

    new-array v7, v7, [Ljava/util/Vector;

    iput-object v7, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    .line 286
    const/4 v0, 0x0

    :goto_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    array-length v7, v7

    if-lt v0, v7, :cond_1

    .line 297
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v7, v7

    new-array v7, v7, [Lcom/cerience/reader/pdf/Function;

    iput-object v7, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 298
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v7, v7

    add-int/lit8 v0, v7, -0x1

    :goto_2
    if-gez v0, :cond_3

    .line 302
    iget v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    iput v7, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    .line 304
    return-object v3

    .line 282
    :cond_0
    iget-object v8, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v7, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;

    invoke-virtual {v8, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 281
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 287
    :cond_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    aget-object v5, v7, v0

    .line 288
    .local v5, "v1":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    new-instance v6, Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->capacity()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/Vector;-><init>(I)V

    .line 289
    .local v6, "v2":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v2

    .line 290
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_3
    if-lt v1, v2, :cond_2

    .line 294
    iget-object v7, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    aput-object v6, v7, v0

    .line 286
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 291
    :cond_2
    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 292
    .local v4, "temp":Ljava/lang/Integer;
    new-instance v7, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 290
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 299
    .end local v1    # "j":I
    .end local v4    # "temp":Ljava/lang/Integer;
    .end local v5    # "v1":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    .end local v6    # "v2":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v7, v7, v0

    if-eqz v7, :cond_4

    .line 300
    iget-object v8, v3, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v7, v7, v0

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/pdf/Function;

    aput-object v7, v8, v0

    .line 298
    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_2
.end method

.method getNTriangles()I
    .locals 2

    .prologue
    .line 222
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method getTriangleColor(II)Lcom/cerience/reader/pdf/GfxColor;
    .locals 10
    .param p1, "tri"    # I
    .param p2, "vtx"    # I

    .prologue
    const/16 v9, 0x20

    const/4 v6, 0x1

    const/4 v8, 0x0

    .line 241
    new-array v3, v6, [D

    .line 242
    .local v3, "in":[D
    new-array v4, v9, [D

    .line 245
    .local v4, "out":[D
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    aget-object v5, v5, p2

    invoke-virtual {v5, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 246
    .local v2, "i":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;

    iget-object v0, v5, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->color:Lcom/cerience/reader/pdf/GfxColor;

    .line 247
    .local v0, "col1":Lcom/cerience/reader/pdf/GfxColor;
    iget v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    if-nez v5, :cond_1

    .line 248
    move-object v1, v0

    .line 264
    .local v1, "col2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_0
    return-object v1

    .line 249
    .end local v1    # "col2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_1
    iget v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    if-ne v5, v6, :cond_2

    .line 250
    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v5, v5, v8

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v5

    aput-wide v5, v3, v8

    .line 251
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v8

    invoke-virtual {v5, v3, v4}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 252
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 253
    .restart local v1    # "col2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v9, :cond_0

    .line 254
    iget-object v5, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v6, v4, v2

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v6

    aput v6, v5, v2

    .line 253
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 257
    .end local v1    # "col2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_2
    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v5, v5, v8

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v5

    aput-wide v5, v3, v8

    .line 258
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 259
    .restart local v1    # "col2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    :goto_1
    iget v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->nFuncs:I

    if-ge v2, v5, :cond_0

    .line 260
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v2

    invoke-virtual {v5, v3, v4}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 261
    iget-object v5, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v6, v4, v8

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v6

    aput v6, v5, v2

    .line 259
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method getTriangleX(II)F
    .locals 2
    .param p1, "tri"    # I
    .param p2, "vtx"    # I

    .prologue
    .line 228
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    aget-object v1, v1, p2

    invoke-virtual {v1, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 229
    .local v0, "i":I
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;

    iget v1, v1, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->x:F

    return v1
.end method

.method getTriangleY(II)F
    .locals 2
    .param p1, "tri"    # I
    .param p2, "vtx"    # I

    .prologue
    .line 235
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->triangles:[Ljava/util/Vector;

    aget-object v1, v1, p2

    invoke-virtual {v1, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 236
    .local v0, "i":I
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->vertices:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;

    iget v1, v1, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading$GfxGouraudVertex;->y:F

    return v1
.end method
