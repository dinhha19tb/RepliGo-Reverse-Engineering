.class Lcom/cerience/reader/pdf/SampledFunction;
.super Lcom/cerience/reader/pdf/Function;
.source "SampledFunction.java"


# static fields
.field static final sampledFuncMaxInputs:I = 0x10


# instance fields
.field private decode:[[D

.field private encode:[[D

.field private idxMul:[I

.field private inputMul:[D

.field sBuf:[D

.field private sampleSize:[I

.field private samples:[D


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 215
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Function;-><init>()V

    .line 216
    return-void
.end method

.method static parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/SampledFunction;
    .locals 27
    .param p0, "funcObj"    # Ljava/lang/Object;
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 61
    new-instance v10, Lcom/cerience/reader/pdf/SampledFunction;

    invoke-direct {v10}, Lcom/cerience/reader/pdf/SampledFunction;-><init>()V

    .line 64
    .local v10, "func":Lcom/cerience/reader/pdf/SampledFunction;
    move-object/from16 v0, p1

    invoke-virtual {v10, v0}, Lcom/cerience/reader/pdf/SampledFunction;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v20

    if-nez v20, :cond_0

    .line 65
    const/4 v10, 0x0

    .line 212
    .end local v10    # "func":Lcom/cerience/reader/pdf/SampledFunction;
    :goto_0
    return-object v10

    .line 67
    .restart local v10    # "func":Lcom/cerience/reader/pdf/SampledFunction;
    :cond_0
    iget-boolean v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->hasRange:Z

    move/from16 v20, v0

    if-nez v20, :cond_1

    .line 68
    const/16 v20, -0x1

    const-string v21, "Type 0 function is missing range"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 69
    const/4 v10, 0x0

    goto :goto_0

    .line 71
    :cond_1
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    const/16 v21, 0x10

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_2

    .line 72
    const/16 v20, -0x1

    const-string v21, "Sampled functions with more than 16 inputs are unsupported"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 74
    const/4 v10, 0x0

    goto :goto_0

    .line 78
    :cond_2
    const/16 v20, 0x1

    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v21, v0

    shl-int v20, v20, v21

    move/from16 v0, v20

    new-array v0, v0, [D

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    .line 81
    move-object/from16 v0, p0

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFStream;

    move/from16 v20, v0

    if-nez v20, :cond_3

    .line 82
    const/16 v20, -0x1

    const-string v21, "Type 0 function isn\'t a stream"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 83
    const/4 v10, 0x0

    goto :goto_0

    :cond_3
    move-object/from16 v19, p0

    .line 85
    check-cast v19, Lcom/cerience/reader/pdf/PDFStream;

    .line 88
    .local v19, "str":Lcom/cerience/reader/pdf/PDFStream;
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    .line 89
    const-string v20, "/Size"

    move-object/from16 v0, p1

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .local v13, "obj1":Ljava/lang/Object;
    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v20, v0

    if-eqz v20, :cond_4

    move-object/from16 v20, v13

    .line 90
    check-cast v20, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v20

    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v21, v0

    move/from16 v0, v20

    move/from16 v1, v21

    if-eq v0, v1, :cond_5

    .line 91
    :cond_4
    const/16 v20, -0x1

    const-string v21, "Function has missing or invalid size array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 92
    const/4 v10, 0x0

    goto/16 :goto_0

    :cond_5
    move-object v2, v13

    .line 94
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .line 95
    .local v2, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_1
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_6

    .line 102
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    .line 103
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    move-object/from16 v20, v0

    const/16 v21, 0x0

    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    move/from16 v22, v0

    aput v22, v20, v21

    .line 104
    const/4 v11, 0x1

    :goto_2
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_8

    .line 109
    const-string v20, "/BitsPerSample"

    move-object/from16 v0, p1

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    instance-of v0, v13, Ljava/lang/Integer;

    move/from16 v20, v0

    if-nez v20, :cond_9

    .line 110
    const/16 v20, -0x1

    const-string v21, "Function has missing or invalid BitsPerSample"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 111
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 96
    :cond_6
    invoke-virtual {v2, v11}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .local v14, "obj2":Ljava/lang/Object;
    instance-of v0, v14, Ljava/lang/Integer;

    move/from16 v20, v0

    if-nez v20, :cond_7

    .line 97
    const/16 v20, -0x1

    const-string v21, "Illegal value in function size array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 98
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 100
    :cond_7
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    move-object/from16 v20, v0

    check-cast v14, Ljava/lang/Integer;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v21

    aput v21, v20, v11

    .line 95
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 105
    :cond_8
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    move-object/from16 v20, v0

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    move-object/from16 v21, v0

    add-int/lit8 v22, v11, -0x1

    aget v21, v21, v22

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    move-object/from16 v22, v0

    add-int/lit8 v23, v11, -0x1

    aget v22, v22, v23

    mul-int v21, v21, v22

    aput v21, v20, v11

    .line 104
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 113
    :cond_9
    check-cast v13, Ljava/lang/Integer;

    .end local v13    # "obj1":Ljava/lang/Object;
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 114
    .local v16, "sampleBits":I
    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v22, 0x4000000000000000L    # 2.0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v24, v0

    invoke-static/range {v22 .. v25}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v22

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    sub-double v22, v22, v24

    div-double v17, v20, v22

    .line 117
    .local v17, "sampleMul":D
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    const/16 v21, 0x2

    filled-new-array/range {v20 .. v21}, [I

    move-result-object v20

    sget-object v21, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, [[D

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    .line 118
    const-string v20, "/Encode"

    move-object/from16 v0, p1

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .restart local v13    # "obj1":Ljava/lang/Object;
    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v20, v0

    if-eqz v20, :cond_f

    move-object/from16 v20, v13

    .line 119
    check-cast v20, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v20

    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_f

    move-object v2, v13

    .line 120
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .line 121
    const/4 v11, 0x0

    :goto_3
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_c

    .line 139
    :cond_a
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    new-array v0, v0, [D

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->inputMul:[D

    .line 140
    const/4 v11, 0x0

    :goto_4
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_10

    .line 146
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    move/from16 v20, v0

    const/16 v21, 0x2

    filled-new-array/range {v20 .. v21}, [I

    move-result-object v20

    sget-object v21, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, [[D

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    .line 147
    const-string v20, "/Decode"

    move-object/from16 v0, p1

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v20, v0

    if-eqz v20, :cond_14

    move-object/from16 v20, v13

    .line 148
    check-cast v20, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v20

    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_14

    move-object v2, v13

    .line 149
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .line 150
    const/4 v11, 0x0

    :goto_5
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_11

    .line 170
    :cond_b
    iget v12, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    .line 171
    .local v12, "nSamples":I
    const/4 v11, 0x0

    :goto_6
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-lt v11, v0, :cond_15

    .line 174
    new-array v0, v12, [D

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iput-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    .line 175
    const/4 v5, 0x0

    .line 176
    .local v5, "buf":I
    const/4 v4, 0x0

    .line 177
    .local v4, "bits":I
    const/16 v20, 0x1

    shl-int v20, v20, v16

    add-int/lit8 v3, v20, -0x1

    .line 179
    .local v3, "bitMask":I
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 180
    mul-int v20, v12, v16

    add-int/lit8 v20, v20, 0x7

    div-int/lit8 v9, v20, 0x8

    .line 181
    .local v9, "bufferSize":I
    new-array v6, v9, [B

    .line 183
    .local v6, "buffer":[B
    const/16 v20, 0x0

    :try_start_0
    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v0, v6, v1, v9}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :goto_7
    const/4 v7, 0x0

    .line 189
    .local v7, "bufferPtr":I
    const/4 v11, 0x0

    move v8, v7

    .end local v7    # "bufferPtr":I
    .local v8, "bufferPtr":I
    :goto_8
    if-lt v11, v12, :cond_16

    .line 210
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_0

    .line 122
    .end local v3    # "bitMask":I
    .end local v4    # "bits":I
    .end local v5    # "buf":I
    .end local v6    # "buffer":[B
    .end local v8    # "bufferPtr":I
    .end local v9    # "bufferSize":I
    .end local v12    # "nSamples":I
    :cond_c
    mul-int/lit8 v20, v11, 0x2

    move/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v0, v14, Ljava/lang/Number;

    move/from16 v20, v0

    if-nez v20, :cond_d

    .line 123
    const/16 v20, -0x1

    const-string v21, "Illegal value in function encode array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 124
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 126
    :cond_d
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x0

    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    aput-wide v22, v20, v21

    .line 127
    mul-int/lit8 v20, v11, 0x2

    add-int/lit8 v20, v20, 0x1

    move/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v0, v14, Ljava/lang/Number;

    move/from16 v20, v0

    if-nez v20, :cond_e

    .line 128
    const/16 v20, -0x1

    const-string v21, "Illegal value in function encode array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 129
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 131
    :cond_e
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x1

    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    aput-wide v22, v20, v21

    .line 121
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_3

    .line 134
    :cond_f
    const/4 v11, 0x0

    :goto_9
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-ge v11, v0, :cond_a

    .line 135
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    aput-wide v22, v20, v21

    .line 136
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x1

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    move-object/from16 v22, v0

    aget v22, v22, v11

    add-int/lit8 v22, v22, -0x1

    move/from16 v0, v22

    int-to-double v0, v0

    move-wide/from16 v22, v0

    aput-wide v22, v20, v21

    .line 134
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    .line 141
    :cond_10
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->inputMul:[D

    move-object/from16 v20, v0

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v21, v0

    aget-object v21, v21, v11

    const/16 v22, 0x1

    aget-wide v21, v21, v22

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    move-object/from16 v23, v0

    aget-object v23, v23, v11

    const/16 v24, 0x0

    aget-wide v23, v23, v24

    sub-double v21, v21, v23

    .line 142
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->domain:[[D

    move-object/from16 v23, v0

    aget-object v23, v23, v11

    const/16 v24, 0x1

    aget-wide v23, v23, v24

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->domain:[[D

    move-object/from16 v25, v0

    aget-object v25, v25, v11

    const/16 v26, 0x0

    aget-wide v25, v25, v26

    sub-double v23, v23, v25

    div-double v21, v21, v23

    .line 141
    aput-wide v21, v20, v11

    .line 140
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_4

    .line 151
    :cond_11
    mul-int/lit8 v20, v11, 0x2

    move/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v0, v14, Ljava/lang/Number;

    move/from16 v20, v0

    if-nez v20, :cond_12

    .line 152
    const/16 v20, -0x1

    const-string v21, "Illegal value in function decode array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 153
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 155
    :cond_12
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x0

    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    aput-wide v22, v20, v21

    .line 156
    mul-int/lit8 v20, v11, 0x2

    add-int/lit8 v20, v20, 0x1

    move/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "obj2":Ljava/lang/Object;
    instance-of v0, v14, Ljava/lang/Number;

    move/from16 v20, v0

    if-nez v20, :cond_13

    .line 157
    const/16 v20, -0x1

    const-string v21, "Illegal value in function decode array"

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 158
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 160
    :cond_13
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x1

    check-cast v14, Ljava/lang/Number;

    .end local v14    # "obj2":Ljava/lang/Object;
    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    aput-wide v22, v20, v21

    .line 150
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_5

    .line 163
    :cond_14
    const/4 v11, 0x0

    :goto_a
    iget v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    move/from16 v20, v0

    move/from16 v0, v20

    if-ge v11, v0, :cond_b

    .line 164
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x0

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    move-object/from16 v22, v0

    aget-object v22, v22, v11

    const/16 v23, 0x0

    aget-wide v22, v22, v23

    aput-wide v22, v20, v21

    .line 165
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    move-object/from16 v20, v0

    aget-object v20, v20, v11

    const/16 v21, 0x1

    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    move-object/from16 v22, v0

    aget-object v22, v22, v11

    const/16 v23, 0x1

    aget-wide v22, v22, v23

    aput-wide v22, v20, v21

    .line 163
    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    .line 172
    .restart local v12    # "nSamples":I
    :cond_15
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    move-object/from16 v20, v0

    aget v20, v20, v11

    mul-int v12, v12, v20

    .line 171
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_6

    .line 190
    .restart local v3    # "bitMask":I
    .restart local v4    # "bits":I
    .restart local v5    # "buf":I
    .restart local v6    # "buffer":[B
    .restart local v8    # "bufferPtr":I
    .restart local v9    # "bufferSize":I
    :cond_16
    const/16 v20, 0x8

    move/from16 v0, v16

    move/from16 v1, v20

    if-ne v0, v1, :cond_17

    .line 191
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    aget-byte v20, v6, v8

    move/from16 v0, v20

    and-int/lit16 v15, v0, 0xff

    .line 208
    .local v15, "s":I
    :goto_b
    iget-object v0, v10, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    move-object/from16 v20, v0

    int-to-double v0, v15

    move-wide/from16 v21, v0

    mul-double v21, v21, v17

    aput-wide v21, v20, v11

    .line 189
    add-int/lit8 v11, v11, 0x1

    move v8, v7

    .end local v7    # "bufferPtr":I
    .restart local v8    # "bufferPtr":I
    goto/16 :goto_8

    .line 192
    .end local v15    # "s":I
    :cond_17
    const/16 v20, 0x10

    move/from16 v0, v16

    move/from16 v1, v20

    if-ne v0, v1, :cond_18

    .line 193
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    aget-byte v20, v6, v8

    move/from16 v0, v20

    and-int/lit16 v15, v0, 0xff

    .line 194
    .restart local v15    # "s":I
    shl-int/lit8 v20, v15, 0x8

    add-int/lit8 v8, v7, 0x1

    .end local v7    # "bufferPtr":I
    .restart local v8    # "bufferPtr":I
    aget-byte v21, v6, v7

    move/from16 v0, v21

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    add-int v15, v20, v21

    move v7, v8

    .line 195
    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    goto :goto_b

    .end local v7    # "bufferPtr":I
    .end local v15    # "s":I
    .restart local v8    # "bufferPtr":I
    :cond_18
    const/16 v20, 0x20

    move/from16 v0, v16

    move/from16 v1, v20

    if-ne v0, v1, :cond_1a

    .line 196
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    aget-byte v20, v6, v8

    move/from16 v0, v20

    and-int/lit16 v15, v0, 0xff

    .line 197
    .restart local v15    # "s":I
    shl-int/lit8 v20, v15, 0x8

    add-int/lit8 v8, v7, 0x1

    .end local v7    # "bufferPtr":I
    .restart local v8    # "bufferPtr":I
    aget-byte v21, v6, v7

    move/from16 v0, v21

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    add-int v15, v20, v21

    .line 198
    shl-int/lit8 v20, v15, 0x8

    add-int/lit8 v7, v8, 0x1

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    aget-byte v21, v6, v8

    move/from16 v0, v21

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    add-int v15, v20, v21

    .line 199
    shl-int/lit8 v20, v15, 0x8

    add-int/lit8 v8, v7, 0x1

    .end local v7    # "bufferPtr":I
    .restart local v8    # "bufferPtr":I
    aget-byte v21, v6, v7

    move/from16 v0, v21

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    add-int v15, v20, v21

    move v7, v8

    .line 200
    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    goto :goto_b

    .line 202
    .end local v7    # "bufferPtr":I
    .end local v15    # "s":I
    .restart local v8    # "bufferPtr":I
    :cond_19
    shl-int/lit8 v20, v5, 0x8

    add-int/lit8 v7, v8, 0x1

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    aget-byte v21, v6, v8

    move/from16 v0, v21

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    or-int v5, v20, v21

    .line 203
    add-int/lit8 v4, v4, 0x8

    move v8, v7

    .line 201
    .end local v7    # "bufferPtr":I
    .restart local v8    # "bufferPtr":I
    :cond_1a
    move/from16 v0, v16

    if-lt v4, v0, :cond_19

    .line 205
    sub-int v20, v4, v16

    shr-int v20, v5, v20

    and-int v15, v20, v3

    .line 206
    .restart local v15    # "s":I
    sub-int v4, v4, v16

    move v7, v8

    .end local v8    # "bufferPtr":I
    .restart local v7    # "bufferPtr":I
    goto/16 :goto_b

    .line 184
    .end local v7    # "bufferPtr":I
    .end local v15    # "s":I
    :catch_0
    move-exception v20

    goto/16 :goto_7
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 306
    new-instance v0, Lcom/cerience/reader/pdf/SampledFunction;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/SampledFunction;-><init>()V

    .line 307
    .local v0, "newObj":Lcom/cerience/reader/pdf/SampledFunction;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/Function;->clone(Lcom/cerience/reader/pdf/Function;)V

    .line 309
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    .line 310
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    invoke-virtual {v1}, [[D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    .line 311
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    invoke-virtual {v1}, [[D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    .line 312
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->inputMul:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->inputMul:[D

    .line 313
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    .line 314
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    .line 315
    iget-object v1, p0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    .line 317
    return-object v0
.end method

.method getDecodeMax(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 295
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x1

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getDecodeMin(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 291
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getEncodeMax(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 287
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x1

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getEncodeMin(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 283
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getSampleSize(I)I
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 279
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    aget v0, v0, p1

    return v0
.end method

.method getSamples()[D
    .locals 1

    .prologue
    .line 299
    iget-object v0, p0, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    return-object v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 219
    const/4 v0, 0x0

    return v0
.end method

.method transform([D[D)V
    .locals 19
    .param p1, "in"    # [D
    .param p2, "out"    # [D

    .prologue
    .line 227
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    const/4 v12, 0x2

    filled-new-array {v11, v12}, [I

    move-result-object v11

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    .line 228
    .local v1, "e":[[I
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    new-array v2, v11, [D

    .line 229
    .local v2, "efrac0":[D
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    new-array v3, v11, [D

    .line 233
    .local v3, "efrac1":[D
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    if-lt v4, v11, :cond_0

    .line 250
    const/4 v4, 0x0

    :goto_1
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->n:I

    if-lt v4, v11, :cond_4

    .line 276
    return-void

    .line 234
    :cond_0
    aget-wide v11, p1, v4

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->domain:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x0

    aget-wide v13, v13, v14

    sub-double/2addr v11, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->inputMul:[D

    aget-wide v13, v13, v4

    mul-double/2addr v11, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->encode:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x0

    aget-wide v13, v13, v14

    add-double v9, v11, v13

    .line 235
    .local v9, "x":D
    const-wide/16 v11, 0x0

    cmpg-double v11, v9, v11

    if-gez v11, :cond_3

    .line 236
    const-wide/16 v9, 0x0

    .line 240
    :cond_1
    :goto_2
    aget-object v11, v1, v4

    const/4 v12, 0x0

    double-to-int v13, v9

    aput v13, v11, v12

    .line 241
    aget-object v11, v1, v4

    const/4 v12, 0x1

    aget-object v13, v1, v4

    const/4 v14, 0x0

    aget v13, v13, v14

    add-int/lit8 v13, v13, 0x1

    aput v13, v11, v12

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    aget v11, v11, v4

    if-lt v13, v11, :cond_2

    .line 243
    aget-object v11, v1, v4

    const/4 v12, 0x1

    aget-object v13, v1, v4

    const/4 v14, 0x0

    aget v13, v13, v14

    aput v13, v11, v12

    .line 245
    :cond_2
    aget-object v11, v1, v4

    const/4 v12, 0x0

    aget v11, v11, v12

    int-to-double v11, v11

    sub-double v11, v9, v11

    aput-wide v11, v3, v4

    .line 246
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    aget-wide v13, v3, v4

    sub-double/2addr v11, v13

    aput-wide v11, v2, v4

    .line 233
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 237
    :cond_3
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    aget v11, v11, v4

    add-int/lit8 v11, v11, -0x1

    int-to-double v11, v11

    cmpl-double v11, v9, v11

    if-lez v11, :cond_1

    .line 238
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sampleSize:[I

    aget v11, v11, v4

    add-int/lit8 v11, v11, -0x1

    int-to-double v9, v11

    goto :goto_2

    .line 253
    .end local v9    # "x":D
    :cond_4
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_3
    const/4 v11, 0x1

    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    shl-int/2addr v11, v12

    if-lt v6, v11, :cond_6

    .line 262
    const/4 v6, 0x0

    const/4 v11, 0x1

    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    shl-int v8, v11, v12

    .local v8, "t":I
    :goto_4
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    if-lt v6, v11, :cond_8

    .line 269
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    const/4 v12, 0x0

    aget-wide v11, v11, v12

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x1

    aget-wide v13, v13, v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    aget-object v15, v15, v4

    const/16 v16, 0x0

    aget-wide v15, v15, v16

    sub-double/2addr v13, v15

    mul-double/2addr v11, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->decode:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x0

    aget-wide v13, v13, v14

    add-double/2addr v11, v13

    aput-wide v11, p2, v4

    .line 270
    aget-wide v11, p2, v4

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x0

    aget-wide v13, v13, v14

    cmpg-double v11, v11, v13

    if-gez v11, :cond_a

    .line 271
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    aget-object v11, v11, v4

    const/4 v12, 0x0

    aget-wide v11, v11, v12

    aput-wide v11, p2, v4

    .line 250
    :cond_5
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 254
    .end local v8    # "t":I
    :cond_6
    move v5, v4

    .line 255
    .local v5, "idx":I
    const/4 v7, 0x0

    .local v7, "k":I
    move v8, v6

    .restart local v8    # "t":I
    :goto_6
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->m:I

    if-lt v7, v11, :cond_7

    .line 258
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/pdf/SampledFunction;->samples:[D

    aget-wide v12, v12, v5

    aput-wide v12, v11, v6

    .line 253
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 256
    :cond_7
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->idxMul:[I

    aget v11, v11, v7

    aget-object v12, v1, v7

    and-int/lit8 v13, v8, 0x1

    aget v12, v12, v13

    mul-int/2addr v11, v12

    add-int/2addr v5, v11

    .line 255
    add-int/lit8 v7, v7, 0x1

    shr-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 263
    .end local v5    # "idx":I
    .end local v7    # "k":I
    :cond_8
    const/4 v7, 0x0

    .restart local v7    # "k":I
    :goto_7
    if-lt v7, v8, :cond_9

    .line 262
    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 264
    :cond_9
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    shr-int/lit8 v12, v7, 0x1

    aget-wide v13, v2, v6

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    aget-wide v15, v15, v7

    mul-double/2addr v13, v15

    aget-wide v15, v3, v6

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/SampledFunction;->sBuf:[D

    move-object/from16 v17, v0

    add-int/lit8 v18, v7, 0x1

    aget-wide v17, v17, v18

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    aput-wide v13, v11, v12

    .line 263
    add-int/lit8 v7, v7, 0x2

    goto :goto_7

    .line 272
    .end local v7    # "k":I
    :cond_a
    aget-wide v11, p2, v4

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    aget-object v13, v13, v4

    const/4 v14, 0x1

    aget-wide v13, v13, v14

    cmpl-double v11, v11, v13

    if-lez v11, :cond_5

    .line 273
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/SampledFunction;->range:[[D

    aget-object v11, v11, v4

    const/4 v12, 0x1

    aget-wide v11, v11, v12

    aput-wide v11, p2, v4

    goto :goto_5
.end method
