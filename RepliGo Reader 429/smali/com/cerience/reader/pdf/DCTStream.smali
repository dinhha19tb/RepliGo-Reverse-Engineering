.class Lcom/cerience/reader/pdf/DCTStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "DCTStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/DCTStream$CompInfo;,
        Lcom/cerience/reader/pdf/DCTStream$HuffTable;,
        Lcom/cerience/reader/pdf/DCTStream$ScanInfo;
    }
.end annotation


# static fields
.field private static final bitBufSize:I = 0x1000

.field private static final dctCbToB:I = 0x1c5a2

.field private static final dctCbToG:I = -0x5819

.field private static dctClip:[I = null

.field private static dctClipInit:Z = false

.field private static final dctClipOffset:I = 0x100

.field private static final dctCos1:I = 0xfb1

.field private static final dctCos3:I = 0xd4e

.field private static final dctCos6:I = 0x61f

.field private static final dctCrToG:I = -0xb6d2

.field private static final dctCrToR:I = 0x166e9

.field private static final dctSin1:I = 0x31f

.field private static final dctSin3:I = 0x8e4

.field private static final dctSin6:I = 0xec8

.field private static final dctSqrt1d2:I = 0xb50

.field private static final dctSqrt2:I = 0x16a1

.field private static final dctZigZag:[I

.field private static final dctZigZagDownsampleRead:[I

.field private static final lookupSize:I = 0x8


# instance fields
.field private acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

.field private bitBuf:[B

.field private bitBufIndex:I

.field private bitBufMaxIndex:I

.field private bitShifter:I

.field private bufHeight:I

.field private bufWidth:I

.field private colorXform:I

.field private comp:I

.field private compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

.field private dataCopyBuf64:[I

.field private dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

.field private dy:I

.field private eobRun:I

.field private frameBuf:[[I

.field private gotJFIFMarker:Z

.field private height:I

.field interleaved:Z

.field private mcuHeight:I

.field private mcuWidth:I

.field private numACHuffTables:I

.field private numBitsInShifter:I

.field private numComps:I

.field private numDCHuffTables:I

.field private numQuantTables:I

.field progressive:Z

.field private quantTables:[[S

.field private restartCtr:I

.field private restartInterval:I

.field private restartMarker:I

.field private rowBuf:[[[I

.field private rowBuf0:[[I

.field private rowBuf1:[[I

.field private rowBuf2:[[I

.field private rowBuf3:[[I

.field private savedMarker:I

.field private scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

.field private width:I

.field private x:I

.field private y:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x3

    const/4 v2, 0x2

    const/4 v1, 0x1

    const/16 v3, 0x9

    .line 85
    const/16 v0, 0x300

    new-array v0, v0, [I

    sput-object v0, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 86
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cerience/reader/pdf/DCTStream;->dctClipInit:Z

    .line 89
    const/16 v0, 0x40

    new-array v0, v0, [I

    aput v1, v0, v1

    const/16 v1, 0x8

    aput v1, v0, v2

    const/16 v1, 0x10

    aput v1, v0, v4

    aput v3, v0, v5

    const/4 v1, 0x5

    aput v2, v0, v1

    const/4 v1, 0x6

    aput v4, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x11

    aput v2, v0, v1

    const/16 v1, 0x18

    aput v1, v0, v3

    const/16 v1, 0xa

    .line 90
    const/16 v2, 0x20

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x19

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x12

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0xe

    aput v5, v0, v1

    const/16 v1, 0xf

    const/4 v2, 0x5

    aput v2, v0, v1

    const/16 v1, 0x10

    const/16 v2, 0xc

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0x13

    aput v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0x1a

    aput v2, v0, v1

    const/16 v1, 0x13

    const/16 v2, 0x21

    aput v2, v0, v1

    const/16 v1, 0x14

    const/16 v2, 0x28

    aput v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x30

    aput v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0x29

    aput v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, 0x22

    aput v2, v0, v1

    const/16 v1, 0x18

    const/16 v2, 0x1b

    aput v2, v0, v1

    const/16 v1, 0x19

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0x1a

    const/16 v2, 0xd

    aput v2, v0, v1

    const/16 v1, 0x1b

    .line 91
    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0x1c

    const/4 v2, 0x7

    aput v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0xe

    aput v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0x15

    aput v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0x1c

    aput v2, v0, v1

    const/16 v1, 0x20

    const/16 v2, 0x23

    aput v2, v0, v1

    const/16 v1, 0x21

    const/16 v2, 0x2a

    aput v2, v0, v1

    const/16 v1, 0x22

    const/16 v2, 0x31

    aput v2, v0, v1

    const/16 v1, 0x23

    const/16 v2, 0x38

    aput v2, v0, v1

    const/16 v1, 0x24

    const/16 v2, 0x39

    aput v2, v0, v1

    const/16 v1, 0x25

    const/16 v2, 0x32

    aput v2, v0, v1

    const/16 v1, 0x26

    const/16 v2, 0x2b

    aput v2, v0, v1

    const/16 v1, 0x27

    const/16 v2, 0x24

    aput v2, v0, v1

    const/16 v1, 0x28

    const/16 v2, 0x1d

    aput v2, v0, v1

    const/16 v1, 0x29

    const/16 v2, 0x16

    aput v2, v0, v1

    const/16 v1, 0x2a

    const/16 v2, 0xf

    aput v2, v0, v1

    const/16 v1, 0x2b

    const/16 v2, 0x17

    aput v2, v0, v1

    const/16 v1, 0x2c

    .line 92
    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0x2d

    const/16 v2, 0x25

    aput v2, v0, v1

    const/16 v1, 0x2e

    const/16 v2, 0x2c

    aput v2, v0, v1

    const/16 v1, 0x2f

    const/16 v2, 0x33

    aput v2, v0, v1

    const/16 v1, 0x30

    const/16 v2, 0x3a

    aput v2, v0, v1

    const/16 v1, 0x31

    const/16 v2, 0x3b

    aput v2, v0, v1

    const/16 v1, 0x32

    const/16 v2, 0x34

    aput v2, v0, v1

    const/16 v1, 0x33

    const/16 v2, 0x2d

    aput v2, v0, v1

    const/16 v1, 0x34

    const/16 v2, 0x26

    aput v2, v0, v1

    const/16 v1, 0x35

    const/16 v2, 0x1f

    aput v2, v0, v1

    const/16 v1, 0x36

    const/16 v2, 0x27

    aput v2, v0, v1

    const/16 v1, 0x37

    const/16 v2, 0x2e

    aput v2, v0, v1

    const/16 v1, 0x38

    const/16 v2, 0x35

    aput v2, v0, v1

    const/16 v1, 0x39

    const/16 v2, 0x3c

    aput v2, v0, v1

    const/16 v1, 0x3a

    const/16 v2, 0x3d

    aput v2, v0, v1

    const/16 v1, 0x3b

    const/16 v2, 0x36

    aput v2, v0, v1

    const/16 v1, 0x3c

    const/16 v2, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x3d

    .line 93
    const/16 v2, 0x37

    aput v2, v0, v1

    const/16 v1, 0x3e

    const/16 v2, 0x3e

    aput v2, v0, v1

    const/16 v1, 0x3f

    const/16 v2, 0x3f

    aput v2, v0, v1

    .line 89
    sput-object v0, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    .line 97
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/pdf/DCTStream;->dctZigZagDownsampleRead:[I

    .line 179
    return-void

    .line 97
    nop

    :array_0
    .array-data 4
        0x40
        0x40
        0x19
        0x19
        0x5
        0x5
        0x5
        0x5
        0x1
    .end array-data
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;I)V
    .locals 9
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "colorXformA"    # I

    .prologue
    const/16 v8, 0x20

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x4

    const/4 v4, 0x0

    .line 190
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 116
    new-array v2, v5, [Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    .line 119
    new-instance v2, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    invoke-direct {v2, v6}, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;-><init>(Lcom/cerience/reader/pdf/DCTStream$ScanInfo;)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    .line 136
    const/16 v2, 0x40

    filled-new-array {v5, v2}, [I

    move-result-object v2

    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[S

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    .line 140
    new-array v2, v5, [Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    .line 141
    new-array v2, v5, [Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    .line 146
    filled-new-array {v5, v8}, [I

    move-result-object v2

    const-class v3, [I

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[[I

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    .line 147
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v2, v2, v4

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf0:[[I

    .line 148
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v2, v2, v7

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf1:[[I

    .line 149
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf2:[[I

    .line 150
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    const/4 v3, 0x3

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf3:[[I

    .line 153
    new-array v2, v5, [[I

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    .line 184
    const/16 v2, 0x40

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->dataCopyBuf64:[I

    .line 194
    iput p2, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    .line 195
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    .line 196
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    .line 197
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 198
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 199
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 200
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 201
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v5, :cond_1

    .line 211
    sget-boolean v2, Lcom/cerience/reader/pdf/DCTStream;->dctClipInit:Z

    if-nez v2, :cond_0

    .line 212
    const/16 v0, -0x100

    :goto_1
    if-ltz v0, :cond_3

    .line 215
    const/4 v0, 0x0

    :goto_2
    const/16 v2, 0x100

    if-lt v0, v2, :cond_4

    .line 218
    const/16 v0, 0x100

    :goto_3
    const/16 v2, 0x200

    if-lt v0, v2, :cond_5

    .line 221
    sput-boolean v7, Lcom/cerience/reader/pdf/DCTStream;->dctClipInit:Z

    .line 223
    :cond_0
    return-void

    .line 202
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    new-instance v3, Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    invoke-direct {v3, v6}, Lcom/cerience/reader/pdf/DCTStream$CompInfo;-><init>(Lcom/cerience/reader/pdf/DCTStream$CompInfo;)V

    aput-object v3, v2, v0

    .line 203
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    new-instance v3, Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    invoke-direct {v3, v6}, Lcom/cerience/reader/pdf/DCTStream$HuffTable;-><init>(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V

    aput-object v3, v2, v0

    .line 204
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    new-instance v3, Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    invoke-direct {v3, v6}, Lcom/cerience/reader/pdf/DCTStream$HuffTable;-><init>(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V

    aput-object v3, v2, v0

    .line 205
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_4
    if-lt v1, v8, :cond_2

    .line 208
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    aput-object v6, v2, v0

    .line 201
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 206
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v2, v2, v0

    aput-object v6, v2, v1

    .line 205
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 213
    .end local v1    # "j":I
    :cond_3
    sget-object v2, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v3, v0, 0x100

    aput v4, v2, v3

    .line 212
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 216
    :cond_4
    sget-object v2, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v3, v0, 0x100

    aput v0, v2, v3

    .line 215
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 219
    :cond_5
    sget-object v2, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v3, v0, 0x100

    const/16 v4, 0xff

    aput v4, v2, v3

    .line 218
    add-int/lit8 v0, v0, 0x1

    goto :goto_3
.end method

.method private convertDataUnit(IZI)V
    .locals 34
    .param p1, "xOffset"    # I
    .param p2, "bInverted"    # Z
    .param p3, "downsampleFactor"    # I

    .prologue
    .line 1615
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v30, v0

    const/16 v31, 0x3

    move/from16 v0, v30

    move/from16 v1, v31

    if-ne v0, v1, :cond_3

    .line 1616
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    move/from16 v30, v0

    if-eqz v30, :cond_0

    .line 1617
    const/16 v28, 0x0

    .local v28, "y2":I
    :goto_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v30, v0

    move/from16 v0, v28

    move/from16 v1, v30

    if-lt v0, v1, :cond_1

    .line 1744
    .end local v28    # "y2":I
    :cond_0
    return-void

    .line 1618
    .restart local v28    # "y2":I
    :cond_1
    const/16 v25, 0x0

    .local v25, "x2":I
    :goto_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v30, v0

    move/from16 v0, v25

    move/from16 v1, v30

    if-lt v0, v1, :cond_2

    .line 1617
    add-int v28, v28, p3

    goto :goto_0

    .line 1619
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf0:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    aget v17, v30, v31

    .line 1620
    .local v17, "pY":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf1:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    aget v30, v30, v31

    add-int/lit8 v12, v30, -0x80

    .line 1621
    .local v12, "pCb":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf2:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    aget v30, v30, v31

    add-int/lit8 v13, v30, -0x80

    .line 1622
    .local v13, "pCr":I
    shl-int/lit8 v30, v17, 0x10

    const v31, 0x166e9

    mul-int v31, v31, v13

    add-int v30, v30, v31

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v16, v30, 0x10

    .line 1623
    .local v16, "pR":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf0:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    sget-object v32, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    move/from16 v0, v16

    add-int/lit16 v0, v0, 0x100

    move/from16 v33, v0

    aget v32, v32, v33

    aput v32, v30, v31

    .line 1624
    shl-int/lit8 v30, v17, 0x10

    mul-int/lit16 v0, v12, -0x5819

    move/from16 v31, v0

    add-int v30, v30, v31

    const v31, -0xb6d2

    mul-int v31, v31, v13

    add-int v30, v30, v31

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v14, v30, 0x10

    .line 1625
    .local v14, "pG":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf1:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    sget-object v32, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v0, v14, 0x100

    move/from16 v33, v0

    aget v32, v32, v33

    aput v32, v30, v31

    .line 1626
    shl-int/lit8 v30, v17, 0x10

    const v31, 0x1c5a2

    mul-int v31, v31, v12

    add-int v30, v30, v31

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v11, v30, 0x10

    .line 1627
    .local v11, "pB":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf2:[[I

    move-object/from16 v30, v0

    aget-object v30, v30, v28

    add-int v31, p1, v25

    sget-object v32, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v0, v11, 0x100

    move/from16 v33, v0

    aget v32, v32, v33

    aput v32, v30, v31

    .line 1618
    add-int v25, v25, p3

    goto/16 :goto_1

    .line 1631
    .end local v11    # "pB":I
    .end local v12    # "pCb":I
    .end local v13    # "pCr":I
    .end local v14    # "pG":I
    .end local v16    # "pR":I
    .end local v17    # "pY":I
    .end local v25    # "x2":I
    .end local v28    # "y2":I
    :cond_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v30, v0

    const/16 v31, 0x4

    move/from16 v0, v30

    move/from16 v1, v31

    if-ne v0, v1, :cond_0

    .line 1633
    const/16 v28, 0x0

    .restart local v28    # "y2":I
    :goto_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v30, v0

    move/from16 v0, v28

    move/from16 v1, v30

    if-ge v0, v1, :cond_0

    .line 1634
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf0:[[I

    move-object/from16 v30, v0

    aget-object v20, v30, v28

    .line 1635
    .local v20, "rowBuf0y2":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf1:[[I

    move-object/from16 v30, v0

    aget-object v21, v30, v28

    .line 1636
    .local v21, "rowBuf1y2":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf2:[[I

    move-object/from16 v30, v0

    aget-object v22, v30, v28

    .line 1637
    .local v22, "rowBuf2y2":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf3:[[I

    move-object/from16 v30, v0

    aget-object v23, v30, v28

    .line 1638
    .local v23, "rowBuf3y2":[I
    const/16 v25, 0x0

    .restart local v25    # "x2":I
    :goto_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v30, v0

    move/from16 v0, v25

    move/from16 v1, v30

    if-lt v0, v1, :cond_4

    .line 1633
    add-int v28, v28, p3

    goto :goto_2

    .line 1639
    :cond_4
    add-int v10, p1, v25

    .line 1641
    .local v10, "offset":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    move/from16 v30, v0

    if-eqz v30, :cond_a

    .line 1642
    aget v17, v20, v10

    .line 1643
    .restart local v17    # "pY":I
    aget v30, v21, v10

    add-int/lit8 v12, v30, -0x80

    .line 1644
    .restart local v12    # "pCb":I
    aget v30, v22, v10

    add-int/lit8 v13, v30, -0x80

    .line 1645
    .restart local v13    # "pCr":I
    aget v15, v23, v10

    .line 1646
    .local v15, "pK":I
    shl-int/lit8 v18, v17, 0x10

    .line 1647
    .local v18, "pY_shift16":I
    const v30, 0x166e9

    mul-int v30, v30, v13

    add-int v30, v30, v18

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v4, v30, 0x10

    .line 1648
    .local v4, "c1":I
    sget-object v30, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v0, v4, 0x100

    move/from16 v31, v0

    aget v4, v30, v31

    .line 1649
    mul-int/lit16 v0, v12, -0x5819

    move/from16 v30, v0

    add-int v30, v30, v18

    const v31, -0xb6d2

    mul-int v31, v31, v13

    add-int v30, v30, v31

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v9, v30, 0x10

    .line 1650
    .local v9, "m1":I
    sget-object v30, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int/lit16 v0, v9, 0x100

    move/from16 v31, v0

    aget v9, v30, v31

    .line 1651
    const v30, 0x1c5a2

    mul-int v30, v30, v12

    add-int v30, v30, v18

    const v31, 0x8000

    add-int v30, v30, v31

    shr-int/lit8 v27, v30, 0x10

    .line 1652
    .local v27, "y1":I
    sget-object v30, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    move/from16 v0, v27

    add-int/lit16 v0, v0, 0x100

    move/from16 v31, v0

    aget v27, v30, v31

    .line 1653
    rsub-int v7, v15, 0xff

    .line 1660
    .end local v12    # "pCb":I
    .end local v13    # "pCr":I
    .end local v15    # "pK":I
    .end local v17    # "pY":I
    .end local v18    # "pY_shift16":I
    .local v7, "k1":I
    :goto_4
    if-nez p2, :cond_b

    .line 1661
    rsub-int v3, v4, 0xff

    .line 1662
    .local v3, "c":I
    rsub-int v8, v9, 0xff

    .line 1663
    .local v8, "m":I
    move/from16 v0, v27

    rsub-int v0, v0, 0xff

    move/from16 v26, v0

    .line 1664
    .local v26, "y":I
    rsub-int v6, v7, 0xff

    .line 1677
    .local v6, "k":I
    :goto_5
    mul-int v30, v27, v7

    shr-int/lit8 v29, v30, 0x2

    .line 1678
    .local v29, "yk":I
    mul-int v30, v4, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x2

    .line 1679
    .local v24, "x":I
    move/from16 v2, v24

    .local v2, "b":I
    move/from16 v5, v24

    .local v5, "g":I
    move/from16 v19, v24

    .line 1680
    .local v19, "r":I
    mul-int v30, v4, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1681
    const v30, 0xecee

    mul-int v30, v30, v24

    add-int v19, v19, v30

    .line 1682
    const v30, 0x8c8b

    mul-int v30, v30, v24

    add-int v2, v2, v30

    .line 1683
    mul-int v30, v3, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1684
    const v30, 0xadac

    mul-int v30, v30, v24

    add-int v5, v5, v30

    .line 1685
    const v30, 0xeff3

    mul-int v30, v30, v24

    add-int v2, v2, v30

    .line 1686
    mul-int v30, v3, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1687
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2e2f

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1688
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x3134

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1689
    const v30, 0x928f

    mul-int v30, v30, v24

    add-int v2, v2, v30

    .line 1690
    mul-int v30, v27, v6

    shr-int/lit8 v29, v30, 0x2

    .line 1691
    const/16 v30, 0x3f

    move/from16 v0, v29

    move/from16 v1, v30

    if-le v0, v1, :cond_5

    .line 1692
    mul-int v30, v4, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1693
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2326

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1694
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1f21

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1695
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2021

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1696
    mul-int v30, v4, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1697
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2426

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1698
    mul-int v30, v3, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1699
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0xf0e

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1700
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2426

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1701
    mul-int v30, v3, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1702
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1ff

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1704
    :cond_5
    mul-int v30, v26, v7

    shr-int/lit8 v29, v30, 0x2

    .line 1705
    mul-int v30, v4, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1706
    const/high16 v30, 0x10000

    mul-int v30, v30, v24

    add-int v19, v19, v30

    .line 1707
    const v30, 0xf2f2

    mul-int v30, v30, v24

    add-int v5, v5, v30

    .line 1708
    mul-int v30, v4, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1709
    const v30, 0xeded

    mul-int v30, v30, v24

    add-int v19, v19, v30

    .line 1710
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1c1c

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1711
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2426

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1712
    mul-int v30, v3, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1713
    const v30, 0xa6a8

    mul-int v30, v30, v24

    add-int v5, v5, v30

    .line 1714
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x504f

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1715
    mul-int v30, v3, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1716
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x3639

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1717
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x363f

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1718
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x3937

    move/from16 v30, v0

    add-int v2, v2, v30

    .line 1719
    mul-int v30, v26, v6

    shr-int/lit8 v29, v30, 0x2

    .line 1720
    const/16 v30, 0x3f

    move/from16 v0, v29

    move/from16 v1, v30

    if-le v0, v1, :cond_6

    .line 1721
    mul-int v30, v4, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1722
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1c1c

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1723
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1a1d

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1724
    mul-int v30, v4, v8

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1725
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x2220

    move/from16 v30, v0

    add-int v19, v19, v30

    .line 1726
    mul-int v30, v3, v9

    mul-int v30, v30, v29

    shr-int/lit8 v24, v30, 0x12

    .line 1727
    move/from16 v0, v24

    mul-int/lit16 v0, v0, 0x1312

    move/from16 v30, v0

    add-int v5, v5, v30

    .line 1729
    :cond_6
    shr-int/lit8 v16, v19, 0x14

    .line 1730
    .restart local v16    # "pR":I
    shr-int/lit8 v14, v5, 0x14

    .line 1731
    .restart local v14    # "pG":I
    shr-int/lit8 v11, v2, 0x14

    .line 1732
    .restart local v11    # "pB":I
    const/16 v30, 0xff

    move/from16 v0, v16

    move/from16 v1, v30

    if-le v0, v1, :cond_7

    .line 1733
    const/16 v16, 0xff

    .line 1734
    :cond_7
    aput v16, v20, v10

    .line 1735
    const/16 v30, 0xff

    move/from16 v0, v30

    if-le v14, v0, :cond_8

    .line 1736
    const/16 v14, 0xff

    .line 1737
    :cond_8
    aput v14, v21, v10

    .line 1738
    const/16 v30, 0xff

    move/from16 v0, v30

    if-le v11, v0, :cond_9

    .line 1739
    const/16 v11, 0xff

    .line 1740
    :cond_9
    aput v11, v22, v10

    .line 1638
    add-int v25, v25, p3

    goto/16 :goto_3

    .line 1655
    .end local v2    # "b":I
    .end local v3    # "c":I
    .end local v4    # "c1":I
    .end local v5    # "g":I
    .end local v6    # "k":I
    .end local v7    # "k1":I
    .end local v8    # "m":I
    .end local v9    # "m1":I
    .end local v11    # "pB":I
    .end local v14    # "pG":I
    .end local v16    # "pR":I
    .end local v19    # "r":I
    .end local v24    # "x":I
    .end local v26    # "y":I
    .end local v27    # "y1":I
    .end local v29    # "yk":I
    :cond_a
    aget v30, v20, v10

    move/from16 v0, v30

    rsub-int v4, v0, 0xff

    .line 1656
    .restart local v4    # "c1":I
    aget v30, v21, v10

    move/from16 v0, v30

    rsub-int v9, v0, 0xff

    .line 1657
    .restart local v9    # "m1":I
    aget v30, v22, v10

    move/from16 v0, v30

    rsub-int v0, v0, 0xff

    move/from16 v27, v0

    .line 1658
    .restart local v27    # "y1":I
    aget v30, v23, v10

    move/from16 v0, v30

    rsub-int v7, v0, 0xff

    .restart local v7    # "k1":I
    goto/16 :goto_4

    .line 1666
    :cond_b
    move v3, v4

    .line 1667
    .restart local v3    # "c":I
    rsub-int v4, v4, 0xff

    .line 1668
    move v8, v9

    .line 1669
    .restart local v8    # "m":I
    rsub-int v9, v9, 0xff

    .line 1670
    move/from16 v26, v27

    .line 1671
    .restart local v26    # "y":I
    move/from16 v0, v27

    rsub-int v0, v0, 0xff

    move/from16 v27, v0

    .line 1672
    move v6, v7

    .line 1673
    .restart local v6    # "k":I
    rsub-int v7, v7, 0xff

    goto/16 :goto_5
.end method

.method private decodeImage()V
    .locals 35

    .prologue
    .line 1016
    const/16 v31, 0x40

    move/from16 v0, v31

    new-array v4, v0, [I

    .line 1017
    .local v4, "dataIn":[I
    const/16 v31, 0x40

    move/from16 v0, v31

    new-array v5, v0, [I

    .line 1023
    .local v5, "dataOut":[I
    const/16 v26, 0x0

    .local v26, "y1":I
    :goto_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufHeight:I

    move/from16 v31, v0

    move/from16 v0, v26

    move/from16 v1, v31

    if-lt v0, v1, :cond_0

    .line 1130
    return-void

    .line 1024
    :cond_0
    const/16 v21, 0x0

    .local v21, "x1":I
    :goto_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v31, v0

    move/from16 v0, v21

    move/from16 v1, v31

    if-lt v0, v1, :cond_1

    .line 1023
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v31, v0

    add-int v26, v26, v31

    goto :goto_0

    .line 1025
    :cond_1
    const/4 v3, 0x0

    .local v3, "cc":I
    :goto_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v31, v0

    move/from16 v0, v31

    if-lt v3, v0, :cond_3

    .line 1079
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    move/from16 v31, v0

    if-eqz v31, :cond_2

    .line 1081
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v31, v0

    const/16 v32, 0x3

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_11

    .line 1082
    const/16 v27, 0x0

    .local v27, "y2":I
    :goto_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v31, v0

    move/from16 v0, v27

    move/from16 v1, v31

    if-lt v0, v1, :cond_f

    .line 1024
    .end local v27    # "y2":I
    :cond_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v31, v0

    add-int v21, v21, v31

    goto :goto_1

    .line 1026
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    move-object/from16 v31, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    move-object/from16 v32, v0

    aget-object v32, v32, v3

    move-object/from16 v0, v32

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->quantTable:I

    move/from16 v32, v0

    aget-object v17, v31, v32

    .line 1027
    .local v17, "quantTable":[S
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    move-object/from16 v31, v0

    aget-object v31, v31, v3

    move-object/from16 v0, v31

    iget v6, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 1028
    .local v6, "h":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    move-object/from16 v31, v0

    aget-object v31, v31, v3

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    move/from16 v18, v0

    .line 1029
    .local v18, "v":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v31, v0

    div-int v8, v31, v6

    .line 1030
    .local v8, "horiz":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v31, v0

    div-int v20, v31, v18

    .line 1031
    .local v20, "vert":I
    div-int/lit8 v7, v8, 0x8

    .line 1032
    .local v7, "hSub":I
    div-int/lit8 v19, v20, 0x8

    .line 1033
    .local v19, "vSub":I
    const/16 v27, 0x0

    .restart local v27    # "y2":I
    :goto_4
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v31, v0

    move/from16 v0, v27

    move/from16 v1, v31

    if-lt v0, v1, :cond_4

    .line 1025
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 1034
    :cond_4
    const/16 v22, 0x0

    .local v22, "x2":I
    :goto_5
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v31, v0

    move/from16 v0, v22

    move/from16 v1, v31

    if-lt v0, v1, :cond_5

    .line 1033
    add-int v27, v27, v20

    goto :goto_4

    .line 1037
    :cond_5
    const/4 v9, 0x0

    .line 1038
    .local v9, "i":I
    const/16 v28, 0x0

    .local v28, "y3":I
    :goto_6
    const/16 v31, 0x8

    move/from16 v0, v28

    move/from16 v1, v31

    if-lt v0, v1, :cond_7

    .line 1047
    const/16 v31, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v31

    invoke-direct {v0, v1, v4, v5, v2}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnit([S[I[II)V

    .line 1051
    const/16 v31, 0x1

    move/from16 v0, v31

    if-ne v7, v0, :cond_b

    const/16 v31, 0x1

    move/from16 v0, v19

    move/from16 v1, v31

    if-ne v0, v1, :cond_b

    .line 1052
    const/4 v9, 0x0

    .line 1053
    const/16 v28, 0x0

    :goto_7
    const/16 v31, 0x8

    move/from16 v0, v28

    move/from16 v1, v31

    if-lt v0, v1, :cond_9

    .line 1034
    :cond_6
    add-int v22, v22, v8

    goto :goto_5

    .line 1039
    :cond_7
    const/16 v23, 0x0

    .local v23, "x3":I
    move v10, v9

    .end local v9    # "i":I
    .local v10, "i":I
    :goto_8
    const/16 v31, 0x8

    move/from16 v0, v23

    move/from16 v1, v31

    if-lt v0, v1, :cond_8

    .line 1038
    add-int/lit8 v28, v28, 0x1

    move v9, v10

    .end local v10    # "i":I
    .restart local v9    # "i":I
    goto :goto_6

    .line 1040
    .end local v9    # "i":I
    .restart local v10    # "i":I
    :cond_8
    add-int/lit8 v9, v10, 0x1

    .end local v10    # "i":I
    .restart local v9    # "i":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    aget-object v31, v31, v3

    add-int v32, v26, v27

    .line 1041
    mul-int v33, v28, v19

    add-int v32, v32, v33

    .line 1042
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v33, v33, v23

    add-int v32, v32, v33

    aget v31, v31, v32

    .line 1040
    aput v31, v4, v10

    .line 1039
    add-int/lit8 v23, v23, 0x1

    move v10, v9

    .end local v9    # "i":I
    .restart local v10    # "i":I
    goto :goto_8

    .line 1054
    .end local v10    # "i":I
    .end local v23    # "x3":I
    .restart local v9    # "i":I
    :cond_9
    const/16 v23, 0x0

    .restart local v23    # "x3":I
    move v10, v9

    .end local v9    # "i":I
    .restart local v10    # "i":I
    :goto_9
    const/16 v31, 0x8

    move/from16 v0, v23

    move/from16 v1, v31

    if-lt v0, v1, :cond_a

    .line 1053
    add-int/lit8 v28, v28, 0x1

    move v9, v10

    .end local v10    # "i":I
    .restart local v9    # "i":I
    goto :goto_7

    .line 1055
    .end local v9    # "i":I
    .restart local v10    # "i":I
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    aget-object v31, v31, v3

    add-int v32, v26, v27

    add-int v32, v32, v28

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1056
    add-int v33, v21, v22

    add-int v33, v33, v23

    add-int v32, v32, v33

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "i":I
    .restart local v9    # "i":I
    aget v33, v5, v10

    move/from16 v0, v33

    and-int/lit16 v0, v0, 0xff

    move/from16 v33, v0

    .line 1055
    aput v33, v31, v32

    .line 1054
    add-int/lit8 v23, v23, 0x1

    move v10, v9

    .end local v9    # "i":I
    .restart local v10    # "i":I
    goto :goto_9

    .line 1060
    .end local v10    # "i":I
    .end local v23    # "x3":I
    .restart local v9    # "i":I
    :cond_b
    const/4 v9, 0x0

    .line 1061
    const/16 v28, 0x0

    const/16 v29, 0x0

    .local v29, "y4":I
    :goto_a
    const/16 v31, 0x8

    move/from16 v0, v28

    move/from16 v1, v31

    if-ge v0, v1, :cond_6

    .line 1062
    const/16 v23, 0x0

    .restart local v23    # "x3":I
    const/16 v24, 0x0

    .local v24, "x4":I
    :goto_b
    const/16 v31, 0x8

    move/from16 v0, v23

    move/from16 v1, v31

    if-lt v0, v1, :cond_c

    .line 1061
    add-int/lit8 v28, v28, 0x1

    add-int v29, v29, v19

    goto :goto_a

    .line 1063
    :cond_c
    const/16 v30, 0x0

    .local v30, "y5":I
    :goto_c
    move/from16 v0, v30

    move/from16 v1, v19

    if-lt v0, v1, :cond_d

    .line 1070
    add-int/lit8 v9, v9, 0x1

    .line 1062
    add-int/lit8 v23, v23, 0x1

    add-int v24, v24, v7

    goto :goto_b

    .line 1064
    :cond_d
    const/16 v25, 0x0

    .local v25, "x5":I
    :goto_d
    move/from16 v0, v25

    if-lt v0, v7, :cond_e

    .line 1063
    add-int/lit8 v30, v30, 0x1

    goto :goto_c

    .line 1065
    :cond_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    aget-object v31, v31, v3

    add-int v32, v26, v27

    add-int v32, v32, v29

    add-int v32, v32, v30

    .line 1066
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1067
    add-int v33, v21, v22

    add-int v33, v33, v24

    add-int v33, v33, v25

    add-int v32, v32, v33

    aget v33, v5, v9

    move/from16 v0, v33

    and-int/lit16 v0, v0, 0xff

    move/from16 v33, v0

    .line 1065
    aput v33, v31, v32

    .line 1064
    add-int/lit8 v25, v25, 0x1

    goto :goto_d

    .line 1083
    .end local v6    # "h":I
    .end local v7    # "hSub":I
    .end local v8    # "horiz":I
    .end local v9    # "i":I
    .end local v17    # "quantTable":[S
    .end local v18    # "v":I
    .end local v19    # "vSub":I
    .end local v20    # "vert":I
    .end local v22    # "x2":I
    .end local v23    # "x3":I
    .end local v24    # "x4":I
    .end local v25    # "x5":I
    .end local v28    # "y3":I
    .end local v29    # "y4":I
    .end local v30    # "y5":I
    :cond_f
    const/16 v22, 0x0

    .restart local v22    # "x2":I
    :goto_e
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v31, v0

    move/from16 v0, v22

    move/from16 v1, v31

    if-lt v0, v1, :cond_10

    .line 1082
    add-int/lit8 v27, v27, 0x1

    goto/16 :goto_3

    .line 1084
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x0

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1085
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1084
    aget v16, v31, v32

    .line 1086
    .local v16, "pY":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x1

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1087
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1086
    aget v31, v31, v32

    add-int/lit8 v12, v31, -0x80

    .line 1088
    .local v12, "pCb":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x2

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1089
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1088
    aget v31, v31, v32

    add-int/lit8 v13, v31, -0x80

    .line 1090
    .local v13, "pCr":I
    shl-int/lit8 v31, v16, 0x10

    const v32, 0x166e9

    mul-int v32, v32, v13

    add-int v31, v31, v32

    const v32, 0x8000

    add-int v31, v31, v32

    shr-int/lit8 v15, v31, 0x10

    .line 1091
    .local v15, "pR":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x0

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1092
    add-int/lit16 v0, v15, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    .line 1091
    aput v33, v31, v32

    .line 1093
    shl-int/lit8 v31, v16, 0x10

    mul-int/lit16 v0, v12, -0x5819

    move/from16 v32, v0

    add-int v31, v31, v32

    const v32, -0xb6d2

    .line 1094
    mul-int v32, v32, v13

    .line 1093
    add-int v31, v31, v32

    .line 1094
    const v32, 0x8000

    .line 1093
    add-int v31, v31, v32

    shr-int/lit8 v14, v31, 0x10

    .line 1095
    .local v14, "pG":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x1

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1096
    add-int/lit16 v0, v14, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    .line 1095
    aput v33, v31, v32

    .line 1097
    shl-int/lit8 v31, v16, 0x10

    const v32, 0x1c5a2

    mul-int v32, v32, v12

    add-int v31, v31, v32

    const v32, 0x8000

    add-int v31, v31, v32

    shr-int/lit8 v11, v31, 0x10

    .line 1098
    .local v11, "pB":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x2

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1099
    add-int/lit16 v0, v11, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    .line 1098
    aput v33, v31, v32

    .line 1083
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_e

    .line 1105
    .end local v11    # "pB":I
    .end local v12    # "pCb":I
    .end local v13    # "pCr":I
    .end local v14    # "pG":I
    .end local v15    # "pR":I
    .end local v16    # "pY":I
    .end local v22    # "x2":I
    .end local v27    # "y2":I
    :cond_11
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v31, v0

    const/16 v32, 0x4

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_2

    .line 1106
    const/16 v27, 0x0

    .restart local v27    # "y2":I
    :goto_f
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move/from16 v31, v0

    move/from16 v0, v27

    move/from16 v1, v31

    if-ge v0, v1, :cond_2

    .line 1107
    const/16 v22, 0x0

    .restart local v22    # "x2":I
    :goto_10
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v31, v0

    move/from16 v0, v22

    move/from16 v1, v31

    if-lt v0, v1, :cond_12

    .line 1106
    add-int/lit8 v27, v27, 0x1

    goto :goto_f

    .line 1108
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x0

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1109
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1108
    aget v16, v31, v32

    .line 1110
    .restart local v16    # "pY":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x1

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1111
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1110
    aget v31, v31, v32

    add-int/lit8 v12, v31, -0x80

    .line 1112
    .restart local v12    # "pCb":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x2

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    .line 1113
    add-int v33, v21, v22

    add-int v32, v32, v33

    .line 1112
    aget v31, v31, v32

    add-int/lit8 v13, v31, -0x80

    .line 1114
    .restart local v13    # "pCr":I
    shl-int/lit8 v31, v16, 0x10

    const v32, 0x166e9

    mul-int v32, v32, v13

    add-int v31, v31, v32

    const v32, 0x8000

    add-int v31, v31, v32

    shr-int/lit8 v15, v31, 0x10

    .line 1115
    .restart local v15    # "pR":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x0

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1116
    add-int/lit16 v0, v15, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    move/from16 v0, v33

    rsub-int v0, v0, 0xff

    move/from16 v33, v0

    .line 1115
    aput v33, v31, v32

    .line 1117
    shl-int/lit8 v31, v16, 0x10

    mul-int/lit16 v0, v12, -0x5819

    move/from16 v32, v0

    add-int v31, v31, v32

    const v32, -0xb6d2

    .line 1118
    mul-int v32, v32, v13

    .line 1117
    add-int v31, v31, v32

    .line 1118
    const v32, 0x8000

    .line 1117
    add-int v31, v31, v32

    shr-int/lit8 v14, v31, 0x10

    .line 1119
    .restart local v14    # "pG":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x1

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1120
    add-int/lit16 v0, v14, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    move/from16 v0, v33

    rsub-int v0, v0, 0xff

    move/from16 v33, v0

    .line 1119
    aput v33, v31, v32

    .line 1121
    shl-int/lit8 v31, v16, 0x10

    const v32, 0x1c5a2

    mul-int v32, v32, v12

    add-int v31, v31, v32

    const v32, 0x8000

    add-int v31, v31, v32

    shr-int/lit8 v11, v31, 0x10

    .line 1122
    .restart local v11    # "pB":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    move-object/from16 v31, v0

    const/16 v32, 0x2

    aget-object v31, v31, v32

    add-int v32, v26, v27

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    move/from16 v33, v0

    mul-int v32, v32, v33

    add-int v33, v21, v22

    add-int v32, v32, v33

    sget-object v33, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1123
    add-int/lit16 v0, v11, 0x100

    move/from16 v34, v0

    aget v33, v33, v34

    move/from16 v0, v33

    rsub-int v0, v0, 0xff

    move/from16 v33, v0

    .line 1122
    aput v33, v31, v32

    .line 1107
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_10
.end method

.method private fillBitBuf()I
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 2526
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    const/4 v3, 0x0

    const/16 v4, 0x1000

    invoke-virtual {v1, v2, v3, v4}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2530
    :goto_0
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    .line 2531
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    return v1

    .line 2527
    :catch_0
    move-exception v0

    .line 2528
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    goto :goto_0
.end method

.method private fillBitShifter()I
    .locals 7

    .prologue
    const/16 v6, 0xff

    const/4 v2, -0x1

    .line 2538
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    if-ne v3, v2, :cond_6

    .line 2539
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    const/16 v4, 0x18

    if-le v3, v4, :cond_1

    .line 2569
    :goto_1
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    :cond_0
    :goto_2
    return v2

    .line 2540
    :cond_1
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    if-lt v3, v4, :cond_2

    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitBuf()I

    move-result v3

    if-lez v3, :cond_0

    .line 2543
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    .line 2544
    .local v0, "c":I
    if-ne v0, v6, :cond_5

    .line 2546
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    if-lt v3, v4, :cond_4

    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitBuf()I

    move-result v3

    if-lez v3, :cond_0

    .line 2549
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    aget-byte v3, v3, v4

    and-int/lit16 v1, v3, 0xff

    .line 2551
    .local v1, "c2":I
    if-eq v1, v6, :cond_3

    .line 2552
    if-eqz v1, :cond_5

    .line 2554
    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    .line 2556
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    rsub-int/lit8 v3, v3, 0x20

    shl-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 2557
    const/16 v2, 0x20

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    goto :goto_1

    .line 2561
    .end local v1    # "c2":I
    :cond_5
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v0

    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 2562
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    goto :goto_0

    .line 2566
    .end local v0    # "c":I
    :cond_6
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v3

    const-string v4, "Bad DCT data: missing 00 after ff"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2
.end method

.method private getNextBitBufByte()I
    .locals 5

    .prologue
    .line 2573
    const/4 v0, -0x1

    .line 2574
    .local v0, "c":I
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    if-lt v2, v3, :cond_1

    .line 2575
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitBuf()I

    move-result v1

    .line 2576
    .local v1, "size":I
    if-lez v1, :cond_0

    .line 2577
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    .line 2582
    .end local v1    # "size":I
    :cond_0
    :goto_0
    return v0

    .line 2580
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    goto :goto_0
.end method

.method private loadLookupTable(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V
    .locals 9
    .param p1, "table"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    .prologue
    const/16 v8, 0x100

    .line 2497
    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->lengthLookup:[I

    if-nez v6, :cond_0

    .line 2498
    new-array v3, v8, [I

    .line 2499
    .local v3, "lengthLookup":[I
    new-array v5, v8, [I

    .line 2500
    .local v5, "valueLookup":[I
    iput-object v3, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->lengthLookup:[I

    .line 2501
    iput-object v5, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->valueLookup:[I

    .line 2502
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v8, :cond_1

    .line 2520
    .end local v1    # "i":I
    .end local v3    # "lengthLookup":[I
    .end local v5    # "valueLookup":[I
    :cond_0
    return-void

    .line 2503
    .restart local v1    # "i":I
    .restart local v3    # "lengthLookup":[I
    .restart local v5    # "valueLookup":[I
    :cond_1
    const/4 v2, 0x1

    .line 2504
    .local v2, "length":I
    const/4 v4, 0x0

    .line 2505
    .local v4, "value":I
    :goto_1
    const/16 v6, 0x8

    if-le v2, v6, :cond_2

    .line 2516
    :goto_2
    aput v2, v3, v1

    .line 2517
    aput v4, v5, v1

    .line 2502
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2507
    :cond_2
    rsub-int/lit8 v6, v2, 0x8

    ushr-int v0, v1, v6

    .line 2509
    .local v0, "code":I
    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->diffCode:[S

    aget-short v6, v6, v2

    if-ge v0, v6, :cond_3

    .line 2510
    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstCode:[S

    aget-short v6, v6, v2

    sub-int/2addr v0, v6

    .line 2511
    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->sym:[B

    iget-object v7, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstSym:[B

    aget-byte v7, v7, v2

    add-int/2addr v7, v0

    aget-byte v4, v6, v7

    .line 2512
    goto :goto_2

    .line 2514
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method private read16()I
    .locals 4

    .prologue
    const/4 v2, -0x1

    .line 2401
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c1":I
    if-ne v0, v2, :cond_1

    .line 2407
    :cond_0
    :goto_0
    return v2

    .line 2404
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c2":I
    if-eq v1, v2, :cond_0

    .line 2407
    shl-int/lit8 v2, v0, 0x8

    add-int/2addr v2, v1

    goto :goto_0
.end method

.method private readAdobeMarker()Z
    .locals 9

    .prologue
    const/16 v7, 0xc

    const/4 v5, 0x1

    const/4 v8, -0x1

    const/4 v4, 0x0

    .line 2296
    new-array v0, v7, [B

    .line 2299
    .local v0, "buf":[B
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v3

    .line 2300
    .local v3, "length":I
    const/16 v6, 0xe

    if-ge v3, v6, :cond_0

    .line 2301
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT Adobe APP14 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2322
    :goto_0
    return v4

    .line 2304
    :cond_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v7, :cond_2

    .line 2311
    aget-byte v6, v0, v4

    const/16 v7, 0x41

    if-ne v6, v7, :cond_1

    aget-byte v6, v0, v5

    const/16 v7, 0x64

    if-ne v6, v7, :cond_1

    const/4 v6, 0x2

    aget-byte v6, v0, v6

    const/16 v7, 0x6f

    if-ne v6, v7, :cond_1

    const/4 v6, 0x3

    aget-byte v6, v0, v6

    const/16 v7, 0x62

    if-ne v6, v7, :cond_1

    const/4 v6, 0x4

    aget-byte v6, v0, v6

    const/16 v7, 0x65

    if-eq v6, v7, :cond_4

    .line 2312
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT Adobe APP14 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2305
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    if-ne v1, v8, :cond_3

    .line 2306
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT Adobe APP14 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2309
    :cond_3
    int-to-byte v6, v1

    aput-byte v6, v0, v2

    .line 2304
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2315
    .end local v1    # "c":I
    :cond_4
    const/16 v6, 0xb

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    .line 2316
    const/16 v2, 0xe

    :goto_2
    if-lt v2, v3, :cond_5

    move v4, v5

    .line 2322
    goto :goto_0

    .line 2317
    :cond_5
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    if-ne v6, v8, :cond_6

    .line 2318
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT Adobe APP14 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2316
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method private readAmp(I)I
    .locals 10
    .param p1, "size"    # I

    .prologue
    const/16 v4, 0x270f

    const/4 v9, 0x1

    const/16 v8, 0xff

    .line 1809
    const/4 v0, 0x0

    .line 1810
    .local v0, "amp":I
    move v3, p1

    .line 1811
    .local v3, "remainingBits":I
    :goto_0
    if-gtz v3, :cond_2

    .line 1841
    add-int/lit8 v4, p1, -0x1

    shl-int v4, v9, v4

    if-ge v0, v4, :cond_0

    .line 1842
    shl-int v4, v9, p1

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v0, v4

    :cond_0
    move v4, v0

    .line 1844
    :cond_1
    :goto_1
    return v4

    .line 1812
    :cond_2
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-nez v5, :cond_5

    .line 1813
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    const/4 v5, -0x1

    if-eq v1, v5, :cond_1

    .line 1816
    if-ne v1, v8, :cond_4

    .line 1818
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .line 1819
    .local v2, "c2":I
    if-eq v2, v8, :cond_3

    .line 1820
    if-eqz v2, :cond_4

    .line 1821
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    .line 1822
    const-string v6, "Bad DCT data: missing 00 after ff"

    .line 1821
    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 1826
    .end local v2    # "c2":I
    :cond_4
    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 1827
    const/16 v5, 0x8

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1829
    .end local v1    # "c":I
    :cond_5
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-le v5, v3, :cond_6

    .line 1830
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v5, v3

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1831
    shl-int v5, v0, v3

    .line 1832
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    ushr-int/2addr v6, v7

    rsub-int/lit8 v7, v3, 0x8

    shr-int v7, v8, v7

    and-int/2addr v6, v7

    .line 1831
    add-int v0, v5, v6

    .line 1833
    const/4 v3, 0x0

    .line 1834
    goto :goto_0

    .line 1835
    :cond_6
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    shl-int v5, v0, v5

    .line 1836
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    rsub-int/lit8 v7, v7, 0x8

    shr-int v7, v8, v7

    and-int/2addr v6, v7

    .line 1835
    add-int v0, v5, v6

    .line 1837
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v3, v5

    .line 1838
    const/4 v5, 0x0

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    goto :goto_0
.end method

.method private readBaselineSOF()Z
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 2042
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    add-int/lit8 v2, v5, -0x2

    .line 2043
    .local v2, "length":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    .line 2044
    .local v3, "prec":I
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    .line 2045
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    .line 2046
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 2047
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lez v5, :cond_0

    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    const/4 v6, 0x4

    if-le v5, v6, :cond_1

    .line 2048
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad number of components in DCT stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2049
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 2064
    :goto_0
    return v4

    .line 2052
    :cond_1
    const/16 v5, 0x8

    if-eq v3, v5, :cond_2

    .line 2053
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bad DCT precision "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2056
    :cond_2
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v1, v5, :cond_3

    .line 2063
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    .line 2064
    const/4 v4, 0x1

    goto :goto_0

    .line 2057
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v1

    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    iput v6, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    .line 2058
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2059
    .local v0, "c":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v1

    ushr-int/lit8 v6, v0, 0x4

    and-int/lit8 v6, v6, 0xf

    iput v6, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 2060
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v1

    and-int/lit8 v6, v0, 0xf

    iput v6, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    .line 2061
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v1

    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    iput v6, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->quantTable:I

    .line 2056
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private readBit()I
    .locals 5

    .prologue
    const/16 v4, 0xff

    const/4 v0, -0x1

    .line 1931
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-nez v3, :cond_3

    .line 1932
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    if-ne v1, v0, :cond_0

    .line 1950
    .end local v1    # "c":I
    :goto_0
    return v0

    .line 1935
    .restart local v1    # "c":I
    :cond_0
    if-ne v1, v4, :cond_2

    .line 1937
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .line 1938
    .local v2, "c2":I
    if-eq v2, v4, :cond_1

    .line 1939
    if-eqz v2, :cond_2

    .line 1940
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v3

    .line 1941
    const-string v4, "Bad DCT data: missing 00 after ff"

    .line 1940
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1945
    .end local v2    # "c2":I
    :cond_2
    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 1946
    const/16 v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1948
    .end local v1    # "c":I
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v4, v4, -0x1

    ushr-int/2addr v3, v4

    and-int/lit8 v0, v3, 0x1

    .line 1949
    .local v0, "bit":I
    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    goto :goto_0
.end method

.method private readDataUnit(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[II)Z
    .locals 14
    .param p1, "dcHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p2, "acHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p3, "comp"    # Lcom/cerience/reader/pdf/DCTStream$CompInfo;
    .param p4, "data"    # [I
    .param p5, "downsampleFactor"    # I

    .prologue
    .line 715
    const/16 v10, 0x8

    move/from16 v0, p5

    if-ge v0, v10, :cond_0

    .line 716
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->dataCopyBuf64:[I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x40

    move-object/from16 v0, p4

    invoke-static {v10, v11, v0, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 720
    :cond_0
    sget-object v3, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    .line 721
    .local v3, "dctZigZagPtr":[I
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSym(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v9

    .local v9, "size":I
    const/16 v10, 0x270f

    if-ne v9, v10, :cond_1

    .line 722
    const/4 v10, 0x0

    .line 768
    :goto_0
    return v10

    .line 724
    :cond_1
    if-lez v9, :cond_2

    .line 725
    invoke-direct {p0, v9}, Lcom/cerience/reader/pdf/DCTStream;->readAmp(I)I

    move-result v1

    .local v1, "amp":I
    const/16 v10, 0x270f

    if-ne v1, v10, :cond_3

    .line 726
    const/4 v10, 0x0

    goto :goto_0

    .line 729
    .end local v1    # "amp":I
    :cond_2
    const/4 v1, 0x0

    .line 731
    .restart local v1    # "amp":I
    :cond_3
    const/4 v10, 0x0

    move-object/from16 v0, p3

    iget v11, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    add-int/2addr v11, v1

    move-object/from16 v0, p3

    iput v11, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    aput v11, p4, v10

    .line 734
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZagDownsampleRead:[I

    aget v4, v10, p5

    .line 736
    .local v4, "entriesToRead":I
    const/4 v5, 0x1

    .line 737
    .local v5, "i":I
    :cond_4
    :goto_1
    const/16 v10, 0x40

    if-lt v5, v10, :cond_6

    .line 768
    :cond_5
    const/4 v10, 0x1

    goto :goto_0

    .line 738
    :cond_6
    const/4 v8, 0x0

    .line 739
    .local v8, "run":I
    :goto_2
    move-object/from16 v0, p2

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSym(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v2

    .local v2, "c":I
    const/16 v10, 0xf0

    if-ne v2, v10, :cond_7

    const/16 v10, 0x30

    if-lt v8, v10, :cond_8

    .line 742
    :cond_7
    const/16 v10, 0x270f

    if-ne v2, v10, :cond_9

    .line 743
    const/4 v10, 0x0

    goto :goto_0

    .line 740
    :cond_8
    add-int/lit8 v8, v8, 0x10

    goto :goto_2

    .line 745
    :cond_9
    if-eqz v2, :cond_5

    .line 748
    shr-int/lit8 v10, v2, 0x4

    and-int/lit8 v10, v10, 0xf

    add-int/2addr v8, v10

    .line 749
    and-int/lit8 v9, v2, 0xf

    .line 750
    if-ge v5, v4, :cond_a

    .line 751
    invoke-direct {p0, v9}, Lcom/cerience/reader/pdf/DCTStream;->readAmp(I)I

    move-result v1

    .line 752
    const/16 v10, 0x270f

    if-ne v1, v10, :cond_b

    .line 753
    const/4 v10, 0x0

    goto :goto_0

    .line 757
    :cond_a
    invoke-direct {p0, v9}, Lcom/cerience/reader/pdf/DCTStream;->skipBits(I)I

    move-result v10

    const/4 v11, -0x1

    if-ne v10, v11, :cond_b

    .line 758
    const/4 v10, 0x0

    goto :goto_0

    .line 761
    :cond_b
    add-int/2addr v5, v8

    .line 762
    const/16 v10, 0x40

    if-ge v5, v10, :cond_4

    .line 763
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "i":I
    .local v6, "i":I
    aget v7, v3, v5

    .line 764
    .local v7, "j":I
    aput v1, p4, v7

    move v5, v6

    .end local v6    # "i":I
    .restart local v5    # "i":I
    goto :goto_1
.end method

.method private readDataUnitFast(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[II)Z
    .locals 15
    .param p1, "dcHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p2, "acHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p3, "comp"    # Lcom/cerience/reader/pdf/DCTStream$CompInfo;
    .param p4, "data"    # [I
    .param p5, "downsampleFactor"    # I

    .prologue
    .line 782
    const/16 v11, 0x8

    move/from16 v0, p5

    if-ge v0, v11, :cond_0

    .line 783
    iget-object v11, p0, Lcom/cerience/reader/pdf/DCTStream;->dataCopyBuf64:[I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x40

    move-object/from16 v0, p4

    invoke-static {v11, v12, v0, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 787
    :cond_0
    sget-object v3, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    .line 789
    .local v3, "dctZigZagPtr":[I
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    const/16 v12, 0x8

    if-ge v11, v12, :cond_1

    .line 790
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitShifter()I

    move-result v11

    const/4 v12, -0x1

    if-ne v11, v12, :cond_1

    .line 791
    const/4 v11, 0x0

    .line 884
    :goto_0
    return v11

    .line 794
    :cond_1
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v12, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v12, v12, -0x8

    ushr-int/2addr v11, v12

    and-int/lit16 v2, v11, 0xff

    .line 795
    .local v2, "bits":I
    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->lengthLookup:[I

    aget v8, v11, v2

    .line 796
    .local v8, "length":I
    const/16 v11, 0x8

    if-gt v8, v11, :cond_3

    .line 797
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v11, v8

    iput v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 798
    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->valueLookup:[I

    aget v10, v11, v2

    .line 802
    .local v10, "size":I
    :cond_2
    if-lez v10, :cond_8

    .line 803
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-ge v11, v10, :cond_4

    .line 804
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitShifter()I

    move-result v11

    if-ge v11, v10, :cond_4

    .line 805
    const/4 v11, 0x0

    goto :goto_0

    .line 799
    .end local v10    # "size":I
    :cond_3
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSymFast(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v10

    .restart local v10    # "size":I
    const/16 v11, 0x270f

    if-ne v10, v11, :cond_2

    .line 800
    const/4 v11, 0x0

    goto :goto_0

    .line 809
    :cond_4
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v11, v10

    iput v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 810
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v12, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    ushr-int/2addr v11, v12

    .line 811
    const/4 v12, -0x1

    rsub-int/lit8 v13, v10, 0x20

    ushr-int/2addr v12, v13

    .line 810
    and-int v1, v11, v12

    .line 812
    .local v1, "amp":I
    const/4 v11, 0x1

    add-int/lit8 v12, v10, -0x1

    shl-int/2addr v11, v12

    if-ge v1, v11, :cond_5

    .line 813
    const/4 v11, 0x1

    shl-int/2addr v11, v10

    add-int/lit8 v11, v11, -0x1

    sub-int/2addr v1, v11

    .line 818
    :cond_5
    :goto_1
    const/4 v11, 0x0

    move-object/from16 v0, p3

    iget v12, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    add-int/2addr v12, v1

    move-object/from16 v0, p3

    iput v12, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    aput v12, p4, v11

    .line 821
    sget-object v11, Lcom/cerience/reader/pdf/DCTStream;->dctZigZagDownsampleRead:[I

    aget v4, v11, p5

    .line 823
    .local v4, "entriesToRead":I
    const/4 v5, 0x1

    .line 824
    .local v5, "i":I
    :cond_6
    :goto_2
    const/16 v11, 0x40

    if-lt v5, v11, :cond_9

    .line 884
    :cond_7
    const/4 v11, 0x1

    goto :goto_0

    .line 816
    .end local v1    # "amp":I
    .end local v4    # "entriesToRead":I
    .end local v5    # "i":I
    :cond_8
    const/4 v1, 0x0

    .restart local v1    # "amp":I
    goto :goto_1

    .line 825
    .restart local v4    # "entriesToRead":I
    .restart local v5    # "i":I
    :cond_9
    const/4 v9, 0x0

    .line 828
    .local v9, "run":I
    :goto_3
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    const/16 v12, 0x8

    if-ge v11, v12, :cond_a

    .line 829
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitShifter()I

    move-result v11

    const/4 v12, -0x1

    if-ne v11, v12, :cond_a

    .line 830
    const/4 v11, 0x0

    goto :goto_0

    .line 833
    :cond_a
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v12, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v12, v12, -0x8

    ushr-int/2addr v11, v12

    and-int/lit16 v2, v11, 0xff

    .line 834
    move-object/from16 v0, p2

    iget-object v11, v0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->lengthLookup:[I

    aget v8, v11, v2

    .line 835
    const/16 v11, 0x8

    if-gt v8, v11, :cond_d

    .line 836
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v11, v8

    iput v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 837
    move-object/from16 v0, p2

    iget-object v11, v0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->valueLookup:[I

    aget v10, v11, v2

    .line 841
    :cond_b
    const/16 v11, 0xf0

    if-eq v10, v11, :cond_e

    .line 847
    :cond_c
    const/16 v11, 0x270f

    if-ne v10, v11, :cond_f

    .line 848
    const/4 v11, 0x0

    goto/16 :goto_0

    .line 838
    :cond_d
    move-object/from16 v0, p2

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSymFast(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v10

    const/16 v11, 0x270f

    if-ne v10, v11, :cond_b

    .line 839
    const/4 v11, 0x0

    goto/16 :goto_0

    .line 843
    :cond_e
    const/16 v11, 0x30

    if-ge v9, v11, :cond_c

    .line 845
    add-int/lit8 v9, v9, 0x10

    .line 826
    goto :goto_3

    .line 850
    :cond_f
    if-eqz v10, :cond_7

    .line 853
    shr-int/lit8 v11, v10, 0x4

    and-int/lit8 v11, v11, 0xf

    add-int/2addr v9, v11

    .line 854
    and-int/lit8 v10, v10, 0xf

    .line 855
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-ge v11, v10, :cond_10

    .line 856
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitShifter()I

    move-result v11

    if-ge v11, v10, :cond_10

    .line 857
    const/4 v11, 0x0

    goto/16 :goto_0

    .line 860
    :cond_10
    if-ge v5, v4, :cond_13

    .line 862
    if-lez v10, :cond_12

    .line 863
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v11, v10

    iput v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 864
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v12, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    ushr-int/2addr v11, v12

    .line 865
    const/4 v12, -0x1

    rsub-int/lit8 v13, v10, 0x20

    ushr-int/2addr v12, v13

    .line 864
    and-int v1, v11, v12

    .line 866
    const/4 v11, 0x1

    add-int/lit8 v12, v10, -0x1

    shl-int/2addr v11, v12

    if-ge v1, v11, :cond_11

    .line 867
    const/4 v11, 0x1

    shl-int/2addr v11, v10

    add-int/lit8 v11, v11, -0x1

    sub-int/2addr v1, v11

    .line 872
    :cond_11
    :goto_4
    add-int/2addr v5, v9

    .line 873
    const/16 v11, 0x40

    if-ge v5, v11, :cond_6

    .line 874
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "i":I
    .local v6, "i":I
    aget v7, v3, v5

    .line 875
    .local v7, "j":I
    aput v1, p4, v7

    move v5, v6

    .line 877
    .end local v6    # "i":I
    .restart local v5    # "i":I
    goto/16 :goto_2

    .line 870
    .end local v7    # "j":I
    :cond_12
    const/4 v1, 0x0

    goto :goto_4

    .line 879
    :cond_13
    iget v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v11, v10

    iput v11, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 880
    add-int/lit8 v11, v9, 0x1

    add-int/2addr v5, v11

    goto/16 :goto_2
.end method

.method private readHeader()Z
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 1963
    const/4 v1, 0x0

    .line 1964
    .local v1, "doScan":Z
    :cond_0
    :goto_0
    :sswitch_0
    if-eqz v1, :cond_2

    .line 2032
    const/4 v4, 0x1

    :cond_1
    :goto_1
    :sswitch_1
    return v4

    .line 1965
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarker()I

    move-result v0

    .line 1966
    .local v0, "c":I
    sparse-switch v0, :sswitch_data_0

    .line 2018
    const/16 v5, 0xe0

    if-lt v0, v5, :cond_3

    .line 2019
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    add-int/lit8 v3, v5, -0x2

    .line 2020
    .local v3, "n":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    if-ge v2, v3, :cond_0

    .line 2021
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 2020
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1969
    .end local v2    # "i":I
    .end local v3    # "n":I
    :sswitch_2
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBaselineSOF()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1974
    :sswitch_3
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readProgressiveSOF()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1979
    :sswitch_4
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readHuffmanTables()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1988
    :sswitch_5
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readScanInfo()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1991
    const/4 v1, 0x1

    .line 1992
    goto :goto_0

    .line 1994
    :sswitch_6
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readQuantTables()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1999
    :sswitch_7
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readRestartInterval()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 2004
    :sswitch_8
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readJFIFMarker()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 2009
    :sswitch_9
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readAdobeMarker()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 2014
    :sswitch_a
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT header"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 2024
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unknown DCT marker <"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2025
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ">"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2024
    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 1966
    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_a
        0xc0 -> :sswitch_2
        0xc1 -> :sswitch_2
        0xc2 -> :sswitch_3
        0xc4 -> :sswitch_4
        0xd8 -> :sswitch_0
        0xd9 -> :sswitch_1
        0xda -> :sswitch_5
        0xdb -> :sswitch_6
        0xdd -> :sswitch_7
        0xe0 -> :sswitch_8
        0xee -> :sswitch_9
    .end sparse-switch
.end method

.method private readHuffSym(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I
    .locals 9
    .param p1, "table"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    .prologue
    const/16 v8, 0xff

    const/16 v5, 0x270f

    .line 1760
    const/4 v3, 0x0

    .line 1761
    .local v3, "code":S
    const/4 v4, 0x0

    .line 1764
    .local v4, "codeBits":I
    :cond_0
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-nez v6, :cond_4

    .line 1765
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    const/4 v6, -0x1

    if-ne v1, v6, :cond_1

    .line 1796
    .end local v1    # "c":I
    :goto_0
    return v5

    .line 1768
    .restart local v1    # "c":I
    :cond_1
    if-ne v1, v8, :cond_3

    .line 1770
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .line 1771
    .local v2, "c2":I
    if-eq v2, v8, :cond_2

    .line 1772
    if-eqz v2, :cond_3

    .line 1773
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v6

    .line 1774
    const-string v7, "Bad DCT data: missing 00 after ff"

    .line 1773
    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1778
    .end local v2    # "c2":I
    :cond_3
    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 1779
    const/16 v6, 0x8

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1781
    .end local v1    # "c":I
    :cond_4
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v7, v7, -0x1

    ushr-int/2addr v6, v7

    and-int/lit8 v0, v6, 0x1

    .line 1782
    .local v0, "bit":I
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v6, v6, -0x1

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1783
    shl-int/lit8 v6, v3, 0x1

    add-int/2addr v6, v0

    int-to-short v3, v6

    .line 1784
    add-int/lit8 v4, v4, 0x1

    .line 1787
    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->diffCode:[S

    aget-short v6, v6, v4

    if-ge v3, v6, :cond_5

    .line 1790
    iget-object v5, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstCode:[S

    aget-short v5, v5, v4

    sub-int v5, v3, v5

    int-to-short v3, v5

    .line 1791
    iget-object v5, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->sym:[B

    iget-object v6, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstSym:[B

    aget-byte v6, v6, v4

    add-int/2addr v6, v3

    aget-byte v5, v5, v6

    goto :goto_0

    .line 1793
    :cond_5
    const/16 v6, 0x10

    .line 1762
    if-lt v4, v6, :cond_0

    .line 1795
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v6

    const-string v7, "Bad Huffman code in DCT stream"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private readHuffSymFast(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I
    .locals 6
    .param p1, "table"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    .prologue
    const/16 v3, 0x270f

    .line 1896
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v4, v4, -0x8

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1897
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    ushr-int/2addr v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-short v1, v4

    .line 1898
    .local v1, "code":S
    const/16 v2, 0x8

    .line 1900
    .local v2, "codeBits":I
    :cond_0
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    const/16 v5, 0x8

    if-ge v4, v5, :cond_1

    .line 1901
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->fillBitShifter()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    .line 1921
    :goto_0
    return v3

    .line 1906
    :cond_1
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v5, v5, -0x1

    ushr-int/2addr v4, v5

    and-int/lit8 v0, v4, 0x1

    .line 1907
    .local v0, "bit":I
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1908
    shl-int/lit8 v4, v1, 0x1

    add-int/2addr v4, v0

    int-to-short v1, v4

    .line 1909
    add-int/lit8 v2, v2, 0x1

    .line 1912
    iget-object v4, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->diffCode:[S

    aget-short v4, v4, v2

    if-ge v1, v4, :cond_2

    .line 1915
    iget-object v3, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstCode:[S

    aget-short v3, v3, v2

    sub-int v3, v1, v3

    int-to-short v1, v3

    .line 1916
    iget-object v3, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->sym:[B

    iget-object v4, p1, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstSym:[B

    aget-byte v4, v4, v2

    add-int/2addr v4, v1

    aget-byte v3, v3, v4

    goto :goto_0

    .line 1918
    :cond_2
    const/16 v4, 0x10

    .line 1899
    if-lt v2, v4, :cond_0

    .line 1920
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v4

    const-string v5, "Bad Huffman code in DCT stream"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private readHuffmanTables()Z
    .locals 9

    .prologue
    .line 2201
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v7

    add-int/lit8 v4, v7, -0x2

    .line 2202
    .local v4, "length":I
    :goto_0
    if-gtz v4, :cond_0

    .line 2239
    const/4 v7, 0x1

    :goto_1
    return v7

    .line 2203
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    .line 2204
    .local v3, "index":I
    add-int/lit8 v4, v4, -0x1

    .line 2205
    and-int/lit8 v7, v3, 0xf

    const/4 v8, 0x4

    if-lt v7, v8, :cond_1

    .line 2206
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v7

    const-string v8, "Bad DCT Huffman table"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2207
    const/4 v7, 0x0

    goto :goto_1

    .line 2209
    :cond_1
    and-int/lit8 v7, v3, 0x10

    if-eqz v7, :cond_3

    .line 2210
    and-int/lit8 v3, v3, 0xf

    .line 2211
    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numACHuffTables:I

    if-lt v3, v7, :cond_2

    .line 2212
    add-int/lit8 v7, v3, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numACHuffTables:I

    .line 2214
    :cond_2
    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    aget-object v6, v7, v3

    .line 2222
    .local v6, "tbl":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    :goto_2
    const/4 v5, 0x0

    .line 2223
    .local v5, "sym":I
    const/4 v1, 0x0

    .line 2224
    .local v1, "code":S
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_3
    const/16 v7, 0x10

    if-le v2, v7, :cond_5

    .line 2233
    add-int/lit8 v4, v4, -0x10

    .line 2234
    const/4 v2, 0x0

    :goto_4
    if-lt v2, v5, :cond_6

    .line 2237
    sub-int/2addr v4, v5

    goto :goto_0

    .line 2216
    .end local v1    # "code":S
    .end local v2    # "i":I
    .end local v5    # "sym":I
    .end local v6    # "tbl":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    :cond_3
    and-int/lit8 v3, v3, 0xf

    .line 2217
    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numDCHuffTables:I

    if-lt v3, v7, :cond_4

    .line 2218
    add-int/lit8 v7, v3, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/DCTStream;->numDCHuffTables:I

    .line 2220
    :cond_4
    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    aget-object v6, v7, v3

    .restart local v6    # "tbl":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    goto :goto_2

    .line 2225
    .restart local v1    # "code":S
    .restart local v2    # "i":I
    .restart local v5    # "sym":I
    :cond_5
    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2226
    .local v0, "c":I
    iget-object v7, v6, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstSym:[B

    int-to-byte v8, v5

    aput-byte v8, v7, v2

    .line 2227
    iget-object v7, v6, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstCode:[S

    aput-short v1, v7, v2

    .line 2228
    iget-object v7, v6, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->numCodes:[S

    int-to-short v8, v0

    aput-short v8, v7, v2

    .line 2229
    iget-object v7, v6, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->diffCode:[S

    add-int v8, v1, v0

    int-to-short v8, v8

    aput-short v8, v7, v2

    .line 2230
    add-int/2addr v5, v0

    .line 2231
    add-int v7, v1, v0

    shl-int/lit8 v7, v7, 0x1

    int-to-short v1, v7

    .line 2224
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 2235
    .end local v0    # "c":I
    :cond_6
    iget-object v7, v6, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->sym:[B

    iget-object v8, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v7, v2

    .line 2234
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

.method private readJFIFMarker()Z
    .locals 10

    .prologue
    const/16 v9, 0x46

    const/4 v8, -0x1

    const/4 v7, 0x5

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 2262
    new-array v0, v7, [B

    .line 2265
    .local v0, "buf":[B
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v3

    .line 2266
    .local v3, "length":I
    add-int/lit8 v3, v3, -0x2

    .line 2267
    if-lt v3, v7, :cond_0

    .line 2268
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v7, :cond_1

    .line 2275
    add-int/lit8 v3, v3, -0x5

    .line 2276
    aget-byte v6, v0, v4

    const/16 v7, 0x4a

    if-ne v6, v7, :cond_0

    aget-byte v6, v0, v5

    if-ne v6, v9, :cond_0

    const/4 v6, 0x2

    aget-byte v6, v0, v6

    const/16 v7, 0x49

    if-ne v6, v7, :cond_0

    .line 2277
    const/4 v6, 0x3

    aget-byte v6, v0, v6

    if-ne v6, v9, :cond_0

    const/4 v6, 0x4

    aget-byte v6, v0, v6

    if-nez v6, :cond_0

    .line 2278
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->gotJFIFMarker:Z

    .line 2281
    .end local v2    # "i":I
    :cond_0
    :goto_1
    if-gtz v3, :cond_3

    move v4, v5

    .line 2288
    :goto_2
    return v4

    .line 2269
    .restart local v2    # "i":I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    if-ne v1, v8, :cond_2

    .line 2270
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT APP0 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2

    .line 2273
    :cond_2
    int-to-byte v6, v1

    aput-byte v6, v0, v2

    .line 2268
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2282
    .end local v1    # "c":I
    .end local v2    # "i":I
    :cond_3
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    if-ne v6, v8, :cond_4

    .line 2283
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT APP0 marker"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2

    .line 2286
    :cond_4
    add-int/lit8 v3, v3, -0x1

    goto :goto_1
.end method

.method private readMCURow(ZI)Z
    .locals 25
    .param p1, "bInverted"    # Z
    .param p2, "downsampleFactor"    # I

    .prologue
    .line 484
    const/16 v4, 0x40

    new-array v8, v4, [I

    .line 485
    .local v8, "data1":[I
    const/16 v4, 0x40

    new-array v10, v4, [I

    .line 490
    .local v10, "data2":[I
    const/16 v23, 0x0

    .local v23, "x1":I
    :goto_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    move/from16 v0, v23

    if-lt v0, v4, :cond_0

    .line 535
    const/4 v4, 0x1

    :goto_1
    return v4

    .line 493
    :cond_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    if-lez v4, :cond_3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    if-nez v4, :cond_3

    .line 494
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarker()I

    move-result v17

    .line 495
    .local v17, "c":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    move/from16 v0, v17

    if-eq v0, v4, :cond_1

    .line 496
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v4

    .line 497
    const-string v5, "Bad DCT data: incorrect restart marker"

    .line 496
    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 498
    const/4 v4, 0x0

    goto :goto_1

    .line 500
    :cond_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    const/16 v5, 0xd8

    if-ne v4, v5, :cond_2

    .line 501
    const/16 v4, 0xd0

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    .line 503
    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->restart()V

    .line 507
    .end local v17    # "c":I
    :cond_3
    const/16 v18, 0x0

    .local v18, "cc":I
    :goto_2
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v0, v18

    if-lt v0, v4, :cond_4

    .line 530
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    .line 533
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/DCTStream;->convertDataUnit(IZI)V

    .line 490
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    add-int v23, v23, v4

    goto :goto_0

    .line 508
    :cond_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v11, v4, v18

    .line 509
    .local v11, "rowBuf_cc":[[I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v18

    iget v0, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    move/from16 v19, v0

    .line 510
    .local v19, "h":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v18

    iget v0, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    move/from16 v21, v0

    .line 511
    .local v21, "v":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    div-int v20, v4, v19

    .line 512
    .local v20, "horiz":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    div-int v22, v4, v21

    .line 513
    .local v22, "vert":I
    div-int/lit8 v12, v20, 0x8

    .line 514
    .local v12, "hSub":I
    div-int/lit8 v13, v22, 0x8

    .line 515
    .local v13, "vSub":I
    const/4 v15, 0x0

    .local v15, "y2":I
    :goto_3
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v15, v4, :cond_5

    .line 507
    add-int/lit8 v18, v18, 0x1

    goto :goto_2

    .line 516
    :cond_5
    const/16 v24, 0x0

    .local v24, "x2":I
    :goto_4
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v0, v24

    if-lt v0, v4, :cond_6

    .line 515
    add-int v15, v15, v22

    goto :goto_3

    .line 518
    :cond_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    aget v5, v5, v18

    aget-object v5, v4, v5

    .line 519
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v6, v6, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    aget v6, v6, v18

    aget-object v6, v4, v6

    .line 520
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v7, v4, v18

    const/4 v9, 0x1

    move-object/from16 v4, p0

    .line 517
    invoke-direct/range {v4 .. v9}, Lcom/cerience/reader/pdf/DCTStream;->readDataUnit(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[II)Z

    move-result v4

    .line 520
    if-nez v4, :cond_7

    .line 521
    const/4 v4, 0x0

    goto/16 :goto_1

    .line 523
    :cond_7
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v18

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->quantTable:I

    aget-object v4, v4, v5

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v4, v8, v10, v1}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnit([S[I[II)V

    .line 525
    add-int v14, v23, v24

    move-object/from16 v9, p0

    move/from16 v16, p2

    invoke-direct/range {v9 .. v16}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnit([I[[IIIIII)V

    .line 516
    add-int v24, v24, v20

    goto :goto_4
.end method

.method private readMCURowFast(ZI)Z
    .locals 27
    .param p1, "bInverted"    # Z
    .param p2, "downsampleFactor"    # I

    .prologue
    .line 540
    const/16 v4, 0x40

    new-array v8, v4, [I

    .line 541
    .local v8, "data1":[I
    const/16 v4, 0x40

    new-array v10, v4, [I

    .line 547
    .local v10, "data2":[I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    if-nez v4, :cond_0

    .line 548
    const/16 v4, 0x1000

    new-array v4, v4, [B

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->bitBuf:[B

    .line 549
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->bitBufIndex:I

    .line 550
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->bitBufMaxIndex:I

    .line 551
    const/4 v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    .line 554
    :cond_0
    const/16 v18, 0x0

    .local v18, "cc":I
    :goto_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v0, v18

    if-lt v0, v4, :cond_1

    .line 561
    const/16 v25, 0x0

    .local v25, "x1":I
    :goto_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    move/from16 v0, v25

    if-lt v0, v4, :cond_2

    .line 604
    const/4 v4, 0x1

    :goto_2
    return v4

    .line 555
    .end local v25    # "x1":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v9, v9, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    aget v9, v9, v18

    aget-object v22, v4, v9

    .line 556
    .local v22, "table":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/DCTStream;->loadLookupTable(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V

    .line 557
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v9, v9, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    aget v9, v9, v18

    aget-object v22, v4, v9

    .line 558
    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/DCTStream;->loadLookupTable(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V

    .line 554
    add-int/lit8 v18, v18, 0x1

    goto :goto_0

    .line 564
    .end local v22    # "table":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .restart local v25    # "x1":I
    :cond_2
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    if-lez v4, :cond_5

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    if-nez v4, :cond_5

    .line 565
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarkerFast()I

    move-result v17

    .line 566
    .local v17, "c":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    move/from16 v0, v17

    if-eq v0, v4, :cond_3

    .line 567
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v4

    const-string v9, "Bad DCT data: incorrect restart marker"

    invoke-static {v4, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 568
    const/4 v4, 0x0

    goto :goto_2

    .line 570
    :cond_3
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    const/16 v9, 0xd8

    if-ne v4, v9, :cond_4

    .line 571
    const/16 v4, 0xd0

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    .line 573
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->restart()V

    .line 577
    .end local v17    # "c":I
    :cond_5
    const/16 v18, 0x0

    :goto_3
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    move/from16 v0, v18

    if-lt v0, v4, :cond_6

    .line 599
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    .line 602
    move-object/from16 v0, p0

    move/from16 v1, v25

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/DCTStream;->convertDataUnit(IZI)V

    .line 561
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    add-int v25, v25, v4

    goto/16 :goto_1

    .line 578
    :cond_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v11, v4, v18

    .line 579
    .local v11, "rowBuf_cc":[[I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v9, v9, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    aget v9, v9, v18

    aget-object v5, v4, v9

    .line 580
    .local v5, "dcTable":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v9, v9, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    aget v9, v9, v18

    aget-object v6, v4, v9

    .line 581
    .local v6, "acTable":Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v7, v4, v18

    .line 582
    .local v7, "compInfo_cc":Lcom/cerience/reader/pdf/DCTStream$CompInfo;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    iget v9, v7, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->quantTable:I

    aget-object v21, v4, v9

    .line 583
    .local v21, "quantTable":[S
    iget v0, v7, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    move/from16 v19, v0

    .line 584
    .local v19, "h":I
    iget v0, v7, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    move/from16 v23, v0

    .line 585
    .local v23, "v":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    div-int v20, v4, v19

    .line 586
    .local v20, "horiz":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    div-int v24, v4, v23

    .line 587
    .local v24, "vert":I
    div-int/lit8 v12, v20, 0x8

    .line 588
    .local v12, "hSub":I
    div-int/lit8 v13, v24, 0x8

    .line 589
    .local v13, "vSub":I
    const/4 v15, 0x0

    .local v15, "y2":I
    :goto_4
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v15, v4, :cond_7

    .line 577
    add-int/lit8 v18, v18, 0x1

    goto :goto_3

    .line 590
    :cond_7
    const/16 v26, 0x0

    .local v26, "x2":I
    :goto_5
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move/from16 v0, v26

    if-lt v0, v4, :cond_8

    .line 589
    add-int v15, v15, v24

    goto :goto_4

    :cond_8
    move-object/from16 v4, p0

    move/from16 v9, p2

    .line 591
    invoke-direct/range {v4 .. v9}, Lcom/cerience/reader/pdf/DCTStream;->readDataUnitFast(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[II)Z

    move-result v4

    if-nez v4, :cond_9

    .line 592
    const/4 v4, 0x0

    goto/16 :goto_2

    .line 594
    :cond_9
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move/from16 v2, p2

    invoke-direct {v0, v1, v8, v10, v2}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnit([S[I[II)V

    .line 595
    add-int v14, v25, v26

    move-object/from16 v9, p0

    move/from16 v16, p2

    invoke-direct/range {v9 .. v16}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnit([I[[IIIIII)V

    .line 590
    add-int v26, v26, v20

    goto :goto_5
.end method

.method private readMarker()I
    .locals 3

    .prologue
    const/16 v2, 0xff

    .line 2361
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2362
    .local v0, "c":I
    if-eq v0, v2, :cond_1

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2364
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2365
    if-eq v0, v2, :cond_1

    .line 2366
    if-eqz v0, :cond_0

    .line 2367
    return v0
.end method

.method private readMarkerFast()I
    .locals 4

    .prologue
    const/16 v3, 0xff

    const/4 v2, -0x1

    .line 2376
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 2379
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    if-eq v1, v2, :cond_0

    .line 2380
    iget v0, p0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    .line 2381
    .local v0, "c":I
    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->savedMarker:I

    .line 2392
    :goto_0
    return v0

    .line 2385
    .end local v0    # "c":I
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->getNextBitBufByte()I

    move-result v0

    .line 2386
    .restart local v0    # "c":I
    if-eq v0, v3, :cond_1

    if-ne v0, v2, :cond_0

    .line 2388
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->getNextBitBufByte()I

    move-result v0

    .line 2389
    if-eq v0, v3, :cond_1

    .line 2390
    if-eqz v0, :cond_0

    goto :goto_0
.end method

.method private readProgressiveDataUnit(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[I)Z
    .locals 14
    .param p1, "dcHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p2, "acHuffTable"    # Lcom/cerience/reader/pdf/DCTStream$HuffTable;
    .param p3, "comp"    # Lcom/cerience/reader/pdf/DCTStream$CompInfo;
    .param p4, "data"    # [I

    .prologue
    .line 893
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v4, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->firstCoeff:I

    .line 894
    .local v4, "i":I
    if-nez v4, :cond_3

    .line 895
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->ah:I

    if-nez v10, :cond_4

    .line 896
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSym(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v9

    .local v9, "size":I
    const/16 v10, 0x270f

    if-ne v9, v10, :cond_0

    .line 897
    const/4 v10, 0x0

    .line 1009
    .end local v9    # "size":I
    :goto_0
    return v10

    .line 899
    .restart local v9    # "size":I
    :cond_0
    if-lez v9, :cond_1

    .line 900
    invoke-direct {p0, v9}, Lcom/cerience/reader/pdf/DCTStream;->readAmp(I)I

    move-result v1

    .local v1, "amp":I
    const/16 v10, 0x270f

    if-ne v1, v10, :cond_2

    .line 901
    const/4 v10, 0x0

    goto :goto_0

    .line 904
    .end local v1    # "amp":I
    :cond_1
    const/4 v1, 0x0

    .line 906
    .restart local v1    # "amp":I
    :cond_2
    const/4 v10, 0x0

    aget v11, p4, v10

    move-object/from16 v0, p3

    iget v12, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    add-int/2addr v12, v1

    move-object/from16 v0, p3

    iput v12, v0, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    iget-object v13, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v13, v13, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int/2addr v12, v13

    add-int/2addr v11, v12

    aput v11, p4, v10

    .line 913
    .end local v1    # "amp":I
    .end local v9    # "size":I
    :goto_1
    add-int/lit8 v4, v4, 0x1

    .line 915
    :cond_3
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->lastCoeff:I

    if-nez v10, :cond_6

    .line 916
    const/4 v10, 0x1

    goto :goto_0

    .line 908
    :cond_4
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .local v2, "bit":I
    const/16 v10, 0x270f

    if-ne v2, v10, :cond_5

    .line 909
    const/4 v10, 0x0

    goto :goto_0

    .line 911
    :cond_5
    const/4 v10, 0x0

    aget v11, p4, v10

    iget-object v12, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v12, v12, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int v12, v2, v12

    add-int/2addr v11, v12

    aput v11, p4, v10

    goto :goto_1

    .line 920
    .end local v2    # "bit":I
    :cond_6
    iget v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    if-lez v10, :cond_c

    .line 921
    :goto_2
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->lastCoeff:I

    if-le v4, v10, :cond_7

    .line 932
    iget v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    add-int/lit8 v10, v10, -0x1

    iput v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    .line 933
    const/4 v10, 0x1

    goto :goto_0

    .line 922
    :cond_7
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v6, v10, v4

    .line 923
    .local v6, "j":I
    aget v10, p4, v6

    if-eqz v10, :cond_9

    .line 924
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .restart local v2    # "bit":I
    const/4 v10, -0x1

    if-ne v2, v10, :cond_8

    .line 925
    const/4 v10, 0x0

    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto :goto_0

    .line 927
    .end local v4    # "i":I
    .restart local v5    # "i":I
    :cond_8
    if-eqz v2, :cond_9

    .line 928
    aget v10, p4, v6

    const/4 v11, 0x1

    iget-object v12, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v12, v12, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int/2addr v11, v12

    add-int/2addr v10, v11

    aput v10, p4, v6

    .end local v2    # "bit":I
    :cond_9
    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto :goto_2

    .line 938
    .end local v6    # "j":I
    :cond_a
    move-object/from16 v0, p2

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/DCTStream;->readHuffSym(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)I

    move-result v3

    .local v3, "c":I
    const/16 v10, 0x270f

    if-ne v3, v10, :cond_b

    .line 939
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 943
    :cond_b
    const/16 v10, 0xf0

    if-ne v3, v10, :cond_11

    .line 944
    const/4 v7, 0x0

    .local v7, "k":I
    move v5, v4

    .line 945
    .end local v4    # "i":I
    .restart local v5    # "i":I
    :goto_3
    const/16 v10, 0x10

    if-lt v7, v10, :cond_d

    move v4, v5

    .line 937
    .end local v3    # "c":I
    .end local v5    # "i":I
    .end local v7    # "k":I
    .restart local v4    # "i":I
    :cond_c
    :goto_4
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->lastCoeff:I

    if-le v4, v10, :cond_a

    .line 1009
    :goto_5
    const/4 v10, 0x1

    goto/16 :goto_0

    .line 946
    .end local v4    # "i":I
    .restart local v3    # "c":I
    .restart local v5    # "i":I
    .restart local v7    # "k":I
    :cond_d
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    aget v6, v10, v5

    .line 947
    .restart local v6    # "j":I
    aget v10, p4, v6

    if-nez v10, :cond_e

    .line 948
    add-int/lit8 v7, v7, 0x1

    move v5, v4

    .line 949
    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_3

    .line 950
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_e
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .restart local v2    # "bit":I
    const/4 v10, -0x1

    if-ne v2, v10, :cond_f

    .line 951
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 953
    :cond_f
    if-eqz v2, :cond_10

    .line 954
    aget v10, p4, v6

    const/4 v11, 0x1

    iget-object v12, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v12, v12, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int/2addr v11, v12

    add-int/2addr v10, v11

    aput v10, p4, v6

    :cond_10
    move v5, v4

    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_3

    .line 960
    .end local v2    # "bit":I
    .end local v5    # "i":I
    .end local v6    # "j":I
    .end local v7    # "k":I
    .restart local v4    # "i":I
    :cond_11
    and-int/lit8 v10, v3, 0xf

    if-nez v10, :cond_17

    .line 961
    shr-int/lit8 v6, v3, 0x4

    .line 962
    .restart local v6    # "j":I
    const/4 v10, 0x0

    iput v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    .line 963
    const/4 v7, 0x0

    .restart local v7    # "k":I
    :goto_6
    if-lt v7, v6, :cond_12

    .line 969
    iget v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    const/4 v11, 0x1

    shl-int/2addr v11, v6

    add-int/2addr v10, v11

    iput v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    .line 970
    :goto_7
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->lastCoeff:I

    if-le v4, v10, :cond_14

    .line 981
    iget v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    add-int/lit8 v10, v10, -0x1

    iput v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    goto :goto_5

    .line 964
    :cond_12
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .restart local v2    # "bit":I
    const/4 v10, -0x1

    if-ne v2, v10, :cond_13

    .line 965
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 967
    :cond_13
    iget v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    shl-int/lit8 v10, v10, 0x1

    or-int/2addr v10, v2

    iput v10, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    .line 963
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 971
    .end local v2    # "bit":I
    :cond_14
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aget v6, v10, v4

    .line 972
    aget v10, p4, v6

    if-eqz v10, :cond_16

    .line 973
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .restart local v2    # "bit":I
    const/4 v10, -0x1

    if-ne v2, v10, :cond_15

    .line 974
    const/4 v10, 0x0

    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto/16 :goto_0

    .line 976
    .end local v4    # "i":I
    .restart local v5    # "i":I
    :cond_15
    if-eqz v2, :cond_16

    .line 977
    aget v10, p4, v6

    const/4 v11, 0x1

    iget-object v12, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v12, v12, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int/2addr v11, v12

    add-int/2addr v10, v11

    aput v10, p4, v6

    .end local v2    # "bit":I
    :cond_16
    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto :goto_7

    .line 986
    .end local v6    # "j":I
    .end local v7    # "k":I
    :cond_17
    shr-int/lit8 v10, v3, 0x4

    and-int/lit8 v8, v10, 0xf

    .line 987
    .local v8, "run":I
    and-int/lit8 v9, v3, 0xf

    .line 988
    .restart local v9    # "size":I
    invoke-direct {p0, v9}, Lcom/cerience/reader/pdf/DCTStream;->readAmp(I)I

    move-result v1

    .restart local v1    # "amp":I
    const/16 v10, 0x270f

    if-ne v1, v10, :cond_18

    .line 989
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 991
    :cond_18
    const/4 v7, 0x0

    .line 993
    .restart local v7    # "k":I
    :cond_19
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aget v6, v10, v4

    .restart local v6    # "j":I
    move v4, v5

    .line 994
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :goto_8
    aget v10, p4, v6

    if-nez v10, :cond_1a

    .line 1003
    add-int/lit8 v7, v7, 0x1

    .line 992
    if-le v7, v8, :cond_19

    .line 1005
    iget-object v10, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v10, v10, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int v10, v1, v10

    aput v10, p4, v6

    goto/16 :goto_4

    .line 995
    :cond_1a
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readBit()I

    move-result v2

    .restart local v2    # "bit":I
    const/4 v10, -0x1

    if-ne v2, v10, :cond_1b

    .line 996
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 998
    :cond_1b
    if-eqz v2, :cond_1c

    .line 999
    aget v10, p4, v6

    const/4 v11, 0x1

    iget-object v12, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v12, v12, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    shl-int/2addr v11, v12

    add-int/2addr v10, v11

    aput v10, p4, v6

    .line 1001
    :cond_1c
    sget-object v10, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aget v6, v10, v4

    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto :goto_8
.end method

.method private readProgressiveSOF()Z
    .locals 8

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 2074
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v2

    .line 2075
    .local v2, "length":I
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    .line 2076
    .local v3, "prec":I
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v6

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    .line 2077
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v6

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    .line 2078
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 2079
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lez v6, :cond_0

    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    const/4 v7, 0x4

    if-le v6, v7, :cond_1

    .line 2080
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad number of components in DCT stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2081
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 2096
    :goto_0
    return v4

    .line 2084
    :cond_1
    const/16 v6, 0x8

    if-eq v3, v6, :cond_2

    .line 2085
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bad DCT precision "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2088
    :cond_2
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v1, v4, :cond_3

    .line 2095
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    move v4, v5

    .line 2096
    goto :goto_0

    .line 2089
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v1

    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    iput v6, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    .line 2090
    iget-object v4, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2091
    .local v0, "c":I
    iget-object v4, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v1

    ushr-int/lit8 v6, v0, 0x4

    and-int/lit8 v6, v6, 0xf

    iput v6, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 2092
    iget-object v4, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v1

    and-int/lit8 v6, v0, 0xf

    iput v6, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    .line 2093
    iget-object v4, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v4, v1

    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    iput v6, v4, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->quantTable:I

    .line 2088
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private readQuantTables()Z
    .locals 8

    .prologue
    const/4 v4, 0x1

    .line 2161
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    add-int/lit8 v2, v5, -0x2

    .line 2162
    .local v2, "length":I
    :goto_0
    if-gtz v2, :cond_0

    .line 2186
    :goto_1
    return v4

    .line 2163
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .line 2164
    .local v1, "index":I
    shr-int/lit8 v5, v1, 0x4

    and-int/lit8 v3, v5, 0xf

    .line 2165
    .local v3, "prec":I
    and-int/lit8 v1, v1, 0xf

    .line 2166
    if-gt v3, v4, :cond_1

    const/4 v5, 0x4

    if-lt v1, v5, :cond_2

    .line 2167
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v4

    const-string v5, "Bad DCT quantization table"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2168
    const/4 v4, 0x0

    goto :goto_1

    .line 2170
    :cond_2
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numQuantTables:I

    if-ne v1, v5, :cond_3

    .line 2171
    add-int/lit8 v5, v1, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numQuantTables:I

    .line 2173
    :cond_3
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    const/16 v5, 0x40

    if-lt v0, v5, :cond_4

    .line 2180
    if-eqz v3, :cond_6

    .line 2181
    add-int/lit16 v2, v2, -0x81

    .line 2182
    goto :goto_0

    .line 2174
    :cond_4
    if-eqz v3, :cond_5

    .line 2175
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    aget-object v5, v5, v1

    sget-object v6, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    aget v6, v6, v0

    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v5, v6

    .line 2173
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 2177
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->quantTables:[[S

    aget-object v5, v5, v1

    sget-object v6, Lcom/cerience/reader/pdf/DCTStream;->dctZigZag:[I

    aget v6, v6, v0

    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v5, v6

    goto :goto_3

    .line 2183
    :cond_6
    add-int/lit8 v2, v2, -0x41

    goto :goto_0
.end method

.method private readRestartInterval()Z
    .locals 3

    .prologue
    .line 2248
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v0

    .line 2249
    .local v0, "length":I
    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 2250
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v1

    const-string v2, "Bad DCT restart interval"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2251
    const/4 v1, 0x0

    .line 2254
    :goto_0
    return v1

    .line 2253
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    .line 2254
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private readScan()V
    .locals 24

    .prologue
    .line 611
    const/16 v1, 0x40

    new-array v5, v1, [I

    .line 616
    .local v5, "data":[I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 617
    const/4 v8, 0x0

    .local v8, "cc":I
    :goto_0
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v8, v1, :cond_2

    .line 622
    :cond_0
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v8

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    div-int v9, v1, v2

    .line 623
    .local v9, "dx1":I
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v8

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    div-int v10, v1, v2

    .line 629
    .end local v8    # "cc":I
    .local v10, "dy1":I
    :goto_1
    const/16 v21, 0x0

    .local v21, "y1":I
    :goto_2
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    move/from16 v0, v21

    if-lt v0, v1, :cond_4

    .line 701
    :cond_1
    :goto_3
    return-void

    .line 618
    .end local v9    # "dx1":I
    .end local v10    # "dy1":I
    .end local v21    # "y1":I
    .restart local v8    # "cc":I
    :cond_2
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v1, v1, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->comp:[Z

    aget-boolean v1, v1, v8

    if-nez v1, :cond_0

    .line 617
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 625
    .end local v8    # "cc":I
    :cond_3
    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 626
    .restart local v9    # "dx1":I
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .restart local v10    # "dy1":I
    goto :goto_1

    .line 630
    .restart local v21    # "y1":I
    :cond_4
    const/16 v18, 0x0

    .local v18, "x1":I
    :goto_4
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    move/from16 v0, v18

    if-lt v0, v1, :cond_5

    .line 629
    add-int v21, v21, v10

    goto :goto_2

    .line 633
    :cond_5
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    if-lez v1, :cond_8

    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    if-nez v1, :cond_8

    .line 634
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarker()I

    move-result v7

    .line 635
    .local v7, "c":I
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    if-eq v7, v1, :cond_6

    .line 636
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v1

    .line 637
    const-string v2, "Bad DCT data: incorrect restart marker"

    .line 636
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3

    .line 640
    :cond_6
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    const/16 v2, 0xd8

    if-ne v1, v2, :cond_7

    .line 641
    const/16 v1, 0xd0

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    .line 643
    :cond_7
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/DCTStream;->restart()V

    .line 647
    .end local v7    # "c":I
    :cond_8
    const/4 v8, 0x0

    .restart local v8    # "cc":I
    :goto_5
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v8, v1, :cond_9

    .line 698
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    add-int/lit8 v1, v1, -0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    .line 630
    add-int v18, v18, v9

    goto :goto_4

    .line 648
    :cond_9
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v1, v1, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->comp:[Z

    aget-boolean v1, v1, v8

    if-nez v1, :cond_b

    .line 647
    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 652
    :cond_b
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v1, v1, v8

    iget v11, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 653
    .local v11, "h":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v1, v1, v8

    iget v15, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    .line 654
    .local v15, "v":I
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    div-int v12, v1, v11

    .line 655
    .local v12, "horiz":I
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    div-int v17, v1, v15

    .line 656
    .local v17, "vert":I
    div-int/lit8 v16, v17, 0x8

    .line 657
    .local v16, "vSub":I
    const/16 v22, 0x0

    .local v22, "y2":I
    :goto_6
    move/from16 v0, v22

    if-ge v0, v10, :cond_a

    .line 658
    const/16 v19, 0x0

    .local v19, "x2":I
    :goto_7
    move/from16 v0, v19

    if-lt v0, v9, :cond_c

    .line 657
    add-int v22, v22, v17

    goto :goto_6

    .line 661
    :cond_c
    const/4 v13, 0x0

    .line 662
    .local v13, "i":I
    const/16 v23, 0x0

    .local v23, "y3":I
    :goto_8
    const/16 v1, 0x8

    move/from16 v0, v23

    if-lt v0, v1, :cond_e

    .line 671
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-eqz v1, :cond_10

    .line 673
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v2, v2, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    aget v2, v2, v8

    aget-object v1, v1, v2

    .line 674
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v3, v3, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    aget v3, v3, v8

    aget-object v2, v2, v3

    .line 675
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v3, v3, v8

    .line 672
    move-object/from16 v0, p0

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/cerience/reader/pdf/DCTStream;->readProgressiveDataUnit(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[I)Z

    move-result v1

    .line 675
    if-eqz v1, :cond_1

    .line 688
    :cond_d
    const/4 v13, 0x0

    .line 689
    const/16 v23, 0x0

    :goto_9
    const/16 v1, 0x8

    move/from16 v0, v23

    if-lt v0, v1, :cond_11

    .line 658
    add-int v19, v19, v12

    goto :goto_7

    .line 663
    :cond_e
    const/16 v20, 0x0

    .local v20, "x3":I
    move v14, v13

    .end local v13    # "i":I
    .local v14, "i":I
    :goto_a
    const/16 v1, 0x8

    move/from16 v0, v20

    if-lt v0, v1, :cond_f

    .line 662
    add-int/lit8 v23, v23, 0x1

    move v13, v14

    .end local v14    # "i":I
    .restart local v13    # "i":I
    goto :goto_8

    .line 664
    .end local v13    # "i":I
    .restart local v14    # "i":I
    :cond_f
    add-int/lit8 v13, v14, 0x1

    .end local v14    # "i":I
    .restart local v13    # "i":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    aget-object v1, v1, v8

    add-int v2, v21, v22

    .line 665
    mul-int v3, v23, v16

    add-int/2addr v2, v3

    .line 666
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    mul-int/2addr v2, v3

    add-int v3, v18, v19

    add-int v3, v3, v20

    add-int/2addr v2, v3

    aget v1, v1, v2

    .line 664
    aput v1, v5, v14

    .line 663
    add-int/lit8 v20, v20, 0x1

    move v14, v13

    .end local v13    # "i":I
    .restart local v14    # "i":I
    goto :goto_a

    .line 680
    .end local v14    # "i":I
    .end local v20    # "x3":I
    .restart local v13    # "i":I
    :cond_10
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->dcHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v2, v2, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    aget v2, v2, v8

    aget-object v2, v1, v2

    .line 681
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->acHuffTables:[Lcom/cerience/reader/pdf/DCTStream$HuffTable;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v3, v3, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    aget v3, v3, v8

    aget-object v3, v1, v3

    .line 682
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v4, v1, v8

    const/4 v6, 0x1

    move-object/from16 v1, p0

    .line 679
    invoke-direct/range {v1 .. v6}, Lcom/cerience/reader/pdf/DCTStream;->readDataUnit(Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$HuffTable;Lcom/cerience/reader/pdf/DCTStream$CompInfo;[II)Z

    move-result v1

    .line 682
    if-nez v1, :cond_d

    goto/16 :goto_3

    .line 690
    :cond_11
    const/16 v20, 0x0

    .restart local v20    # "x3":I
    move v14, v13

    .end local v13    # "i":I
    .restart local v14    # "i":I
    :goto_b
    const/16 v1, 0x8

    move/from16 v0, v20

    if-lt v0, v1, :cond_12

    .line 689
    add-int/lit8 v23, v23, 0x1

    move v13, v14

    .end local v14    # "i":I
    .restart local v13    # "i":I
    goto :goto_9

    .line 691
    .end local v13    # "i":I
    .restart local v14    # "i":I
    :cond_12
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    aget-object v1, v1, v8

    add-int v2, v21, v22

    mul-int v3, v23, v16

    add-int/2addr v2, v3

    .line 692
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    mul-int/2addr v2, v3

    add-int v3, v18, v19

    add-int v3, v3, v20

    add-int/2addr v2, v3

    add-int/lit8 v13, v14, 0x1

    .end local v14    # "i":I
    .restart local v13    # "i":I
    aget v3, v5, v14

    .line 691
    aput v3, v1, v2

    .line 690
    add-int/lit8 v20, v20, 0x1

    move v14, v13

    .end local v13    # "i":I
    .restart local v14    # "i":I
    goto :goto_b
.end method

.method private readScanInfo()Z
    .locals 9

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 2107
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->read16()I

    move-result v5

    add-int/lit8 v4, v5, -0x2

    .line 2108
    .local v4, "length":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v8, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v8

    iput v8, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    .line 2109
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    if-lez v5, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    const/4 v8, 0x4

    if-le v5, v8, :cond_1

    .line 2110
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad number of components in DCT stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2111
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iput v7, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    .line 2152
    :goto_0
    return v7

    .line 2114
    :cond_1
    add-int/lit8 v4, v4, -0x1

    .line 2115
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x3

    if-eq v4, v5, :cond_2

    .line 2116
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    const-string v6, "Bad DCT scan info block"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 2119
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    iget v8, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v5, v8, :cond_3

    move v5, v6

    :goto_1
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    .line 2120
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_2
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v3, v5, :cond_4

    .line 2123
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->numComps:I

    if-lt v1, v5, :cond_5

    .line 2147
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v7

    iput v7, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->firstCoeff:I

    .line 2148
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v7, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v7

    iput v7, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->lastCoeff:I

    .line 2149
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2150
    .local v0, "c":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    ushr-int/lit8 v7, v0, 0x4

    and-int/lit8 v7, v7, 0xf

    iput v7, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->ah:I

    .line 2151
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    and-int/lit8 v7, v0, 0xf

    iput v7, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->al:I

    move v7, v6

    .line 2152
    goto :goto_0

    .end local v0    # "c":I
    .end local v1    # "i":I
    .end local v3    # "j":I
    :cond_3
    move v5, v7

    .line 2119
    goto :goto_1

    .line 2121
    .restart local v3    # "j":I
    :cond_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->comp:[Z

    aput-boolean v7, v5, v3

    .line 2120
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2124
    .restart local v1    # "i":I
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .line 2128
    .local v2, "id":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v1

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    if-ne v2, v5, :cond_7

    .line 2129
    move v3, v1

    .line 2142
    :cond_6
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->comp:[Z

    aput-boolean v6, v5, v3

    .line 2143
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 2144
    .restart local v0    # "c":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    ushr-int/lit8 v8, v0, 0x4

    and-int/lit8 v8, v8, 0xf

    aput v8, v5, v3

    .line 2145
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->scanInfo:Lcom/cerience/reader/pdf/DCTStream$ScanInfo;

    iget-object v5, v5, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    and-int/lit8 v8, v0, 0xf

    aput v8, v5, v3

    .line 2123
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2131
    .end local v0    # "c":I
    :cond_7
    const/4 v3, 0x0

    :goto_4
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v3, v5, :cond_9

    .line 2136
    :cond_8
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v3, v5, :cond_6

    .line 2137
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v5

    .line 2138
    const-string v6, "Bad DCT component ID in scan info block"

    .line 2137
    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 2132
    :cond_9
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v5, v5, v3

    iget v5, v5, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    if-eq v2, v5, :cond_8

    .line 2131
    add-int/lit8 v3, v3, 0x1

    goto :goto_4
.end method

.method private readTrailer()Z
    .locals 3

    .prologue
    .line 2331
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarker()I

    move-result v0

    .line 2332
    .local v0, "c":I
    const/16 v1, 0xd9

    if-eq v0, v1, :cond_0

    .line 2333
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v1

    const-string v2, "Bad DCT trailer"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2334
    const/4 v1, 0x0

    .line 2336
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private readTrailerFast()Z
    .locals 3

    .prologue
    .line 2345
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readMarkerFast()I

    move-result v0

    .line 2346
    .local v0, "c":I
    const/16 v1, 0xd9

    if-eq v0, v1, :cond_0

    .line 2347
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v1

    const-string v2, "Bad DCT trailer"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 2348
    const/4 v1, 0x0

    .line 2350
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private restart()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 472
    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 473
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->restartCtr:I

    .line 474
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v0, v1, :cond_0

    .line 477
    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->eobRun:I

    .line 478
    return-void

    .line 475
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v1, v1, v0

    iput v2, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->prevDC:I

    .line 474
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private skipBits(I)I
    .locals 7
    .param p1, "size"    # I

    .prologue
    const/16 v6, 0xff

    const/4 v3, 0x0

    const/4 v4, -0x1

    .line 1853
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    if-lt v5, p1, :cond_0

    .line 1854
    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int/2addr v4, p1

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    .line 1880
    :goto_0
    return v3

    .line 1857
    :cond_0
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    sub-int v2, p1, v5

    .line 1859
    .local v2, "remaining":I
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v4, :cond_2

    move v3, v4

    .line 1860
    goto :goto_0

    .line 1862
    :cond_2
    if-ne v0, v6, :cond_4

    .line 1864
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .line 1865
    .local v1, "c2":I
    if-eq v1, v6, :cond_3

    .line 1866
    if-eqz v1, :cond_4

    .line 1867
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DCTStream;->getPos()I

    move-result v3

    .line 1868
    const-string v5, "Bad DCT data: missing 00 after ff"

    .line 1867
    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v3, v4

    .line 1869
    goto :goto_0

    .line 1872
    .end local v1    # "c2":I
    :cond_4
    const/16 v5, 0x8

    if-gt v2, v5, :cond_5

    .line 1873
    iput v0, p0, Lcom/cerience/reader/pdf/DCTStream;->bitShifter:I

    .line 1874
    rsub-int/lit8 v4, v2, 0x8

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numBitsInShifter:I

    goto :goto_0

    .line 1877
    :cond_5
    add-int/lit8 v2, v2, -0x8

    .line 1858
    if-gtz v2, :cond_1

    goto :goto_0
.end method

.method private transferDataUnit([I[[IIIIII)V
    .locals 1
    .param p1, "data"    # [I
    .param p2, "rowBuf"    # [[I
    .param p3, "hSub"    # I
    .param p4, "vSub"    # I
    .param p5, "xOffsetA"    # I
    .param p6, "yOffsetA"    # I
    .param p7, "downsampleFactor"    # I

    .prologue
    .line 1440
    const/4 v0, 0x1

    if-ne p7, v0, :cond_1

    .line 1441
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnitDown1([I[[IIIII)V

    .line 1449
    :cond_0
    :goto_0
    return-void

    .line 1442
    :cond_1
    const/4 v0, 0x2

    if-ne p7, v0, :cond_2

    .line 1443
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnitDown2([I[[IIIII)V

    goto :goto_0

    .line 1444
    :cond_2
    const/4 v0, 0x4

    if-ne p7, v0, :cond_3

    .line 1445
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnitDown4([I[[IIIII)V

    goto :goto_0

    .line 1446
    :cond_3
    const/16 v0, 0x8

    if-ne p7, v0, :cond_0

    .line 1447
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/pdf/DCTStream;->transferDataUnitDown8([I[[IIIII)V

    goto :goto_0
.end method

.method private transferDataUnitDown1([I[[IIIII)V
    .locals 17
    .param p1, "data"    # [I
    .param p2, "rowBuf"    # [[I
    .param p3, "hSub"    # I
    .param p4, "vSub"    # I
    .param p5, "xOffsetA"    # I
    .param p6, "yOffsetA"    # I

    .prologue
    .line 1456
    const/4 v15, 0x1

    move/from16 v0, p3

    if-ne v0, v15, :cond_2

    const/4 v15, 0x1

    move/from16 v0, p4

    if-ne v0, v15, :cond_2

    .line 1457
    const/4 v2, 0x0

    .line 1458
    .local v2, "i":I
    const/4 v11, 0x0

    .local v11, "y3":I
    move v3, v2

    .end local v2    # "i":I
    .local v3, "i":I
    :goto_0
    const/16 v15, 0x8

    if-lt v11, v15, :cond_1

    move v2, v3

    .line 1504
    .end local v3    # "i":I
    .restart local v2    # "i":I
    :cond_0
    return-void

    .line 1459
    .end local v2    # "i":I
    .restart local v3    # "i":I
    :cond_1
    add-int v15, p6, v11

    aget-object v6, p2, v15

    .line 1460
    .local v6, "rowBufPtr":[I
    move/from16 v4, p5

    .line 1461
    .local v4, "offset":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "offset":I
    .local v5, "offset":I
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v15, p1, v3

    aput v15, v6, v4

    .line 1462
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "offset":I
    .restart local v4    # "offset":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v15, p1, v2

    aput v15, v6, v5

    .line 1463
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "offset":I
    .restart local v5    # "offset":I
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v15, p1, v3

    aput v15, v6, v4

    .line 1464
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "offset":I
    .restart local v4    # "offset":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v15, p1, v2

    aput v15, v6, v5

    .line 1465
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "offset":I
    .restart local v5    # "offset":I
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v15, p1, v3

    aput v15, v6, v4

    .line 1466
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "offset":I
    .restart local v4    # "offset":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v15, p1, v2

    aput v15, v6, v5

    .line 1467
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "offset":I
    .restart local v5    # "offset":I
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v15, p1, v3

    aput v15, v6, v4

    .line 1468
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "offset":I
    .restart local v4    # "offset":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v15, p1, v2

    aput v15, v6, v5

    .line 1458
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 1471
    .end local v3    # "i":I
    .end local v4    # "offset":I
    .end local v6    # "rowBufPtr":[I
    .end local v11    # "y3":I
    :cond_2
    const/4 v2, 0x0

    .line 1472
    .restart local v2    # "i":I
    const/4 v15, 0x2

    move/from16 v0, p4

    if-ne v0, v15, :cond_4

    const/4 v15, 0x2

    move/from16 v0, p3

    if-ne v0, v15, :cond_4

    .line 1474
    const/4 v11, 0x0

    .restart local v11    # "y3":I
    const/4 v12, 0x0

    .local v12, "y4":I
    :goto_1
    const/16 v15, 0x8

    if-ge v11, v15, :cond_0

    .line 1475
    const/4 v7, 0x0

    .local v7, "x3":I
    const/4 v8, 0x0

    .local v8, "x4":I
    :goto_2
    const/16 v15, 0x8

    if-lt v7, v15, :cond_3

    .line 1474
    add-int/lit8 v11, v11, 0x1

    add-int v12, v12, p4

    goto :goto_1

    .line 1476
    :cond_3
    add-int v14, p6, v12

    .line 1477
    .local v14, "yOffset":I
    add-int v10, p5, v8

    .line 1478
    .local v10, "xOffset":I
    aget v1, p1, v2

    .line 1479
    .local v1, "datai":I
    aget-object v15, p2, v14

    aput v1, v15, v10

    .line 1480
    aget-object v15, p2, v14

    add-int/lit8 v16, v10, 0x1

    aput v1, v15, v16

    .line 1481
    add-int/lit8 v14, v14, 0x1

    .line 1482
    aget-object v15, p2, v14

    aput v1, v15, v10

    .line 1483
    aget-object v15, p2, v14

    add-int/lit8 v16, v10, 0x1

    aput v1, v15, v16

    .line 1484
    add-int/lit8 v2, v2, 0x1

    .line 1475
    add-int/lit8 v7, v7, 0x1

    add-int v8, v8, p3

    goto :goto_2

    .line 1489
    .end local v1    # "datai":I
    .end local v7    # "x3":I
    .end local v8    # "x4":I
    .end local v10    # "xOffset":I
    .end local v11    # "y3":I
    .end local v12    # "y4":I
    .end local v14    # "yOffset":I
    :cond_4
    const/4 v11, 0x0

    .restart local v11    # "y3":I
    const/4 v12, 0x0

    .restart local v12    # "y4":I
    :goto_3
    const/16 v15, 0x8

    if-ge v11, v15, :cond_0

    .line 1490
    const/4 v7, 0x0

    .restart local v7    # "x3":I
    const/4 v8, 0x0

    .restart local v8    # "x4":I
    :goto_4
    const/16 v15, 0x8

    if-lt v7, v15, :cond_5

    .line 1489
    add-int/lit8 v11, v11, 0x1

    add-int v12, v12, p4

    goto :goto_3

    .line 1491
    :cond_5
    add-int v14, p6, v12

    .line 1492
    .restart local v14    # "yOffset":I
    add-int v10, p5, v8

    .line 1493
    .restart local v10    # "xOffset":I
    aget v1, p1, v2

    .line 1494
    .restart local v1    # "datai":I
    const/4 v13, 0x0

    .local v13, "y5":I
    :goto_5
    move/from16 v0, p4

    if-lt v13, v0, :cond_6

    .line 1499
    add-int/lit8 v2, v2, 0x1

    .line 1490
    add-int/lit8 v7, v7, 0x1

    add-int v8, v8, p3

    goto :goto_4

    .line 1495
    :cond_6
    const/4 v9, 0x0

    .local v9, "x5":I
    :goto_6
    move/from16 v0, p3

    if-lt v9, v0, :cond_7

    .line 1494
    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 1496
    :cond_7
    add-int v15, v14, v13

    aget-object v15, p2, v15

    add-int v16, v10, v9

    aput v1, v15, v16

    .line 1495
    add-int/lit8 v9, v9, 0x1

    goto :goto_6
.end method

.method private transferDataUnitDown2([I[[IIIII)V
    .locals 15
    .param p1, "data"    # [I
    .param p2, "rowBuf"    # [[I
    .param p3, "hSub"    # I
    .param p4, "vSub"    # I
    .param p5, "xOffsetA"    # I
    .param p6, "yOffsetA"    # I

    .prologue
    .line 1511
    const/4 v13, 0x1

    move/from16 v0, p3

    if-ne v0, v13, :cond_2

    const/4 v13, 0x1

    move/from16 v0, p4

    if-ne v0, v13, :cond_2

    .line 1512
    const/4 v2, 0x0

    .line 1513
    .local v2, "i":I
    const/4 v9, 0x0

    .local v9, "y3":I
    :goto_0
    const/16 v13, 0x8

    if-lt v9, v13, :cond_1

    .line 1554
    .end local v2    # "i":I
    :cond_0
    return-void

    .line 1514
    .restart local v2    # "i":I
    :cond_1
    add-int v13, p6, v9

    aget-object v4, p2, v13

    .line 1515
    .local v4, "rowBufPtr":[I
    move/from16 v3, p5

    .line 1516
    .local v3, "offset":I
    aget v13, p1, v2

    aput v13, v4, v3

    .line 1517
    add-int/lit8 v13, v3, 0x2

    add-int/lit8 v14, v2, 0x2

    aget v14, p1, v14

    aput v14, v4, v13

    .line 1518
    add-int/lit8 v13, v3, 0x4

    add-int/lit8 v14, v2, 0x4

    aget v14, p1, v14

    aput v14, v4, v13

    .line 1519
    add-int/lit8 v13, v3, 0x6

    add-int/lit8 v14, v2, 0x6

    aget v14, p1, v14

    aput v14, v4, v13

    .line 1520
    add-int/lit8 v2, v2, 0x10

    .line 1513
    add-int/lit8 v9, v9, 0x2

    goto :goto_0

    .line 1523
    .end local v2    # "i":I
    .end local v3    # "offset":I
    .end local v4    # "rowBufPtr":[I
    .end local v9    # "y3":I
    :cond_2
    const/4 v13, 0x2

    move/from16 v0, p4

    if-ne v0, v13, :cond_4

    const/4 v13, 0x2

    move/from16 v0, p3

    if-ne v0, v13, :cond_4

    .line 1525
    const/4 v9, 0x0

    .restart local v9    # "y3":I
    const/4 v10, 0x0

    .local v10, "y4":I
    :goto_1
    const/16 v13, 0x8

    if-ge v9, v13, :cond_0

    .line 1526
    const/4 v5, 0x0

    .local v5, "x3":I
    const/4 v6, 0x0

    .local v6, "x4":I
    :goto_2
    const/16 v13, 0x8

    if-lt v5, v13, :cond_3

    .line 1525
    add-int/lit8 v9, v9, 0x2

    mul-int/lit8 v13, p4, 0x2

    add-int/2addr v10, v13

    goto :goto_1

    .line 1527
    :cond_3
    add-int v12, p6, v10

    .line 1528
    .local v12, "yOffset":I
    add-int v8, p5, v6

    .line 1529
    .local v8, "xOffset":I
    mul-int/lit8 v13, v9, 0x8

    add-int/2addr v13, v5

    aget v1, p1, v13

    .line 1530
    .local v1, "datai":I
    aget-object v13, p2, v12

    aput v1, v13, v8

    .line 1531
    aget-object v13, p2, v12

    add-int/lit8 v14, v8, 0x2

    aput v1, v13, v14

    .line 1532
    add-int/lit8 v12, v12, 0x2

    .line 1533
    aget-object v13, p2, v12

    aput v1, v13, v8

    .line 1534
    aget-object v13, p2, v12

    add-int/lit8 v14, v8, 0x2

    aput v1, v13, v14

    .line 1526
    add-int/lit8 v5, v5, 0x2

    mul-int/lit8 v13, p3, 0x2

    add-int/2addr v6, v13

    goto :goto_2

    .line 1539
    .end local v1    # "datai":I
    .end local v5    # "x3":I
    .end local v6    # "x4":I
    .end local v8    # "xOffset":I
    .end local v9    # "y3":I
    .end local v10    # "y4":I
    .end local v12    # "yOffset":I
    :cond_4
    const/4 v2, 0x0

    .line 1540
    .restart local v2    # "i":I
    const/4 v9, 0x0

    .restart local v9    # "y3":I
    const/4 v10, 0x0

    .restart local v10    # "y4":I
    :goto_3
    const/16 v13, 0x8

    if-ge v9, v13, :cond_0

    .line 1541
    const/4 v5, 0x0

    .restart local v5    # "x3":I
    const/4 v6, 0x0

    .restart local v6    # "x4":I
    :goto_4
    const/16 v13, 0x8

    if-lt v5, v13, :cond_5

    .line 1540
    add-int/lit8 v9, v9, 0x2

    mul-int/lit8 v13, p4, 0x2

    add-int/2addr v10, v13

    goto :goto_3

    .line 1542
    :cond_5
    add-int v12, p6, v10

    .line 1543
    .restart local v12    # "yOffset":I
    add-int v8, p5, v6

    .line 1544
    .restart local v8    # "xOffset":I
    mul-int/lit8 v13, v9, 0x8

    add-int/2addr v13, v5

    aget v1, p1, v13

    .line 1545
    .restart local v1    # "datai":I
    const/4 v11, 0x0

    .local v11, "y5":I
    :goto_5
    move/from16 v0, p4

    if-lt v11, v0, :cond_6

    .line 1541
    add-int/lit8 v5, v5, 0x2

    mul-int/lit8 v13, p3, 0x2

    add-int/2addr v6, v13

    goto :goto_4

    .line 1546
    :cond_6
    const/4 v7, 0x0

    .local v7, "x5":I
    :goto_6
    move/from16 v0, p3

    if-lt v7, v0, :cond_7

    .line 1545
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 1547
    :cond_7
    mul-int/lit8 v13, v11, 0x2

    add-int/2addr v13, v12

    aget-object v13, p2, v13

    mul-int/lit8 v14, v7, 0x2

    add-int/2addr v14, v8

    aput v1, v13, v14

    .line 1546
    add-int/lit8 v7, v7, 0x1

    goto :goto_6
.end method

.method private transferDataUnitDown4([I[[IIIII)V
    .locals 14
    .param p1, "data"    # [I
    .param p2, "rowBuf"    # [[I
    .param p3, "hSub"    # I
    .param p4, "vSub"    # I
    .param p5, "xOffsetA"    # I
    .param p6, "yOffsetA"    # I

    .prologue
    .line 1561
    const/4 v12, 0x1

    move/from16 v0, p3

    if-ne v0, v12, :cond_1

    const/4 v12, 0x1

    move/from16 v0, p4

    if-ne v0, v12, :cond_1

    .line 1562
    move/from16 v2, p5

    .line 1563
    .local v2, "offset":I
    aget-object v3, p2, p6

    .line 1564
    .local v3, "rowBufPtr":[I
    const/4 v12, 0x0

    aget v12, p1, v12

    aput v12, v3, v2

    .line 1565
    add-int/lit8 v12, v2, 0x4

    const/4 v13, 0x4

    aget v13, p1, v13

    aput v13, v3, v12

    .line 1566
    add-int/lit8 v12, p6, 0x4

    aget-object v3, p2, v12

    .line 1567
    const/16 v12, 0x20

    aget v12, p1, v12

    aput v12, v3, v2

    .line 1568
    add-int/lit8 v12, v2, 0x4

    const/16 v13, 0x24

    aget v13, p1, v13

    aput v13, v3, v12

    .line 1584
    .end local v2    # "offset":I
    .end local v3    # "rowBufPtr":[I
    :cond_0
    return-void

    .line 1571
    :cond_1
    const/4 v8, 0x0

    .local v8, "y3":I
    const/4 v9, 0x0

    .local v9, "y4":I
    :goto_0
    const/16 v12, 0x8

    if-ge v8, v12, :cond_0

    .line 1572
    const/4 v4, 0x0

    .local v4, "x3":I
    const/4 v5, 0x0

    .local v5, "x4":I
    :goto_1
    const/16 v12, 0x8

    if-lt v4, v12, :cond_2

    .line 1571
    add-int/lit8 v8, v8, 0x4

    mul-int/lit8 v12, p4, 0x4

    add-int/2addr v9, v12

    goto :goto_0

    .line 1573
    :cond_2
    add-int v11, p6, v9

    .line 1574
    .local v11, "yOffset":I
    add-int v7, p5, v5

    .line 1575
    .local v7, "xOffset":I
    mul-int/lit8 v12, v8, 0x8

    add-int/2addr v12, v4

    aget v1, p1, v12

    .line 1576
    .local v1, "datai":I
    const/4 v10, 0x0

    .local v10, "y5":I
    :goto_2
    move/from16 v0, p4

    if-lt v10, v0, :cond_3

    .line 1572
    add-int/lit8 v4, v4, 0x4

    mul-int/lit8 v12, p3, 0x4

    add-int/2addr v5, v12

    goto :goto_1

    .line 1577
    :cond_3
    const/4 v6, 0x0

    .local v6, "x5":I
    :goto_3
    move/from16 v0, p3

    if-lt v6, v0, :cond_4

    .line 1576
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1578
    :cond_4
    mul-int/lit8 v12, v10, 0x4

    add-int/2addr v12, v11

    aget-object v12, p2, v12

    mul-int/lit8 v13, v6, 0x4

    add-int/2addr v13, v7

    aput v1, v12, v13

    .line 1577
    add-int/lit8 v6, v6, 0x1

    goto :goto_3
.end method

.method private transferDataUnitDown8([I[[IIIII)V
    .locals 7
    .param p1, "data"    # [I
    .param p2, "rowBuf"    # [[I
    .param p3, "hSub"    # I
    .param p4, "vSub"    # I
    .param p5, "xOffsetA"    # I
    .param p6, "yOffsetA"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 1591
    if-ne p3, v5, :cond_1

    if-ne p4, v5, :cond_1

    .line 1592
    aget-object v5, p2, p6

    aget v6, p1, v6

    aput v6, v5, p5

    .line 1605
    :cond_0
    return-void

    .line 1594
    :cond_1
    aget v0, p1, v6

    .line 1595
    .local v0, "data_0":I
    move v4, p6

    .line 1596
    .local v4, "yOffset":I
    const/4 v3, 0x0

    .local v3, "y5":I
    :goto_0
    if-ge v3, p4, :cond_0

    .line 1597
    move v2, p5

    .line 1598
    .local v2, "xOffset":I
    const/4 v1, 0x0

    .local v1, "x5":I
    :goto_1
    if-lt v1, p3, :cond_2

    .line 1602
    add-int/lit8 v4, v4, 0x8

    .line 1596
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1599
    :cond_2
    aget-object v5, p2, v4

    aput v0, v5, v2

    .line 1600
    add-int/lit8 v2, v2, 0x8

    .line 1598
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private transformDataUnit([S[I[II)V
    .locals 1
    .param p1, "quantTable"    # [S
    .param p2, "dataIn"    # [I
    .param p3, "dataOut"    # [I
    .param p4, "downsampleFactor"    # I

    .prologue
    .line 1136
    const/4 v0, 0x1

    if-ne p4, v0, :cond_1

    .line 1137
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnitDown1([S[I[I)V

    .line 1145
    :cond_0
    :goto_0
    return-void

    .line 1138
    :cond_1
    const/4 v0, 0x2

    if-ne p4, v0, :cond_2

    .line 1139
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnitDown2([S[I[I)V

    goto :goto_0

    .line 1140
    :cond_2
    const/4 v0, 0x4

    if-ne p4, v0, :cond_3

    .line 1141
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnitDown4([S[I[I)V

    goto :goto_0

    .line 1142
    :cond_3
    const/16 v0, 0x8

    if-ne p4, v0, :cond_0

    .line 1143
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/pdf/DCTStream;->transformDataUnitDown8([S[I[I)V

    goto :goto_0
.end method

.method private transformDataUnitDown1([S[I[I)V
    .locals 15
    .param p1, "quantTable"    # [S
    .param p2, "dataIn"    # [I
    .param p3, "dataOut"    # [I

    .prologue
    .line 1161
    sget-object v2, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1163
    .local v2, "dctClipPtr":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/16 v13, 0x40

    if-lt v3, v13, :cond_0

    .line 1237
    const/4 v3, 0x0

    :goto_1
    const/16 v13, 0x8

    if-lt v3, v13, :cond_2

    .line 1315
    return-void

    .line 1168
    :cond_0
    add-int/lit8 v13, v3, 0x1

    aget v13, p2, v13

    if-nez v13, :cond_1

    add-int/lit8 v13, v3, 0x2

    aget v13, p2, v13

    if-nez v13, :cond_1

    add-int/lit8 v13, v3, 0x3

    aget v13, p2, v13

    if-nez v13, :cond_1

    .line 1173
    aget v13, p2, v3

    mul-int/lit16 v13, v13, 0x16a1

    aget-short v14, p1, v3

    mul-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x200

    shr-int/lit8 v4, v13, 0xa

    .line 1174
    .local v4, "t":I
    aput v4, p2, v3

    .line 1175
    add-int/lit8 v13, v3, 0x1

    aput v4, p2, v13

    .line 1176
    add-int/lit8 v13, v3, 0x2

    aput v4, p2, v13

    .line 1177
    add-int/lit8 v13, v3, 0x3

    aput v4, p2, v13

    .line 1178
    add-int/lit8 v13, v3, 0x4

    aput v4, p2, v13

    .line 1179
    add-int/lit8 v13, v3, 0x5

    aput v4, p2, v13

    .line 1180
    add-int/lit8 v13, v3, 0x6

    aput v4, p2, v13

    .line 1181
    add-int/lit8 v13, v3, 0x7

    aput v4, p2, v13

    .line 1163
    :goto_2
    add-int/lit8 v3, v3, 0x8

    goto :goto_0

    .line 1186
    .end local v4    # "t":I
    :cond_1
    aget v13, p2, v3

    mul-int/lit16 v13, v13, 0x16a1

    aget-short v14, p1, v3

    mul-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v5, v13, 0x8

    .line 1187
    .local v5, "v0":I
    add-int/lit8 v13, v3, 0x4

    aget v13, p2, v13

    mul-int/lit16 v13, v13, 0x16a1

    add-int/lit8 v14, v3, 0x4

    aget-short v14, p1, v14

    mul-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v6, v13, 0x8

    .line 1188
    .local v6, "v1":I
    add-int/lit8 v13, v3, 0x2

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x2

    aget-short v14, p1, v14

    mul-int v7, v13, v14

    .line 1189
    .local v7, "v2":I
    add-int/lit8 v13, v3, 0x6

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x6

    aget-short v14, p1, v14

    mul-int v8, v13, v14

    .line 1190
    .local v8, "v3":I
    add-int/lit8 v13, v3, 0x1

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x1

    aget-short v14, p1, v14

    mul-int v0, v13, v14

    .line 1191
    .local v0, "d1":I
    add-int/lit8 v13, v3, 0x7

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x7

    aget-short v14, p1, v14

    mul-int v1, v13, v14

    .line 1192
    .local v1, "d7":I
    sub-int v13, v0, v1

    mul-int/lit16 v13, v13, 0xb50

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v9, v13, 0x8

    .line 1193
    .local v9, "v4":I
    add-int v13, v0, v1

    mul-int/lit16 v13, v13, 0xb50

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v12, v13, 0x8

    .line 1194
    .local v12, "v7":I
    add-int/lit8 v13, v3, 0x3

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x3

    aget-short v14, p1, v14

    mul-int/2addr v13, v14

    shl-int/lit8 v10, v13, 0x4

    .line 1195
    .local v10, "v5":I
    add-int/lit8 v13, v3, 0x5

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x5

    aget-short v14, p1, v14

    mul-int/2addr v13, v14

    shl-int/lit8 v11, v13, 0x4

    .line 1198
    .local v11, "v6":I
    sub-int v13, v5, v6

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1199
    .restart local v4    # "t":I
    add-int v13, v5, v6

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v5, v13, 0x1

    .line 1200
    move v6, v4

    .line 1201
    mul-int/lit16 v13, v7, 0xec8

    mul-int/lit16 v14, v8, 0x61f

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v4, v13, 0x8

    .line 1202
    mul-int/lit16 v13, v7, 0x61f

    mul-int/lit16 v14, v8, 0xec8

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v7, v13, 0x8

    .line 1203
    move v8, v4

    .line 1204
    sub-int v13, v9, v11

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1205
    add-int v13, v9, v11

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v9, v13, 0x1

    .line 1206
    move v11, v4

    .line 1207
    add-int v13, v12, v10

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1208
    sub-int v13, v12, v10

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v10, v13, 0x1

    .line 1209
    move v12, v4

    .line 1212
    sub-int v13, v5, v8

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1213
    add-int v13, v5, v8

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v5, v13, 0x1

    .line 1214
    move v8, v4

    .line 1215
    sub-int v13, v6, v7

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1216
    add-int v13, v6, v7

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v6, v13, 0x1

    .line 1217
    move v7, v4

    .line 1218
    mul-int/lit16 v13, v9, 0x8e4

    mul-int/lit16 v14, v12, 0xd4e

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v4, v13, 0xc

    .line 1219
    mul-int/lit16 v13, v9, 0xd4e

    mul-int/lit16 v14, v12, 0x8e4

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v9, v13, 0xc

    .line 1220
    move v12, v4

    .line 1221
    mul-int/lit16 v13, v10, 0x31f

    mul-int/lit16 v14, v11, 0xfb1

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v4, v13, 0xc

    .line 1222
    mul-int/lit16 v13, v10, 0xfb1

    mul-int/lit16 v14, v11, 0x31f

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v10, v13, 0xc

    .line 1223
    move v11, v4

    .line 1226
    add-int v13, v5, v12

    aput v13, p2, v3

    .line 1227
    add-int/lit8 v13, v3, 0x7

    sub-int v14, v5, v12

    aput v14, p2, v13

    .line 1228
    add-int/lit8 v13, v3, 0x1

    add-int v14, v6, v11

    aput v14, p2, v13

    .line 1229
    add-int/lit8 v13, v3, 0x6

    sub-int v14, v6, v11

    aput v14, p2, v13

    .line 1230
    add-int/lit8 v13, v3, 0x2

    add-int v14, v7, v10

    aput v14, p2, v13

    .line 1231
    add-int/lit8 v13, v3, 0x5

    sub-int v14, v7, v10

    aput v14, p2, v13

    .line 1232
    add-int/lit8 v13, v3, 0x3

    add-int v14, v8, v9

    aput v14, p2, v13

    .line 1233
    add-int/lit8 v13, v3, 0x4

    sub-int v14, v8, v9

    aput v14, p2, v13

    goto/16 :goto_2

    .line 1240
    .end local v0    # "d1":I
    .end local v1    # "d7":I
    .end local v4    # "t":I
    .end local v5    # "v0":I
    .end local v6    # "v1":I
    .end local v7    # "v2":I
    .end local v8    # "v3":I
    .end local v9    # "v4":I
    .end local v10    # "v5":I
    .end local v11    # "v6":I
    .end local v12    # "v7":I
    :cond_2
    add-int/lit8 v13, v3, 0x8

    aget v13, p2, v13

    if-nez v13, :cond_3

    add-int/lit8 v13, v3, 0x10

    aget v13, p2, v13

    if-nez v13, :cond_3

    .line 1241
    add-int/lit8 v13, v3, 0x18

    aget v13, p2, v13

    if-nez v13, :cond_3

    add-int/lit8 v13, v3, 0x20

    aget v13, p2, v13

    if-nez v13, :cond_3

    .line 1242
    add-int/lit8 v13, v3, 0x28

    aget v13, p2, v13

    if-nez v13, :cond_3

    add-int/lit8 v13, v3, 0x30

    aget v13, p2, v13

    if-nez v13, :cond_3

    .line 1243
    add-int/lit8 v13, v3, 0x38

    aget v13, p2, v13

    if-nez v13, :cond_3

    .line 1244
    aget v13, p2, v3

    mul-int/lit16 v13, v13, 0x16a1

    add-int/lit16 v13, v13, 0x2000

    shr-int/lit8 v4, v13, 0xe

    .line 1245
    .restart local v4    # "t":I
    add-int/lit8 v13, v4, 0x8

    shr-int/lit8 v13, v13, 0x4

    add-int/lit16 v13, v13, 0x180

    aget v4, v2, v13

    .line 1249
    aput v4, p3, v3

    .line 1250
    add-int/lit8 v13, v3, 0x8

    aput v4, p3, v13

    .line 1251
    add-int/lit8 v13, v3, 0x10

    aput v4, p3, v13

    .line 1252
    add-int/lit8 v13, v3, 0x18

    aput v4, p3, v13

    .line 1253
    add-int/lit8 v13, v3, 0x20

    aput v4, p3, v13

    .line 1254
    add-int/lit8 v13, v3, 0x28

    aput v4, p3, v13

    .line 1255
    add-int/lit8 v13, v3, 0x30

    aput v4, p3, v13

    .line 1256
    add-int/lit8 v13, v3, 0x38

    aput v4, p3, v13

    .line 1237
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 1261
    .end local v4    # "t":I
    :cond_3
    aget v13, p2, v3

    mul-int/lit16 v13, v13, 0x16a1

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v5, v13, 0xc

    .line 1262
    .restart local v5    # "v0":I
    add-int/lit8 v13, v3, 0x20

    aget v13, p2, v13

    mul-int/lit16 v13, v13, 0x16a1

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v6, v13, 0xc

    .line 1263
    .restart local v6    # "v1":I
    add-int/lit8 v13, v3, 0x10

    aget v7, p2, v13

    .line 1264
    .restart local v7    # "v2":I
    add-int/lit8 v13, v3, 0x30

    aget v8, p2, v13

    .line 1265
    .restart local v8    # "v3":I
    add-int/lit8 v13, v3, 0x8

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x38

    aget v14, p2, v14

    sub-int/2addr v13, v14

    mul-int/lit16 v13, v13, 0xb50

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v9, v13, 0xc

    .line 1266
    .restart local v9    # "v4":I
    add-int/lit8 v13, v3, 0x8

    aget v13, p2, v13

    add-int/lit8 v14, v3, 0x38

    aget v14, p2, v14

    add-int/2addr v13, v14

    mul-int/lit16 v13, v13, 0xb50

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v12, v13, 0xc

    .line 1267
    .restart local v12    # "v7":I
    add-int/lit8 v13, v3, 0x18

    aget v10, p2, v13

    .line 1268
    .restart local v10    # "v5":I
    add-int/lit8 v13, v3, 0x28

    aget v11, p2, v13

    .line 1271
    .restart local v11    # "v6":I
    sub-int v13, v5, v6

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1272
    .restart local v4    # "t":I
    add-int v13, v5, v6

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v5, v13, 0x1

    .line 1273
    move v6, v4

    .line 1274
    mul-int/lit16 v13, v7, 0xec8

    mul-int/lit16 v14, v8, 0x61f

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v4, v13, 0xc

    .line 1275
    mul-int/lit16 v13, v7, 0x61f

    mul-int/lit16 v14, v8, 0xec8

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v7, v13, 0xc

    .line 1276
    move v8, v4

    .line 1277
    sub-int v13, v9, v11

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1278
    add-int v13, v9, v11

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v9, v13, 0x1

    .line 1279
    move v11, v4

    .line 1280
    add-int v13, v12, v10

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1281
    sub-int v13, v12, v10

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v10, v13, 0x1

    .line 1282
    move v12, v4

    .line 1285
    sub-int v13, v5, v8

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1286
    add-int v13, v5, v8

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v5, v13, 0x1

    .line 1287
    move v8, v4

    .line 1288
    sub-int v13, v6, v7

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v4, v13, 0x1

    .line 1289
    add-int v13, v6, v7

    add-int/lit8 v13, v13, 0x1

    shr-int/lit8 v6, v13, 0x1

    .line 1290
    move v7, v4

    .line 1291
    mul-int/lit16 v13, v9, 0x8e4

    mul-int/lit16 v14, v12, 0xd4e

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v4, v13, 0xc

    .line 1292
    mul-int/lit16 v13, v9, 0xd4e

    mul-int/lit16 v14, v12, 0x8e4

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v9, v13, 0xc

    .line 1293
    move v12, v4

    .line 1294
    mul-int/lit16 v13, v10, 0x31f

    mul-int/lit16 v14, v11, 0xfb1

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v4, v13, 0xc

    .line 1295
    mul-int/lit16 v13, v10, 0xfb1

    mul-int/lit16 v14, v11, 0x31f

    sub-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x800

    shr-int/lit8 v10, v13, 0xc

    .line 1296
    move v11, v4

    .line 1299
    add-int v13, v5, v12

    add-int/lit8 v13, v13, 0x8

    shr-int/lit8 v13, v13, 0x4

    add-int/lit16 v13, v13, 0x180

    aget v13, v2, v13

    aput v13, p3, v3

    .line 1300
    add-int/lit8 v13, v3, 0x38

    .line 1301
    sub-int v14, v5, v12

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1300
    aput v14, p3, v13

    .line 1302
    add-int/lit8 v13, v3, 0x8

    .line 1303
    add-int v14, v6, v11

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1302
    aput v14, p3, v13

    .line 1304
    add-int/lit8 v13, v3, 0x30

    .line 1305
    sub-int v14, v6, v11

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1304
    aput v14, p3, v13

    .line 1306
    add-int/lit8 v13, v3, 0x10

    .line 1307
    add-int v14, v7, v10

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1306
    aput v14, p3, v13

    .line 1308
    add-int/lit8 v13, v3, 0x28

    .line 1309
    sub-int v14, v7, v10

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1308
    aput v14, p3, v13

    .line 1310
    add-int/lit8 v13, v3, 0x18

    .line 1311
    add-int v14, v8, v9

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1310
    aput v14, p3, v13

    .line 1312
    add-int/lit8 v13, v3, 0x20

    .line 1313
    sub-int v14, v8, v9

    add-int/lit8 v14, v14, 0x8

    shr-int/lit8 v14, v14, 0x4

    add-int/lit16 v14, v14, 0x180

    aget v14, v2, v14

    .line 1312
    aput v14, p3, v13

    goto/16 :goto_3
.end method

.method private transformDataUnitDown2([S[I[I)V
    .locals 12
    .param p1, "quantTable"    # [S
    .param p2, "dataIn"    # [I
    .param p3, "dataOut"    # [I

    .prologue
    .line 1324
    sget-object v0, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1326
    .local v0, "dctClipPtr":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v10, 0x4

    if-lt v1, v10, :cond_0

    .line 1358
    const/4 v1, 0x0

    :goto_1
    const/16 v10, 0x20

    if-lt v1, v10, :cond_1

    .line 1384
    return-void

    .line 1329
    :cond_0
    aget v10, p2, v1

    aget-short v11, p1, v1

    mul-int v3, v10, v11

    .line 1330
    .local v3, "tmp0":I
    add-int/lit8 v10, v1, 0x10

    aget v10, p2, v10

    add-int/lit8 v11, v1, 0x10

    aget-short v11, p1, v11

    mul-int v6, v10, v11

    .line 1332
    .local v6, "tmp2":I
    add-int v10, v3, v6

    shl-int/lit8 v4, v10, 0x2

    .line 1333
    .local v4, "tmp10":I
    sub-int v10, v3, v6

    shl-int/lit8 v5, v10, 0x2

    .line 1338
    .local v5, "tmp12":I
    add-int/lit8 v10, v1, 0x8

    aget v10, p2, v10

    add-int/lit8 v11, v1, 0x8

    aget-short v11, p1, v11

    mul-int v8, v10, v11

    .line 1339
    .local v8, "z2":I
    add-int/lit8 v10, v1, 0x18

    aget v10, p2, v10

    add-int/lit8 v11, v1, 0x18

    aget-short v11, p1, v11

    mul-int v9, v10, v11

    .line 1341
    .local v9, "z3":I
    add-int v10, v8, v9

    mul-int/lit16 v7, v10, 0x1151

    .line 1343
    .local v7, "z1":I
    add-int/lit16 v7, v7, 0x800

    .line 1344
    mul-int/lit16 v10, v8, 0x187e

    add-int/2addr v10, v7

    shr-int/lit8 v3, v10, 0xb

    .line 1345
    mul-int/lit16 v10, v9, 0x3b21

    sub-int v10, v7, v10

    shr-int/lit8 v6, v10, 0xb

    .line 1350
    add-int v10, v4, v3

    aput v10, p2, v1

    .line 1351
    add-int/lit8 v10, v1, 0x18

    sub-int v11, v4, v3

    aput v11, p2, v10

    .line 1352
    add-int/lit8 v10, v1, 0x8

    add-int v11, v5, v6

    aput v11, p2, v10

    .line 1353
    add-int/lit8 v10, v1, 0x10

    sub-int v11, v5, v6

    aput v11, p2, v10

    .line 1326
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1361
    .end local v3    # "tmp0":I
    .end local v4    # "tmp10":I
    .end local v5    # "tmp12":I
    .end local v6    # "tmp2":I
    .end local v7    # "z1":I
    .end local v8    # "z2":I
    .end local v9    # "z3":I
    :cond_1
    aget v10, p2, v1

    add-int/lit8 v3, v10, 0x20

    .line 1362
    .restart local v3    # "tmp0":I
    add-int/lit8 v10, v1, 0x2

    aget v6, p2, v10

    .line 1364
    .restart local v6    # "tmp2":I
    add-int v10, v3, v6

    shl-int/lit8 v4, v10, 0xd

    .line 1365
    .restart local v4    # "tmp10":I
    sub-int v10, v3, v6

    shl-int/lit8 v5, v10, 0xd

    .line 1369
    .restart local v5    # "tmp12":I
    add-int/lit8 v10, v1, 0x1

    aget v8, p2, v10

    .line 1370
    .restart local v8    # "z2":I
    add-int/lit8 v10, v1, 0x3

    aget v9, p2, v10

    .line 1372
    .restart local v9    # "z3":I
    add-int v10, v8, v9

    mul-int/lit16 v7, v10, 0x1151

    .line 1373
    .restart local v7    # "z1":I
    mul-int/lit16 v10, v8, 0x187e

    add-int v3, v7, v10

    .line 1374
    mul-int/lit16 v10, v9, 0x3b21

    sub-int v6, v7, v10

    .line 1377
    mul-int/lit8 v2, v1, 0x2

    .line 1378
    .local v2, "offset":I
    add-int v10, v4, v3

    shr-int/lit8 v10, v10, 0x12

    add-int/lit16 v10, v10, 0x180

    aget v10, v0, v10

    aput v10, p3, v2

    .line 1379
    add-int/lit8 v10, v2, 0x6

    sub-int v11, v4, v3

    shr-int/lit8 v11, v11, 0x12

    add-int/lit16 v11, v11, 0x180

    aget v11, v0, v11

    aput v11, p3, v10

    .line 1380
    add-int/lit8 v10, v2, 0x2

    add-int v11, v5, v6

    shr-int/lit8 v11, v11, 0x12

    add-int/lit16 v11, v11, 0x180

    aget v11, v0, v11

    aput v11, p3, v10

    .line 1381
    add-int/lit8 v10, v2, 0x4

    sub-int v11, v5, v6

    shr-int/lit8 v11, v11, 0x12

    add-int/lit16 v11, v11, 0x180

    aget v11, v0, v11

    aput v11, p3, v10

    .line 1358
    add-int/lit8 v1, v1, 0x8

    goto/16 :goto_1
.end method

.method private transformDataUnitDown4([S[I[I)V
    .locals 12
    .param p1, "quantTable"    # [S
    .param p2, "dataIn"    # [I
    .param p3, "dataOut"    # [I

    .prologue
    const/16 v11, 0x9

    const/16 v10, 0x8

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 1391
    aget v6, p2, v8

    aget-short v7, p1, v8

    mul-int v4, v6, v7

    .line 1393
    .local v4, "tmp4":I
    aget v6, p2, v10

    aget-short v7, p1, v10

    mul-int v5, v6, v7

    .line 1396
    .local v5, "tmp5":I
    add-int/lit8 v4, v4, 0x4

    .line 1398
    add-int v0, v4, v5

    .line 1399
    .local v0, "tmp0":I
    sub-int v2, v4, v5

    .line 1403
    .local v2, "tmp2":I
    aget v6, p2, v9

    aget-short v7, p1, v9

    mul-int v4, v6, v7

    .line 1405
    aget v6, p2, v11

    aget-short v7, p1, v11

    mul-int v5, v6, v7

    .line 1407
    add-int v1, v4, v5

    .line 1408
    .local v1, "tmp1":I
    sub-int v3, v4, v5

    .line 1416
    .local v3, "tmp3":I
    sget-object v6, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int v7, v0, v1

    shr-int/lit8 v7, v7, 0x3

    add-int/lit16 v7, v7, 0x180

    aget v6, v6, v7

    aput v6, p3, v8

    .line 1418
    const/4 v6, 0x4

    sget-object v7, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    sub-int v8, v0, v1

    shr-int/lit8 v8, v8, 0x3

    add-int/lit16 v8, v8, 0x180

    aget v7, v7, v8

    aput v7, p3, v6

    .line 1424
    const/16 v6, 0x20

    sget-object v7, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    add-int v8, v2, v3

    shr-int/lit8 v8, v8, 0x3

    add-int/lit16 v8, v8, 0x180

    aget v7, v7, v8

    aput v7, p3, v6

    .line 1426
    const/16 v6, 0x24

    sget-object v7, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    sub-int v8, v2, v3

    shr-int/lit8 v8, v8, 0x3

    add-int/lit16 v8, v8, 0x180

    aget v7, v7, v8

    aput v7, p3, v6

    .line 1427
    return-void
.end method

.method private transformDataUnitDown8([S[I[I)V
    .locals 4
    .param p1, "quantTable"    # [S
    .param p2, "dataIn"    # [I
    .param p3, "dataOut"    # [I

    .prologue
    const/4 v3, 0x0

    .line 1433
    sget-object v0, Lcom/cerience/reader/pdf/DCTStream;->dctClip:[I

    .line 1434
    aget v1, p2, v3

    aget-short v2, p1, v3

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x8

    shr-int/lit8 v1, v1, 0x3

    add-int/lit16 v1, v1, 0x180

    aget v0, v0, v1

    .line 1433
    aput v0, p3, v3

    .line 1435
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 5

    .prologue
    const/4 v0, -0x1

    const/4 v4, 0x0

    .line 332
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-lt v1, v2, :cond_1

    .line 368
    :cond_0
    :goto_0
    return v0

    .line 335
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    if-nez v1, :cond_3

    .line 336
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    add-int/2addr v2, v3

    aget v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 337
    .local v0, "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v1, v2, :cond_0

    .line 338
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 339
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    if-ne v1, v2, :cond_0

    .line 340
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 341
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto :goto_0

    .line 345
    .end local v0    # "c":I
    :cond_3
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v1, v2, :cond_5

    .line 346
    const/4 v1, 0x1

    invoke-direct {p0, v4, v1}, Lcom/cerience/reader/pdf/DCTStream;->readMCURow(ZI)Z

    move-result v1

    if-nez v1, :cond_4

    .line 348
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto :goto_0

    .line 351
    :cond_4
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 352
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 353
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 355
    :cond_5
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    aget v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 356
    .restart local v0    # "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v1, v2, :cond_0

    .line 357
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 358
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    if-ne v1, v2, :cond_0

    .line 359
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 360
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 361
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 362
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-ne v1, v2, :cond_0

    .line 363
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readTrailer()Z

    goto/16 :goto_0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 2416
    const/4 v2, 0x2

    if-ge p1, v2, :cond_1

    .line 2422
    :cond_0
    :goto_0
    return-object v1

    .line 2419
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 2422
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "<< >> /DCTDecode filter\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method getRawStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 2433
    iget-object v0, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 2429
    iget-object v0, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 4

    .prologue
    const/4 v0, -0x1

    const/4 v3, 0x0

    .line 375
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-lt v1, v2, :cond_0

    .line 391
    :goto_0
    return v0

    .line 378
    :cond_0
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    if-nez v1, :cond_2

    .line 379
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    aget-object v0, v0, v1

    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    mul-int/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    add-int/2addr v1, v2

    aget v0, v0, v1

    goto :goto_0

    .line 381
    :cond_2
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v1, v2, :cond_4

    .line 382
    const/4 v1, 0x1

    invoke-direct {p0, v3, v1}, Lcom/cerience/reader/pdf/DCTStream;->readMCURow(ZI)Z

    move-result v1

    if-nez v1, :cond_3

    .line 384
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v1, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto :goto_0

    .line 387
    :cond_3
    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 388
    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 389
    iput v3, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 391
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    aget-object v0, v0, v1

    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v0, v0, v1

    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    aget v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method readGrayLine([BI)I
    .locals 9
    .param p1, "buf"    # [B
    .param p2, "offset"    # I

    .prologue
    const/4 v5, -0x1

    const/4 v8, 0x0

    .line 402
    move v0, p2

    .line 403
    .local v0, "count":I
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-lt v6, v7, :cond_0

    .line 432
    :goto_0
    return v5

    .line 406
    :cond_0
    iget-boolean v6, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-nez v6, :cond_1

    iget-boolean v6, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    if-nez v6, :cond_4

    .line 407
    :cond_1
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    mul-int v3, v5, v6

    .line 408
    .local v3, "k":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    if-lt v2, v5, :cond_3

    .line 411
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 432
    .end local v3    # "k":I
    :cond_2
    :goto_2
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    goto :goto_0

    .line 409
    .restart local v3    # "k":I
    :cond_3
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "count":I
    .local v1, "count":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    aget-object v5, v5, v8

    add-int v6, v3, v2

    aget v5, v5, v6

    int-to-byte v5, v5

    aput-byte v5, p1, v0

    .line 408
    add-int/lit8 v2, v2, 0x1

    move v0, v1

    .end local v1    # "count":I
    .restart local v0    # "count":I
    goto :goto_1

    .line 413
    .end local v2    # "i":I
    .end local v3    # "k":I
    :cond_4
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v6, v7, :cond_6

    .line 414
    const/4 v6, 0x1

    invoke-direct {p0, v8, v6}, Lcom/cerience/reader/pdf/DCTStream;->readMCURow(ZI)Z

    move-result v6

    if-nez v6, :cond_5

    .line 415
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto :goto_0

    .line 418
    :cond_5
    iput v8, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 419
    iput v8, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 420
    iput v8, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 422
    :cond_6
    iget-object v5, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v5, v5, v8

    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v4, v5, v6

    .line 423
    .local v4, "rowBufPtr":[I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_3
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    if-lt v2, v5, :cond_7

    .line 426
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 427
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 428
    iget v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-ne v5, v6, :cond_2

    .line 429
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readTrailer()Z

    goto :goto_2

    .line 424
    :cond_7
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "count":I
    .restart local v1    # "count":I
    aget v5, v4, v2

    int-to-byte v5, v5

    aput-byte v5, p1, v0

    .line 423
    add-int/lit8 v2, v2, 0x1

    move v0, v1

    .end local v1    # "count":I
    .restart local v0    # "count":I
    goto :goto_3
.end method

.method readInfo()I
    .locals 6

    .prologue
    const/4 v1, -0x1

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 2443
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 2445
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    .line 2446
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    .line 2447
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 2448
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numQuantTables:I

    .line 2449
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numDCHuffTables:I

    .line 2450
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->numACHuffTables:I

    .line 2451
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/DCTStream;->gotJFIFMarker:Z

    .line 2452
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    .line 2454
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readHeader()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2455
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 2492
    :goto_0
    return v1

    .line 2460
    :cond_0
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v2, v5, :cond_1

    .line 2461
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v4

    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v3, v3, v4

    iput v5, v3, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v5, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 2463
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v4

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 2464
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v4

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 2465
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_1
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v0, v2, :cond_3

    .line 2473
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    mul-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 2474
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    mul-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 2477
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    if-ne v2, v1, :cond_2

    .line 2478
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_8

    .line 2479
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DCTStream;->gotJFIFMarker:Z

    if-eqz v1, :cond_6

    .line 2480
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    .line 2491
    :cond_2
    :goto_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 2492
    iget v1, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto :goto_0

    .line 2466
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    if-le v2, v3, :cond_4

    .line 2467
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 2469
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-le v2, v3, :cond_5

    .line 2470
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 2465
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2481
    :cond_6
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v1, v1, v4

    iget v1, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v2, 0x52

    if-ne v1, v2, :cond_7

    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v1, v1, v5

    iget v1, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v2, 0x47

    if-ne v1, v2, :cond_7

    .line 2482
    iget-object v1, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    iget v1, v1, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v2, 0x42

    if-ne v1, v2, :cond_7

    .line 2483
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto :goto_2

    .line 2485
    :cond_7
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto :goto_2

    .line 2488
    :cond_8
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto :goto_2
.end method

.method readLine([IZI)V
    .locals 8
    .param p1, "buf"    # [I
    .param p2, "bInverted"    # Z
    .param p3, "downsampleFactor"    # I

    .prologue
    .line 440
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-ge v6, v7, :cond_0

    iget-boolean v6, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-nez v6, :cond_0

    iget-boolean v6, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    if-nez v6, :cond_1

    .line 463
    :cond_0
    :goto_0
    return-void

    .line 443
    :cond_1
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v6, v7, :cond_3

    .line 444
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/DCTStream;->readMCURowFast(ZI)Z

    move-result v6

    if-nez v6, :cond_2

    .line 445
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto :goto_0

    .line 448
    :cond_2
    const/4 v6, 0x0

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 450
    :cond_3
    const/4 v1, 0x0

    .line 451
    .local v1, "j":I
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf0:[[I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v3, v6, v7

    .line 452
    .local v3, "rowBuf0_dy":[I
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf1:[[I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v4, v6, v7

    .line 453
    .local v4, "rowBuf1_dy":[I
    iget-object v6, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf2:[[I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    aget-object v5, v6, v7

    .line 454
    .local v5, "rowBuf2_dy":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    if-lt v0, v6, :cond_4

    .line 458
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    add-int/2addr v6, p3

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 459
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    add-int/2addr v6, p3

    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 460
    iget v6, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    iget v7, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    if-lt v6, v7, :cond_0

    .line 461
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readTrailerFast()Z

    goto :goto_0

    .line 455
    :cond_4
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "j":I
    .local v2, "j":I
    const/high16 v6, -0x1000000

    aget v7, v3, v0

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v6, v7

    .line 456
    aget v7, v4, v0

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    aget v7, v5, v0

    or-int/2addr v6, v7

    .line 455
    aput v6, p1, v1

    .line 454
    add-int/2addr v0, p3

    move v1, v2

    .end local v2    # "j":I
    .restart local v1    # "j":I
    goto :goto_1
.end method

.method public reset()V
    .locals 7

    .prologue
    const/16 v6, 0xd0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 231
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 233
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    .line 234
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    .line 235
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    .line 236
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numQuantTables:I

    .line 237
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numDCHuffTables:I

    .line 238
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->numACHuffTables:I

    .line 239
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/DCTStream;->gotJFIFMarker:Z

    .line 240
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->restartInterval:I

    .line 242
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readHeader()Z

    move-result v2

    if-nez v2, :cond_0

    .line 243
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 324
    :goto_0
    return-void

    .line 248
    :cond_0
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-ne v2, v4, :cond_1

    .line 249
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v5

    iget-object v3, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v3, v3, v5

    iput v4, v3, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v4, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    .line 251
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v5

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 252
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v5

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 253
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_1
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v0, v2, :cond_5

    .line 261
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    mul-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 262
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    mul-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 265
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    .line 266
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_a

    .line 267
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/DCTStream;->gotJFIFMarker:Z

    if-eqz v2, :cond_8

    .line 268
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    .line 280
    :cond_2
    :goto_2
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/DCTStream;->progressive:Z

    if-nez v2, :cond_3

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/DCTStream;->interleaved:Z

    if-nez v2, :cond_c

    .line 283
    :cond_3
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    mul-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    .line 284
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->height:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    mul-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bufHeight:I

    .line 285
    const/4 v0, 0x0

    :goto_3
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v0, v2, :cond_b

    .line 292
    :cond_4
    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    .line 293
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->restart()V

    .line 294
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readScan()V

    .line 295
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->readHeader()Z

    move-result v2

    if-nez v2, :cond_4

    .line 298
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->decodeImage()V

    .line 301
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 302
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 303
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    goto/16 :goto_0

    .line 254
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    if-le v2, v3, :cond_6

    .line 255
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->hSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    .line 257
    :cond_6
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-le v2, v3, :cond_7

    .line 258
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->vSample:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    .line 253
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 269
    :cond_8
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v5

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v3, 0x52

    if-ne v2, v3, :cond_9

    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    aget-object v2, v2, v4

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v3, 0x47

    if-ne v2, v3, :cond_9

    .line 270
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->compInfo:[Lcom/cerience/reader/pdf/DCTStream$CompInfo;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iget v2, v2, Lcom/cerience/reader/pdf/DCTStream$CompInfo;->id:I

    const/16 v3, 0x42

    if-ne v2, v3, :cond_9

    .line 271
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto/16 :goto_2

    .line 273
    :cond_9
    iput v4, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto/16 :goto_2

    .line 276
    :cond_a
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->colorXform:I

    goto/16 :goto_2

    .line 286
    :cond_b
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    iget v4, p0, Lcom/cerience/reader/pdf/DCTStream;->bufHeight:I

    mul-int/2addr v3, v4

    new-array v3, v3, [I

    aput-object v3, v2, v0

    .line 287
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->frameBuf:[[I

    aget-object v2, v2, v0

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([II)V

    .line 285
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 308
    :cond_c
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->width:I

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuWidth:I

    mul-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    .line 309
    const/4 v0, 0x0

    :goto_4
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->numComps:I

    if-lt v0, v2, :cond_d

    .line 316
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->comp:I

    .line 317
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->x:I

    .line 318
    iput v5, p0, Lcom/cerience/reader/pdf/DCTStream;->y:I

    .line 319
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    iput v2, p0, Lcom/cerience/reader/pdf/DCTStream;->dy:I

    .line 321
    iput v6, p0, Lcom/cerience/reader/pdf/DCTStream;->restartMarker:I

    .line 322
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream;->restart()V

    goto/16 :goto_0

    .line 310
    :cond_d
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_5
    iget v2, p0, Lcom/cerience/reader/pdf/DCTStream;->mcuHeight:I

    if-lt v1, v2, :cond_e

    .line 309
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 311
    :cond_e
    iget-object v2, p0, Lcom/cerience/reader/pdf/DCTStream;->rowBuf:[[[I

    aget-object v2, v2, v0

    iget v3, p0, Lcom/cerience/reader/pdf/DCTStream;->bufWidth:I

    new-array v3, v3, [I

    aput-object v3, v2, v1

    .line 310
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method
