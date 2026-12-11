.class final Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
.super Ljava/lang/Object;
.source "EncImageObj.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/EncImageObj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CCITTGrayEncoder"
.end annotation


# instance fields
.field buf:[S

.field ccittStr:Lcom/cerience/reader/pdf/CCITTFaxStream;

.field currentLine:I

.field encImgHeight:I

.field encImgWidth:I

.field height:I

.field horScaleFactor:I

.field startRun:I

.field vertScaleFactor:I

.field width:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/CCITTFaxStream;IIIIZ)V
    .locals 9
    .param p1, "ccittStrA"    # Lcom/cerience/reader/pdf/CCITTFaxStream;
    .param p2, "widthA"    # I
    .param p3, "heightA"    # I
    .param p4, "userWidthA"    # I
    .param p5, "userHeightA"    # I
    .param p6, "bInvertA"    # Z

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 3234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3229
    iput v6, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    .line 3230
    iput v6, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    .line 3232
    iput v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->currentLine:I

    .line 3236
    iput-object p1, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->ccittStr:Lcom/cerience/reader/pdf/CCITTFaxStream;

    .line 3237
    iput p2, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    .line 3238
    iput p3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->height:I

    .line 3239
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    add-int/lit8 v3, v3, 0x2

    new-array v3, v3, [S

    iput-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    .line 3240
    iget-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->ccittStr:Lcom/cerience/reader/pdf/CCITTFaxStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getBlackIs1()Z

    move-result v3

    if-eqz v3, :cond_5

    move v3, v4

    :goto_0
    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->startRun:I

    .line 3241
    if-eqz p6, :cond_1

    .line 3242
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->startRun:I

    if-nez v3, :cond_0

    move v4, v5

    :cond_0
    iput v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->startRun:I

    .line 3245
    :cond_1
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    mul-int/lit16 v3, v3, 0x12c

    div-int v1, v3, p4

    .line 3246
    .local v1, "horDPI":I
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->height:I

    mul-int/lit8 v3, v3, 0x64

    div-int v0, v3, p5

    .line 3247
    .local v0, "denom":I
    if-lez v0, :cond_6

    .line 3248
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, p4

    mul-int/lit8 v3, v3, 0x64

    div-int v2, v3, v0

    .line 3252
    .local v2, "xyResRatio":I
    :goto_1
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    iget v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->height:I

    mul-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x10

    const v4, 0x3d0900

    if-le v3, v4, :cond_7

    .line 3253
    const/16 v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    .line 3254
    const/16 v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    .line 3263
    :cond_2
    :goto_2
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    if-ne v3, v6, :cond_3

    const/16 v3, 0x96

    if-le v2, v3, :cond_3

    .line 3264
    iput v5, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    .line 3267
    :cond_3
    const/16 v3, 0x64

    if-ge p4, v3, :cond_4

    const/16 v3, 0x64

    if-ge p5, v3, :cond_4

    const/16 v3, 0x258

    if-ge v1, v3, :cond_4

    .line 3268
    iput v5, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    iput v5, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    .line 3271
    :cond_4
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->width:I

    iget v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    div-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->encImgWidth:I

    .line 3272
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->height:I

    iget v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    div-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->encImgHeight:I

    .line 3273
    return-void

    .end local v0    # "denom":I
    .end local v1    # "horDPI":I
    .end local v2    # "xyResRatio":I
    :cond_5
    move v3, v5

    .line 3240
    goto :goto_0

    .line 3250
    .restart local v0    # "denom":I
    .restart local v1    # "horDPI":I
    :cond_6
    const/16 v2, 0x64

    .restart local v2    # "xyResRatio":I
    goto :goto_1

    .line 3255
    :cond_7
    const/16 v3, 0x1b8

    if-le v1, v3, :cond_8

    .line 3256
    iput v8, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    .line 3257
    iput v8, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    goto :goto_2

    .line 3258
    :cond_8
    const/16 v3, 0x140

    if-le v1, v3, :cond_2

    .line 3259
    iput v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    .line 3260
    iput v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    goto :goto_2
.end method


# virtual methods
.method public getGrayHeight()I
    .locals 1

    .prologue
    .line 3282
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->encImgHeight:I

    return v0
.end method

.method public getGrayWidth()I
    .locals 1

    .prologue
    .line 3277
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->encImgWidth:I

    return v0
.end method

.method public getNextLine([II)Z
    .locals 10
    .param p1, "outputBuffer"    # [I
    .param p2, "offset"    # I

    .prologue
    const/4 v9, 0x1

    .line 3287
    const/4 v0, 0x1

    .line 3288
    .local v0, "bBlankLine":Z
    const/4 v5, 0x0

    .line 3289
    .local v5, "numberRuns":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    if-lt v2, v7, :cond_0

    .line 3367
    return v0

    .line 3290
    :cond_0
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->currentLine:I

    iget v8, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->height:I

    if-ge v7, v8, :cond_1

    .line 3291
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->ccittStr:Lcom/cerience/reader/pdf/CCITTFaxStream;

    iget-object v8, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/CCITTFaxStream;->readRunLine([S)I

    move-result v5

    .line 3292
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->startRun:I

    add-int/lit8 v8, v5, -0x1

    if-ge v7, v8, :cond_1

    .line 3293
    const/4 v0, 0x0

    .line 3296
    :cond_1
    iget v3, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->startRun:I

    .line 3297
    .local v3, "j":I
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    if-ne v7, v9, :cond_5

    .line 3298
    :goto_1
    add-int/lit8 v7, v5, -0x1

    if-lt v3, v7, :cond_3

    .line 3365
    :cond_2
    :goto_2
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->currentLine:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->currentLine:I

    .line 3289
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3299
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3300
    .local v6, "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3301
    .local v1, "end":I
    move v4, v6

    .local v4, "k":I
    :goto_3
    if-lt v4, v1, :cond_4

    .line 3304
    add-int/lit8 v3, v3, 0x2

    goto :goto_1

    .line 3302
    :cond_4
    add-int v7, p2, v4

    const/16 v8, 0xff

    aput v8, p1, v7

    .line 3301
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 3307
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_5
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_a

    .line 3308
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->vertScaleFactor:I

    if-ne v7, v9, :cond_8

    .line 3309
    :goto_4
    add-int/lit8 v7, v5, -0x1

    if-ge v3, v7, :cond_2

    .line 3310
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3311
    .restart local v6    # "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3312
    .restart local v1    # "end":I
    move v4, v6

    .restart local v4    # "k":I
    :goto_5
    if-lt v4, v1, :cond_6

    .line 3315
    add-int/lit8 v3, v3, 0x2

    goto :goto_4

    .line 3313
    :cond_6
    div-int/lit8 v7, v4, 0x2

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0x7f

    aput v8, p1, v7

    .line 3312
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 3320
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_7
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3321
    .restart local v6    # "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3322
    .restart local v1    # "end":I
    move v4, v6

    .restart local v4    # "k":I
    :goto_6
    if-lt v4, v1, :cond_9

    .line 3325
    add-int/lit8 v3, v3, 0x2

    .line 3319
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_8
    add-int/lit8 v7, v5, -0x1

    if-lt v3, v7, :cond_7

    goto :goto_2

    .line 3323
    .restart local v1    # "end":I
    .restart local v4    # "k":I
    .restart local v6    # "start":I
    :cond_9
    div-int/lit8 v7, v4, 0x2

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0x3f

    aput v8, p1, v7

    .line 3322
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 3329
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_a
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_c

    .line 3330
    :goto_7
    add-int/lit8 v7, v5, -0x1

    if-ge v3, v7, :cond_2

    .line 3331
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3332
    .restart local v6    # "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3333
    .restart local v1    # "end":I
    move v4, v6

    .restart local v4    # "k":I
    :goto_8
    if-lt v4, v1, :cond_b

    .line 3336
    add-int/lit8 v3, v3, 0x2

    goto :goto_7

    .line 3334
    :cond_b
    div-int/lit8 v7, v4, 0x3

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0x1c

    aput v8, p1, v7

    .line 3333
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 3339
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_c
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_e

    .line 3340
    :goto_9
    add-int/lit8 v7, v5, -0x1

    if-ge v3, v7, :cond_2

    .line 3341
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3342
    .restart local v6    # "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3343
    .restart local v1    # "end":I
    move v4, v6

    .restart local v4    # "k":I
    :goto_a
    if-lt v4, v1, :cond_d

    .line 3346
    add-int/lit8 v3, v3, 0x2

    goto :goto_9

    .line 3344
    :cond_d
    div-int/lit8 v7, v4, 0x4

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0xf

    aput v8, p1, v7

    .line 3343
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 3349
    .end local v1    # "end":I
    .end local v4    # "k":I
    .end local v6    # "start":I
    :cond_e
    iget v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->horScaleFactor:I

    const/16 v8, 0x8

    if-ne v7, v8, :cond_2

    .line 3350
    :goto_b
    add-int/lit8 v7, v5, -0x1

    if-ge v3, v7, :cond_2

    .line 3351
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    aget-short v6, v7, v3

    .line 3352
    .restart local v6    # "start":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->buf:[S

    add-int/lit8 v8, v3, 0x1

    aget-short v1, v7, v8

    .line 3353
    .restart local v1    # "end":I
    const/4 v7, 0x7

    if-ge v2, v7, :cond_11

    .line 3354
    move v4, v6

    .restart local v4    # "k":I
    :goto_c
    if-lt v4, v1, :cond_10

    .line 3362
    :cond_f
    add-int/lit8 v3, v3, 0x2

    goto :goto_b

    .line 3355
    :cond_10
    div-int/lit8 v7, v4, 0x8

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0x4

    aput v8, p1, v7

    .line 3354
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 3358
    .end local v4    # "k":I
    :cond_11
    move v4, v6

    .restart local v4    # "k":I
    :goto_d
    if-ge v4, v1, :cond_f

    .line 3359
    div-int/lit8 v7, v4, 0x8

    add-int/2addr v7, p2

    aget v8, p1, v7

    add-int/lit8 v8, v8, 0x3

    aput v8, p1, v7

    .line 3358
    add-int/lit8 v4, v4, 0x1

    goto :goto_d
.end method
