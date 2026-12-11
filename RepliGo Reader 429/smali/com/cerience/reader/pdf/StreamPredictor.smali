.class Lcom/cerience/reader/pdf/StreamPredictor;
.super Ljava/lang/Object;
.source "StreamPredictor.java"


# instance fields
.field private nBits:I

.field private nComps:I

.field private nVals:I

.field private ok:Z

.field private pixBytes:I

.field private predIdx:I

.field private predLine:[I

.field private predictor:I

.field private rowBytes:I

.field private str:Lcom/cerience/reader/pdf/PDFStream;

.field private width:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V
    .locals 3
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "predictorA"    # I
    .param p3, "widthA"    # I
    .param p4, "nCompsA"    # I
    .param p5, "nBitsA"    # I

    .prologue
    const v2, 0x7fffffff

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 42
    iput p2, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predictor:I

    .line 43
    iput p3, p0, Lcom/cerience/reader/pdf/StreamPredictor;->width:I

    .line 44
    iput p4, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    .line 45
    iput p5, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->ok:Z

    .line 48
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->width:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nVals:I

    .line 49
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->width:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    if-lez v0, :cond_0

    .line 50
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    div-int v1, v2, v1

    if-ge v0, v1, :cond_0

    .line 51
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->width:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    div-int v1, v2, v1

    iget v2, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    div-int/2addr v1, v2

    if-ge v0, v1, :cond_0

    .line 52
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nVals:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x7

    if-gez v0, :cond_1

    .line 64
    :cond_0
    :goto_0
    return-void

    .line 55
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    .line 56
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nVals:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    .line 57
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    if-lez v0, :cond_0

    .line 60
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    .line 61
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    iput v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    .line 63
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->ok:Z

    goto :goto_0
.end method

.method private getNextLine()Z
    .locals 27

    .prologue
    .line 90
    const/16 v23, 0x41

    move/from16 v0, v23

    new-array v0, v0, [I

    move-object/from16 v22, v0

    .line 98
    .local v22, "upLeftBuf":[I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predictor:I

    move/from16 v23, v0

    const/16 v24, 0xa

    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_3

    .line 99
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/PDFStream;->getRawChar()I

    move-result v4

    .local v4, "curPred":I
    const/16 v23, -0x1

    move/from16 v0, v23

    if-ne v4, v0, :cond_0

    .line 100
    const/16 v23, 0x0

    .line 205
    :goto_0
    return v23

    .line 102
    :cond_0
    add-int/lit8 v4, v4, 0xa

    .line 108
    :goto_1
    const/16 v23, 0x0

    invoke-static/range {v22 .. v23}, Ljava/util/Arrays;->fill([II)V

    .line 109
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    .local v5, "i":I
    :goto_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v5, v0, :cond_4

    .line 162
    :cond_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predictor:I

    move/from16 v23, v0

    const/16 v24, 0x2

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_2

    .line 163
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    const/16 v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_d

    .line 164
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, -0x1

    aget v7, v23, v24

    .line 165
    .local v7, "inBuf":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    :goto_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v5, v0, :cond_c

    .line 203
    .end local v7    # "inBuf":I
    :cond_2
    :goto_4
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v23, v0

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    .line 205
    const/16 v23, 0x1

    goto :goto_0

    .line 104
    .end local v4    # "curPred":I
    .end local v5    # "i":I
    :cond_3
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predictor:I

    .restart local v4    # "curPred":I
    goto :goto_1

    .line 110
    .restart local v5    # "i":I
    :cond_4
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    .local v8, "j":I
    :goto_5
    if-gtz v8, :cond_5

    .line 113
    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    aget v24, v24, v5

    aput v24, v22, v23

    .line 114
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/PDFStream;->getRawChar()I

    move-result v3

    .local v3, "c":I
    const/16 v23, -0x1

    move/from16 v0, v23

    if-ne v3, v0, :cond_6

    .line 115
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-gt v5, v0, :cond_1

    .line 120
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 111
    .end local v3    # "c":I
    :cond_5
    add-int/lit8 v23, v8, -0x1

    aget v23, v22, v23

    aput v23, v22, v8

    .line 110
    add-int/lit8 v8, v8, -0x1

    goto :goto_5

    .line 122
    .restart local v3    # "c":I
    :cond_6
    packed-switch v4, :pswitch_data_0

    .line 156
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    aput v3, v23, v5

    .line 109
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    .line 124
    :pswitch_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v25, v0

    sub-int v25, v5, v25

    aget v24, v24, v25

    add-int v24, v24, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto :goto_6

    .line 127
    :pswitch_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    aget v24, v24, v5

    add-int v24, v24, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto :goto_6

    .line 130
    :pswitch_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v25, v0

    sub-int v25, v5, v25

    aget v24, v24, v25

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v25, v0

    aget v25, v25, v5

    add-int v24, v24, v25

    ushr-int/lit8 v24, v24, 0x1

    add-int v24, v24, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto :goto_6

    .line 133
    :pswitch_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v24, v0

    sub-int v24, v5, v24

    aget v13, v23, v24

    .line 134
    .local v13, "left":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    aget v20, v23, v5

    .line 135
    .local v20, "up":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    move/from16 v23, v0

    aget v21, v22, v23

    .line 136
    .local v21, "upLeft":I
    add-int v23, v13, v20

    sub-int v16, v23, v21

    .line 137
    .local v16, "p":I
    sub-int v17, v16, v13

    .local v17, "pa":I
    if-gez v17, :cond_7

    .line 138
    move/from16 v0, v17

    neg-int v0, v0

    move/from16 v17, v0

    .line 140
    :cond_7
    sub-int v18, v16, v20

    .local v18, "pb":I
    if-gez v18, :cond_8

    .line 141
    move/from16 v0, v18

    neg-int v0, v0

    move/from16 v18, v0

    .line 143
    :cond_8
    sub-int v19, v16, v21

    .local v19, "pc":I
    if-gez v19, :cond_9

    .line 144
    move/from16 v0, v19

    neg-int v0, v0

    move/from16 v19, v0

    .line 146
    :cond_9
    move/from16 v0, v17

    move/from16 v1, v18

    if-gt v0, v1, :cond_a

    move/from16 v0, v17

    move/from16 v1, v19

    if-gt v0, v1, :cond_a

    .line 147
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    add-int v24, v13, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto/16 :goto_6

    .line 148
    :cond_a
    move/from16 v0, v18

    move/from16 v1, v19

    if-gt v0, v1, :cond_b

    .line 149
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    add-int v24, v20, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto/16 :goto_6

    .line 151
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    add-int v24, v21, v3

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    goto/16 :goto_6

    .line 167
    .end local v3    # "c":I
    .end local v8    # "j":I
    .end local v13    # "left":I
    .end local v16    # "p":I
    .end local v17    # "pa":I
    .end local v18    # "pb":I
    .end local v19    # "pc":I
    .end local v20    # "up":I
    .end local v21    # "upLeft":I
    .restart local v7    # "inBuf":I
    :cond_c
    shl-int/lit8 v23, v7, 0x8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    aget v24, v24, v5

    or-int v7, v23, v24

    .line 168
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    aget v24, v23, v5

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    move/from16 v25, v0

    ushr-int v25, v7, v25

    xor-int v24, v24, v25

    aput v24, v23, v5

    .line 165
    add-int/lit8 v5, v5, 0x8

    goto/16 :goto_3

    .line 170
    .end local v7    # "inBuf":I
    :cond_d
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    const/16 v24, 0x8

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_e

    .line 171
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    :goto_7
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v5, v0, :cond_2

    .line 172
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    aget v24, v24, v5

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    move/from16 v26, v0

    sub-int v26, v5, v26

    aget v25, v25, v26

    add-int v24, v24, v25

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v5

    .line 171
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 175
    :cond_e
    const/16 v23, 0x0

    invoke-static/range {v22 .. v23}, Ljava/util/Arrays;->fill([II)V

    .line 176
    const/16 v23, 0x1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v24, v0

    shl-int v23, v23, v24

    add-int/lit8 v2, v23, -0x1

    .line 177
    .local v2, "bitMask":I
    const/4 v15, 0x0

    .local v15, "outBuf":I
    move v7, v15

    .line 178
    .restart local v7    # "inBuf":I
    const/4 v14, 0x0

    .local v14, "outBits":I
    move v6, v14

    .line 179
    .local v6, "inBits":I
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/StreamPredictor;->pixBytes:I

    .local v10, "k":I
    move v8, v10

    .line 180
    .restart local v8    # "j":I
    const/4 v5, 0x0

    :goto_8
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->width:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v5, v0, :cond_f

    .line 196
    if-lez v14, :cond_2

    .line 197
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "k":I
    .local v11, "k":I
    rsub-int/lit8 v24, v14, 0x8

    shl-int v24, v15, v24

    const/16 v25, 0x1

    rsub-int/lit8 v26, v14, 0x8

    shl-int v25, v25, v26

    add-int/lit8 v25, v25, -0x1

    and-int v25, v25, v7

    add-int v24, v24, v25

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v10

    goto/16 :goto_4

    .line 181
    .end local v11    # "k":I
    .restart local v10    # "k":I
    :cond_f
    const/4 v12, 0x0

    .local v12, "kk":I
    :goto_9
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nComps:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v12, v0, :cond_10

    .line 180
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 182
    :cond_10
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v6, v0, :cond_11

    .line 183
    shl-int/lit8 v23, v7, 0x8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v24, v0

    add-int/lit8 v9, v8, 0x1

    .end local v8    # "j":I
    .local v9, "j":I
    aget v24, v24, v8

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    or-int v7, v23, v24

    .line 184
    add-int/lit8 v6, v6, 0x8

    move v8, v9

    .line 186
    .end local v9    # "j":I
    .restart local v8    # "j":I
    :cond_11
    aget v23, v22, v12

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v24, v0

    sub-int v24, v6, v24

    shr-int v24, v7, v24

    add-int v23, v23, v24

    and-int v23, v23, v2

    move/from16 v0, v23

    and-int/lit16 v0, v0, 0xff

    move/from16 v23, v0

    aput v23, v22, v12

    .line 187
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    sub-int v6, v6, v23

    .line 188
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    shl-int v23, v15, v23

    aget v24, v22, v12

    or-int v15, v23, v24

    .line 189
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    move/from16 v23, v0

    add-int v14, v14, v23

    .line 190
    const/16 v23, 0x8

    move/from16 v0, v23

    if-lt v14, v0, :cond_12

    .line 191
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    move-object/from16 v23, v0

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "k":I
    .restart local v11    # "k":I
    add-int/lit8 v24, v14, -0x8

    shr-int v24, v15, v24

    move/from16 v0, v24

    and-int/lit16 v0, v0, 0xff

    move/from16 v24, v0

    aput v24, v23, v10

    .line 192
    add-int/lit8 v14, v14, -0x8

    move v10, v11

    .line 181
    .end local v11    # "k":I
    .restart local v10    # "k":I
    :cond_12
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_9

    .line 122
    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method getBits()I
    .locals 1

    .prologue
    .line 213
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->nBits:I

    return v0
.end method

.method getChar()I
    .locals 3

    .prologue
    .line 80
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    if-lt v0, v1, :cond_0

    .line 81
    invoke-direct {p0}, Lcom/cerience/reader/pdf/StreamPredictor;->getNextLine()Z

    move-result v0

    if-nez v0, :cond_0

    .line 82
    const/4 v0, -0x1

    .line 85
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    aget v0, v0, v1

    goto :goto_0
.end method

.method getPredLine()[I
    .locals 1

    .prologue
    .line 217
    iget-object v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    return-object v0
.end method

.method getPredictorValue()I
    .locals 1

    .prologue
    .line 209
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predictor:I

    return v0
.end method

.method isOk()Z
    .locals 1

    .prologue
    .line 67
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->ok:Z

    return v0
.end method

.method lookChar()I
    .locals 2

    .prologue
    .line 71
    iget v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->rowBytes:I

    if-lt v0, v1, :cond_0

    .line 72
    invoke-direct {p0}, Lcom/cerience/reader/pdf/StreamPredictor;->getNextLine()Z

    move-result v0

    if-nez v0, :cond_0

    .line 73
    const/4 v0, -0x1

    .line 76
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predLine:[I

    iget v1, p0, Lcom/cerience/reader/pdf/StreamPredictor;->predIdx:I

    aget v0, v0, v1

    goto :goto_0
.end method
