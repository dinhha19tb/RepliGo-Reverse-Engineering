.class Lcom/cerience/reader/pdf/StitchingFunction;
.super Lcom/cerience/reader/pdf/Function;
.source "StitchingFunction.java"


# instance fields
.field private bounds:[D

.field private encode:[D

.field private funcs:[Lcom/cerience/reader/pdf/Function;

.field private k:I

.field private scale:[D


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 120
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Function;-><init>()V

    .line 121
    return-void
.end method

.method static parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/StitchingFunction;
    .locals 12
    .param p0, "funcObj"    # Ljava/lang/Object;
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v11, 0x1

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v6, 0x0

    .line 35
    new-instance v1, Lcom/cerience/reader/pdf/StitchingFunction;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/StitchingFunction;-><init>()V

    .line 38
    .local v1, "func":Lcom/cerience/reader/pdf/StitchingFunction;
    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/StitchingFunction;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v5

    if-nez v5, :cond_1

    move-object v1, v6

    .line 117
    .end local v1    # "func":Lcom/cerience/reader/pdf/StitchingFunction;
    :cond_0
    :goto_0
    return-object v1

    .line 41
    .restart local v1    # "func":Lcom/cerience/reader/pdf/StitchingFunction;
    :cond_1
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->m:I

    if-eq v5, v11, :cond_2

    .line 42
    const-string v5, "Stitching function with more than one input"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 43
    goto :goto_0

    .line 47
    :cond_2
    const-string v5, "/Functions"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v5, :cond_3

    .line 48
    const-string v5, "Missing \'Functions\' entry in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 49
    goto :goto_0

    :cond_3
    move-object v0, v3

    .line 51
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 52
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    iput v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    .line 53
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    new-array v5, v5, [Lcom/cerience/reader/pdf/Function;

    iput-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 54
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    add-int/lit8 v5, v5, 0x1

    new-array v5, v5, [D

    iput-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    .line 55
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    mul-int/lit8 v5, v5, 0x2

    new-array v5, v5, [D

    iput-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    .line 56
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    new-array v5, v5, [D

    iput-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    .line 57
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    if-lt v2, v5, :cond_5

    .line 70
    const-string v5, "/Bounds"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_4

    move-object v5, v3

    .line 71
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    iget v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    add-int/lit8 v7, v7, -0x1

    if-eq v5, v7, :cond_9

    .line 72
    :cond_4
    const-string v5, "Missing or invalid \'Bounds\' entry in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 74
    goto :goto_0

    .line 58
    :cond_5
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v7

    aput-object v7, v5, v2

    if-nez v7, :cond_6

    move-object v1, v6

    .line 59
    goto :goto_0

    .line 61
    :cond_6
    if-lez v2, :cond_8

    .line 62
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Function;->getInputSize()I

    move-result v5

    if-ne v5, v11, :cond_7

    .line 63
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Function;->getOutputSize()I

    move-result v5

    iget-object v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v7, v7, v9

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/Function;->getOutputSize()I

    move-result v7

    if-eq v5, v7, :cond_8

    .line 64
    :cond_7
    const-string v5, "Incompatible subfunctions in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 65
    goto/16 :goto_0

    .line 57
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_9
    move-object v0, v3

    .line 76
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 77
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    iget-object v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v7, v7, v9

    aget-wide v7, v7, v9

    aput-wide v7, v5, v9

    .line 78
    const/4 v2, 0x1

    :goto_2
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    if-lt v2, v5, :cond_b

    .line 86
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    iget v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    iget-object v8, v1, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v8, v8, v9

    aget-wide v8, v8, v11

    aput-wide v8, v5, v7

    .line 89
    const-string v5, "/Encode"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_a

    move-object v5, v3

    .line 90
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    iget v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    mul-int/lit8 v7, v7, 0x2

    if-eq v5, v7, :cond_d

    .line 91
    :cond_a
    const-string v5, "Missing or invalid \'Encode\' entry in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 93
    goto/16 :goto_0

    .line 79
    :cond_b
    add-int/lit8 v5, v2, -0x1

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj2":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-nez v5, :cond_c

    .line 80
    const-string v5, "Invalid type in \'Bounds\' array in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 82
    goto/16 :goto_0

    .line 84
    :cond_c
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v5, v2

    .line 78
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_d
    move-object v0, v3

    .line 95
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 96
    const/4 v2, 0x0

    :goto_3
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    mul-int/lit8 v5, v5, 0x2

    if-lt v2, v5, :cond_e

    .line 106
    const/4 v2, 0x0

    :goto_4
    iget v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    if-ge v2, v5, :cond_0

    .line 107
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    aget-wide v5, v5, v2

    iget-object v7, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    add-int/lit8 v8, v2, 0x1

    aget-wide v7, v7, v8

    cmpl-double v5, v5, v7

    if-nez v5, :cond_10

    .line 110
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    const-wide/16 v6, 0x0

    aput-wide v6, v5, v2

    .line 106
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 97
    :cond_e
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj2":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-nez v5, :cond_f

    .line 98
    const-string v5, "Invalid type in \'Encode\' array in stitching function"

    invoke-static {v10, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v6

    .line 100
    goto/16 :goto_0

    .line 102
    :cond_f
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v5, v2

    .line 96
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 112
    :cond_10
    iget-object v5, v1, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    iget-object v6, v1, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    mul-int/lit8 v7, v2, 0x2

    add-int/lit8 v7, v7, 0x1

    aget-wide v6, v6, v7

    iget-object v8, v1, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    mul-int/lit8 v9, v2, 0x2

    aget-wide v8, v8, v9

    sub-double/2addr v6, v8

    .line 113
    iget-object v8, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    add-int/lit8 v9, v2, 0x1

    aget-wide v8, v8, v9

    iget-object v10, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    aget-wide v10, v10, v2

    sub-double/2addr v8, v10

    div-double/2addr v6, v8

    .line 112
    aput-wide v6, v5, v2

    goto :goto_5
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 174
    new-instance v1, Lcom/cerience/reader/pdf/StitchingFunction;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/StitchingFunction;-><init>()V

    .line 175
    .local v1, "newObj":Lcom/cerience/reader/pdf/StitchingFunction;
    invoke-super {p0, v1}, Lcom/cerience/reader/pdf/Function;->clone(Lcom/cerience/reader/pdf/Function;)V

    .line 177
    iget v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    iput v2, v1, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    .line 178
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    .line 179
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_0

    .line 183
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    invoke-virtual {v2}, [D->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    iput-object v2, v1, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    .line 184
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    invoke-virtual {v2}, [D->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    iput-object v2, v1, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    .line 185
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    invoke-virtual {v2}, [D->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    iput-object v2, v1, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    .line 187
    return-object v1

    .line 180
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    .line 181
    iget-object v3, v1, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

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

.method getBounds()[D
    .locals 1

    .prologue
    .line 159
    iget-object v0, p0, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    return-object v0
.end method

.method getEncode()[D
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    return-object v0
.end method

.method getFunc(I)Lcom/cerience/reader/pdf/Function;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 155
    iget-object v0, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getNumFuncs()I
    .locals 1

    .prologue
    .line 151
    iget v0, p0, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    return v0
.end method

.method getScale()[D
    .locals 1

    .prologue
    .line 167
    iget-object v0, p0, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    return-object v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 124
    const/4 v0, 0x3

    return v0
.end method

.method transform([D[D)V
    .locals 9
    .param p1, "in"    # [D
    .param p2, "out"    # [D

    .prologue
    const/4 v6, 0x1

    const/4 v8, 0x0

    .line 131
    const/16 v2, 0x20

    new-array v1, v2, [D

    .line 134
    .local v1, "x":[D
    aget-wide v2, p1, v8

    iget-object v4, p0, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v4, v4, v8

    aget-wide v4, v4, v8

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1

    .line 135
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v2, v2, v8

    aget-wide v2, v2, v8

    aput-wide v2, v1, v8

    .line 141
    :goto_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->k:I

    add-int/lit8 v2, v2, -0x1

    if-lt v0, v2, :cond_3

    .line 146
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->encode:[D

    mul-int/lit8 v3, v0, 0x2

    aget-wide v2, v2, v3

    aget-wide v4, v1, v8

    iget-object v6, p0, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    aget-wide v6, v6, v0

    sub-double/2addr v4, v6

    iget-object v6, p0, Lcom/cerience/reader/pdf/StitchingFunction;->scale:[D

    aget-wide v6, v6, v0

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    aput-wide v2, v1, v8

    .line 147
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->funcs:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1, p2}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 148
    return-void

    .line 136
    .end local v0    # "i":I
    :cond_1
    aget-wide v2, p1, v8

    iget-object v4, p0, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v4, v4, v8

    aget-wide v4, v4, v6

    cmpl-double v2, v2, v4

    if-lez v2, :cond_2

    .line 137
    iget-object v2, p0, Lcom/cerience/reader/pdf/StitchingFunction;->domain:[[D

    aget-object v2, v2, v8

    aget-wide v2, v2, v6

    aput-wide v2, v1, v8

    goto :goto_0

    .line 139
    :cond_2
    aget-wide v2, p1, v8

    aput-wide v2, v1, v8

    goto :goto_0

    .line 142
    .restart local v0    # "i":I
    :cond_3
    aget-wide v2, v1, v8

    iget-object v4, p0, Lcom/cerience/reader/pdf/StitchingFunction;->bounds:[D

    add-int/lit8 v5, v0, 0x1

    aget-wide v4, v4, v5

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_0

    .line 141
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method
