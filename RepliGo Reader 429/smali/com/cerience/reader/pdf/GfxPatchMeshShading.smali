.class Lcom/cerience/reader/pdf/GfxPatchMeshShading;
.super Lcom/cerience/reader/pdf/GfxShading;
.source "GfxPatchMeshShading.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    }
.end annotation


# instance fields
.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field nComps:I

.field private nFuncs:I

.field private patches:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 590
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxShading;-><init>()V

    return-void
.end method

.method constructor <init>(ILjava/util/Vector;I[Lcom/cerience/reader/pdf/Function;I)V
    .locals 0
    .param p1, "typeA"    # I
    .param p3, "nCompsA"    # I
    .param p4, "funcsA"    # [Lcom/cerience/reader/pdf/Function;
    .param p5, "nFuncsA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;",
            ">;I[",
            "Lcom/cerience/reader/pdf/Function;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 46
    .local p2, "patchesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;>;"
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/GfxShading;-><init>(I)V

    .line 47
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    .line 48
    iput-object p4, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 49
    iput p3, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nComps:I

    .line 50
    iput p5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nFuncs:I

    .line 51
    return-void
.end method

.method static parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxPatchMeshShading;
    .locals 42
    .param p0, "typeA"    # I
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "str"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 55
    const/16 v3, 0x20

    new-array v6, v3, [Lcom/cerience/reader/pdf/Function;

    .line 59
    .local v6, "funcsA":[Lcom/cerience/reader/pdf/Function;
    const/16 v3, 0x20

    new-array v12, v3, [F

    .line 60
    .local v12, "cMin":[F
    const/16 v3, 0x20

    new-array v11, v3, [F

    .line 62
    .local v11, "cMax":[F
    const/16 v3, 0x20

    new-array v13, v3, [F

    .line 67
    .local v13, "cMul":[F
    const/16 v3, 0x10

    new-array v0, v3, [F

    move-object/from16 v26, v0

    .line 68
    .local v26, "x":[F
    const/16 v3, 0x10

    new-array v0, v3, [F

    move-object/from16 v31, v0

    .line 69
    .local v31, "y":[F
    const/4 v3, 0x4

    const/16 v36, 0x20

    move/from16 v0, v36

    filled-new-array {v3, v0}, [I

    move-result-object v3

    sget-object v36, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v36

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[F

    .line 75
    .local v9, "c":[[F
    const-string v3, "/BitsPerCoordinate"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .local v23, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    .line 76
    check-cast v23, Ljava/lang/Integer;

    .end local v23    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 81
    .local v15, "coordBits":I
    const-string v3, "/BitsPerComponent"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    .line 82
    check-cast v23, Ljava/lang/Integer;

    .end local v23    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 87
    .local v14, "compBits":I
    const-string v3, "/BitsPerFlag"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    .line 88
    check-cast v23, Ljava/lang/Integer;

    .end local v23    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 93
    .local v17, "flagBits":I
    const-string v3, "/Decode"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .restart local v23    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_6

    move-object/from16 v3, v23

    .line 94
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    const/16 v36, 0x6

    move/from16 v0, v36

    if-lt v3, v0, :cond_6

    move-object/from16 v3, v23

    .line 95
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x0

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v29

    .local v29, "xMin":F
    move-object/from16 v3, v23

    .line 96
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v36, 0x1

    move/from16 v0, v36

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v28

    .line 97
    .local v28, "xMax":F
    sub-float v3, v28, v29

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

    move/from16 v30, v0

    .local v30, "xMul":F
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
    :goto_0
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

    if-lt v0, v3, :cond_5

    .line 108
    :cond_0
    move/from16 v5, v19

    .line 114
    .local v5, "nCompsA":I
    const-string v3, "/Function"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    if-eqz v23, :cond_e

    .line 115
    move-object/from16 v0, v23

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_d

    move-object/from16 v3, v23

    .line 116
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    .line 117
    .local v7, "nFuncsA":I
    const/16 v3, 0x20

    if-le v7, v3, :cond_7

    .line 118
    const/4 v3, -0x1

    const-string v36, "Invalid Function array in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 119
    const/4 v2, 0x0

    .line 550
    .end local v5    # "nCompsA":I
    .end local v7    # "nFuncsA":I
    .end local v14    # "compBits":I
    .end local v15    # "coordBits":I
    .end local v17    # "flagBits":I
    .end local v19    # "i":I
    .end local v28    # "xMax":F
    .end local v29    # "xMin":F
    .end local v30    # "xMul":F
    .end local v33    # "yMax":F
    .end local v34    # "yMin":F
    .end local v35    # "yMul":F
    :cond_1
    :goto_1
    return-object v2

    .line 78
    :cond_2
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerCoordinate in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 79
    const/4 v2, 0x0

    goto :goto_1

    .line 84
    .restart local v15    # "coordBits":I
    :cond_3
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerComponent in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 85
    const/4 v2, 0x0

    goto :goto_1

    .line 90
    .restart local v14    # "compBits":I
    :cond_4
    const/4 v3, -0x1

    const-string v36, "Missing or invalid BitsPerFlag in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 91
    const/4 v2, 0x0

    goto :goto_1

    .restart local v17    # "flagBits":I
    .restart local v19    # "i":I
    .restart local v28    # "xMax":F
    .restart local v29    # "xMin":F
    .restart local v30    # "xMul":F
    .restart local v33    # "yMax":F
    .restart local v34    # "yMin":F
    .restart local v35    # "yMul":F
    :cond_5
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

    goto/16 :goto_0

    .line 110
    .end local v19    # "i":I
    .end local v28    # "xMax":F
    .end local v29    # "xMin":F
    .end local v30    # "xMul":F
    .end local v33    # "yMax":F
    .end local v34    # "yMin":F
    .end local v35    # "yMul":F
    :cond_6
    const/4 v3, -0x1

    const-string v36, "Missing or invalid Decode array in shading dictionary"

    move-object/from16 v0, v36

    invoke-static {v3, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 111
    const/4 v2, 0x0

    goto :goto_1

    .line 121
    .restart local v5    # "nCompsA":I
    .restart local v7    # "nFuncsA":I
    .restart local v19    # "i":I
    .restart local v28    # "xMax":F
    .restart local v29    # "xMin":F
    .restart local v30    # "xMul":F
    .restart local v33    # "yMax":F
    .restart local v34    # "yMin":F
    .restart local v35    # "yMul":F
    :cond_7
    const/16 v19, 0x0

    :goto_2
    move/from16 v0, v19

    if-lt v0, v7, :cond_b

    .line 137
    :cond_8
    :goto_3
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 138
    .local v4, "patchesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;>;"
    new-instance v8, Lcom/cerience/reader/pdf/GfxShadingBitBuf;

    move-object/from16 v0, p2

    invoke-direct {v8, v0}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 140
    .local v8, "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    :goto_4
    move/from16 v0, v17

    invoke-virtual {v8, v0}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v18

    .local v18, "flagI":Ljava/lang/Long;
    if-nez v18, :cond_f

    .line 498
    :cond_9
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->close()V

    .line 500
    const/4 v3, 0x6

    move/from16 v0, p0

    if-ne v0, v3, :cond_a

    .line 501
    const/16 v19, 0x0

    :goto_5
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    move/from16 v0, v19

    if-lt v0, v3, :cond_19

    .line 546
    :cond_a
    new-instance v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    move/from16 v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;-><init>(ILjava/util/Vector;I[Lcom/cerience/reader/pdf/Function;I)V

    .line 547
    .local v2, "shading":Lcom/cerience/reader/pdf/GfxPatchMeshShading;
    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 548
    const/4 v2, 0x0

    goto/16 :goto_1

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxPatchMeshShading;
    .end local v4    # "patchesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;>;"
    .end local v8    # "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    .end local v18    # "flagI":Ljava/lang/Long;
    :cond_b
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

    if-nez v3, :cond_c

    .line 124
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 121
    :cond_c
    add-int/lit8 v19, v19, 0x1

    goto :goto_2

    .line 128
    .end local v7    # "nFuncsA":I
    .end local v24    # "obj2":Ljava/lang/Object;
    :cond_d
    const/4 v7, 0x1

    .line 129
    .restart local v7    # "nFuncsA":I
    const/4 v3, 0x0

    invoke-static/range {v23 .. v23}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v36

    aput-object v36, v6, v3

    if-nez v36, :cond_8

    .line 130
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 134
    .end local v7    # "nFuncsA":I
    :cond_e
    const/4 v7, 0x0

    .restart local v7    # "nFuncsA":I
    goto :goto_3

    .line 143
    .restart local v4    # "patchesA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;>;"
    .restart local v8    # "bitBuf":Lcom/cerience/reader/pdf/GfxShadingBitBuf;
    .restart local v18    # "flagI":Ljava/lang/Long;
    :cond_f
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v36

    move-wide/from16 v0, v36

    long-to-int v0, v0

    move/from16 v16, v0

    .line 145
    .local v16, "flag":I
    const/4 v3, 0x6

    move/from16 v0, p0

    if-ne v0, v3, :cond_13

    .line 146
    packed-switch v16, :pswitch_data_0

    .line 151
    const/16 v22, 0x8

    .local v22, "nPts":I
    const/16 v21, 0x2

    .line 162
    .local v21, "nColors":I
    :goto_6
    const/16 v19, 0x0

    :goto_7
    move/from16 v0, v19

    move/from16 v1, v22

    if-lt v0, v1, :cond_14

    .line 170
    :cond_10
    move/from16 v0, v19

    move/from16 v1, v22

    if-lt v0, v1, :cond_9

    .line 173
    const/16 v19, 0x0

    :goto_8
    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_15

    .line 184
    :cond_11
    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_9

    .line 187
    new-instance v25, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct/range {v25 .. v25}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 188
    .local v25, "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    const/4 v3, 0x6

    move/from16 v0, p0

    if-ne v0, v3, :cond_18

    .line 189
    packed-switch v16, :pswitch_data_1

    .line 495
    :cond_12
    :goto_9
    move-object/from16 v0, v25

    invoke-virtual {v4, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 496
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->flushBits()V

    goto/16 :goto_4

    .line 147
    .end local v21    # "nColors":I
    .end local v22    # "nPts":I
    .end local v25    # "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    :pswitch_0
    const/16 v22, 0xc

    .restart local v22    # "nPts":I
    const/16 v21, 0x4

    .restart local v21    # "nColors":I
    goto :goto_6

    .line 154
    .end local v21    # "nColors":I
    .end local v22    # "nPts":I
    :cond_13
    packed-switch v16, :pswitch_data_2

    .line 159
    const/16 v22, 0xc

    .restart local v22    # "nPts":I
    const/16 v21, 0x2

    .restart local v21    # "nColors":I
    goto :goto_6

    .line 155
    .end local v21    # "nColors":I
    .end local v22    # "nPts":I
    :pswitch_1
    const/16 v22, 0x10

    .restart local v22    # "nPts":I
    const/16 v21, 0x4

    .restart local v21    # "nColors":I
    goto :goto_6

    .line 163
    :cond_14
    invoke-virtual {v8, v15}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v27

    .local v27, "xI":Ljava/lang/Long;
    if-eqz v27, :cond_10

    .line 164
    invoke-virtual {v8, v15}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v32

    .local v32, "yI":Ljava/lang/Long;
    if-eqz v32, :cond_10

    .line 167
    invoke-virtual/range {v27 .. v27}, Ljava/lang/Long;->floatValue()F

    move-result v3

    mul-float v3, v3, v30

    add-float v3, v3, v29

    aput v3, v26, v19

    .line 168
    invoke-virtual/range {v32 .. v32}, Ljava/lang/Long;->floatValue()F

    move-result v3

    mul-float v3, v3, v35

    add-float v3, v3, v34

    aput v3, v31, v19

    .line 162
    add-int/lit8 v19, v19, 0x1

    goto :goto_7

    .line 174
    .end local v27    # "xI":Ljava/lang/Long;
    .end local v32    # "yI":Ljava/lang/Long;
    :cond_15
    const/16 v20, 0x0

    .local v20, "j":I
    :goto_a
    move/from16 v0, v20

    if-lt v0, v5, :cond_17

    .line 180
    :cond_16
    move/from16 v0, v20

    if-lt v0, v5, :cond_11

    .line 173
    add-int/lit8 v19, v19, 0x1

    goto :goto_8

    .line 175
    :cond_17
    invoke-virtual {v8, v14}, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->getBits(I)Ljava/lang/Long;

    move-result-object v10

    .local v10, "cI":Ljava/lang/Long;
    if-eqz v10, :cond_16

    .line 178
    aget-object v3, v9, v19

    aget v36, v12, v20

    aget v37, v13, v20

    invoke-virtual {v10}, Ljava/lang/Long;->floatValue()F

    move-result v38

    mul-float v37, v37, v38

    add-float v36, v36, v37

    aput v36, v3, v20

    .line 174
    add-int/lit8 v20, v20, 0x1

    goto :goto_a

    .line 191
    .end local v10    # "cI":Ljava/lang/Long;
    .end local v20    # "j":I
    .restart local v25    # "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    :pswitch_2
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 192
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 193
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 194
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 195
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 196
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 197
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 198
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 199
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 200
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 201
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 202
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 203
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 204
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 205
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 206
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 207
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v26, v37

    aput v37, v3, v36

    .line 208
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v31, v37

    aput v37, v3, v36

    .line 209
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x9

    aget v37, v26, v37

    aput v37, v3, v36

    .line 210
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x9

    aget v37, v31, v37

    aput v37, v3, v36

    .line 211
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xa

    aget v37, v26, v37

    aput v37, v3, v36

    .line 212
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xa

    aget v37, v31, v37

    aput v37, v3, v36

    .line 213
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xb

    aget v37, v26, v37

    aput v37, v3, v36

    .line 214
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xb

    aget v37, v31, v37

    aput v37, v3, v36

    .line 215
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_b
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 216
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 217
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 218
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 219
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 215
    add-int/lit8 v20, v20, 0x1

    goto :goto_b

    .line 223
    .end local v20    # "j":I
    :pswitch_3
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 224
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 225
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 226
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 227
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 228
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 229
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 230
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 231
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 232
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 233
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 234
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 235
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 236
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 237
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 238
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 239
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 240
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 241
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 242
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 243
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 244
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 245
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 246
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 247
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_c
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 248
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v3, v36

    .line 249
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x0

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 248
    aput-wide v37, v36, v20

    .line 250
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 251
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 250
    aput-wide v37, v36, v20

    .line 252
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 253
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 247
    add-int/lit8 v20, v20, 0x1

    goto :goto_c

    .line 257
    .end local v20    # "j":I
    :pswitch_4
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 258
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 259
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x2

    aget v3, v3, v38

    aput v3, v36, v37

    .line 260
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x2

    aget v3, v3, v38

    aput v3, v36, v37

    .line 261
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x1

    aget v3, v3, v38

    aput v3, v36, v37

    .line 262
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x1

    aget v3, v3, v38

    aput v3, v36, v37

    .line 263
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 264
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 265
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 266
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 267
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 268
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 269
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 270
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 271
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 272
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 273
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 274
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 275
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 276
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 277
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 278
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 279
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 280
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 281
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_d
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 282
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v3, v36

    .line 283
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 282
    aput-wide v37, v36, v20

    .line 284
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 285
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 284
    aput-wide v37, v36, v20

    .line 286
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 287
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 281
    add-int/lit8 v20, v20, 0x1

    goto :goto_d

    .line 291
    .end local v20    # "j":I
    :pswitch_5
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 292
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 293
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 294
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 295
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 296
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 297
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 298
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 299
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 300
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 301
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 302
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 303
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 304
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 305
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 306
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 307
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 308
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 309
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 310
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 311
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 312
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 313
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 314
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 315
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_e
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 316
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 317
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 316
    aput-wide v37, v36, v20

    .line 318
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 319
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x0

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 318
    aput-wide v37, v36, v20

    .line 320
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 321
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 315
    add-int/lit8 v20, v20, 0x1

    goto :goto_e

    .line 326
    .end local v20    # "j":I
    :cond_18
    packed-switch v16, :pswitch_data_3

    goto/16 :goto_9

    .line 328
    :pswitch_6
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 329
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 330
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 331
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 332
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 333
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 334
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 335
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 336
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 337
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 338
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 339
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 340
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 341
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 342
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 343
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 344
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v26, v37

    aput v37, v3, v36

    .line 345
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v31, v37

    aput v37, v3, v36

    .line 346
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x9

    aget v37, v26, v37

    aput v37, v3, v36

    .line 347
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x9

    aget v37, v31, v37

    aput v37, v3, v36

    .line 348
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xa

    aget v37, v26, v37

    aput v37, v3, v36

    .line 349
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xa

    aget v37, v31, v37

    aput v37, v3, v36

    .line 350
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xb

    aget v37, v26, v37

    aput v37, v3, v36

    .line 351
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0xb

    aget v37, v31, v37

    aput v37, v3, v36

    .line 352
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xc

    aget v37, v26, v37

    aput v37, v3, v36

    .line 353
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xc

    aget v37, v31, v37

    aput v37, v3, v36

    .line 354
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xd

    aget v37, v26, v37

    aput v37, v3, v36

    .line 355
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xd

    aget v37, v31, v37

    aput v37, v3, v36

    .line 356
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xe

    aget v37, v26, v37

    aput v37, v3, v36

    .line 357
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xe

    aget v37, v31, v37

    aput v37, v3, v36

    .line 358
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xf

    aget v37, v26, v37

    aput v37, v3, v36

    .line 359
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xf

    aget v37, v31, v37

    aput v37, v3, v36

    .line 360
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_f
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 361
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 362
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 363
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 364
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x3

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 360
    add-int/lit8 v20, v20, 0x1

    goto :goto_f

    .line 368
    .end local v20    # "j":I
    :pswitch_7
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 369
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 370
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 371
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 372
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 373
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 374
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 375
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 376
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 377
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 378
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 379
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 380
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 381
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 382
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 383
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 384
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 385
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 386
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 387
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 388
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 389
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 390
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 391
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 392
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v26, v37

    aput v37, v3, v36

    .line 393
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v31, v37

    aput v37, v3, v36

    .line 394
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v26, v37

    aput v37, v3, v36

    .line 395
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v31, v37

    aput v37, v3, v36

    .line 396
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v26, v37

    aput v37, v3, v36

    .line 397
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v31, v37

    aput v37, v3, v36

    .line 398
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v26, v37

    aput v37, v3, v36

    .line 399
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v31, v37

    aput v37, v3, v36

    .line 400
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_10
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 401
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v3, v36

    .line 402
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x0

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 401
    aput-wide v37, v36, v20

    .line 403
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 404
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 403
    aput-wide v37, v36, v20

    .line 405
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 406
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 400
    add-int/lit8 v20, v20, 0x1

    goto :goto_10

    .line 410
    .end local v20    # "j":I
    :pswitch_8
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 411
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x3

    aget v3, v3, v38

    aput v3, v36, v37

    .line 412
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x2

    aget v3, v3, v38

    aput v3, v36, v37

    .line 413
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x2

    aget v3, v3, v38

    aput v3, v36, v37

    .line 414
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x1

    aget v3, v3, v38

    aput v3, v36, v37

    .line 415
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x1

    aget v3, v3, v38

    aput v3, v36, v37

    .line 416
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 417
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 418
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 419
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 420
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 421
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 422
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 423
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 424
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 425
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 426
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 427
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 428
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 429
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 430
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 431
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 432
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 433
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 434
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v26, v37

    aput v37, v3, v36

    .line 435
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v31, v37

    aput v37, v3, v36

    .line 436
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v26, v37

    aput v37, v3, v36

    .line 437
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v31, v37

    aput v37, v3, v36

    .line 438
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v26, v37

    aput v37, v3, v36

    .line 439
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v31, v37

    aput v37, v3, v36

    .line 440
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v26, v37

    aput v37, v3, v36

    .line 441
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v31, v37

    aput v37, v3, v36

    .line 442
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_11
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 443
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v3, v36

    .line 444
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x1

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 443
    aput-wide v37, v36, v20

    .line 445
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 446
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 445
    aput-wide v37, v36, v20

    .line 447
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 448
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 442
    add-int/lit8 v20, v20, 0x1

    goto :goto_11

    .line 452
    .end local v20    # "j":I
    :pswitch_9
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 453
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x0

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x3

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 454
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 455
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x2

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 456
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 457
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x2

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x1

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 458
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 459
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x0

    aget-object v36, v3, v36

    const/16 v37, 0x3

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v38, 0x0

    aget-object v3, v3, v38

    const/16 v38, 0x0

    aget v3, v3, v38

    aput v3, v36, v37

    .line 460
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v26, v37

    aput v37, v3, v36

    .line 461
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x0

    aget v37, v31, v37

    aput v37, v3, v36

    .line 462
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v26, v37

    aput v37, v3, v36

    .line 463
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x1

    aget v37, v31, v37

    aput v37, v3, v36

    .line 464
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v26, v37

    aput v37, v3, v36

    .line 465
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x3

    const/16 v37, 0x2

    aget v37, v31, v37

    aput v37, v3, v36

    .line 466
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v26, v37

    aput v37, v3, v36

    .line 467
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x3

    aget v37, v31, v37

    aput v37, v3, v36

    .line 468
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v26, v37

    aput v37, v3, v36

    .line 469
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x4

    aget v37, v31, v37

    aput v37, v3, v36

    .line 470
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v26, v37

    aput v37, v3, v36

    .line 471
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x3

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x5

    aget v37, v31, v37

    aput v37, v3, v36

    .line 472
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v26, v37

    aput v37, v3, v36

    .line 473
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x6

    aget v37, v31, v37

    aput v37, v3, v36

    .line 474
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v26, v37

    aput v37, v3, v36

    .line 475
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    const/16 v37, 0x7

    aget v37, v31, v37

    aput v37, v3, v36

    .line 476
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v26, v37

    aput v37, v3, v36

    .line 477
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0x8

    aget v37, v31, v37

    aput v37, v3, v36

    .line 478
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v26, v37

    aput v37, v3, v36

    .line 479
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0x9

    aget v37, v31, v37

    aput v37, v3, v36

    .line 480
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v26, v37

    aput v37, v3, v36

    .line 481
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/16 v37, 0xa

    aget v37, v31, v37

    aput v37, v3, v36

    .line 482
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v26, v37

    aput v37, v3, v36

    .line 483
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/16 v37, 0xb

    aget v37, v31, v37

    aput v37, v3, v36

    .line 484
    const/16 v20, 0x0

    .restart local v20    # "j":I
    :goto_12
    move/from16 v0, v20

    if-ge v0, v5, :cond_12

    .line 485
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v3, v36

    .line 486
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x1

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 485
    aput-wide v37, v36, v20

    .line 487
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v3, v36

    .line 488
    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v37, 0x0

    aget-object v3, v3, v37

    const/16 v37, 0x0

    aget-object v3, v3, v37

    aget-wide v37, v3, v20

    .line 487
    aput-wide v37, v36, v20

    .line 489
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 490
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x0

    aget-object v3, v3, v36

    const/16 v36, 0x1

    aget-object v36, v9, v36

    aget v36, v36, v20

    move/from16 v0, v36

    float-to-double v0, v0

    move-wide/from16 v36, v0

    aput-wide v36, v3, v20

    .line 484
    add-int/lit8 v20, v20, 0x1

    goto :goto_12

    .line 502
    .end local v16    # "flag":I
    .end local v20    # "j":I
    .end local v21    # "nColors":I
    .end local v22    # "nPts":I
    .end local v25    # "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    :cond_19
    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    .line 503
    .restart local v25    # "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 504
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 505
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x3

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x3

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 506
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 507
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 503
    aput v37, v3, v36

    .line 508
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 509
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 510
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x3

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x3

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 511
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 512
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 508
    aput v37, v3, v36

    .line 513
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 514
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 515
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x0

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x3

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 516
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 517
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 513
    aput v37, v3, v36

    .line 518
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x1

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 519
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 520
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x0

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x3

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 521
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x1

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 522
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 518
    aput v37, v3, v36

    .line 523
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 524
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 525
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x3

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x0

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 526
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 527
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 523
    aput v37, v3, v36

    .line 528
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x1

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 529
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 530
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x3

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x0

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 531
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x1

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 532
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 528
    aput v37, v3, v36

    .line 533
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 534
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 535
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x0

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x0

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 536
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 537
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 533
    aput v37, v3, v36

    .line 538
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v36, 0x2

    aget-object v3, v3, v36

    const/16 v36, 0x2

    const/high16 v37, -0x3f800000    # -4.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    aget-object v38, v38, v39

    const/16 v39, 0x3

    aget v38, v38, v39

    mul-float v37, v37, v38

    .line 539
    const/high16 v38, 0x40c00000    # 6.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 540
    const/high16 v38, 0x40000000    # 2.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x3

    aget-object v39, v39, v40

    const/16 v40, 0x0

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x0

    aget-object v40, v40, v41

    const/16 v41, 0x3

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    sub-float v37, v37, v38

    .line 541
    const/high16 v38, 0x40400000    # 3.0f

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v39, v0

    const/16 v40, 0x0

    aget-object v39, v39, v40

    const/16 v40, 0x2

    aget v39, v39, v40

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v40, v0

    const/16 v41, 0x2

    aget-object v40, v40, v41

    const/16 v41, 0x0

    aget v40, v40, v41

    add-float v39, v39, v40

    mul-float v38, v38, v39

    add-float v37, v37, v38

    .line 542
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    move-object/from16 v38, v0

    const/16 v39, 0x0

    aget-object v38, v38, v39

    const/16 v39, 0x0

    aget v38, v38, v39

    sub-float v37, v37, v38

    const/high16 v38, 0x41100000    # 9.0f

    div-float v37, v37, v38

    .line 538
    aput v37, v3, v36

    .line 501
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_5

    .line 146
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    .line 189
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch

    .line 154
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    .line 326
    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 596
    new-instance v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;-><init>()V

    .line 597
    .local v2, "newObj":Lcom/cerience/reader/pdf/GfxPatchMeshShading;
    invoke-super {p0, v2}, Lcom/cerience/reader/pdf/GfxShading;->clone(Lcom/cerience/reader/pdf/GfxShading;)V

    .line 599
    new-instance v5, Ljava/util/Vector;

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->capacity()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/Vector;-><init>(I)V

    iput-object v5, v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    .line 600
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v1

    .line 601
    .local v1, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 613
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v5, v5

    new-array v5, v5, [Lcom/cerience/reader/pdf/Function;

    iput-object v5, v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 614
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v5, v5

    add-int/lit8 v0, v5, -0x1

    :goto_1
    if-gez v0, :cond_1

    .line 618
    iget v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nFuncs:I

    iput v5, v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nFuncs:I

    .line 620
    return-object v2

    .line 602
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v5, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    .line 603
    .local v4, "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    new-instance v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 604
    .local v3, "newPatch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    invoke-virtual {v5}, [[F->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    iput-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    .line 605
    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    invoke-virtual {v5}, [[F->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    iput-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    .line 606
    iget-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v6, v5, v7

    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v5, v5, v7

    aget-object v5, v5, v7

    invoke-virtual {v5}, [D->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    aput-object v5, v6, v7

    .line 607
    iget-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v6, v5, v7

    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v5, v5, v7

    aget-object v5, v5, v8

    invoke-virtual {v5}, [D->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    aput-object v5, v6, v8

    .line 608
    iget-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v6, v5, v8

    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v5, v5, v8

    aget-object v5, v5, v7

    invoke-virtual {v5}, [D->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    aput-object v5, v6, v7

    .line 609
    iget-object v5, v3, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v6, v5, v8

    iget-object v5, v4, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v5, v5, v8

    aget-object v5, v5, v8

    invoke-virtual {v5}, [D->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    aput-object v5, v6, v8

    .line 610
    iget-object v5, v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v5, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 601
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 615
    .end local v3    # "newPatch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    .end local v4    # "patch":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v0

    if-eqz v5, :cond_2

    .line 616
    iget-object v6, v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/pdf/Function;

    aput-object v5, v6, v0

    .line 614
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_1
.end method

.method getColor([D)Lcom/cerience/reader/pdf/GfxColor;
    .locals 7
    .param p1, "in"    # [D

    .prologue
    const/16 v6, 0x20

    .line 567
    new-array v0, v6, [D

    .line 570
    .local v0, "c":[D
    new-instance v2, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 571
    .local v2, "out":Lcom/cerience/reader/pdf/GfxColor;
    iget v3, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nFuncs:I

    if-lez v3, :cond_3

    .line 572
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nFuncs:I

    if-lt v1, v3, :cond_1

    .line 575
    const/4 v1, 0x0

    :goto_1
    if-lt v1, v6, :cond_2

    .line 584
    :cond_0
    return-object v2

    .line 573
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 572
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 576
    :cond_2
    iget-object v3, v2, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v4, v0, v1

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 575
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 579
    .end local v1    # "i":I
    :cond_3
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, v6, :cond_0

    .line 580
    iget-object v3, v2, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v4, p1, v1

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 579
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 554
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->nComps:I

    return v0
.end method

.method getNPatches()I
    .locals 1

    .prologue
    .line 558
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method getPatch(I)Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 562
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->patches:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    return-object v0
.end method
