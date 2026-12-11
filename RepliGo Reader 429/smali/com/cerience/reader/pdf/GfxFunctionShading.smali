.class Lcom/cerience/reader/pdf/GfxFunctionShading;
.super Lcom/cerience/reader/pdf/GfxShading;
.source "GfxFunctionShading.java"


# instance fields
.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field private matrix:[F

.field private nFuncs:I

.field private x0:F

.field private x1:F

.field private y0:F

.field private y1:F


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 164
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxShading;-><init>()V

    return-void
.end method

.method constructor <init>(FFFF[F[Lcom/cerience/reader/pdf/Function;I)V
    .locals 1
    .param p1, "x0A"    # F
    .param p2, "y0A"    # F
    .param p3, "x1A"    # F
    .param p4, "y1A"    # F
    .param p5, "matrixA"    # [F
    .param p6, "funcsA"    # [Lcom/cerience/reader/pdf/Function;
    .param p7, "nFuncsA"    # I

    .prologue
    .line 29
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/GfxShading;-><init>(I)V

    .line 30
    iput p1, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x0:F

    .line 31
    iput p2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y0:F

    .line 32
    iput p3, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x1:F

    .line 33
    iput p4, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y1:F

    .line 34
    iput-object p5, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->matrix:[F

    .line 35
    iput-object p6, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 36
    iput p7, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    .line 37
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFunctionShading;
    .locals 13
    .param p0, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 42
    const/4 v11, 0x6

    new-array v5, v11, [F

    .line 43
    .local v5, "matrixA":[F
    const/16 v11, 0x20

    new-array v6, v11, [Lcom/cerience/reader/pdf/Function;

    .line 48
    .local v6, "funcsA":[Lcom/cerience/reader/pdf/Function;
    const/4 v2, 0x0

    .local v2, "y0A":F
    move v1, v2

    .line 49
    .local v1, "x0A":F
    const/high16 v4, 0x3f800000    # 1.0f

    .local v4, "y1A":F
    move v3, v4

    .line 50
    .local v3, "x1A":F
    const-string v11, "/Domain"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .local v9, "obj1":Ljava/lang/Object;
    instance-of v11, v9, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v11, :cond_3

    move-object v11, v9

    .line 51
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v11

    const/4 v12, 0x4

    if-ne v11, v12, :cond_3

    move-object v11, v9

    .line 52
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .local v10, "obj2":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/Number;

    if-eqz v11, :cond_0

    .line 53
    check-cast v10, Ljava/lang/Number;

    .end local v10    # "obj2":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v1

    :cond_0
    move-object v11, v9

    .line 55
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .restart local v10    # "obj2":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/Number;

    if-eqz v11, :cond_1

    .line 56
    check-cast v10, Ljava/lang/Number;

    .end local v10    # "obj2":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v3

    :cond_1
    move-object v11, v9

    .line 58
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v12, 0x2

    invoke-virtual {v11, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .restart local v10    # "obj2":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/Number;

    if-eqz v11, :cond_2

    .line 59
    check-cast v10, Ljava/lang/Number;

    .end local v10    # "obj2":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 61
    :cond_2
    check-cast v9, Lcom/cerience/reader/pdf/PDFArray;

    .end local v9    # "obj1":Ljava/lang/Object;
    const/4 v11, 0x3

    invoke-virtual {v9, v11}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .restart local v10    # "obj2":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/Number;

    if-eqz v11, :cond_3

    .line 62
    check-cast v10, Ljava/lang/Number;

    .end local v10    # "obj2":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 66
    :cond_3
    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    aput v12, v5, v11

    const/4 v11, 0x1

    const/4 v12, 0x0

    aput v12, v5, v11

    .line 67
    const/4 v11, 0x2

    const/4 v12, 0x0

    aput v12, v5, v11

    const/4 v11, 0x3

    const/high16 v12, 0x3f800000    # 1.0f

    aput v12, v5, v11

    .line 68
    const/4 v11, 0x4

    const/4 v12, 0x0

    aput v12, v5, v11

    const/4 v11, 0x5

    const/4 v12, 0x0

    aput v12, v5, v11

    .line 69
    const-string v11, "/Matrix"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .restart local v9    # "obj1":Ljava/lang/Object;
    instance-of v11, v9, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v11, :cond_4

    move-object v11, v9

    .line 70
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v11

    const/4 v12, 0x6

    if-ne v11, v12, :cond_4

    .line 71
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    const/4 v11, 0x6

    if-lt v8, v11, :cond_6

    .line 78
    .end local v8    # "i":I
    :cond_4
    const-string v11, "/Function"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    instance-of v11, v9, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v11, :cond_c

    move-object v11, v9

    .line 79
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    .line 80
    .local v7, "nFuncsA":I
    const/16 v11, 0x20

    if-le v7, v11, :cond_8

    .line 81
    const/4 v11, -0x1

    const-string v12, "Invalid Function array in shading dictionary"

    invoke-static {v11, v12}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 82
    const/4 v0, 0x0

    .line 102
    :cond_5
    :goto_1
    return-object v0

    .end local v7    # "nFuncsA":I
    .restart local v8    # "i":I
    :cond_6
    move-object v11, v9

    .line 72
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v11, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .restart local v10    # "obj2":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/Number;

    if-eqz v11, :cond_7

    .line 73
    check-cast v10, Ljava/lang/Number;

    .end local v10    # "obj2":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v11

    aput v11, v5, v8

    .line 71
    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 84
    .end local v8    # "i":I
    .restart local v7    # "nFuncsA":I
    :cond_8
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_2
    if-lt v8, v7, :cond_a

    .line 97
    .end local v8    # "i":I
    :cond_9
    new-instance v0, Lcom/cerience/reader/pdf/GfxFunctionShading;

    invoke-direct/range {v0 .. v7}, Lcom/cerience/reader/pdf/GfxFunctionShading;-><init>(FFFF[F[Lcom/cerience/reader/pdf/Function;I)V

    .line 99
    .local v0, "shading":Lcom/cerience/reader/pdf/GfxFunctionShading;
    invoke-virtual {v0, p0}, Lcom/cerience/reader/pdf/GfxFunctionShading;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v11

    if-nez v11, :cond_5

    .line 100
    const/4 v0, 0x0

    goto :goto_1

    .end local v0    # "shading":Lcom/cerience/reader/pdf/GfxFunctionShading;
    .restart local v8    # "i":I
    :cond_a
    move-object v11, v9

    .line 85
    check-cast v11, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v11, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 86
    .restart local v10    # "obj2":Ljava/lang/Object;
    invoke-static {v10}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v11

    aput-object v11, v6, v8

    if-nez v11, :cond_b

    .line 87
    const/4 v0, 0x0

    goto :goto_1

    .line 84
    :cond_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 91
    .end local v7    # "nFuncsA":I
    .end local v8    # "i":I
    .end local v10    # "obj2":Ljava/lang/Object;
    :cond_c
    const/4 v7, 0x1

    .line 92
    .restart local v7    # "nFuncsA":I
    const/4 v11, 0x0

    invoke-static {v9}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v12

    aput-object v12, v6, v11

    if-nez v12, :cond_9

    .line 93
    const/4 v0, 0x0

    goto :goto_1
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 170
    new-instance v1, Lcom/cerience/reader/pdf/GfxFunctionShading;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxFunctionShading;-><init>()V

    .line 171
    .local v1, "newObj":Lcom/cerience/reader/pdf/GfxFunctionShading;
    invoke-super {p0, v1}, Lcom/cerience/reader/pdf/GfxShading;->clone(Lcom/cerience/reader/pdf/GfxShading;)V

    .line 173
    iget v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->x0:F

    .line 174
    iget v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y0:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->y0:F

    .line 175
    iget v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->x1:F

    .line 176
    iget v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y1:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->y1:F

    .line 177
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->matrix:[F

    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->matrix:[F

    .line 178
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 179
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_0

    .line 183
    iget v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    .line 185
    return-object v1

    .line 180
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    .line 181
    iget-object v3, v1, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/Function;

    aput-object v2, v3, v0

    .line 179
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method getColor(DD)Lcom/cerience/reader/pdf/GfxColor;
    .locals 9
    .param p1, "x"    # D
    .param p3, "y"    # D

    .prologue
    const/4 v6, 0x1

    const/16 v8, 0x20

    const/4 v7, 0x0

    .line 135
    const/4 v4, 0x2

    new-array v2, v4, [D

    .line 136
    .local v2, "in":[D
    new-array v3, v8, [D

    .line 141
    .local v3, "out":[D
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 142
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v8, :cond_1

    .line 145
    aput-wide p1, v2, v7

    .line 146
    aput-wide p3, v2, v6

    .line 147
    iget v4, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    if-ne v4, v6, :cond_3

    .line 148
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v7

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 149
    const/4 v1, 0x0

    :goto_1
    if-lt v1, v8, :cond_2

    .line 158
    :cond_0
    return-object v0

    .line 143
    :cond_1
    const-wide/16 v4, 0x0

    aput-wide v4, v3, v1

    .line 142
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 150
    :cond_2
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v1

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 149
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 153
    :cond_3
    const/4 v1, 0x0

    :goto_2
    iget v4, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    if-ge v1, v4, :cond_0

    .line 154
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v4, v4, v1

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 155
    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v3, v7

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v1

    .line 153
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getDomainX0()F
    .locals 1

    .prologue
    .line 106
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x0:F

    return v0
.end method

.method getDomainX1()F
    .locals 1

    .prologue
    .line 114
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->x1:F

    return v0
.end method

.method getDomainY0()F
    .locals 1

    .prologue
    .line 110
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y0:F

    return v0
.end method

.method getDomainY1()F
    .locals 1

    .prologue
    .line 118
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->y1:F

    return v0
.end method

.method getFunc(I)Lcom/cerience/reader/pdf/Function;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 130
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getMatrix()[F
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->matrix:[F

    return-object v0
.end method

.method getNFuncs()I
    .locals 1

    .prologue
    .line 126
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFunctionShading;->nFuncs:I

    return v0
.end method
