.class public Lcom/cerience/reader/pdf/JArithmeticDecoder;
.super Ljava/lang/Object;
.source "JArithmeticDecoder.java"


# static fields
.field private static final aThreshold:I = 0x800000

.field private static final nlpsTab:[B

.field private static final nmpsTab:[B

.field private static final qeTab:[I

.field private static final switchTab:[I


# instance fields
.field a:I

.field buf0:I

.field buf1:I

.field c:I

.field ct:I

.field dataLen:I

.field limitStream:Z

.field prev:I

.field str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/16 v1, 0x2f

    .line 22
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->qeTab:[I

    .line 37
    new-array v0, v1, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nmpsTab:[B

    .line 43
    new-array v0, v1, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nlpsTab:[B

    .line 49
    new-array v0, v1, [I

    const/4 v1, 0x0

    .line 50
    aput v2, v0, v1

    const/4 v1, 0x6

    aput v2, v0, v1

    const/16 v1, 0xe

    aput v2, v0, v1

    .line 49
    sput-object v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->switchTab:[I

    .line 55
    return-void

    .line 22
    nop

    :array_0
    .array-data 4
        0x560100
        0x340100
        0x180100
        0xac100
        0x52100
        0x22100
        0x560100
        0x540100
        0x480100
        0x380100
        0x300100
        0x240100
        0x1c0100
        0x160100
        0x560100
        0x540100
        0x510100
        0x480100
        0x380100
        0x340100
        0x300100
        0x280100
        0x240100
        0x220100
        0x1c0100
        0x180100
        0x160100
        0x140100
        0x120100
        0x110100
        0xac100
        0x9c100
        0x8a100
        0x52100
        0x44100
        0x2a100
        0x22100
        0x14100
        0x11100
        0x8500
        0x4900
        0x2500
        0x1500
        0x900
        0x500
        0x100
        0x560100
    .end array-data

    .line 37
    :array_1
    .array-data 1
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x26t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0x1dt
        0xft
        0x10t
        0x11t
        0x12t
        0x13t
        0x14t
        0x15t
        0x16t
        0x17t
        0x18t
        0x19t
        0x1at
        0x1bt
        0x1ct
        0x1dt
        0x1et
        0x1ft
        0x20t
        0x21t
        0x22t
        0x23t
        0x24t
        0x25t
        0x26t
        0x27t
        0x28t
        0x29t
        0x2at
        0x2bt
        0x2ct
        0x2dt
        0x2dt
        0x2et
    .end array-data

    .line 43
    :array_2
    .array-data 1
        0x1t
        0x6t
        0x9t
        0xct
        0x1dt
        0x21t
        0x6t
        0xet
        0xet
        0xet
        0x11t
        0x12t
        0x14t
        0x15t
        0xet
        0xet
        0xft
        0x10t
        0x11t
        0x12t
        0x13t
        0x13t
        0x14t
        0x15t
        0x16t
        0x17t
        0x18t
        0x19t
        0x1at
        0x1bt
        0x1ct
        0x1dt
        0x1et
        0x1ft
        0x20t
        0x21t
        0x22t
        0x23t
        0x24t
        0x25t
        0x26t
        0x27t
        0x28t
        0x29t
        0x2at
        0x2bt
        0x2et
    .end array-data
.end method

.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 70
    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 71
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->limitStream:Z

    .line 72
    return-void
.end method


# virtual methods
.method byteIn()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 604
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1

    .line 605
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    const/16 v1, 0x8f

    if-le v0, v1, :cond_0

    .line 606
    iput v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 621
    :goto_0
    return-void

    .line 608
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    .line 609
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    .line 611
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    add-int/lit16 v0, v0, 0xfe

    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    shl-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 612
    const/4 v0, 0x7

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    goto :goto_0

    .line 615
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    .line 616
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    .line 618
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    add-int/lit16 v0, v0, 0xff

    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 619
    iput v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    goto :goto_0
.end method

.method cleanup()V
    .locals 1

    .prologue
    .line 122
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->limitStream:Z

    if-eqz v0, :cond_0

    .line 123
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    if-gtz v0, :cond_1

    .line 128
    :cond_0
    return-void

    .line 124
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    .line 125
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    goto :goto_0
.end method

.method decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 7
    .param p1, "context"    # I
    .param p2, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    const/high16 v6, 0x800000

    .line 135
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    aget-byte v1, v4, p1

    .line 136
    .local v1, "iCX":I
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    aget-byte v2, v4, p1

    .line 137
    .local v2, "mpsCX":I
    sget-object v4, Lcom/cerience/reader/pdf/JArithmeticDecoder;->qeTab:[I

    aget v3, v4, v1

    .line 138
    .local v3, "qe":I
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    sub-int/2addr v4, v3

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 139
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    iget v5, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    if-ge v4, v5, :cond_5

    .line 140
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    if-lt v4, v6, :cond_0

    .line 141
    move v0, v2

    .line 194
    .local v0, "bit":I
    :goto_0
    return v0

    .line 144
    .end local v0    # "bit":I
    :cond_0
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    if-ge v4, v3, :cond_4

    .line 145
    rsub-int/lit8 v0, v2, 0x1

    .line 146
    .restart local v0    # "bit":I
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    sget-object v5, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nlpsTab:[B

    aget-byte v5, v5, v1

    aput-byte v5, v4, p1

    .line 147
    sget-object v4, Lcom/cerience/reader/pdf/JArithmeticDecoder;->switchTab:[I

    aget v4, v4, v1

    if-eqz v4, :cond_3

    .line 148
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    rsub-int/lit8 v5, v2, 0x1

    int-to-byte v5, v5

    aput-byte v5, v4, p1

    .line 159
    :cond_1
    :goto_1
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    if-nez v4, :cond_2

    .line 160
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->byteIn()V

    .line 162
    :cond_2
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    shl-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 163
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    shl-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 164
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 165
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 158
    if-lt v4, v6, :cond_1

    goto :goto_0

    .line 150
    :cond_3
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    int-to-byte v5, v2

    aput-byte v5, v4, p1

    goto :goto_1

    .line 153
    .end local v0    # "bit":I
    :cond_4
    move v0, v2

    .line 154
    .restart local v0    # "bit":I
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    sget-object v5, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nmpsTab:[B

    aget-byte v5, v5, v1

    aput-byte v5, v4, p1

    .line 155
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    int-to-byte v5, v2

    aput-byte v5, v4, p1

    goto :goto_1

    .line 168
    .end local v0    # "bit":I
    :cond_5
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    iget v5, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    sub-int/2addr v4, v5

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 170
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    if-ge v4, v3, :cond_8

    .line 171
    move v0, v2

    .line 172
    .restart local v0    # "bit":I
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    sget-object v5, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nmpsTab:[B

    aget-byte v5, v5, v1

    aput-byte v5, v4, p1

    .line 173
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    int-to-byte v5, v2

    aput-byte v5, v4, p1

    .line 183
    :goto_2
    iput v3, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 186
    :cond_6
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    if-nez v4, :cond_7

    .line 187
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->byteIn()V

    .line 189
    :cond_7
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    shl-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 190
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    shl-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 191
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 192
    iget v4, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 185
    if-lt v4, v6, :cond_6

    goto/16 :goto_0

    .line 175
    .end local v0    # "bit":I
    :cond_8
    rsub-int/lit8 v0, v2, 0x1

    .line 176
    .restart local v0    # "bit":I
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    sget-object v5, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nlpsTab:[B

    aget-byte v5, v5, v1

    aput-byte v5, v4, p1

    .line 177
    sget-object v4, Lcom/cerience/reader/pdf/JArithmeticDecoder;->switchTab:[I

    aget v4, v4, v1

    if-eqz v4, :cond_9

    .line 178
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    rsub-int/lit8 v5, v2, 0x1

    int-to-byte v5, v5

    aput-byte v5, v4, p1

    goto :goto_2

    .line 180
    :cond_9
    iget-object v4, p2, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    int-to-byte v5, v2

    aput-byte v5, v4, p1

    goto :goto_2
.end method

.method decodeByte(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 4
    .param p1, "context"    # I
    .param p2, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 508
    const/4 v0, 0x0

    .line 509
    .local v0, "bite":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x8

    if-lt v1, v2, :cond_0

    .line 512
    return v0

    .line 510
    :cond_0
    shl-int/lit8 v2, v0, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    or-int v0, v2, v3

    .line 509
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method decodeFastRuns([S[S[SIILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 34
    .param p1, "runLineZero"    # [S
    .param p2, "runLineOne"    # [S
    .param p3, "runLineTwo"    # [S
    .param p4, "template"    # I
    .param p5, "w"    # I
    .param p6, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 207
    move-object/from16 v0, p6

    iget-object v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    move-object/from16 v28, v0

    .line 208
    .local v28, "stats_iCxTab":[B
    move-object/from16 v0, p6

    iget-object v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    move-object/from16 v29, v0

    .line 209
    .local v29, "stats_mpsCxTab":[B
    sget-object v15, Lcom/cerience/reader/pdf/JArithmeticDecoder;->qeTab:[I

    .line 210
    .local v15, "qeTabVar":[I
    if-nez p4, :cond_0

    .line 211
    const v9, 0xf7ee

    .line 212
    .local v9, "contextMask":I
    const/16 v7, 0x800

    .line 213
    .local v7, "contextAddTwoAbove":I
    const/16 v6, 0x10

    .line 214
    .local v6, "contextAddOneAbove":I
    const/16 v8, 0x810

    .line 215
    .local v8, "contextAddTwoOneAbove":I
    const v3, 0xffff

    .line 224
    .local v3, "blackContext":I
    :goto_0
    const/16 v20, 0x0

    .line 225
    .local v20, "runLineTwoBit":I
    const/16 v22, 0x0

    .line 226
    .local v22, "runLineTwoPtr":I
    const/16 v32, 0x0

    aget-short v21, p3, v32

    .line 227
    .local v21, "runLineTwoLen":I
    const/16 v17, 0x0

    .line 228
    .local v17, "runLineOneBit":I
    const/16 v19, 0x0

    .line 229
    .local v19, "runLineOnePtr":I
    const/16 v32, 0x0

    aget-short v18, p2, v32

    .line 230
    .local v18, "runLineOneLen":I
    const/16 v23, 0x0

    .line 231
    .local v23, "runLineZeroBit":I
    const/16 v25, 0x0

    .line 232
    .local v25, "runLineZeroPtr":I
    const/16 v24, 0x0

    .line 234
    .local v24, "runLineZeroLen":I
    const/4 v4, 0x0

    .line 235
    .local v4, "context":I
    const/4 v5, 0x0

    .line 236
    .local v5, "contextAdd":I
    if-nez p4, :cond_1

    const/16 v27, 0x3

    .line 239
    .local v27, "shift":I
    :goto_1
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    move/from16 v0, v27

    if-lt v10, v0, :cond_2

    .line 250
    if-nez p4, :cond_4

    .line 251
    shl-int/lit8 v4, v4, 0x3

    .line 252
    const/16 v27, 0x4

    .line 257
    :goto_3
    const/4 v10, 0x0

    :goto_4
    move/from16 v0, v27

    if-lt v10, v0, :cond_5

    .line 268
    if-nez p4, :cond_7

    shl-int/lit8 v4, v4, 0x4

    .line 272
    :goto_5
    move/from16 v31, p5

    .local v31, "x":I
    move/from16 v26, v25

    .line 273
    .end local v25    # "runLineZeroPtr":I
    .local v26, "runLineZeroPtr":I
    :goto_6
    if-gtz v31, :cond_8

    .line 495
    if-nez v23, :cond_2a

    .line 496
    add-int/lit8 v25, v26, 0x1

    .end local v26    # "runLineZeroPtr":I
    .restart local v25    # "runLineZeroPtr":I
    add-int/lit8 v32, v24, 0x8

    move/from16 v0, v32

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v26

    .line 501
    :goto_7
    return v25

    .line 217
    .end local v3    # "blackContext":I
    .end local v4    # "context":I
    .end local v5    # "contextAdd":I
    .end local v6    # "contextAddOneAbove":I
    .end local v7    # "contextAddTwoAbove":I
    .end local v8    # "contextAddTwoOneAbove":I
    .end local v9    # "contextMask":I
    .end local v10    # "i":I
    .end local v17    # "runLineOneBit":I
    .end local v18    # "runLineOneLen":I
    .end local v19    # "runLineOnePtr":I
    .end local v20    # "runLineTwoBit":I
    .end local v21    # "runLineTwoLen":I
    .end local v22    # "runLineTwoPtr":I
    .end local v23    # "runLineZeroBit":I
    .end local v24    # "runLineZeroLen":I
    .end local v25    # "runLineZeroPtr":I
    .end local v27    # "shift":I
    .end local v31    # "x":I
    :cond_0
    const/16 v9, 0x37a

    .line 218
    .restart local v9    # "contextMask":I
    const/16 v7, 0x80

    .line 219
    .restart local v7    # "contextAddTwoAbove":I
    const/4 v6, 0x4

    .line 220
    .restart local v6    # "contextAddOneAbove":I
    const/16 v8, 0x84

    .line 221
    .restart local v8    # "contextAddTwoOneAbove":I
    const/16 v3, 0x3ff

    .restart local v3    # "blackContext":I
    goto :goto_0

    .line 237
    .restart local v4    # "context":I
    .restart local v5    # "contextAdd":I
    .restart local v17    # "runLineOneBit":I
    .restart local v18    # "runLineOneLen":I
    .restart local v19    # "runLineOnePtr":I
    .restart local v20    # "runLineTwoBit":I
    .restart local v21    # "runLineTwoLen":I
    .restart local v22    # "runLineTwoPtr":I
    .restart local v23    # "runLineZeroBit":I
    .restart local v24    # "runLineZeroLen":I
    .restart local v25    # "runLineZeroPtr":I
    :cond_1
    const/16 v27, 0x2

    .restart local v27    # "shift":I
    goto :goto_1

    .line 240
    .restart local v10    # "i":I
    :cond_2
    shl-int/lit8 v4, v4, 0x1

    .line 241
    if-nez v21, :cond_3

    .line 242
    rsub-int/lit8 v20, v20, 0x1

    .line 243
    add-int/lit8 v22, v22, 0x1

    .line 244
    aget-short v21, p3, v22

    .line 246
    :cond_3
    add-int/lit8 v21, v21, -0x1

    .line 247
    or-int v4, v4, v20

    .line 239
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 254
    :cond_4
    shl-int/lit8 v4, v4, 0x2

    .line 255
    const/16 v27, 0x3

    goto :goto_3

    .line 258
    :cond_5
    shl-int/lit8 v4, v4, 0x1

    .line 259
    if-nez v18, :cond_6

    .line 260
    rsub-int/lit8 v17, v17, 0x1

    .line 261
    add-int/lit8 v19, v19, 0x1

    .line 262
    aget-short v18, p2, v19

    .line 264
    :cond_6
    add-int/lit8 v18, v18, -0x1

    .line 265
    or-int v4, v4, v17

    .line 257
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 269
    :cond_7
    shl-int/lit8 v4, v4, 0x2

    goto :goto_5

    .line 275
    .end local v25    # "runLineZeroPtr":I
    .restart local v26    # "runLineZeroPtr":I
    .restart local v31    # "x":I
    :cond_8
    move/from16 v16, v21

    .line 276
    .local v16, "runLen":I
    move/from16 v0, v18

    move/from16 v1, v16

    if-ge v0, v1, :cond_9

    .line 277
    move/from16 v16, v18

    .line 279
    :cond_9
    move/from16 v0, v16

    move/from16 v1, v31

    if-le v0, v1, :cond_a

    .line 280
    move/from16 v16, v31

    .line 283
    :cond_a
    if-nez v20, :cond_f

    .line 284
    if-nez v17, :cond_e

    const/4 v5, 0x0

    .line 291
    :goto_8
    move/from16 v12, v16

    .local v12, "j":I
    move/from16 v25, v26

    .line 292
    .end local v26    # "runLineZeroPtr":I
    .restart local v25    # "runLineZeroPtr":I
    :cond_b
    :goto_9
    if-gtz v12, :cond_11

    .line 480
    sub-int v21, v21, v16

    .line 481
    if-nez v21, :cond_c

    .line 482
    rsub-int/lit8 v20, v20, 0x1

    .line 483
    add-int/lit8 v22, v22, 0x1

    .line 484
    aget-short v21, p3, v22

    .line 486
    :cond_c
    sub-int v18, v18, v16

    .line 487
    if-nez v18, :cond_d

    .line 488
    rsub-int/lit8 v17, v17, 0x1

    .line 489
    add-int/lit8 v19, v19, 0x1

    .line 490
    aget-short v18, p2, v19

    .line 492
    :cond_d
    sub-int v31, v31, v16

    move/from16 v26, v25

    .end local v25    # "runLineZeroPtr":I
    .restart local v26    # "runLineZeroPtr":I
    goto :goto_6

    .line 285
    .end local v12    # "j":I
    :cond_e
    move v5, v6

    .line 286
    goto :goto_8

    .line 287
    :cond_f
    if-nez v17, :cond_10

    move v5, v7

    goto :goto_8

    .line 288
    :cond_10
    move v5, v8

    goto :goto_8

    .line 294
    .end local v26    # "runLineZeroPtr":I
    .restart local v12    # "j":I
    .restart local v25    # "runLineZeroPtr":I
    :cond_11
    aget-byte v11, v28, v4

    .line 295
    .local v11, "iCX":I
    aget-byte v13, v29, v4

    .line 296
    .local v13, "mpsCX":I
    aget v14, v15, v11

    .line 297
    .local v14, "qe":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    sub-int v32, v32, v14

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 298
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v33, v0

    move/from16 v0, v32

    move/from16 v1, v33

    if-ge v0, v1, :cond_1f

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    move/from16 v0, v32

    move/from16 v1, v33

    if-lt v0, v1, :cond_1f

    .line 300
    if-nez v13, :cond_18

    .line 302
    if-nez v23, :cond_17

    .line 304
    add-int/lit8 v24, v24, 0x1

    .line 305
    add-int/lit8 v12, v12, -0x1

    .line 307
    if-nez v4, :cond_16

    if-nez v5, :cond_16

    .line 309
    :goto_a
    if-lez v12, :cond_b

    .line 310
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    sub-int v30, v32, v14

    .line 311
    .local v30, "temp":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    move/from16 v0, v32

    move/from16 v1, v30

    if-ge v0, v1, :cond_14

    const/high16 v32, 0x800000

    move/from16 v0, v30

    move/from16 v1, v32

    if-lt v0, v1, :cond_14

    if-nez v13, :cond_14

    .line 312
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    move/from16 v0, v32

    move/from16 v1, v33

    if-ge v0, v1, :cond_13

    .line 313
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    sub-int v32, v32, v33

    div-int v30, v32, v14

    .line 317
    :goto_b
    move/from16 v0, v30

    if-le v0, v12, :cond_12

    .line 318
    move/from16 v30, v12

    .line 320
    :cond_12
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    mul-int v33, v14, v30

    sub-int v32, v32, v33

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 321
    add-int v24, v24, v30

    .line 322
    sub-int v12, v12, v30

    .line 323
    goto :goto_a

    .line 315
    :cond_13
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v33, v0

    sub-int v32, v32, v33

    add-int/lit8 v32, v32, -0x1

    div-int v30, v32, v14

    goto :goto_b

    .line 323
    :cond_14
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v32

    if-nez v32, :cond_15

    .line 324
    add-int/lit8 v24, v24, 0x1

    .line 325
    add-int/lit8 v12, v12, -0x1

    .line 327
    const/16 v32, 0x0

    aget-byte v11, v28, v32

    .line 328
    const/16 v32, 0x0

    aget-byte v13, v29, v32

    .line 329
    aget v14, v15, v11

    .line 330
    goto :goto_a

    .line 332
    :cond_15
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v25

    .line 333
    add-int/lit8 v25, v25, 0x1

    .line 334
    const/16 v23, 0x1

    .line 335
    const/16 v24, 0x1

    .line 336
    add-int/lit8 v12, v12, -0x1

    .line 337
    add-int/lit8 v4, v4, 0x1

    .line 338
    goto/16 :goto_9

    .line 343
    .end local v30    # "temp":I
    :cond_16
    shl-int/lit8 v32, v4, 0x1

    and-int v32, v32, v9

    or-int v4, v32, v5

    .line 345
    goto/16 :goto_9

    .line 347
    :cond_17
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v25

    .line 348
    add-int/lit8 v25, v25, 0x1

    .line 349
    const/16 v23, 0x0

    .line 350
    const/16 v24, 0x1

    .line 351
    add-int/lit8 v12, v12, -0x1

    .line 353
    shl-int/lit8 v32, v4, 0x1

    and-int v32, v32, v9

    or-int v4, v32, v5

    .line 355
    goto/16 :goto_9

    .line 357
    :cond_18
    const/16 v32, 0x1

    move/from16 v0, v23

    move/from16 v1, v32

    if-ne v0, v1, :cond_1e

    .line 359
    add-int/lit8 v24, v24, 0x1

    .line 360
    add-int/lit8 v12, v12, -0x1

    .line 362
    if-ne v4, v3, :cond_1d

    if-ne v5, v8, :cond_1d

    .line 364
    :goto_c
    if-lez v12, :cond_b

    .line 365
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    sub-int v30, v32, v14

    .line 366
    .restart local v30    # "temp":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    move/from16 v0, v32

    move/from16 v1, v30

    if-ge v0, v1, :cond_1b

    const/high16 v32, 0x800000

    move/from16 v0, v30

    move/from16 v1, v32

    if-lt v0, v1, :cond_1b

    const/16 v32, 0x1

    move/from16 v0, v32

    if-ne v13, v0, :cond_1b

    .line 367
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    move/from16 v0, v32

    move/from16 v1, v33

    if-ge v0, v1, :cond_1a

    .line 368
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    sub-int v32, v32, v33

    div-int v30, v32, v14

    .line 372
    :goto_d
    move/from16 v0, v30

    if-le v0, v12, :cond_19

    .line 373
    move/from16 v30, v12

    .line 375
    :cond_19
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    mul-int v33, v14, v30

    sub-int v32, v32, v33

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 376
    add-int v24, v24, v30

    .line 377
    sub-int v12, v12, v30

    .line 378
    goto :goto_c

    .line 370
    :cond_1a
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v33, v0

    sub-int v32, v32, v33

    add-int/lit8 v32, v32, -0x1

    div-int v30, v32, v14

    goto :goto_d

    .line 378
    :cond_1b
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v32

    const/16 v33, 0x1

    move/from16 v0, v32

    move/from16 v1, v33

    if-ne v0, v1, :cond_1c

    .line 379
    add-int/lit8 v24, v24, 0x1

    .line 380
    add-int/lit8 v12, v12, -0x1

    .line 382
    aget-byte v11, v28, v4

    .line 383
    aget-byte v13, v29, v4

    .line 384
    aget v14, v15, v11

    .line 385
    goto/16 :goto_c

    .line 387
    :cond_1c
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v25

    .line 388
    add-int/lit8 v25, v25, 0x1

    .line 389
    const/16 v23, 0x0

    .line 390
    const/16 v24, 0x1

    .line 391
    add-int/lit8 v12, v12, -0x1

    .line 392
    const v32, 0xfffe

    and-int v4, v3, v32

    .line 393
    goto/16 :goto_9

    .line 398
    .end local v30    # "temp":I
    :cond_1d
    shl-int/lit8 v32, v4, 0x1

    and-int v32, v32, v9

    or-int v32, v32, v5

    add-int/lit8 v4, v32, 0x1

    .line 400
    goto/16 :goto_9

    .line 402
    :cond_1e
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v25

    .line 403
    add-int/lit8 v25, v25, 0x1

    .line 404
    const/16 v23, 0x1

    .line 405
    const/16 v24, 0x1

    .line 406
    add-int/lit8 v12, v12, -0x1

    .line 408
    shl-int/lit8 v32, v4, 0x1

    and-int v32, v32, v9

    or-int v32, v32, v5

    add-int/lit8 v4, v32, 0x1

    .line 411
    goto/16 :goto_9

    .line 412
    :cond_1f
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v33, v0

    move/from16 v0, v32

    move/from16 v1, v33

    if-ge v0, v1, :cond_24

    .line 414
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    move/from16 v0, v32

    if-ge v0, v14, :cond_23

    .line 415
    rsub-int/lit8 v2, v13, 0x1

    .line 416
    .local v2, "bit":I
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nlpsTab:[B

    aget-byte v32, v32, v11

    aput-byte v32, v28, v4

    .line 417
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->switchTab:[I

    aget v32, v32, v11

    if-eqz v32, :cond_22

    .line 418
    rsub-int/lit8 v32, v13, 0x1

    move/from16 v0, v32

    int-to-byte v0, v0

    move/from16 v32, v0

    aput-byte v32, v29, v4

    .line 429
    :cond_20
    :goto_e
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    move/from16 v32, v0

    if-nez v32, :cond_21

    .line 430
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->byteIn()V

    .line 432
    :cond_21
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    shl-int/lit8 v32, v32, 0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 433
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    shl-int/lit8 v32, v32, 0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 434
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    move/from16 v32, v0

    add-int/lit8 v32, v32, -0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 435
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    .line 428
    move/from16 v0, v32

    move/from16 v1, v33

    if-lt v0, v1, :cond_20

    .line 464
    :goto_f
    move/from16 v0, v23

    if-ne v2, v0, :cond_29

    .line 466
    add-int/lit8 v24, v24, 0x1

    .line 475
    :goto_10
    add-int/lit8 v12, v12, -0x1

    .line 476
    shl-int/lit8 v32, v4, 0x1

    and-int v32, v32, v9

    or-int v32, v32, v5

    add-int v4, v32, v2

    goto/16 :goto_9

    .line 420
    :cond_22
    int-to-byte v0, v13

    move/from16 v32, v0

    aput-byte v32, v29, v4

    goto :goto_e

    .line 423
    .end local v2    # "bit":I
    :cond_23
    move v2, v13

    .line 424
    .restart local v2    # "bit":I
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nmpsTab:[B

    aget-byte v32, v32, v11

    aput-byte v32, v28, v4

    .line 425
    int-to-byte v0, v13

    move/from16 v32, v0

    aput-byte v32, v29, v4

    goto :goto_e

    .line 437
    .end local v2    # "bit":I
    :cond_24
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v33, v0

    sub-int v32, v32, v33

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 439
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    move/from16 v0, v32

    if-ge v0, v14, :cond_27

    .line 440
    move v2, v13

    .line 441
    .restart local v2    # "bit":I
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nmpsTab:[B

    aget-byte v32, v32, v11

    aput-byte v32, v28, v4

    .line 442
    int-to-byte v0, v13

    move/from16 v32, v0

    aput-byte v32, v29, v4

    .line 452
    :goto_11
    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 455
    :cond_25
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    move/from16 v32, v0

    if-nez v32, :cond_26

    .line 456
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->byteIn()V

    .line 458
    :cond_26
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    shl-int/lit8 v32, v32, 0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 459
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    move/from16 v32, v0

    shl-int/lit8 v32, v32, 0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 460
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    move/from16 v32, v0

    add-int/lit8 v32, v32, -0x1

    move/from16 v0, v32

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 461
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    move/from16 v32, v0

    const/high16 v33, 0x800000

    .line 454
    move/from16 v0, v32

    move/from16 v1, v33

    if-lt v0, v1, :cond_25

    goto/16 :goto_f

    .line 444
    .end local v2    # "bit":I
    :cond_27
    rsub-int/lit8 v2, v13, 0x1

    .line 445
    .restart local v2    # "bit":I
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->nlpsTab:[B

    aget-byte v32, v32, v11

    aput-byte v32, v28, v4

    .line 446
    sget-object v32, Lcom/cerience/reader/pdf/JArithmeticDecoder;->switchTab:[I

    aget v32, v32, v11

    if-eqz v32, :cond_28

    .line 447
    rsub-int/lit8 v32, v13, 0x1

    move/from16 v0, v32

    int-to-byte v0, v0

    move/from16 v32, v0

    aput-byte v32, v29, v4

    goto :goto_11

    .line 449
    :cond_28
    int-to-byte v0, v13

    move/from16 v32, v0

    aput-byte v32, v29, v4

    goto :goto_11

    .line 469
    :cond_29
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v25

    .line 470
    add-int/lit8 v25, v25, 0x1

    .line 471
    move/from16 v23, v2

    .line 472
    const/16 v24, 0x1

    goto/16 :goto_10

    .line 498
    .end local v2    # "bit":I
    .end local v11    # "iCX":I
    .end local v12    # "j":I
    .end local v13    # "mpsCX":I
    .end local v14    # "qe":I
    .end local v16    # "runLen":I
    .end local v25    # "runLineZeroPtr":I
    .restart local v26    # "runLineZeroPtr":I
    :cond_2a
    add-int/lit8 v25, v26, 0x1

    .end local v26    # "runLineZeroPtr":I
    .restart local v25    # "runLineZeroPtr":I
    move/from16 v0, v24

    int-to-short v0, v0

    move/from16 v32, v0

    aput-short v32, p1, v26

    .line 499
    const/16 v32, 0x8

    aput-short v32, p1, v25

    goto/16 :goto_7
.end method

.method decodeIAID(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 4
    .param p1, "codeLen"    # I
    .param p2, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    const/4 v3, 0x1

    .line 595
    iput v3, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    .line 596
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, p1, :cond_0

    .line 600
    iget v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    shl-int/2addr v3, p1

    sub-int/2addr v2, v3

    return v2

    .line 597
    :cond_0
    iget v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    invoke-virtual {p0, v2, p2}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v0

    .line 598
    .local v0, "bit":I
    iget v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v2, v0

    iput v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    .line 596
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 10
    .param p1, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    const/4 v9, 0x1

    .line 523
    iput v9, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    .line 524
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v1

    .line 525
    .local v1, "s":I
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    if-eqz v5, :cond_8

    .line 526
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    if-eqz v5, :cond_7

    .line 527
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    if-eqz v5, :cond_5

    .line 528
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    if-eqz v5, :cond_3

    .line 529
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    if-eqz v5, :cond_1

    .line 530
    const-wide/16 v2, 0x0

    .line 531
    .local v2, "v":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v5, 0x20

    if-lt v0, v5, :cond_0

    .line 534
    const-wide/16 v5, 0x1154

    add-long/2addr v2, v5

    .line 568
    .end local v0    # "i":I
    :goto_1
    if-eqz v1, :cond_a

    .line 569
    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    if-nez v5, :cond_9

    .line 570
    const v4, 0x7fffffff

    .line 576
    :goto_2
    return v4

    .line 532
    .restart local v0    # "i":I
    :cond_0
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 531
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 536
    .end local v0    # "i":I
    .end local v2    # "v":J
    :cond_1
    const-wide/16 v2, 0x0

    .line 537
    .restart local v2    # "v":J
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_3
    const/16 v5, 0xc

    if-lt v0, v5, :cond_2

    .line 540
    const-wide/16 v5, 0x154

    add-long/2addr v2, v5

    .line 542
    goto :goto_1

    .line 538
    :cond_2
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 537
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 543
    .end local v0    # "i":I
    .end local v2    # "v":J
    :cond_3
    const-wide/16 v2, 0x0

    .line 544
    .restart local v2    # "v":J
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_4
    const/16 v5, 0x8

    if-lt v0, v5, :cond_4

    .line 547
    const-wide/16 v5, 0x54

    add-long/2addr v2, v5

    .line 549
    goto :goto_1

    .line 545
    :cond_4
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 544
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 550
    .end local v0    # "i":I
    .end local v2    # "v":J
    :cond_5
    const-wide/16 v2, 0x0

    .line 551
    .restart local v2    # "v":J
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_5
    const/4 v5, 0x6

    if-lt v0, v5, :cond_6

    .line 554
    const-wide/16 v5, 0x14

    add-long/2addr v2, v5

    .line 556
    goto :goto_1

    .line 552
    :cond_6
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 551
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 557
    .end local v0    # "i":I
    .end local v2    # "v":J
    :cond_7
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    int-to-long v2, v5

    .line 558
    .restart local v2    # "v":J
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 559
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 560
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    .line 561
    const-wide/16 v5, 0x4

    add-long/2addr v2, v5

    .line 563
    goto :goto_1

    .line 564
    .end local v2    # "v":J
    :cond_8
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v5

    int-to-long v2, v5

    .line 565
    .restart local v2    # "v":J
    shl-long v5, v2, v9

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v7

    int-to-long v7, v7

    or-long v2, v5, v7

    goto/16 :goto_1

    .line 572
    :cond_9
    long-to-int v5, v2

    neg-int v4, v5

    .line 573
    .local v4, "x":I
    goto/16 :goto_2

    .line 574
    .end local v4    # "x":I
    :cond_a
    long-to-int v4, v2

    .restart local v4    # "x":I
    goto/16 :goto_2
.end method

.method decodeIntBit(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I
    .locals 3
    .param p1, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 582
    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    invoke-virtual {p0, v1, p1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v0

    .line 583
    .local v0, "bit":I
    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    const/16 v2, 0x100

    if-ge v1, v2, :cond_0

    .line 584
    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    shl-int/lit8 v1, v1, 0x1

    or-int/2addr v1, v0

    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    .line 588
    :goto_0
    return v0

    .line 586
    :cond_0
    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    shl-int/lit8 v1, v1, 0x1

    or-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1ff

    or-int/lit16 v1, v1, 0x100

    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->prev:I

    goto :goto_0
.end method

.method readByte()I
    .locals 1

    .prologue
    .line 87
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->limitStream:Z

    if-eqz v0, :cond_0

    .line 88
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 89
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    if-gez v0, :cond_0

    .line 90
    const/16 v0, 0xff

    .line 93
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    goto :goto_0
.end method

.method restart(I)V
    .locals 2
    .param p1, "dataLenA"    # I

    .prologue
    .line 111
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 112
    .local v0, "oldDataLen":I
    iput p1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 113
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 114
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    .line 119
    :cond_0
    :goto_0
    return-void

    .line 115
    :cond_1
    const/4 v1, -0x2

    if-gt v0, v1, :cond_0

    .line 116
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    .line 117
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    goto :goto_0
.end method

.method setStream(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 1
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v0, 0x0

    .line 75
    iput-object p1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 76
    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 77
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->limitStream:Z

    .line 78
    return-void
.end method

.method setStream(Lcom/cerience/reader/pdf/PDFStream;I)V
    .locals 1
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "dataLenA"    # I

    .prologue
    .line 81
    iput-object p1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 82
    iput p2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->dataLen:I

    .line 83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->limitStream:Z

    .line 84
    return-void
.end method

.method start()V
    .locals 1

    .prologue
    .line 97
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    .line 98
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->readByte()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf1:I

    .line 101
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->buf0:I

    xor-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 102
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->byteIn()V

    .line 103
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    shl-int/lit8 v0, v0, 0x7

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->c:I

    .line 104
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    add-int/lit8 v0, v0, -0x7

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->ct:I

    .line 105
    const/high16 v0, 0x800000

    iput v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoder;->a:I

    .line 106
    return-void
.end method
