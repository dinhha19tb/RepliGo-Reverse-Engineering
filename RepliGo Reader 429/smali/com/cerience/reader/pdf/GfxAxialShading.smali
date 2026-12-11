.class Lcom/cerience/reader/pdf/GfxAxialShading;
.super Lcom/cerience/reader/pdf/GfxShading;
.source "GfxAxialShading.java"


# instance fields
.field private extend0:Z

.field private extend1:Z

.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field private nFuncs:I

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
    .line 194
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxShading;-><init>()V

    return-void
.end method

.method constructor <init>(FFFFFF[Lcom/cerience/reader/pdf/Function;IZZ)V
    .locals 1
    .param p1, "x0A"    # F
    .param p2, "y0A"    # F
    .param p3, "x1A"    # F
    .param p4, "y1A"    # F
    .param p5, "t0A"    # F
    .param p6, "t1A"    # F
    .param p7, "funcsA"    # [Lcom/cerience/reader/pdf/Function;
    .param p8, "nFuncsA"    # I
    .param p9, "extend0A"    # Z
    .param p10, "extend1A"    # Z

    .prologue
    .line 31
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/GfxShading;-><init>(I)V

    .line 32
    iput p1, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x0:F

    .line 33
    iput p2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y0:F

    .line 34
    iput p3, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x1:F

    .line 35
    iput p4, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y1:F

    .line 36
    iput p5, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t0:F

    .line 37
    iput p6, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t1:F

    .line 38
    iput-object p7, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 39
    iput p8, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    .line 40
    iput-boolean p9, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend0:Z

    .line 41
    iput-boolean p10, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend1:Z

    .line 42
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxAxialShading;
    .locals 17
    .param p0, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 48
    const/16 v15, 0x20

    new-array v8, v15, [Lcom/cerience/reader/pdf/Function;

    .line 54
    .local v8, "funcsA":[Lcom/cerience/reader/pdf/Function;
    const/4 v5, 0x0

    .local v5, "y1A":F
    move v4, v5

    .local v4, "x1A":F
    move v3, v5

    .local v3, "y0A":F
    move v2, v5

    .line 55
    .local v2, "x0A":F
    const-string v15, "/Coords"

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .local v13, "obj1":Ljava/lang/Object;
    instance-of v15, v13, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v15, :cond_7

    move-object v15, v13

    .line 56
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v15}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v15

    const/16 v16, 0x4

    move/from16 v0, v16

    if-ne v15, v0, :cond_7

    move-object v15, v13

    .line 57
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x0

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .local v14, "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_0

    .line 58
    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v2

    :cond_0
    move-object v15, v13

    .line 60
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_1

    .line 61
    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v3

    :cond_1
    move-object v15, v13

    .line 63
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x2

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_2

    .line 64
    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 66
    :cond_2
    check-cast v13, Lcom/cerience/reader/pdf/PDFArray;

    .end local v13    # "obj1":Ljava/lang/Object;
    const/4 v15, 0x3

    invoke-virtual {v13, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_3

    move-object v15, v14

    .line 67
    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v5

    .line 74
    :cond_3
    const/4 v6, 0x0

    .line 75
    .local v6, "t0A":F
    const/high16 v7, 0x3f800000    # 1.0f

    .line 76
    .local v7, "t1A":F
    const-string v15, "/Domain"

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .restart local v13    # "obj1":Ljava/lang/Object;
    instance-of v15, v13, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v15, :cond_5

    move-object v15, v13

    .line 77
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v15}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v15

    const/16 v16, 0x2

    move/from16 v0, v16

    if-ne v15, v0, :cond_5

    move-object v15, v13

    .line 78
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x0

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_4

    .line 79
    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 81
    :cond_4
    check-cast v13, Lcom/cerience/reader/pdf/PDFArray;

    .end local v13    # "obj1":Ljava/lang/Object;
    const/4 v15, 0x1

    invoke-virtual {v13, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_5

    move-object v15, v14

    .line 82
    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 86
    :cond_5
    const-string v15, "/Function"

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .restart local v13    # "obj1":Ljava/lang/Object;
    instance-of v15, v13, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v15, :cond_e

    move-object v15, v13

    .line 87
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v15}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v9

    .line 88
    .local v9, "nFuncsA":I
    const/16 v15, 0x20

    if-le v9, v15, :cond_8

    .line 89
    const/4 v15, -0x1

    const-string v16, "Invalid Function array in shading dictionary"

    invoke-static/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 90
    const/4 v1, 0x0

    .line 121
    .end local v6    # "t0A":F
    .end local v7    # "t1A":F
    .end local v9    # "nFuncsA":I
    .end local v14    # "obj2":Ljava/lang/Object;
    :cond_6
    :goto_0
    return-object v1

    .line 70
    :cond_7
    const/4 v15, -0x1

    const-string v16, "Missing or invalid Coords in shading dictionary"

    invoke-static/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 71
    const/4 v1, 0x0

    goto :goto_0

    .line 92
    .restart local v6    # "t0A":F
    .restart local v7    # "t1A":F
    .restart local v9    # "nFuncsA":I
    .restart local v14    # "obj2":Ljava/lang/Object;
    :cond_8
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    if-lt v12, v9, :cond_c

    .line 105
    .end local v12    # "i":I
    :cond_9
    const/4 v11, 0x0

    .local v11, "extend1A":Z
    move v10, v11

    .line 106
    .local v10, "extend0A":I
    const-string v15, "/Extend"

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    instance-of v15, v13, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v15, :cond_b

    move-object v15, v13

    .line 107
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v15}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v15

    const/16 v16, 0x2

    move/from16 v0, v16

    if-ne v15, v0, :cond_b

    move-object v15, v13

    .line 108
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x0

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Ljava/lang/Boolean;

    if-eqz v15, :cond_a

    .line 109
    check-cast v14, Ljava/lang/Boolean;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    .end local v10    # "extend0A":I
    :cond_a
    move-object v15, v13

    .line 111
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Boolean;

    if-eqz v15, :cond_b

    move-object v15, v14

    .line 112
    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    .line 116
    :cond_b
    new-instance v1, Lcom/cerience/reader/pdf/GfxAxialShading;

    invoke-direct/range {v1 .. v11}, Lcom/cerience/reader/pdf/GfxAxialShading;-><init>(FFFFFF[Lcom/cerience/reader/pdf/Function;IZZ)V

    .line 118
    .local v1, "shading":Lcom/cerience/reader/pdf/GfxAxialShading;
    move-object/from16 v0, p0

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/GfxAxialShading;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v15

    if-nez v15, :cond_6

    .line 119
    const/4 v1, 0x0

    goto :goto_0

    .end local v1    # "shading":Lcom/cerience/reader/pdf/GfxAxialShading;
    .end local v11    # "extend1A":Z
    .restart local v12    # "i":I
    :cond_c
    move-object v15, v13

    .line 93
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v15, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 94
    invoke-static {v14}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v15

    aput-object v15, v8, v12

    if-nez v15, :cond_d

    .line 95
    const/4 v1, 0x0

    goto :goto_0

    .line 92
    :cond_d
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 99
    .end local v9    # "nFuncsA":I
    .end local v12    # "i":I
    :cond_e
    const/4 v9, 0x1

    .line 100
    .restart local v9    # "nFuncsA":I
    const/4 v15, 0x0

    invoke-static {v13}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v16

    aput-object v16, v8, v15

    if-nez v16, :cond_9

    .line 101
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 200
    new-instance v1, Lcom/cerience/reader/pdf/GfxAxialShading;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxAxialShading;-><init>()V

    .line 201
    .local v1, "newObj":Lcom/cerience/reader/pdf/GfxAxialShading;
    invoke-super {p0, v1}, Lcom/cerience/reader/pdf/GfxShading;->clone(Lcom/cerience/reader/pdf/GfxShading;)V

    .line 203
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->x0:F

    .line 204
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->y0:F

    .line 205
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->x1:F

    .line 206
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->y1:F

    .line 208
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->t0:F

    .line 209
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->t1:F

    .line 211
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 212
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_0

    .line 216
    iget v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    .line 218
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend0:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->extend0:Z

    .line 219
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend1:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->extend1:Z

    .line 221
    return-object v1

    .line 213
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    .line 214
    iget-object v3, v1, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/Function;

    aput-object v2, v3, v0

    .line 212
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

    .line 166
    new-array v2, v6, [D

    .line 167
    .local v2, "in":[D
    new-array v3, v8, [D

    .line 172
    .local v3, "out":[D
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 173
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v8, :cond_1

    .line 176
    aput-wide p1, v2, v7

    .line 177
    iget v4, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    if-ne v4, v6, :cond_3

    .line 178
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v7

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 179
    const/4 v1, 0x0

    :goto_1
    if-lt v1, v8, :cond_2

    .line 188
    :cond_0
    return-object v0

    .line 174
    :cond_1
    const-wide/16 v4, 0x0

    aput-wide v4, v3, v1

    .line 173
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 180
    :cond_2
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v1

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 179
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 183
    :cond_3
    const/4 v1, 0x0

    :goto_2
    iget v4, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    if-ge v1, v4, :cond_0

    .line 184
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v1

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 185
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v7

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 183
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getCoordX0()F
    .locals 1

    .prologue
    .line 125
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x0:F

    return v0
.end method

.method getCoordX1()F
    .locals 1

    .prologue
    .line 133
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->x1:F

    return v0
.end method

.method getCoordY0()F
    .locals 1

    .prologue
    .line 129
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y0:F

    return v0
.end method

.method getCoordY1()F
    .locals 1

    .prologue
    .line 137
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->y1:F

    return v0
.end method

.method getDomain0()F
    .locals 1

    .prologue
    .line 141
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t0:F

    return v0
.end method

.method getDomain1()F
    .locals 1

    .prologue
    .line 145
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->t1:F

    return v0
.end method

.method getExtend0()Z
    .locals 1

    .prologue
    .line 149
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend0:Z

    return v0
.end method

.method getExtend1()Z
    .locals 1

    .prologue
    .line 153
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->extend1:Z

    return v0
.end method

.method getFunc(I)Lcom/cerience/reader/pdf/Function;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 161
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getNFuncs()I
    .locals 1

    .prologue
    .line 157
    iget v0, p0, Lcom/cerience/reader/pdf/GfxAxialShading;->nFuncs:I

    return v0
.end method
