.class Lcom/cerience/reader/pdf/GfxRadialShading;
.super Lcom/cerience/reader/pdf/GfxShading;
.source "GfxRadialShading.java"


# instance fields
.field private extend0:Z

.field private extend1:Z

.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field private nFuncs:I

.field private r0:F

.field private r1:F

.field private t0:F

.field private t1:F

.field private x0:F

.field private x1:F

.field private y0:F

.field private y1:F


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 210
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxShading;-><init>()V

    return-void
.end method

.method constructor <init>(FFFFFFFF[Lcom/cerience/reader/pdf/Function;IZZ)V
    .locals 1
    .param p1, "x0A"    # F
    .param p2, "y0A"    # F
    .param p3, "r0A"    # F
    .param p4, "x1A"    # F
    .param p5, "y1A"    # F
    .param p6, "r1A"    # F
    .param p7, "t0A"    # F
    .param p8, "t1A"    # F
    .param p9, "funcsA"    # [Lcom/cerience/reader/pdf/Function;
    .param p10, "nFuncsA"    # I
    .param p11, "extend0A"    # Z
    .param p12, "extend1A"    # Z

    .prologue
    .line 31
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/GfxShading;-><init>(I)V

    .line 32
    iput p1, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x0:F

    .line 33
    iput p2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y0:F

    .line 34
    iput p3, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r0:F

    .line 35
    iput p4, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x1:F

    .line 36
    iput p5, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y1:F

    .line 37
    iput p6, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r1:F

    .line 38
    iput p7, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t0:F

    .line 39
    iput p8, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t1:F

    .line 40
    iput-object p9, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 41
    iput p10, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    .line 42
    iput-boolean p11, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend0:Z

    .line 43
    iput-boolean p12, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend1:Z

    .line 44
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxRadialShading;
    .locals 20
    .param p0, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 50
    const/16 v18, 0x20

    move/from16 v0, v18

    new-array v11, v0, [Lcom/cerience/reader/pdf/Function;

    .line 56
    .local v11, "funcsA":[Lcom/cerience/reader/pdf/Function;
    const/4 v8, 0x0

    .local v8, "r1A":F
    move v7, v8

    .local v7, "y1A":F
    move v6, v8

    .local v6, "x1A":F
    move v5, v8

    .local v5, "r0A":F
    move v4, v8

    .local v4, "y0A":F
    move v3, v8

    .line 57
    .local v3, "x0A":F
    const-string v18, "/Coords"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .local v16, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v18, v0

    if-eqz v18, :cond_9

    move-object/from16 v18, v16

    .line 58
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v18

    const/16 v19, 0x6

    move/from16 v0, v18

    move/from16 v1, v19

    if-ne v0, v1, :cond_9

    move-object/from16 v18, v16

    .line 59
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .local v17, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_0

    .line 60
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v3

    :cond_0
    move-object/from16 v18, v16

    .line 62
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_1

    .line 63
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v4

    :cond_1
    move-object/from16 v18, v16

    .line 65
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x2

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_2

    .line 66
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v5

    :cond_2
    move-object/from16 v18, v16

    .line 68
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x3

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_3

    .line 69
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v6

    :cond_3
    move-object/from16 v18, v16

    .line 71
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x4

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_4

    .line 72
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 74
    :cond_4
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .end local v16    # "obj1":Ljava/lang/Object;
    const/16 v18, 0x5

    move-object/from16 v0, v16

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_5

    move-object/from16 v18, v17

    .line 75
    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->floatValue()F

    move-result v8

    .line 82
    :cond_5
    const/4 v9, 0x0

    .line 83
    .local v9, "t0A":F
    const/high16 v10, 0x3f800000    # 1.0f

    .line 84
    .local v10, "t1A":F
    const-string v18, "/Domain"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .restart local v16    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v18, v0

    if-eqz v18, :cond_7

    move-object/from16 v18, v16

    .line 85
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v18

    const/16 v19, 0x2

    move/from16 v0, v18

    move/from16 v1, v19

    if-ne v0, v1, :cond_7

    move-object/from16 v18, v16

    .line 86
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_6

    .line 87
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v9

    .line 89
    :cond_6
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .end local v16    # "obj1":Ljava/lang/Object;
    const/16 v18, 0x1

    move-object/from16 v0, v16

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_7

    move-object/from16 v18, v17

    .line 90
    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->floatValue()F

    move-result v10

    .line 94
    :cond_7
    const-string v18, "/Function"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .restart local v16    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v18, v0

    if-eqz v18, :cond_10

    move-object/from16 v18, v16

    .line 95
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v12

    .line 96
    .local v12, "nFuncsA":I
    const/16 v18, 0x20

    move/from16 v0, v18

    if-le v12, v0, :cond_a

    .line 97
    const/16 v18, -0x1

    const-string v19, "Invalid Function array in shading dictionary"

    invoke-static/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 98
    const/4 v2, 0x0

    .line 129
    .end local v9    # "t0A":F
    .end local v10    # "t1A":F
    .end local v12    # "nFuncsA":I
    .end local v17    # "obj2":Ljava/lang/Object;
    :cond_8
    :goto_0
    return-object v2

    .line 78
    :cond_9
    const/16 v18, -0x1

    const-string v19, "Missing or invalid Coords in shading dictionary"

    invoke-static/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 79
    const/4 v2, 0x0

    goto :goto_0

    .line 100
    .restart local v9    # "t0A":F
    .restart local v10    # "t1A":F
    .restart local v12    # "nFuncsA":I
    .restart local v17    # "obj2":Ljava/lang/Object;
    :cond_a
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_1
    if-lt v15, v12, :cond_e

    .line 113
    .end local v15    # "i":I
    :cond_b
    const/4 v14, 0x0

    .local v14, "extend1A":Z
    move v13, v14

    .line 114
    .local v13, "extend0A":I
    const-string v18, "/Extend"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v18, v0

    if-eqz v18, :cond_d

    move-object/from16 v18, v16

    .line 115
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v18

    const/16 v19, 0x2

    move/from16 v0, v18

    move/from16 v1, v19

    if-ne v0, v1, :cond_d

    move-object/from16 v18, v16

    .line 116
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Boolean;

    move/from16 v18, v0

    if-eqz v18, :cond_c

    .line 117
    check-cast v17, Ljava/lang/Boolean;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    .end local v13    # "extend0A":I
    :cond_c
    move-object/from16 v18, v16

    .line 119
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Boolean;

    move/from16 v18, v0

    if-eqz v18, :cond_d

    move-object/from16 v18, v17

    .line 120
    check-cast v18, Ljava/lang/Boolean;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    .line 124
    :cond_d
    new-instance v2, Lcom/cerience/reader/pdf/GfxRadialShading;

    invoke-direct/range {v2 .. v14}, Lcom/cerience/reader/pdf/GfxRadialShading;-><init>(FFFFFFFF[Lcom/cerience/reader/pdf/Function;IZZ)V

    .line 126
    .local v2, "shading":Lcom/cerience/reader/pdf/GfxRadialShading;
    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxRadialShading;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v18

    if-nez v18, :cond_8

    .line 127
    const/4 v2, 0x0

    goto :goto_0

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxRadialShading;
    .end local v14    # "extend1A":Z
    .restart local v15    # "i":I
    :cond_e
    move-object/from16 v18, v16

    .line 101
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .line 102
    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v18

    aput-object v18, v11, v15

    if-nez v18, :cond_f

    .line 103
    const/4 v2, 0x0

    goto/16 :goto_0

    .line 100
    :cond_f
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    .line 107
    .end local v12    # "nFuncsA":I
    .end local v15    # "i":I
    :cond_10
    const/4 v12, 0x1

    .line 108
    .restart local v12    # "nFuncsA":I
    const/16 v18, 0x0

    invoke-static/range {v16 .. v16}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v19

    aput-object v19, v11, v18

    if-nez v19, :cond_b

    .line 109
    const/4 v2, 0x0

    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 216
    new-instance v1, Lcom/cerience/reader/pdf/GfxRadialShading;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxRadialShading;-><init>()V

    .line 217
    .local v1, "newObj":Lcom/cerience/reader/pdf/GfxRadialShading;
    invoke-super {p0, v1}, Lcom/cerience/reader/pdf/GfxShading;->clone(Lcom/cerience/reader/pdf/GfxShading;)V

    .line 219
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->x0:F

    .line 220
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->y0:F

    .line 221
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->r0:F

    .line 222
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->x1:F

    .line 223
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->y1:F

    .line 224
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->r1:F

    .line 226
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->t0:F

    .line 227
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->t1:F

    .line 229
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 230
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_0

    .line 234
    iget v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    .line 236
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend0:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->extend0:Z

    .line 237
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend1:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->extend1:Z

    .line 239
    return-object v1

    .line 231
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    .line 232
    iget-object v3, v1, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/Function;

    aput-object v2, v3, v0

    .line 230
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method getColor(D)Lcom/cerience/reader/pdf/GfxColor;
    .locals 9
    .param p1, "t"    # D

    .prologue
    const/4 v6, 0x1

    const/16 v8, 0x20

    const/4 v7, 0x0

    .line 182
    new-array v2, v6, [D

    .line 183
    .local v2, "in":[D
    new-array v3, v8, [D

    .line 188
    .local v3, "out":[D
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 189
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v8, :cond_1

    .line 192
    aput-wide p1, v2, v7

    .line 193
    iget v4, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    if-ne v4, v6, :cond_3

    .line 194
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v7

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 195
    const/4 v1, 0x0

    :goto_1
    if-lt v1, v8, :cond_2

    .line 204
    :cond_0
    return-object v0

    .line 190
    :cond_1
    const-wide/16 v4, 0x0

    aput-wide v4, v3, v1

    .line 189
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 196
    :cond_2
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v1

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 195
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 199
    :cond_3
    const/4 v1, 0x0

    :goto_2
    iget v4, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    if-ge v1, v4, :cond_0

    .line 200
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v1

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 201
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v7

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 199
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getCoordR0()F
    .locals 1

    .prologue
    .line 141
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r0:F

    return v0
.end method

.method getCoordR1()F
    .locals 1

    .prologue
    .line 153
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->r1:F

    return v0
.end method

.method getCoordX0()F
    .locals 1

    .prologue
    .line 133
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x0:F

    return v0
.end method

.method getCoordX1()F
    .locals 1

    .prologue
    .line 145
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->x1:F

    return v0
.end method

.method getCoordY0()F
    .locals 1

    .prologue
    .line 137
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y0:F

    return v0
.end method

.method getCoordY1()F
    .locals 1

    .prologue
    .line 149
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->y1:F

    return v0
.end method

.method getDomain0()F
    .locals 1

    .prologue
    .line 157
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t0:F

    return v0
.end method

.method getDomain1()F
    .locals 1

    .prologue
    .line 161
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->t1:F

    return v0
.end method

.method getExtend0()Z
    .locals 1

    .prologue
    .line 165
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend0:Z

    return v0
.end method

.method getExtend1()Z
    .locals 1

    .prologue
    .line 169
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->extend1:Z

    return v0
.end method

.method getFunc(I)Lcom/cerience/reader/pdf/Function;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 177
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getNFuncs()I
    .locals 1

    .prologue
    .line 173
    iget v0, p0, Lcom/cerience/reader/pdf/GfxRadialShading;->nFuncs:I

    return v0
.end method
