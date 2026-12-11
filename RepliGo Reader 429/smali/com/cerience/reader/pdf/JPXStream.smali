.class Lcom/cerience/reader/pdf/JPXStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/JPXStream$BoxHdr;,
        Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;,
        Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;,
        Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;,
        Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;,
        Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;,
        Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;,
        Lcom/cerience/reader/pdf/JPXStream$JPXImage;,
        Lcom/cerience/reader/pdf/JPXStream$JPXPalette;,
        Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;,
        Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;,
        Lcom/cerience/reader/pdf/JPXStream$JPXSubband;,
        Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;,
        Lcom/cerience/reader/pdf/JPXStream$JPXTile;,
        Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;,
        Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    }
.end annotation


# static fields
.field public static final JPXREADERROR:I = 0x7fffffff

.field static final MAXTILESIZEMEMORY:I = 0xb71b00

.field static final fracBits:I = 0x3

.field static final idwtAlpha:D = -1.586134342059924

.field static final idwtAlphaInt:I = -0x1961

.field static final idwtBeta:D = -0.052980118572961

.field static final idwtBetaInt:I = -0xd9

.field static final idwtDelta:D = 0.443506852043971

.field static final idwtDeltaInt:I = 0x719

.field static final idwtGamma:D = 0.882911075530934

.field static final idwtGammaInt:I = 0xe20

.field static final idwtIKappa:D = 0.8128930661159609

.field static final idwtIKappaInt:I = 0xd02

.field static final idwtKappa:D = 1.230174104914001

.field static final idwtKappaInt:I = 0x13af

.field static final idwtMultShift:I = 0xc

.field static final jpxCSBiLevel:I = 0x0

.field static final jpxCSBiLevel2:I = 0x12

.field static final jpxCSCIEJab:I = 0x13

.field static final jpxCSCIELab:I = 0xe

.field static final jpxCSCISesRGB:I = 0x14

.field static final jpxCSCMY:I = 0xb

.field static final jpxCSCMYK:I = 0xc

.field static final jpxCSGrayscale:I = 0x11

.field static final jpxCSPhotoYCC:I = 0x9

.field static final jpxCSROMMRGB:I = 0x15

.field static final jpxCSYCBCr3:I = 0x4

.field static final jpxCSYCCK:I = 0xd

.field static final jpxCSYCbCr1:I = 0x1

.field static final jpxCSYCbCr2:I = 0x3

.field static final jpxCSYPbPr1125:I = 0x17

.field static final jpxCSYPbPr1250:I = 0x18

.field static final jpxCSsRGB:I = 0x10

.field static final jpxCSsRGBYCbCr:I = 0x16

.field static final jpxContextMagRef:I = 0xe

.field static final jpxContextRunLength:I = 0x11

.field static final jpxContextSigProp:I = 0x0

.field static final jpxContextSign:I = 0x9

.field static final jpxContextUniform:I = 0x12

.field static final jpxNContexts:I = 0x13

.field static final jpxPassCleanup:I = 0x2

.field static final jpxPassMagRef:I = 0x1

.field static final jpxPassSigProp:I

.field static final sigPropContext:[[[[I

.field static final signContext:[[[I


# instance fields
.field bIndexed:Z

.field bitBuf:I

.field bitBufLen:I

.field bitBufSkip:Z

.field bpc:[I

.field bufStr:Lcom/cerience/reader/pdf/BufStream;

.field byteCount:I

.field channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

.field compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

.field cs:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

.field curComp:I

.field curX:I

.field curY:I

.field dsFactor:I

.field dsHeight:I

.field dsLevelsToSkip:I

.field dsMinScaleFactor:I

.field dsWidth:I

.field haveCS:Z

.field haveChannelDefn:Z

.field haveCompMap:Z

.field haveImgHdr:Z

.field havePalette:Z

.field height:I

.field img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

.field nComps:I

.field palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

.field readBuf:I

.field readBufLen:I

.field stripBuf:[I

.field width:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x3

    .line 105
    new-array v0, v4, [[[[I

    .line 106
    new-array v1, v4, [[[I

    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    aput-object v3, v2, v6

    .line 107
    new-array v3, v4, [I

    fill-array-data v3, :array_0

    aput-object v3, v2, v7

    .line 108
    new-array v3, v4, [I

    fill-array-data v3, :array_1

    aput-object v3, v2, v5

    .line 109
    new-array v3, v4, [I

    fill-array-data v3, :array_2

    aput-object v3, v2, v4

    .line 110
    new-array v3, v4, [I

    fill-array-data v3, :array_3

    aput-object v3, v2, v8

    aput-object v2, v1, v6

    .line 111
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_4

    aput-object v3, v2, v6

    .line 112
    new-array v3, v4, [I

    fill-array-data v3, :array_5

    aput-object v3, v2, v7

    .line 113
    new-array v3, v4, [I

    fill-array-data v3, :array_6

    aput-object v3, v2, v5

    .line 114
    new-array v3, v4, [I

    fill-array-data v3, :array_7

    aput-object v3, v2, v4

    .line 115
    new-array v3, v4, [I

    fill-array-data v3, :array_8

    aput-object v3, v2, v8

    aput-object v2, v1, v7

    .line 116
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_9

    aput-object v3, v2, v6

    .line 117
    new-array v3, v4, [I

    fill-array-data v3, :array_a

    aput-object v3, v2, v7

    .line 118
    new-array v3, v4, [I

    fill-array-data v3, :array_b

    aput-object v3, v2, v5

    .line 119
    new-array v3, v4, [I

    fill-array-data v3, :array_c

    aput-object v3, v2, v4

    .line 120
    new-array v3, v4, [I

    fill-array-data v3, :array_d

    aput-object v3, v2, v8

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    .line 121
    new-array v1, v4, [[[I

    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_e

    aput-object v3, v2, v6

    .line 122
    new-array v3, v4, [I

    fill-array-data v3, :array_f

    aput-object v3, v2, v7

    .line 123
    new-array v3, v4, [I

    fill-array-data v3, :array_10

    aput-object v3, v2, v5

    .line 124
    new-array v3, v4, [I

    fill-array-data v3, :array_11

    aput-object v3, v2, v4

    .line 125
    new-array v3, v4, [I

    fill-array-data v3, :array_12

    aput-object v3, v2, v8

    aput-object v2, v1, v6

    .line 126
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_13

    aput-object v3, v2, v6

    .line 127
    new-array v3, v4, [I

    fill-array-data v3, :array_14

    aput-object v3, v2, v7

    .line 128
    new-array v3, v4, [I

    fill-array-data v3, :array_15

    aput-object v3, v2, v5

    .line 129
    new-array v3, v4, [I

    fill-array-data v3, :array_16

    aput-object v3, v2, v4

    .line 130
    new-array v3, v4, [I

    fill-array-data v3, :array_17

    aput-object v3, v2, v8

    aput-object v2, v1, v7

    .line 131
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_18

    aput-object v3, v2, v6

    .line 132
    new-array v3, v4, [I

    fill-array-data v3, :array_19

    aput-object v3, v2, v7

    .line 133
    new-array v3, v4, [I

    fill-array-data v3, :array_1a

    aput-object v3, v2, v5

    .line 134
    new-array v3, v4, [I

    fill-array-data v3, :array_1b

    aput-object v3, v2, v4

    .line 135
    new-array v3, v4, [I

    fill-array-data v3, :array_1c

    aput-object v3, v2, v8

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    .line 136
    new-array v1, v4, [[[I

    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_1d

    aput-object v3, v2, v6

    .line 137
    new-array v3, v4, [I

    fill-array-data v3, :array_1e

    aput-object v3, v2, v7

    .line 138
    new-array v3, v4, [I

    fill-array-data v3, :array_1f

    aput-object v3, v2, v5

    .line 139
    new-array v3, v4, [I

    fill-array-data v3, :array_20

    aput-object v3, v2, v4

    .line 140
    new-array v3, v4, [I

    fill-array-data v3, :array_21

    aput-object v3, v2, v8

    aput-object v2, v1, v6

    .line 141
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_22

    aput-object v3, v2, v6

    .line 142
    new-array v3, v4, [I

    fill-array-data v3, :array_23

    aput-object v3, v2, v7

    .line 143
    new-array v3, v4, [I

    fill-array-data v3, :array_24

    aput-object v3, v2, v5

    .line 144
    new-array v3, v4, [I

    fill-array-data v3, :array_25

    aput-object v3, v2, v4

    .line 145
    new-array v3, v4, [I

    fill-array-data v3, :array_26

    aput-object v3, v2, v8

    aput-object v2, v1, v7

    .line 146
    const/4 v2, 0x5

    new-array v2, v2, [[I

    new-array v3, v4, [I

    fill-array-data v3, :array_27

    aput-object v3, v2, v6

    .line 147
    new-array v3, v4, [I

    fill-array-data v3, :array_28

    aput-object v3, v2, v7

    .line 148
    new-array v3, v4, [I

    fill-array-data v3, :array_29

    aput-object v3, v2, v5

    .line 149
    new-array v3, v4, [I

    fill-array-data v3, :array_2a

    aput-object v3, v2, v4

    .line 150
    new-array v3, v4, [I

    fill-array-data v3, :array_2b

    aput-object v3, v2, v8

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    .line 105
    sput-object v0, Lcom/cerience/reader/pdf/JPXStream;->sigPropContext:[[[[I

    .line 159
    const/4 v0, 0x5

    new-array v0, v0, [[[I

    .line 160
    const/4 v1, 0x5

    new-array v1, v1, [[I

    new-array v2, v5, [I

    fill-array-data v2, :array_2c

    aput-object v2, v1, v6

    .line 161
    new-array v2, v5, [I

    fill-array-data v2, :array_2d

    aput-object v2, v1, v7

    .line 162
    new-array v2, v5, [I

    fill-array-data v2, :array_2e

    aput-object v2, v1, v5

    .line 163
    new-array v2, v5, [I

    fill-array-data v2, :array_2f

    aput-object v2, v1, v4

    .line 164
    new-array v2, v5, [I

    fill-array-data v2, :array_30

    aput-object v2, v1, v8

    aput-object v1, v0, v6

    .line 165
    const/4 v1, 0x5

    new-array v1, v1, [[I

    new-array v2, v5, [I

    fill-array-data v2, :array_31

    aput-object v2, v1, v6

    .line 166
    new-array v2, v5, [I

    fill-array-data v2, :array_32

    aput-object v2, v1, v7

    .line 167
    new-array v2, v5, [I

    fill-array-data v2, :array_33

    aput-object v2, v1, v5

    .line 168
    new-array v2, v5, [I

    fill-array-data v2, :array_34

    aput-object v2, v1, v4

    .line 169
    new-array v2, v5, [I

    fill-array-data v2, :array_35

    aput-object v2, v1, v8

    aput-object v1, v0, v7

    .line 170
    const/4 v1, 0x5

    new-array v1, v1, [[I

    new-array v2, v5, [I

    fill-array-data v2, :array_36

    aput-object v2, v1, v6

    .line 171
    new-array v2, v5, [I

    fill-array-data v2, :array_37

    aput-object v2, v1, v7

    .line 172
    new-array v2, v5, [I

    const/16 v3, 0x9

    aput v3, v2, v6

    aput-object v2, v1, v5

    .line 173
    new-array v2, v5, [I

    const/16 v3, 0xa

    aput v3, v2, v6

    aput-object v2, v1, v4

    .line 174
    new-array v2, v5, [I

    const/16 v3, 0xa

    aput v3, v2, v6

    aput-object v2, v1, v8

    aput-object v1, v0, v5

    .line 175
    const/4 v1, 0x5

    new-array v1, v1, [[I

    new-array v2, v5, [I

    const/16 v3, 0xb

    aput v3, v2, v6

    aput-object v2, v1, v6

    .line 176
    new-array v2, v5, [I

    const/16 v3, 0xb

    aput v3, v2, v6

    aput-object v2, v1, v7

    .line 177
    new-array v2, v5, [I

    const/16 v3, 0xc

    aput v3, v2, v6

    aput-object v2, v1, v5

    .line 178
    new-array v2, v5, [I

    const/16 v3, 0xd

    aput v3, v2, v6

    aput-object v2, v1, v4

    .line 179
    new-array v2, v5, [I

    const/16 v3, 0xd

    aput v3, v2, v6

    aput-object v2, v1, v8

    aput-object v1, v0, v4

    .line 180
    const/4 v1, 0x5

    new-array v1, v1, [[I

    new-array v2, v5, [I

    const/16 v3, 0xb

    aput v3, v2, v6

    aput-object v2, v1, v6

    .line 181
    new-array v2, v5, [I

    const/16 v3, 0xb

    aput v3, v2, v6

    aput-object v2, v1, v7

    .line 182
    new-array v2, v5, [I

    const/16 v3, 0xc

    aput v3, v2, v6

    aput-object v2, v1, v5

    .line 183
    new-array v2, v5, [I

    const/16 v3, 0xd

    aput v3, v2, v6

    aput-object v2, v1, v4

    .line 184
    new-array v2, v5, [I

    const/16 v3, 0xd

    aput v3, v2, v6

    aput-object v2, v1, v8

    aput-object v1, v0, v8

    .line 159
    sput-object v0, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    .line 208
    return-void

    .line 107
    nop

    :array_0
    .array-data 4
        0x1
        0x1
        0x3
    .end array-data

    .line 108
    :array_1
    .array-data 4
        0x2
        0x2
        0x6
    .end array-data

    .line 109
    :array_2
    .array-data 4
        0x2
        0x2
        0x8
    .end array-data

    .line 110
    :array_3
    .array-data 4
        0x2
        0x2
        0x8
    .end array-data

    .line 111
    :array_4
    .array-data 4
        0x5
        0x3
        0x1
    .end array-data

    .line 112
    :array_5
    .array-data 4
        0x6
        0x3
        0x4
    .end array-data

    .line 113
    :array_6
    .array-data 4
        0x6
        0x3
        0x7
    .end array-data

    .line 114
    :array_7
    .array-data 4
        0x6
        0x3
        0x8
    .end array-data

    .line 115
    :array_8
    .array-data 4
        0x6
        0x3
        0x8
    .end array-data

    .line 116
    :array_9
    .array-data 4
        0x8
        0x4
        0x2
    .end array-data

    .line 117
    :array_a
    .array-data 4
        0x8
        0x4
        0x5
    .end array-data

    .line 118
    :array_b
    .array-data 4
        0x8
        0x4
        0x7
    .end array-data

    .line 119
    :array_c
    .array-data 4
        0x8
        0x4
        0x8
    .end array-data

    .line 120
    :array_d
    .array-data 4
        0x8
        0x4
        0x8
    .end array-data

    .line 121
    :array_e
    .array-data 4
        0x3
        0x5
        0x1
    .end array-data

    .line 122
    :array_f
    .array-data 4
        0x3
        0x6
        0x4
    .end array-data

    .line 123
    :array_10
    .array-data 4
        0x3
        0x6
        0x7
    .end array-data

    .line 124
    :array_11
    .array-data 4
        0x3
        0x6
        0x8
    .end array-data

    .line 125
    :array_12
    .array-data 4
        0x3
        0x6
        0x8
    .end array-data

    .line 126
    :array_13
    .array-data 4
        0x7
        0x7
        0x2
    .end array-data

    .line 127
    :array_14
    .array-data 4
        0x7
        0x7
        0x5
    .end array-data

    .line 128
    :array_15
    .array-data 4
        0x7
        0x7
        0x7
    .end array-data

    .line 129
    :array_16
    .array-data 4
        0x7
        0x7
        0x8
    .end array-data

    .line 130
    :array_17
    .array-data 4
        0x7
        0x7
        0x8
    .end array-data

    .line 131
    :array_18
    .array-data 4
        0x8
        0x7
        0x2
    .end array-data

    .line 132
    :array_19
    .array-data 4
        0x8
        0x7
        0x5
    .end array-data

    .line 133
    :array_1a
    .array-data 4
        0x8
        0x7
        0x7
    .end array-data

    .line 134
    :array_1b
    .array-data 4
        0x8
        0x7
        0x8
    .end array-data

    .line 135
    :array_1c
    .array-data 4
        0x8
        0x7
        0x8
    .end array-data

    .line 136
    :array_1d
    .array-data 4
        0x4
        0x8
        0x2
    .end array-data

    .line 137
    :array_1e
    .array-data 4
        0x4
        0x8
        0x5
    .end array-data

    .line 138
    :array_1f
    .array-data 4
        0x4
        0x8
        0x7
    .end array-data

    .line 139
    :array_20
    .array-data 4
        0x4
        0x8
        0x8
    .end array-data

    .line 140
    :array_21
    .array-data 4
        0x4
        0x8
        0x8
    .end array-data

    .line 141
    :array_22
    .array-data 4
        0x7
        0x8
        0x2
    .end array-data

    .line 142
    :array_23
    .array-data 4
        0x7
        0x8
        0x5
    .end array-data

    .line 143
    :array_24
    .array-data 4
        0x7
        0x8
        0x7
    .end array-data

    .line 144
    :array_25
    .array-data 4
        0x7
        0x8
        0x8
    .end array-data

    .line 145
    :array_26
    .array-data 4
        0x7
        0x8
        0x8
    .end array-data

    .line 146
    :array_27
    .array-data 4
        0x8
        0x8
        0x2
    .end array-data

    .line 147
    :array_28
    .array-data 4
        0x8
        0x8
        0x5
    .end array-data

    .line 148
    :array_29
    .array-data 4
        0x8
        0x8
        0x7
    .end array-data

    .line 149
    :array_2a
    .array-data 4
        0x8
        0x8
        0x8
    .end array-data

    .line 150
    :array_2b
    .array-data 4
        0x8
        0x8
        0x8
    .end array-data

    .line 160
    :array_2c
    .array-data 4
        0xd
        0x1
    .end array-data

    .line 161
    :array_2d
    .array-data 4
        0xd
        0x1
    .end array-data

    .line 162
    :array_2e
    .array-data 4
        0xc
        0x1
    .end array-data

    .line 163
    :array_2f
    .array-data 4
        0xb
        0x1
    .end array-data

    .line 164
    :array_30
    .array-data 4
        0xb
        0x1
    .end array-data

    .line 165
    :array_31
    .array-data 4
        0xd
        0x1
    .end array-data

    .line 166
    :array_32
    .array-data 4
        0xd
        0x1
    .end array-data

    .line 167
    :array_33
    .array-data 4
        0xc
        0x1
    .end array-data

    .line 168
    :array_34
    .array-data 4
        0xb
        0x1
    .end array-data

    .line 169
    :array_35
    .array-data 4
        0xb
        0x1
    .end array-data

    .line 170
    :array_36
    .array-data 4
        0xa
        0x1
    .end array-data

    .line 171
    :array_37
    .array-data 4
        0xa
        0x1
    .end array-data
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 5
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 512
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 513
    new-instance v0, Lcom/cerience/reader/pdf/BufStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/BufStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    .line 514
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    .line 515
    iput-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    .line 516
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->height:I

    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->width:I

    .line 517
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->cs:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

    .line 518
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCS:Z

    .line 519
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXPalette;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    .line 520
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->havePalette:Z

    .line 521
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    .line 522
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCompMap:Z

    .line 523
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    .line 524
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->haveChannelDefn:Z

    .line 525
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/JPXStream$JPXImage;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXImage;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    .line 526
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iput-object v3, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    .line 527
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    .line 528
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    .line 529
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    .line 530
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 531
    iput v4, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    .line 532
    iput v4, p0, Lcom/cerience/reader/pdf/JPXStream;->dsMinScaleFactor:I

    .line 533
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bIndexed:Z

    .line 534
    return-void
.end method


# virtual methods
.method DoCodeBlockCleanupPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V
    .locals 27
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "res"    # I
    .param p3, "sb"    # I
    .param p4, "cb"    # Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .prologue
    .line 2774
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v4, v23, 0x4

    .line 2775
    .local v4, "coeff0OffsetInc":I
    const/16 v23, 0x4

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v24, v0

    shl-int v14, v23, v24

    .line 2776
    .local v14, "touched0OffsetInc":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v21, v0

    .local v21, "y0":I
    move-object/from16 v0, p4

    iget v3, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .local v3, "coeff0Offset":I
    move-object/from16 v0, p4

    iget-object v2, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .local v2, "coeff":[I
    const/4 v13, 0x0

    .local v13, "touched0Offset":I
    move-object/from16 v0, p4

    iget-object v12, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    .line 2777
    .local v12, "touched":[C
    :goto_0
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v23, v0

    .line 2776
    move/from16 v0, v21

    move/from16 v1, v23

    if-lt v0, v1, :cond_1

    .line 2881
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->len:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p4

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->len:I

    .line 2883
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x20

    if-eqz v23, :cond_0

    .line 2884
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    shl-int/lit8 v11, v23, 0x3

    .line 2885
    .local v11, "segSym":I
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    shl-int/lit8 v23, v23, 0x2

    or-int v11, v11, v23

    .line 2886
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    shl-int/lit8 v23, v23, 0x1

    or-int v11, v11, v23

    .line 2887
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    or-int v23, v23, v11

    .line 2893
    .end local v11    # "segSym":I
    :cond_0
    return-void

    .line 2778
    :cond_1
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v19, v0

    .local v19, "x":I
    move v5, v3

    .local v5, "coeff1Offset":I
    move v15, v13

    .local v15, "touched1Offset":I
    :goto_1
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v23, v0

    move/from16 v0, v19

    move/from16 v1, v23

    if-lt v0, v1, :cond_2

    .line 2777
    add-int/lit8 v21, v21, 0x4

    add-int/2addr v3, v4

    add-int/2addr v13, v14

    goto/16 :goto_0

    .line 2779
    :cond_2
    const/16 v22, 0x0

    .line 2780
    .local v22, "y1":I
    add-int/lit8 v23, v21, 0x3

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_b

    .line 2781
    aget-char v23, v12, v15

    if-nez v23, :cond_b

    .line 2782
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v23, v0

    add-int v23, v23, v15

    aget-char v23, v12, v23

    if-nez v23, :cond_b

    .line 2783
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x2

    add-int v23, v23, v15

    aget-char v23, v12, v23

    if-nez v23, :cond_b

    .line 2784
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x3

    add-int v23, v23, v15

    aget-char v23, v12, v23

    if-nez v23, :cond_b

    .line 2785
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v23, v0

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_3

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v21

    move/from16 v1, v23

    if-eq v0, v1, :cond_3

    .line 2786
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v5, v23

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2787
    :cond_3
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v21

    move/from16 v1, v23

    if-eq v0, v1, :cond_4

    .line 2788
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v5, v23

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2789
    :cond_4
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_5

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v21

    move/from16 v1, v23

    if-eq v0, v1, :cond_5

    .line 2790
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v5, v23

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2791
    :cond_5
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v23, v0

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_6

    .line 2792
    add-int/lit8 v23, v5, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2793
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v5

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2794
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x2

    add-int v23, v23, v5

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2795
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x3

    add-int v23, v23, v5

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2796
    :cond_6
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_7

    .line 2797
    add-int/lit8 v23, v5, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2798
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v5

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2799
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x2

    add-int v23, v23, v5

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2800
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x3

    add-int v23, v23, v5

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2801
    :cond_7
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x8

    if-nez v23, :cond_a

    .line 2802
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v23, v0

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_8

    add-int/lit8 v23, v21, 0x4

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-eq v0, v1, :cond_8

    .line 2803
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x4

    add-int v23, v23, v5

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2804
    :cond_8
    add-int/lit8 v23, v21, 0x4

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-eq v0, v1, :cond_9

    .line 2805
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x4

    add-int v23, v23, v5

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2806
    :cond_9
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v19

    move/from16 v1, v23

    if-eq v0, v1, :cond_a

    add-int/lit8 v23, v21, 0x4

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-eq v0, v1, :cond_a

    .line 2807
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int/lit8 v23, v23, 0x4

    add-int v23, v23, v5

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-nez v23, :cond_b

    .line 2808
    :cond_a
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x11

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    if-eqz v23, :cond_e

    .line 2809
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    const/16 v24, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v25, v0

    invoke-virtual/range {v23 .. v25}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v22

    .line 2810
    shl-int/lit8 v23, v22, 0x1

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v24, v0

    const/16 v25, 0x12

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v26, v0

    invoke-virtual/range {v24 .. v26}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v24

    or-int v22, v23, v24

    .line 2811
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int v23, v23, v22

    add-int v6, v5, v23

    .line 2812
    .local v6, "coeffOffset":I
    sget-object v23, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    const/16 v24, 0x2

    aget-object v23, v23, v24

    const/16 v24, 0x2

    aget-object v23, v23, v24

    const/16 v24, 0x0

    aget v7, v23, v24

    .line 2813
    .local v7, "cx":I
    sget-object v23, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    const/16 v24, 0x2

    aget-object v23, v23, v24

    const/16 v24, 0x2

    aget-object v23, v23, v24

    const/16 v24, 0x1

    aget v20, v23, v24

    .line 2814
    .local v20, "xorBit":I
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v24, v0

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-virtual {v0, v7, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    xor-int v23, v23, v20

    if-eqz v23, :cond_d

    .line 2815
    const/16 v23, -0x1

    aput v23, v2, v6

    .line 2819
    :goto_2
    add-int/lit8 v22, v22, 0x1

    .line 2824
    .end local v6    # "coeffOffset":I
    .end local v7    # "cx":I
    .end local v20    # "xorBit":I
    :cond_b
    :goto_3
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    mul-int v23, v23, v22

    add-int v6, v5, v23

    .restart local v6    # "coeffOffset":I
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v23, v0

    shl-int v23, v22, v23

    add-int v16, v15, v23

    .line 2825
    .local v16, "touchedOffset":I
    :goto_4
    const/16 v23, 0x4

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_c

    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    .line 2824
    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_f

    .line 2778
    :cond_c
    add-int/lit8 v19, v19, 0x1

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_1

    .line 2817
    .end local v16    # "touchedOffset":I
    .restart local v7    # "cx":I
    .restart local v20    # "xorBit":I
    :cond_d
    const/16 v23, 0x1

    aput v23, v2, v6

    goto :goto_2

    .line 2821
    .end local v6    # "coeffOffset":I
    .end local v7    # "cx":I
    .end local v20    # "xorBit":I
    :cond_e
    const/16 v22, 0x4

    goto :goto_3

    .line 2826
    .restart local v6    # "coeffOffset":I
    .restart local v16    # "touchedOffset":I
    :cond_f
    aget-char v23, v12, v16

    if-nez v23, :cond_26

    .line 2827
    const/4 v8, 0x0

    .local v8, "diag":I
    move/from16 v17, v8

    .local v17, "vert":I
    move v9, v8

    .line 2828
    .local v9, "horiz":I
    const/16 v18, 0x2

    .local v18, "vertSign":I
    move/from16 v10, v18

    .line 2829
    .local v10, "horizSign":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v23, v0

    move/from16 v0, v19

    move/from16 v1, v23

    if-le v0, v1, :cond_13

    .line 2830
    add-int/lit8 v23, v6, -0x1

    aget v23, v2, v23

    if-eqz v23, :cond_10

    .line 2831
    add-int/lit8 v9, v9, 0x1

    .line 2832
    add-int/lit8 v23, v6, -0x1

    aget v23, v2, v23

    if-gez v23, :cond_1c

    const/16 v23, -0x1

    :goto_5
    add-int v10, v10, v23

    .line 2834
    :cond_10
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_11

    .line 2835
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v6, v23

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-eqz v23, :cond_1d

    const/16 v23, 0x1

    :goto_6
    add-int v8, v8, v23

    .line 2837
    :cond_11
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, -0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_13

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x8

    if-eqz v23, :cond_12

    const/16 v23, 0x3

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_13

    .line 2838
    :cond_12
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v6

    add-int/lit8 v23, v23, -0x1

    aget v23, v2, v23

    if-eqz v23, :cond_1e

    const/16 v23, 0x1

    :goto_7
    add-int v8, v8, v23

    .line 2841
    :cond_13
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v19

    move/from16 v1, v23

    if-ge v0, v1, :cond_17

    .line 2842
    add-int/lit8 v23, v6, 0x1

    aget v23, v2, v23

    if-eqz v23, :cond_14

    .line 2843
    add-int/lit8 v9, v9, 0x1

    .line 2844
    add-int/lit8 v23, v6, 0x1

    aget v23, v2, v23

    if-gez v23, :cond_1f

    const/16 v23, -0x1

    :goto_8
    add-int v10, v10, v23

    .line 2846
    :cond_14
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_15

    .line 2847
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v6, v23

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-eqz v23, :cond_20

    const/16 v23, 0x1

    :goto_9
    add-int v8, v8, v23

    .line 2849
    :cond_15
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, -0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_17

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x8

    if-eqz v23, :cond_16

    const/16 v23, 0x3

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_17

    .line 2850
    :cond_16
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v6

    add-int/lit8 v23, v23, 0x1

    aget v23, v2, v23

    if-eqz v23, :cond_21

    const/16 v23, 0x1

    :goto_a
    add-int v8, v8, v23

    .line 2853
    :cond_17
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_18

    .line 2854
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v6, v23

    aget v23, v2, v23

    if-eqz v23, :cond_18

    .line 2855
    add-int/lit8 v17, v17, 0x1

    .line 2856
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    sub-int v23, v6, v23

    aget v23, v2, v23

    if-gez v23, :cond_22

    const/16 v23, -0x1

    :goto_b
    add-int v18, v18, v23

    .line 2859
    :cond_18
    add-int v23, v21, v22

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, -0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_1a

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x8

    if-eqz v23, :cond_19

    const/16 v23, 0x3

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_1a

    .line 2860
    :cond_19
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v6

    aget v23, v2, v23

    if-eqz v23, :cond_1a

    .line 2861
    add-int/lit8 v17, v17, 0x1

    .line 2862
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v23, v23, v6

    aget v23, v2, v23

    if-gez v23, :cond_23

    const/16 v23, -0x1

    :goto_c
    add-int v18, v18, v23

    .line 2865
    :cond_1a
    sget-object v23, Lcom/cerience/reader/pdf/JPXStream;->sigPropContext:[[[[I

    aget-object v23, v23, v9

    aget-object v23, v23, v17

    aget-object v24, v23, v8

    if-nez p2, :cond_24

    const/16 v23, 0x1

    :goto_d
    aget v7, v24, v23

    .line 2866
    .restart local v7    # "cx":I
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v24, v0

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-virtual {v0, v7, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    if-eqz v23, :cond_1b

    .line 2867
    sget-object v23, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    aget-object v23, v23, v10

    aget-object v23, v23, v18

    const/16 v24, 0x0

    aget v7, v23, v24

    .line 2868
    sget-object v23, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    aget-object v23, v23, v10

    aget-object v23, v23, v18

    const/16 v24, 0x1

    aget v20, v23, v24

    .line 2869
    .restart local v20    # "xorBit":I
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v23, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v24, v0

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-virtual {v0, v7, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    xor-int v23, v23, v20

    if-eqz v23, :cond_25

    .line 2870
    const/16 v23, -0x1

    aput v23, v2, v6

    .line 2825
    .end local v7    # "cx":I
    .end local v8    # "diag":I
    .end local v9    # "horiz":I
    .end local v10    # "horizSign":I
    .end local v17    # "vert":I
    .end local v18    # "vertSign":I
    .end local v20    # "xorBit":I
    :cond_1b
    :goto_e
    add-int/lit8 v22, v22, 0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v23, v0

    add-int v6, v6, v23

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v23, v0

    add-int v16, v16, v23

    goto/16 :goto_4

    .line 2832
    .restart local v8    # "diag":I
    .restart local v9    # "horiz":I
    .restart local v10    # "horizSign":I
    .restart local v17    # "vert":I
    .restart local v18    # "vertSign":I
    :cond_1c
    const/16 v23, 0x1

    goto/16 :goto_5

    .line 2835
    :cond_1d
    const/16 v23, 0x0

    goto/16 :goto_6

    .line 2838
    :cond_1e
    const/16 v23, 0x0

    goto/16 :goto_7

    .line 2844
    :cond_1f
    const/16 v23, 0x1

    goto/16 :goto_8

    .line 2847
    :cond_20
    const/16 v23, 0x0

    goto/16 :goto_9

    .line 2850
    :cond_21
    const/16 v23, 0x0

    goto/16 :goto_a

    .line 2856
    :cond_22
    const/16 v23, 0x1

    goto/16 :goto_b

    .line 2862
    :cond_23
    const/16 v23, 0x1

    goto/16 :goto_c

    :cond_24
    move/from16 v23, p3

    .line 2865
    goto :goto_d

    .line 2872
    .restart local v7    # "cx":I
    .restart local v20    # "xorBit":I
    :cond_25
    const/16 v23, 0x1

    aput v23, v2, v6

    goto :goto_e

    .line 2876
    .end local v7    # "cx":I
    .end local v8    # "diag":I
    .end local v9    # "horiz":I
    .end local v10    # "horizSign":I
    .end local v17    # "vert":I
    .end local v18    # "vertSign":I
    .end local v20    # "xorBit":I
    :cond_26
    const/16 v23, 0x0

    aput-char v23, v12, v16

    goto :goto_e
.end method

.method DoCodeBlockMagRefPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V
    .locals 20
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "res"    # I
    .param p3, "sb"    # I
    .param p4, "cb"    # Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .prologue
    .line 2711
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    mul-int/lit8 v6, v18, 0x4

    .line 2712
    .local v6, "coeff0OffsetInc":I
    const/16 v18, 0x4

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v19, v0

    shl-int v12, v18, v19

    .line 2713
    .local v12, "touched0OffsetInc":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v16, v0

    .local v16, "y0":I
    move-object/from16 v0, p4

    iget v5, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .local v5, "coeff0Offset":I
    move-object/from16 v0, p4

    iget-object v4, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .local v4, "coeff":[I
    const/4 v11, 0x0

    .local v11, "touched0Offset":I
    move-object/from16 v0, p4

    iget-object v10, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    .line 2714
    .local v10, "touched":[C
    :goto_0
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v18, v0

    .line 2713
    move/from16 v0, v16

    move/from16 v1, v18

    if-lt v0, v1, :cond_0

    .line 2760
    return-void

    .line 2715
    :cond_0
    move-object/from16 v0, p4

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    .local v15, "x":I
    move v7, v5

    .local v7, "coeff1Offset":I
    move v13, v11

    .local v13, "touched1Offset":I
    :goto_1
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-lt v15, v0, :cond_1

    .line 2714
    add-int/lit8 v16, v16, 0x4

    add-int/2addr v5, v6

    add-int/2addr v11, v12

    goto :goto_0

    .line 2716
    :cond_1
    const/16 v17, 0x0

    .local v17, "y1":I
    move v8, v7

    .local v8, "coeffOffset":I
    move v14, v13

    .line 2717
    .local v14, "touchedOffset":I
    :goto_2
    const/16 v18, 0x4

    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_2

    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v19, v0

    .line 2716
    move/from16 v0, v18

    move/from16 v1, v19

    if-lt v0, v1, :cond_3

    .line 2715
    :cond_2
    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 2718
    :cond_3
    aget v18, v4, v8

    if-eqz v18, :cond_e

    aget-char v18, v10, v14

    if-nez v18, :cond_e

    .line 2719
    aget v18, v4, v8

    const/16 v19, 0x1

    move/from16 v0, v18

    move/from16 v1, v19

    if-eq v0, v1, :cond_4

    aget v18, v4, v8

    const/16 v19, -0x1

    move/from16 v0, v18

    move/from16 v1, v19

    if-ne v0, v1, :cond_18

    .line 2720
    :cond_4
    const/4 v2, 0x0

    .line 2721
    .local v2, "all":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-le v15, v0, :cond_7

    .line 2722
    add-int/lit8 v18, v8, -0x1

    aget v18, v4, v18

    if-eqz v18, :cond_f

    const/16 v18, 0x1

    :goto_3
    add-int v2, v2, v18

    .line 2723
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_5

    .line 2724
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    sub-int v18, v8, v18

    add-int/lit8 v18, v18, -0x1

    aget v18, v4, v18

    if-eqz v18, :cond_10

    const/16 v18, 0x1

    :goto_4
    add-int v2, v2, v18

    .line 2726
    :cond_5
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_7

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v18, v0

    and-int/lit8 v18, v18, 0x8

    if-eqz v18, :cond_6

    const/16 v18, 0x3

    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_7

    .line 2727
    :cond_6
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    add-int v18, v18, v8

    add-int/lit8 v18, v18, -0x1

    aget v18, v4, v18

    if-eqz v18, :cond_11

    const/16 v18, 0x1

    :goto_5
    add-int v2, v2, v18

    .line 2730
    :cond_7
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    move/from16 v0, v18

    if-ge v15, v0, :cond_a

    .line 2731
    add-int/lit8 v18, v8, 0x1

    aget v18, v4, v18

    if-eqz v18, :cond_12

    const/16 v18, 0x1

    :goto_6
    add-int v2, v2, v18

    .line 2732
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_8

    .line 2733
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    sub-int v18, v8, v18

    add-int/lit8 v18, v18, 0x1

    aget v18, v4, v18

    if-eqz v18, :cond_13

    const/16 v18, 0x1

    :goto_7
    add-int v2, v2, v18

    .line 2735
    :cond_8
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_a

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v18, v0

    and-int/lit8 v18, v18, 0x8

    if-eqz v18, :cond_9

    const/16 v18, 0x3

    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_a

    .line 2736
    :cond_9
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    add-int v18, v18, v8

    add-int/lit8 v18, v18, 0x1

    aget v18, v4, v18

    if-eqz v18, :cond_14

    const/16 v18, 0x1

    :goto_8
    add-int v2, v2, v18

    .line 2739
    :cond_a
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_b

    .line 2740
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    sub-int v18, v8, v18

    aget v18, v4, v18

    if-eqz v18, :cond_15

    const/16 v18, 0x1

    :goto_9
    add-int v2, v2, v18

    .line 2742
    :cond_b
    add-int v18, v16, v17

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_d

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v18, v0

    and-int/lit8 v18, v18, 0x8

    if-eqz v18, :cond_c

    const/16 v18, 0x3

    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_d

    .line 2743
    :cond_c
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    add-int v18, v18, v8

    aget v18, v4, v18

    if-eqz v18, :cond_16

    const/16 v18, 0x1

    :goto_a
    add-int v2, v2, v18

    .line 2745
    :cond_d
    if-eqz v2, :cond_17

    const/16 v9, 0xf

    .line 2749
    .end local v2    # "all":I
    .local v9, "cx":I
    :goto_b
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v18, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v19, v0

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-virtual {v0, v9, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    .line 2750
    .local v3, "bit":I
    aget v18, v4, v8

    if-gez v18, :cond_19

    .line 2751
    aget v18, v4, v8

    shl-int/lit8 v18, v18, 0x1

    sub-int v18, v18, v3

    aput v18, v4, v8

    .line 2755
    :goto_c
    const/16 v18, 0x1

    aput-char v18, v10, v14

    .line 2717
    .end local v3    # "bit":I
    .end local v9    # "cx":I
    :cond_e
    add-int/lit8 v17, v17, 0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    add-int v8, v8, v18

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v18, v0

    add-int v14, v14, v18

    goto/16 :goto_2

    .line 2722
    .restart local v2    # "all":I
    :cond_f
    const/16 v18, 0x0

    goto/16 :goto_3

    .line 2724
    :cond_10
    const/16 v18, 0x0

    goto/16 :goto_4

    .line 2727
    :cond_11
    const/16 v18, 0x0

    goto/16 :goto_5

    .line 2731
    :cond_12
    const/16 v18, 0x0

    goto/16 :goto_6

    .line 2733
    :cond_13
    const/16 v18, 0x0

    goto/16 :goto_7

    .line 2736
    :cond_14
    const/16 v18, 0x0

    goto/16 :goto_8

    .line 2740
    :cond_15
    const/16 v18, 0x0

    goto/16 :goto_9

    .line 2743
    :cond_16
    const/16 v18, 0x0

    goto :goto_a

    .line 2745
    :cond_17
    const/16 v9, 0xe

    goto :goto_b

    .line 2747
    .end local v2    # "all":I
    :cond_18
    const/16 v9, 0x10

    .restart local v9    # "cx":I
    goto :goto_b

    .line 2753
    .restart local v3    # "bit":I
    :cond_19
    aget v18, v4, v8

    shl-int/lit8 v18, v18, 0x1

    add-int v18, v18, v3

    aput v18, v4, v8

    goto :goto_c
.end method

.method DoCodeBlockSigPropPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V
    .locals 24
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "res"    # I
    .param p3, "sb"    # I
    .param p4, "cb"    # Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .prologue
    .line 2635
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    mul-int/lit8 v4, v22, 0x4

    .line 2636
    .local v4, "coeff0OffsetInc":I
    const/16 v22, 0x4

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v23, v0

    shl-int v13, v22, v23

    .line 2637
    .local v13, "touched0OffsetInc":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v20, v0

    .local v20, "y0":I
    move-object/from16 v0, p4

    iget v3, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .local v3, "coeff0Offset":I
    move-object/from16 v0, p4

    iget-object v2, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .local v2, "coeff":[I
    const/4 v12, 0x0

    .local v12, "touched0Offset":I
    move-object/from16 v0, p4

    iget-object v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    .line 2638
    .local v11, "touched":[C
    :goto_0
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v22, v0

    .line 2637
    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_0

    .line 2698
    return-void

    .line 2639
    :cond_0
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v18, v0

    .local v18, "x":I
    move v5, v3

    .local v5, "coeff1Offset":I
    move v14, v12

    .local v14, "touched1Offset":I
    :goto_1
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v22, v0

    move/from16 v0, v18

    move/from16 v1, v22

    if-lt v0, v1, :cond_1

    .line 2638
    add-int/lit8 v20, v20, 0x4

    add-int/2addr v3, v4

    add-int/2addr v12, v13

    goto :goto_0

    .line 2640
    :cond_1
    const/16 v21, 0x0

    .local v21, "y1":I
    move v6, v5

    .local v6, "coeffOffset":I
    move v15, v14

    .line 2641
    .local v15, "touchedOffset":I
    :goto_2
    const/16 v22, 0x4

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_2

    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v23, v0

    .line 2640
    move/from16 v0, v22

    move/from16 v1, v23

    if-lt v0, v1, :cond_3

    .line 2639
    :cond_2
    add-int/lit8 v18, v18, 0x1

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 2642
    :cond_3
    aget v22, v2, v6

    if-nez v22, :cond_10

    .line 2643
    const/4 v8, 0x0

    .local v8, "diag":I
    move/from16 v16, v8

    .local v16, "vert":I
    move v9, v8

    .line 2644
    .local v9, "horiz":I
    const/16 v17, 0x2

    .local v17, "vertSign":I
    move/from16 v10, v17

    .line 2645
    .local v10, "horizSign":I
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v22, v0

    move/from16 v0, v18

    move/from16 v1, v22

    if-le v0, v1, :cond_7

    .line 2646
    add-int/lit8 v22, v6, -0x1

    aget v22, v2, v22

    if-eqz v22, :cond_4

    .line 2647
    add-int/lit8 v9, v9, 0x1

    .line 2648
    add-int/lit8 v22, v6, -0x1

    aget v22, v2, v22

    if-gez v22, :cond_11

    const/16 v22, -0x1

    :goto_3
    add-int v10, v10, v22

    .line 2650
    :cond_4
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-le v0, v1, :cond_5

    .line 2651
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    sub-int v22, v6, v22

    add-int/lit8 v22, v22, -0x1

    aget v22, v2, v22

    if-eqz v22, :cond_12

    const/16 v22, 0x1

    :goto_4
    add-int v8, v8, v22

    .line 2653
    :cond_5
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_7

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v22, v0

    and-int/lit8 v22, v22, 0x8

    if-eqz v22, :cond_6

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_7

    .line 2654
    :cond_6
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    add-int v22, v22, v6

    add-int/lit8 v22, v22, -0x1

    aget v22, v2, v22

    if-eqz v22, :cond_13

    const/16 v22, 0x1

    :goto_5
    add-int v8, v8, v22

    .line 2657
    :cond_7
    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v22, v0

    add-int/lit8 v22, v22, -0x1

    move/from16 v0, v18

    move/from16 v1, v22

    if-ge v0, v1, :cond_b

    .line 2658
    add-int/lit8 v22, v6, 0x1

    aget v22, v2, v22

    if-eqz v22, :cond_8

    .line 2659
    add-int/lit8 v9, v9, 0x1

    .line 2660
    add-int/lit8 v22, v6, 0x1

    aget v22, v2, v22

    if-gez v22, :cond_14

    const/16 v22, -0x1

    :goto_6
    add-int v10, v10, v22

    .line 2662
    :cond_8
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-le v0, v1, :cond_9

    .line 2663
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    sub-int v22, v6, v22

    add-int/lit8 v22, v22, 0x1

    aget v22, v2, v22

    if-eqz v22, :cond_15

    const/16 v22, 0x1

    :goto_7
    add-int v8, v8, v22

    .line 2665
    :cond_9
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_b

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v22, v0

    and-int/lit8 v22, v22, 0x8

    if-eqz v22, :cond_a

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_b

    .line 2666
    :cond_a
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    add-int v22, v22, v6

    add-int/lit8 v22, v22, 0x1

    aget v22, v2, v22

    if-eqz v22, :cond_16

    const/16 v22, 0x1

    :goto_8
    add-int v8, v8, v22

    .line 2669
    :cond_b
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-le v0, v1, :cond_c

    .line 2670
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    sub-int v22, v6, v22

    aget v22, v2, v22

    if-eqz v22, :cond_c

    .line 2671
    add-int/lit8 v16, v16, 0x1

    .line 2672
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    sub-int v22, v6, v22

    aget v22, v2, v22

    if-gez v22, :cond_17

    const/16 v22, -0x1

    :goto_9
    add-int v17, v17, v22

    .line 2675
    :cond_c
    add-int v22, v20, v21

    move-object/from16 v0, p4

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, -0x1

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_e

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v22, v0

    and-int/lit8 v22, v22, 0x8

    if-eqz v22, :cond_d

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_e

    .line 2676
    :cond_d
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    add-int v22, v22, v6

    aget v22, v2, v22

    if-eqz v22, :cond_e

    .line 2677
    add-int/lit8 v16, v16, 0x1

    .line 2678
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    add-int v22, v22, v6

    aget v22, v2, v22

    if-gez v22, :cond_18

    const/16 v22, -0x1

    :goto_a
    add-int v17, v17, v22

    .line 2681
    :cond_e
    sget-object v22, Lcom/cerience/reader/pdf/JPXStream;->sigPropContext:[[[[I

    aget-object v22, v22, v9

    aget-object v22, v22, v16

    aget-object v23, v22, v8

    if-nez p2, :cond_19

    const/16 v22, 0x1

    :goto_b
    aget v7, v23, v22

    .line 2682
    .local v7, "cx":I
    if-eqz v7, :cond_10

    .line 2683
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v22, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    invoke-virtual {v0, v7, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v22

    if-eqz v22, :cond_f

    .line 2684
    sget-object v22, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    aget-object v22, v22, v10

    aget-object v22, v22, v17

    const/16 v23, 0x0

    aget v7, v22, v23

    .line 2685
    sget-object v22, Lcom/cerience/reader/pdf/JPXStream;->signContext:[[[I

    aget-object v22, v22, v10

    aget-object v22, v22, v17

    const/16 v23, 0x1

    aget v19, v22, v23

    .line 2686
    .local v19, "xorBit":I
    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v22, v0

    move-object/from16 v0, p4

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    invoke-virtual {v0, v7, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v22

    xor-int v22, v22, v19

    if-eqz v22, :cond_1a

    .line 2687
    const/16 v22, -0x1

    aput v22, v2, v6

    .line 2692
    .end local v19    # "xorBit":I
    :cond_f
    :goto_c
    const/16 v22, 0x1

    aput-char v22, v11, v15

    .line 2641
    .end local v7    # "cx":I
    .end local v8    # "diag":I
    .end local v9    # "horiz":I
    .end local v10    # "horizSign":I
    .end local v16    # "vert":I
    .end local v17    # "vertSign":I
    :cond_10
    add-int/lit8 v21, v21, 0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v22, v0

    add-int v6, v6, v22

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v22, v0

    add-int v15, v15, v22

    goto/16 :goto_2

    .line 2648
    .restart local v8    # "diag":I
    .restart local v9    # "horiz":I
    .restart local v10    # "horizSign":I
    .restart local v16    # "vert":I
    .restart local v17    # "vertSign":I
    :cond_11
    const/16 v22, 0x1

    goto/16 :goto_3

    .line 2651
    :cond_12
    const/16 v22, 0x0

    goto/16 :goto_4

    .line 2654
    :cond_13
    const/16 v22, 0x0

    goto/16 :goto_5

    .line 2660
    :cond_14
    const/16 v22, 0x1

    goto/16 :goto_6

    .line 2663
    :cond_15
    const/16 v22, 0x0

    goto/16 :goto_7

    .line 2666
    :cond_16
    const/16 v22, 0x0

    goto/16 :goto_8

    .line 2672
    :cond_17
    const/16 v22, 0x1

    goto/16 :goto_9

    .line 2678
    :cond_18
    const/16 v22, 0x1

    goto/16 :goto_a

    :cond_19
    move/from16 v22, p3

    .line 2681
    goto/16 :goto_b

    .line 2689
    .restart local v7    # "cx":I
    .restart local v19    # "xorBit":I
    :cond_1a
    const/16 v22, 0x1

    aput v22, v2, v6

    goto :goto_c
.end method

.method calcMinScaleFactor()I
    .locals 8

    .prologue
    .line 604
    const/4 v2, 0x1

    .line 605
    .local v2, "factor":I
    const/4 v0, 0x0

    .line 606
    .local v0, "bDone":Z
    :goto_0
    if-eqz v0, :cond_0

    .line 618
    return v2

    .line 608
    :cond_0
    iget v6, p0, Lcom/cerience/reader/pdf/JPXStream;->width:I

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 609
    .local v5, "w1":I
    iget v6, p0, Lcom/cerience/reader/pdf/JPXStream;->height:I

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 610
    .local v3, "h1":I
    add-int v6, v5, v2

    add-int/lit8 v6, v6, -0x1

    div-int/2addr v6, v2

    add-int v7, v3, v2

    add-int/lit8 v7, v7, -0x1

    div-int/2addr v7, v2

    mul-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    mul-int/2addr v6, v7

    mul-int/lit8 v4, v6, 0x4

    .line 611
    .local v4, "size":I
    div-int/lit8 v6, v4, 0x4

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    iget v7, v7, Lcom/cerience/reader/pdf/BufStream;->length:I

    div-int v1, v6, v7

    .line 612
    .local v1, "compRatio":I
    const v6, 0xb71b00

    if-gt v4, v6, :cond_1

    const v6, 0x3d0900

    if-le v4, v6, :cond_2

    const/16 v6, 0xc8

    if-le v1, v6, :cond_2

    .line 613
    :cond_1
    mul-int/lit8 v2, v2, 0x2

    .line 614
    goto :goto_0

    .line 615
    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public close()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 589
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    .line 590
    iput-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    .line 591
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JPXStream;->havePalette:Z

    .line 592
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCompMap:Z

    .line 593
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JPXStream;->haveChannelDefn:Z

    .line 594
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iput-object v1, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    .line 595
    iput-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    .line 596
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    if-eqz v0, :cond_0

    .line 597
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/BufStream;->close()V

    .line 599
    :cond_0
    return-void
.end method

.method finishBitBuf()I
    .locals 1

    .prologue
    .line 3543
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    if-eqz v0, :cond_0

    .line 3544
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 3545
    iget v0, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 3547
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    return v0
.end method

.method getChar()I
    .locals 1

    .prologue
    .line 631
    const/16 v0, 0x7f

    return v0
.end method

.method getImageParams()Lcom/cerience/reader/pdf/PDFStream$ImageParams;
    .locals 15

    .prologue
    .line 833
    new-instance v12, Lcom/cerience/reader/pdf/PDFStream$ImageParams;

    invoke-direct {v12}, Lcom/cerience/reader/pdf/PDFStream$ImageParams;-><init>()V

    .line 835
    .local v12, "imageParams":Lcom/cerience/reader/pdf/PDFStream$ImageParams;
    const/4 v5, 0x0

    .line 836
    .local v5, "csPrec":I
    const/4 v10, 0x0

    .local v10, "haveCSMode":Z
    move v9, v10

    .line 837
    .local v9, "haveBPC":I
    const/16 v13, 0x8

    iput v13, v12, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    .line 838
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->reset()V

    .line 839
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->lookChar()I

    move-result v13

    const/16 v14, 0xff

    if-ne v13, v14, :cond_3

    .line 840
    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/JPXStream;->getImageParams2(Lcom/cerience/reader/pdf/PDFStream$ImageParams;)V

    .line 892
    .end local v9    # "haveBPC":I
    :cond_0
    :goto_0
    const/16 v13, 0x8

    iput v13, v12, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    .line 893
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->close()V

    .line 894
    return-object v12

    .line 843
    .local v0, "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    :cond_1
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    const v14, 0x6a703268

    if-eq v13, v14, :cond_3

    .line 845
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    const v14, 0x69686472

    if-ne v13, v14, :cond_4

    .line 846
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v7

    .local v7, "dummy":I
    const v13, 0x7fffffff

    if-eq v7, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v7

    const v13, 0x7fffffff

    if-eq v7, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v13

    iput v13, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    const v14, 0x7fffffff

    if-eq v13, v14, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v1

    .local v1, "bpc1":I
    const v13, 0x7fffffff

    if-eq v1, v13, :cond_3

    .line 847
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v7

    const v13, 0x7fffffff

    if-eq v7, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v7

    const v13, 0x7fffffff

    if-eq v7, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v7

    const v13, 0x7fffffff

    if-eq v7, v13, :cond_3

    .line 848
    const/16 v13, 0xff

    if-eq v1, v13, :cond_2

    .line 849
    add-int/lit8 v13, v1, 0x1

    iput v13, v12, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    .line 851
    :cond_2
    const/4 v9, 0x1

    .line 842
    .end local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    .end local v1    # "bpc1":I
    .end local v7    # "dummy":I
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readBoxHdr()Lcom/cerience/reader/pdf/JPXStream$BoxHdr;

    move-result-object v0

    .restart local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    if-nez v0, :cond_1

    goto :goto_0

    .line 853
    :cond_4
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    const v14, 0x636f6c72

    if-ne v13, v14, :cond_d

    .line 854
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readByte()I

    move-result v3

    .local v3, "csMeth":I
    const v13, 0x7fffffff

    if-eq v3, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readByte()I

    move-result v6

    .local v6, "csPrec1":I
    const v13, 0x7fffffff

    if-eq v6, v13, :cond_3

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readByte()I

    move-result v8

    .local v8, "dummy2":I
    const v13, 0x7fffffff

    if-eq v8, v13, :cond_3

    .line 855
    const/4 v13, 0x1

    if-ne v3, v13, :cond_c

    .line 856
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v2

    .local v2, "csEnum":I
    const v13, 0x7fffffff

    if-eq v2, v13, :cond_3

    .line 857
    const/4 v4, 0x0

    .line 858
    .local v4, "csMode1":I
    if-eqz v2, :cond_5

    const/16 v13, 0x11

    if-ne v2, v13, :cond_9

    .line 859
    :cond_5
    const/4 v4, 0x1

    .line 865
    :cond_6
    :goto_1
    if-eqz v4, :cond_8

    if-eqz v10, :cond_7

    if-le v6, v5, :cond_8

    .line 866
    :cond_7
    iput v4, v12, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    .line 867
    move v5, v6

    .line 868
    const/4 v10, 0x1

    .line 870
    :cond_8
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    add-int/lit8 v13, v13, -0x7

    if-ge v11, v13, :cond_3

    .line 871
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 870
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 860
    .end local v11    # "i":I
    :cond_9
    const/16 v13, 0xc

    if-ne v2, v13, :cond_a

    .line 861
    const/4 v4, 0x3

    .line 862
    goto :goto_1

    :cond_a
    const/16 v13, 0x10

    if-eq v2, v13, :cond_b

    const/16 v13, 0x14

    if-eq v2, v13, :cond_b

    const/16 v13, 0x15

    if-ne v2, v13, :cond_6

    .line 863
    :cond_b
    const/4 v4, 0x2

    goto :goto_1

    .line 875
    .end local v2    # "csEnum":I
    .end local v4    # "csMode1":I
    :cond_c
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_3
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    add-int/lit8 v13, v13, -0x3

    if-ge v11, v13, :cond_3

    .line 876
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 875
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 880
    .end local v3    # "csMeth":I
    .end local v6    # "csPrec1":I
    .end local v8    # "dummy2":I
    .end local v11    # "i":I
    :cond_d
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    const v14, 0x6a703263

    if-ne v13, v14, :cond_f

    .line 881
    if-eqz v9, :cond_e

    if-nez v10, :cond_0

    .line 882
    :cond_e
    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/JPXStream;->getImageParams2(Lcom/cerience/reader/pdf/PDFStream$ImageParams;)V

    goto/16 :goto_0

    .line 886
    :cond_f
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_4
    iget v13, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    if-ge v11, v13, :cond_3

    .line 887
    iget-object v13, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 886
    add-int/lit8 v11, v11, 0x1

    goto :goto_4
.end method

.method getImageParams2(Lcom/cerience/reader/pdf/PDFStream$ImageParams;)V
    .locals 11
    .param p1, "imageParams"    # Lcom/cerience/reader/pdf/PDFStream$ImageParams;

    .prologue
    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x1

    const v7, 0x7fffffff

    .line 904
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readMarkerHdr()Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;

    move-result-object v3

    .local v3, "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    if-nez v3, :cond_2

    .line 928
    :cond_1
    :goto_0
    return-void

    .line 905
    :cond_2
    iget v5, v3, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    const/16 v6, 0x51

    if-ne v5, v6, :cond_5

    .line 906
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v1

    .local v1, "dummy":I
    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    .line 907
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    .line 908
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-eq v1, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v4

    .local v4, "nComps1":I
    if-eq v4, v7, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v0

    .local v0, "bpc1":I
    if-eq v0, v7, :cond_1

    .line 909
    and-int/lit8 v5, v0, 0x7f

    add-int/lit8 v5, v5, 0x1

    iput v5, p1, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    .line 911
    if-ne v4, v8, :cond_3

    .line 912
    iput v8, p1, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    goto :goto_0

    .line 913
    :cond_3
    if-ne v4, v10, :cond_4

    .line 914
    iput v9, p1, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    goto :goto_0

    .line 915
    :cond_4
    const/4 v5, 0x4

    if-ne v4, v5, :cond_1

    .line 916
    iput v10, p1, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    goto :goto_0

    .line 921
    .end local v0    # "bpc1":I
    .end local v1    # "dummy":I
    .end local v4    # "nComps1":I
    :cond_5
    iget v5, v3, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    if-le v5, v9, :cond_0

    .line 922
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v5, v3, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v5, v5, -0x2

    if-ge v2, v5, :cond_0

    .line 923
    iget-object v5, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 922
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method getMinScaleFactor()I
    .locals 1

    .prologue
    .line 622
    iget v0, p0, Lcom/cerience/reader/pdf/JPXStream;->dsMinScaleFactor:I

    return v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    .line 816
    const/4 v0, 0x0

    return-object v0
.end method

.method initializeTile(I)V
    .locals 32
    .param p1, "tileIdx"    # I

    .prologue
    .line 2066
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v27, v0

    aget-object v24, v27, p1

    .line 2067
    .local v24, "tile":Lcom/cerience/reader/pdf/JPXStream$JPXTile;
    const/16 v27, 0x1

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->init:Z

    .line 2068
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move/from16 v27, v0

    div-int v8, p1, v27

    .line 2069
    .local v8, "i":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move/from16 v27, v0

    rem-int v9, p1, v27

    .line 2070
    .local v9, "j":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileOffset:I

    move/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    move/from16 v28, v0

    mul-int v28, v28, v9

    add-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x0:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-ge v0, v1, :cond_0

    .line 2071
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x0:I

    .line 2073
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v28, v0

    mul-int v28, v28, v8

    add-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y0:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-ge v0, v1, :cond_1

    .line 2074
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y0:I

    .line 2076
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileOffset:I

    move/from16 v27, v0

    add-int/lit8 v28, v9, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    move/from16 v29, v0

    mul-int v28, v28, v29

    add-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x1:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_2

    .line 2077
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x1:I

    .line 2079
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v27, v0

    add-int/lit8 v28, v8, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v29, v0

    mul-int v28, v28, v29

    add-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y1:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_3

    .line 2080
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y1:I

    .line 2082
    :cond_3
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    .line 2083
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    .line 2084
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->precinct:I

    .line 2085
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    .line 2086
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    .line 2087
    const/4 v7, 0x0

    .local v7, "comp":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v27, v0

    move/from16 v0, v27

    if-lt v7, v0, :cond_4

    .line 2212
    return-void

    .line 2088
    :cond_4
    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v27, v0

    aget-object v25, v27, v7

    .line 2089
    .local v25, "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v27, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_5

    .line 2090
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    .line 2092
    :cond_5
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v28, v0

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v28, v0

    div-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    .line 2093
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v28, v0

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v28, v0

    div-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    .line 2094
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->x1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v28, v0

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v28, v0

    div-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    .line 2095
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->y1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v28, v0

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v28, v0

    div-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    .line 2096
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v28, v0

    sub-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->w:I

    .line 2097
    const/16 v27, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v28, v0

    shl-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    .line 2098
    const/16 v27, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v28, v0

    shl-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbH:I

    .line 2100
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v28, v0

    sub-int v27, v27, v28

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v28, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_6

    .line 2101
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v28, v0

    sub-int v12, v27, v28

    .line 2105
    .local v12, "n":I
    :goto_1
    add-int/lit8 v27, v12, 0x8

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v25

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->buf:[I

    .line 2107
    const/16 v18, 0x0

    .local v18, "r":I
    :goto_2
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v27, v0

    move/from16 v0, v18

    move/from16 v1, v27

    if-le v0, v1, :cond_7

    .line 2087
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 2103
    .end local v12    # "n":I
    .end local v18    # "r":I
    :cond_6
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v28, v0

    sub-int v12, v27, v28

    .restart local v12    # "n":I
    goto :goto_1

    .line 2108
    .restart local v18    # "r":I
    :cond_7
    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v27, v0

    aget-object v19, v27, v18

    .line 2109
    .local v19, "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    if-nez v18, :cond_8

    move-object/from16 v0, v25

    iget v10, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    .line 2110
    .local v10, "k":I
    :goto_3
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v10

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v27, v27, v10

    move/from16 v0, v27

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x0:I

    .line 2111
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v10

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v27, v27, v10

    move/from16 v0, v27

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y0:I

    .line 2112
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v10

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v27, v27, v10

    move/from16 v0, v27

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x1:I

    .line 2113
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v10

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v27, v27, v10

    move/from16 v0, v27

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y1:I

    .line 2114
    if-nez v18, :cond_9

    .line 2115
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x0:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2116
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y0:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2117
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x1:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2118
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y1:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2133
    :goto_4
    const/16 v27, 0x1

    move/from16 v0, v27

    new-array v0, v0, [Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v19

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    .line 2134
    const/16 v16, 0x0

    .local v16, "pre":I
    :goto_5
    const/16 v27, 0x1

    move/from16 v0, v16

    move/from16 v1, v27

    if-lt v0, v1, :cond_a

    .line 2107
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_2

    .line 2109
    .end local v10    # "k":I
    .end local v16    # "pre":I
    :cond_8
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v27, v0

    sub-int v27, v27, v18

    add-int/lit8 v10, v27, 0x1

    goto/16 :goto_3

    .line 2120
    .restart local v10    # "k":I
    :cond_9
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2121
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y0:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2122
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2123
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y1:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2124
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x0:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2125
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2126
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x1:I

    move/from16 v29, v0

    aput v29, v27, v28

    .line 2127
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2128
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2129
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v27, v0

    const/16 v28, 0x2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2130
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x1:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    .line 2131
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v27, v0

    const/16 v28, 0x2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v29, v0

    const/16 v30, 0x1

    add-int/lit8 v31, v10, -0x1

    shl-int v30, v30, v31

    sub-int v29, v29, v30

    const/16 v30, 0x1

    shl-int v30, v30, v10

    add-int v29, v29, v30

    add-int/lit8 v29, v29, -0x1

    shr-int v29, v29, v10

    aput v29, v27, v28

    goto/16 :goto_4

    .line 2135
    .restart local v16    # "pre":I
    :cond_a
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v27, v0

    new-instance v28, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;)V

    aput-object v28, v27, v16

    .line 2136
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v27, v0

    aget-object v17, v27, v16

    .line 2137
    .local v17, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x0:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->x0:I

    .line 2138
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y0:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->y0:I

    .line 2139
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x1:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->x1:I

    .line 2140
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y1:I

    move/from16 v27, v0

    move/from16 v0, v27

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->y1:I

    .line 2141
    if-nez v18, :cond_b

    const/4 v13, 0x1

    .line 2142
    .local v13, "nSBs":I
    :goto_6
    new-array v0, v13, [Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    .line 2143
    const/16 v20, 0x0

    .local v20, "sb":I
    :goto_7
    move/from16 v0, v20

    if-lt v0, v13, :cond_c

    .line 2134
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_5

    .line 2141
    .end local v13    # "nSBs":I
    .end local v20    # "sb":I
    :cond_b
    const/4 v13, 0x3

    goto :goto_6

    .line 2144
    .restart local v13    # "nSBs":I
    .restart local v20    # "sb":I
    :cond_c
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v27, v0

    new-instance v28, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXSubband;)V

    aput-object v28, v27, v20

    .line 2145
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v27, v0

    aget-object v23, v27, v20

    .line 2146
    .local v23, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v27, v0

    aget v27, v27, v20

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    .line 2147
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v27, v0

    aget v27, v27, v20

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    .line 2148
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v27, v0

    aget v27, v27, v20

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    .line 2149
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v27, v0

    aget v27, v27, v20

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    .line 2150
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    move/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v29, v0

    shl-int v28, v28, v29

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v28, v0

    shr-int v27, v27, v28

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v28, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v29, v0

    shr-int v28, v28, v29

    sub-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    .line 2151
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    move/from16 v27, v0

    const/16 v28, 0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v29, v0

    shl-int v28, v28, v29

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v28, v0

    shr-int v27, v27, v28

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v28, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v29, v0

    shr-int v28, v28, v29

    sub-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    .line 2152
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v27, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_d

    move-object/from16 v0, v23

    iget v12, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    .line 2153
    :goto_8
    const/16 v27, 0x0

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    add-int/lit8 v12, v12, -0x1

    :goto_9
    if-gtz v12, :cond_e

    .line 2154
    const/4 v12, 0x0

    .line 2155
    move-object/from16 v0, v23

    iget v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    .local v11, "level":I
    :goto_a
    if-gez v11, :cond_f

    .line 2160
    new-array v0, v12, [Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    .line 2161
    new-array v0, v12, [Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    .line 2162
    const/4 v10, 0x0

    :goto_b
    if-lt v10, v12, :cond_10

    .line 2170
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v27, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v28, v0

    mul-int v27, v27, v28

    move/from16 v0, v27

    new-array v0, v0, [Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .line 2171
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v28, v0

    shr-int v21, v27, v28

    .line 2172
    .local v21, "sbx0":I
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v28, v0

    shr-int v22, v27, v28

    .line 2173
    .local v22, "sby0":I
    move-object/from16 v0, v23

    iget-object v3, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .line 2174
    .local v3, "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    const/4 v4, 0x0

    .line 2175
    .local v4, "cbOffset":I
    const/4 v6, 0x0

    .local v6, "cbY":I
    :goto_c
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v27, v0

    move/from16 v0, v27

    if-lt v6, v0, :cond_11

    .line 2143
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_7

    .line 2152
    .end local v3    # "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v4    # "cbOffset":I
    .end local v6    # "cbY":I
    .end local v11    # "level":I
    .end local v21    # "sbx0":I
    .end local v22    # "sby0":I
    :cond_d
    move-object/from16 v0, v23

    iget v12, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    goto :goto_8

    .line 2153
    :cond_e
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    move/from16 v27, v0

    add-int/lit8 v27, v27, 0x1

    move/from16 v0, v27

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    shr-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 2156
    .restart local v11    # "level":I
    :cond_f
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v11

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v14, v27, v11

    .line 2157
    .local v14, "nx":I
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v27, v0

    const/16 v28, 0x1

    shl-int v28, v28, v11

    add-int v27, v27, v28

    add-int/lit8 v27, v27, -0x1

    shr-int v15, v27, v11

    .line 2158
    .local v15, "ny":I
    mul-int v27, v14, v15

    add-int v12, v12, v27

    .line 2155
    add-int/lit8 v11, v11, -0x1

    goto/16 :goto_a

    .line 2163
    .end local v14    # "nx":I
    .end local v15    # "ny":I
    :cond_10
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    new-instance v28, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;)V

    aput-object v28, v27, v10

    .line 2164
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    aget-object v27, v27, v10

    const/16 v28, 0x0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    .line 2165
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    aget-object v27, v27, v10

    const/16 v28, 0x0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2166
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    new-instance v28, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;)V

    aput-object v28, v27, v10

    .line 2167
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    aget-object v27, v27, v10

    const/16 v28, 0x0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    .line 2168
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v27, v0

    aget-object v27, v27, v10

    const/16 v28, 0x0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2162
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_b

    .line 2176
    .restart local v3    # "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .restart local v4    # "cbOffset":I
    .restart local v6    # "cbY":I
    .restart local v21    # "sbx0":I
    .restart local v22    # "sby0":I
    :cond_11
    const/4 v5, 0x0

    .local v5, "cbX":I
    :goto_d
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v27, v0

    move/from16 v0, v27

    if-lt v5, v0, :cond_12

    .line 2175
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_c

    .line 2177
    :cond_12
    new-instance v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    const/16 v27, 0x0

    move-object/from16 v0, v27

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V

    aput-object v2, v3, v4

    .line 2178
    .local v2, "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    add-int v27, v21, v5

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v28, v0

    shl-int v27, v27, v28

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    .line 2179
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v28, v0

    add-int v27, v27, v28

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    .line 2180
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v27, v0

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_13

    .line 2181
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    .line 2183
    :cond_13
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    move/from16 v27, v0

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-ge v0, v1, :cond_14

    .line 2184
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    .line 2186
    :cond_14
    add-int v27, v22, v6

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v28, v0

    shl-int v27, v27, v28

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    .line 2187
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbH:I

    move/from16 v28, v0

    add-int v27, v27, v28

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    .line 2188
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v27, v0

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-le v0, v1, :cond_15

    .line 2189
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    .line 2191
    :cond_15
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    move/from16 v27, v0

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v28, v0

    move/from16 v0, v27

    move/from16 v1, v28

    if-ge v0, v1, :cond_16

    .line 2192
    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    .line 2194
    :cond_16
    const/16 v27, 0x0

    move/from16 v0, v27

    iput-boolean v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->seen:Z

    .line 2195
    const/16 v27, 0x3

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->lBlock:I

    .line 2196
    const/16 v27, 0x2

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    .line 2197
    const/16 v27, 0x0

    move/from16 v0, v27

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nZeroBitPlanes:I

    .line 2198
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v27, v0

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    .line 2199
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v27, v0

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLenSize:[I

    .line 2200
    const/16 v26, 0x0

    .local v26, "x":I
    :goto_e
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-lt v0, v1, :cond_17

    .line 2203
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v27, v0

    const/16 v28, 0x1

    filled-new-array/range {v27 .. v28}, [I

    move-result-object v27

    sget-object v28, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v28

    move-object/from16 v1, v27

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v27

    check-cast v27, [[I

    move-object/from16 v0, v27

    iput-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    .line 2204
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v27, v0

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataOffset:[I

    .line 2205
    add-int/lit8 v4, v4, 0x1

    .line 2176
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_d

    .line 2201
    :cond_17
    iget-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLenSize:[I

    move-object/from16 v27, v0

    const/16 v28, 0x1

    aput v28, v27, v26

    .line 2200
    add-int/lit8 v26, v26, 0x1

    goto :goto_e
.end method

.method initializeTileDsFactor(I)V
    .locals 21
    .param p1, "tileIdx"    # I

    .prologue
    .line 2227
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v16, v18, p1

    .line 2228
    .local v16, "tile":Lcom/cerience/reader/pdf/JPXStream$JPXTile;
    const/4 v7, 0x0

    .local v7, "comp":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-lt v7, v0, :cond_0

    .line 2262
    return-void

    .line 2229
    :cond_0
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v17, v18, v7

    .line 2230
    .local v17, "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->w:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int/lit8 v18, v18, -0x1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v19, v0

    div-int v18, v18, v19

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    .line 2231
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y1:I

    move/from16 v18, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    move/from16 v19, v0

    sub-int v18, v18, v19

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int/lit8 v18, v18, -0x1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v19, v0

    div-int v18, v18, v19

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    .line 2232
    const/4 v11, 0x0

    .local v11, "r":I
    :goto_1
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-le v11, v0, :cond_1

    .line 2228
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 2233
    :cond_1
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v18, v0

    aget-object v12, v18, v11

    .line 2234
    .local v12, "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    const/4 v9, 0x0

    .local v9, "pre":I
    :goto_2
    const/16 v18, 0x1

    move/from16 v0, v18

    if-lt v9, v0, :cond_2

    .line 2232
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 2235
    :cond_2
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v18, v0

    aget-object v10, v18, v9

    .line 2236
    .local v10, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    if-nez v11, :cond_3

    const/4 v8, 0x1

    .line 2237
    .local v8, "nSBs":I
    :goto_3
    const/4 v13, 0x0

    .local v13, "sb":I
    :goto_4
    if-lt v13, v8, :cond_4

    .line 2234
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 2236
    .end local v8    # "nSBs":I
    .end local v13    # "sb":I
    :cond_3
    const/4 v8, 0x3

    goto :goto_3

    .line 2238
    .restart local v8    # "nSBs":I
    .restart local v13    # "sb":I
    :cond_4
    iget-object v0, v10, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v18, v0

    aget-object v15, v18, v13

    .line 2239
    .local v15, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    if-nez v11, :cond_5

    .line 2240
    const/4 v14, 0x0

    .line 2249
    .local v14, "sbCoeffsOffset":I
    :goto_5
    iget-object v3, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .line 2250
    .local v3, "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    const/4 v4, 0x0

    .line 2251
    .local v4, "cbOffset":I
    const/4 v6, 0x0

    .local v6, "cbY":I
    :goto_6
    iget v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-lt v6, v0, :cond_8

    .line 2237
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 2241
    .end local v3    # "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v4    # "cbOffset":I
    .end local v6    # "cbY":I
    .end local v14    # "sbCoeffsOffset":I
    :cond_5
    if-nez v13, :cond_6

    .line 2242
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v18, v0

    const/16 v19, 0x1

    aget v18, v18, v19

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v19, v0

    const/16 v20, 0x1

    aget v19, v19, v20

    sub-int v14, v18, v19

    .line 2243
    .restart local v14    # "sbCoeffsOffset":I
    goto :goto_5

    .end local v14    # "sbCoeffsOffset":I
    :cond_6
    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v13, v0, :cond_7

    .line 2244
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget v18, v18, v19

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v19, v0

    const/16 v20, 0x0

    aget v19, v19, v20

    sub-int v18, v18, v19

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v19, v0

    mul-int v14, v18, v19

    .line 2245
    .restart local v14    # "sbCoeffsOffset":I
    goto :goto_5

    .line 2246
    .end local v14    # "sbCoeffsOffset":I
    :cond_7
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget v18, v18, v19

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    move-object/from16 v19, v0

    const/16 v20, 0x0

    aget v19, v19, v20

    sub-int v18, v18, v19

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v19, v0

    mul-int v18, v18, v19

    .line 2247
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    move-object/from16 v19, v0

    const/16 v20, 0x1

    aget v19, v19, v20

    .line 2246
    add-int v18, v18, v19

    .line 2247
    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    move-object/from16 v19, v0

    const/16 v20, 0x1

    aget v19, v19, v20

    .line 2246
    sub-int v14, v18, v19

    .restart local v14    # "sbCoeffsOffset":I
    goto :goto_5

    .line 2252
    .restart local v3    # "cbArray":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .restart local v4    # "cbOffset":I
    .restart local v6    # "cbY":I
    :cond_8
    const/4 v5, 0x0

    .local v5, "cbX":I
    :goto_7
    iget v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-lt v5, v0, :cond_9

    .line 2251
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 2253
    :cond_9
    aget-object v2, v3, v4

    .line 2254
    .local v2, "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v18, v0

    iget v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v19, v0

    sub-int v18, v18, v19

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v19, v0

    mul-int v18, v18, v19

    add-int v18, v18, v14

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v19, v0

    iget v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v20, v0

    sub-int v19, v19, v20

    add-int v18, v18, v19

    move/from16 v0, v18

    iput v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .line 2255
    add-int/lit8 v4, v4, 0x1

    .line 2252
    add-int/lit8 v5, v5, 0x1

    goto :goto_7
.end method

.method inverseMultiCompAndDC(Lcom/cerience/reader/pdf/JPXStream$JPXTile;)Z
    .locals 27
    .param p1, "tile"    # Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    .prologue
    .line 3267
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->multiComp:I

    move/from16 v21, v0

    const/16 v22, 0x1

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_2

    .line 3268
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v21, v0

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v21, v0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v22, v0

    const/16 v23, 0x1

    aget-object v22, v22, v23

    move-object/from16 v0, v22

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v21, v0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v22, v0

    const/16 v23, 0x1

    aget-object v22, v22, v23

    move-object/from16 v0, v22

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_0

    .line 3269
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x1

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v21, v0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v22, v0

    const/16 v23, 0x2

    aget-object v22, v22, v23

    move-object/from16 v0, v22

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x1

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v21, v0

    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v22, v0

    const/16 v23, 0x2

    aget-object v22, v22, v23

    move-object/from16 v0, v22

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_1

    .line 3270
    :cond_0
    const/16 v21, 0x0

    .line 3363
    :goto_0
    return v21

    .line 3274
    :cond_1
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v21, v0

    if-nez v21, :cond_5

    .line 3275
    const/4 v12, 0x0

    .line 3276
    .local v12, "j":I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v9, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3277
    .local v9, "dataPtr0":[I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x1

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v10, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3278
    .local v10, "dataPtr1":[I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x2

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3279
    .local v11, "dataPtr2":[I
    const/16 v19, 0x0

    .local v19, "y":I
    :goto_1
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v21, v0

    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_3

    .line 3313
    .end local v9    # "dataPtr0":[I
    .end local v10    # "dataPtr1":[I
    .end local v11    # "dataPtr2":[I
    .end local v12    # "j":I
    .end local v19    # "y":I
    :cond_2
    const/4 v3, 0x0

    .local v3, "comp":I
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v3, v0, :cond_7

    .line 3363
    const/16 v21, 0x1

    goto :goto_0

    .line 3280
    .end local v3    # "comp":I
    .restart local v9    # "dataPtr0":[I
    .restart local v10    # "dataPtr1":[I
    .restart local v11    # "dataPtr2":[I
    .restart local v12    # "j":I
    .restart local v19    # "y":I
    :cond_3
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    .line 3281
    .local v18, "xEnd":I
    const/16 v17, 0x0

    .local v17, "x":I
    :goto_3
    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_4

    .line 3279
    add-int/lit8 v19, v19, 0x1

    goto :goto_1

    .line 3282
    :cond_4
    aget v4, v9, v12

    .line 3283
    .local v4, "d0":I
    aget v5, v10, v12

    .line 3284
    .local v5, "d1":I
    aget v6, v11, v12

    .line 3285
    .local v6, "d2":I
    int-to-double v0, v4

    move-wide/from16 v21, v0

    const-wide v23, 0x3ff66e978d4fdf3bL    # 1.402

    int-to-double v0, v6

    move-wide/from16 v25, v0

    mul-double v23, v23, v25

    add-double v21, v21, v23

    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    add-double v21, v21, v23

    move-wide/from16 v0, v21

    double-to-int v0, v0

    move/from16 v21, v0

    aput v21, v9, v12

    .line 3286
    int-to-double v0, v4

    move-wide/from16 v21, v0

    const-wide v23, 0x3fd60639d5e4a383L    # 0.34413

    int-to-double v0, v5

    move-wide/from16 v25, v0

    mul-double v23, v23, v25

    sub-double v21, v21, v23

    const-wide v23, 0x3fe6da3c21187e7cL    # 0.71414

    int-to-double v0, v6

    move-wide/from16 v25, v0

    mul-double v23, v23, v25

    sub-double v21, v21, v23

    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    add-double v21, v21, v23

    move-wide/from16 v0, v21

    double-to-int v0, v0

    move/from16 v21, v0

    aput v21, v10, v12

    .line 3287
    int-to-double v0, v4

    move-wide/from16 v21, v0

    const-wide v23, 0x3ffc5a1cac083127L    # 1.772

    int-to-double v0, v5

    move-wide/from16 v25, v0

    mul-double v23, v23, v25

    add-double v21, v21, v23

    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    add-double v21, v21, v23

    move-wide/from16 v0, v21

    double-to-int v0, v0

    move/from16 v21, v0

    aput v21, v11, v12

    .line 3288
    add-int/lit8 v12, v12, 0x1

    .line 3281
    add-int/lit8 v17, v17, 0x1

    goto :goto_3

    .line 3293
    .end local v4    # "d0":I
    .end local v5    # "d1":I
    .end local v6    # "d2":I
    .end local v9    # "dataPtr0":[I
    .end local v10    # "dataPtr1":[I
    .end local v11    # "dataPtr2":[I
    .end local v12    # "j":I
    .end local v17    # "x":I
    .end local v18    # "xEnd":I
    .end local v19    # "y":I
    :cond_5
    const/4 v12, 0x0

    .line 3294
    .restart local v12    # "j":I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v9, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3295
    .restart local v9    # "dataPtr0":[I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x1

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v10, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3296
    .restart local v10    # "dataPtr1":[I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x2

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget-object v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3297
    .restart local v11    # "dataPtr2":[I
    const/16 v19, 0x0

    .restart local v19    # "y":I
    :goto_4
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v21, v0

    move/from16 v0, v19

    move/from16 v1, v21

    if-ge v0, v1, :cond_2

    .line 3298
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    .line 3299
    .restart local v18    # "xEnd":I
    const/16 v17, 0x0

    .restart local v17    # "x":I
    :goto_5
    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_6

    .line 3297
    add-int/lit8 v19, v19, 0x1

    goto :goto_4

    .line 3300
    :cond_6
    aget v4, v9, v12

    .line 3301
    .restart local v4    # "d0":I
    aget v5, v10, v12

    .line 3302
    .restart local v5    # "d1":I
    aget v6, v11, v12

    .line 3303
    .restart local v6    # "d2":I
    add-int v21, v6, v5

    shr-int/lit8 v21, v21, 0x2

    sub-int v15, v4, v21

    .local v15, "t":I
    aput v15, v10, v12

    .line 3304
    add-int v21, v6, v15

    aput v21, v9, v12

    .line 3305
    add-int v21, v5, v15

    aput v21, v11, v12

    .line 3306
    add-int/lit8 v12, v12, 0x1

    .line 3299
    add-int/lit8 v17, v17, 0x1

    goto :goto_5

    .line 3314
    .end local v4    # "d0":I
    .end local v5    # "d1":I
    .end local v6    # "d2":I
    .end local v9    # "dataPtr0":[I
    .end local v10    # "dataPtr1":[I
    .end local v11    # "dataPtr2":[I
    .end local v12    # "j":I
    .end local v15    # "t":I
    .end local v17    # "x":I
    .end local v18    # "xEnd":I
    .end local v19    # "y":I
    .restart local v3    # "comp":I
    :cond_7
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v21, v0

    aget-object v16, v21, v3

    .line 3317
    .local v16, "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    move-object/from16 v0, v16

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->sgned:Z

    move/from16 v21, v0

    if-eqz v21, :cond_e

    .line 3318
    const/16 v21, 0x1

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v22, v0

    add-int/lit8 v22, v22, -0x1

    shl-int v21, v21, v22

    move/from16 v0, v21

    neg-int v14, v0

    .line 3319
    .local v14, "minVal":I
    const/16 v21, 0x1

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v22, v0

    add-int/lit8 v22, v22, -0x1

    shl-int v21, v21, v22

    add-int/lit8 v13, v21, -0x1

    .line 3320
    .local v13, "maxVal":I
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3321
    .local v8, "dataPtr":[I
    const/4 v7, 0x0

    .line 3322
    .local v7, "dataOffset":I
    const/16 v19, 0x0

    .restart local v19    # "y":I
    :goto_6
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v21, v0

    move/from16 v0, v19

    move/from16 v1, v21

    if-lt v0, v1, :cond_9

    .line 3313
    .end local v14    # "minVal":I
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 3323
    .restart local v14    # "minVal":I
    :cond_9
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    .line 3324
    .restart local v18    # "xEnd":I
    const/16 v17, 0x0

    .restart local v17    # "x":I
    :goto_7
    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_a

    .line 3322
    add-int/lit8 v19, v19, 0x1

    goto :goto_6

    .line 3325
    :cond_a
    aget v2, v8, v7

    .line 3326
    .local v2, "coeff":I
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v21, v0

    if-nez v21, :cond_b

    .line 3327
    shr-int/lit8 v2, v2, 0x3

    .line 3329
    :cond_b
    if-ge v2, v14, :cond_d

    .line 3330
    move v2, v14

    .line 3334
    :cond_c
    :goto_8
    aput v2, v8, v7

    .line 3335
    add-int/lit8 v7, v7, 0x1

    .line 3324
    add-int/lit8 v17, v17, 0x1

    goto :goto_7

    .line 3331
    :cond_d
    if-le v2, v13, :cond_c

    .line 3332
    move v2, v13

    goto :goto_8

    .line 3340
    .end local v2    # "coeff":I
    .end local v7    # "dataOffset":I
    .end local v8    # "dataPtr":[I
    .end local v13    # "maxVal":I
    .end local v14    # "minVal":I
    .end local v17    # "x":I
    .end local v18    # "xEnd":I
    .end local v19    # "y":I
    :cond_e
    const/16 v21, 0x1

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v22, v0

    shl-int v21, v21, v22

    add-int/lit8 v13, v21, -0x1

    .line 3341
    .restart local v13    # "maxVal":I
    const/16 v21, 0x1

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v22, v0

    add-int/lit8 v22, v22, -0x1

    shl-int v20, v21, v22

    .line 3342
    .local v20, "zeroVal":I
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 3343
    .restart local v8    # "dataPtr":[I
    const/4 v7, 0x0

    .line 3344
    .restart local v7    # "dataOffset":I
    const/16 v19, 0x0

    .restart local v19    # "y":I
    :goto_9
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v21, v0

    move/from16 v0, v19

    move/from16 v1, v21

    if-ge v0, v1, :cond_8

    .line 3345
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v18, v0

    .line 3346
    .restart local v18    # "xEnd":I
    const/16 v17, 0x0

    .restart local v17    # "x":I
    :goto_a
    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_f

    .line 3344
    add-int/lit8 v19, v19, 0x1

    goto :goto_9

    .line 3347
    :cond_f
    aget v2, v8, v7

    .line 3348
    .restart local v2    # "coeff":I
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v21, v0

    if-nez v21, :cond_10

    .line 3349
    shr-int/lit8 v2, v2, 0x3

    .line 3351
    :cond_10
    add-int v2, v2, v20

    .line 3352
    if-gez v2, :cond_12

    .line 3353
    const/4 v2, 0x0

    .line 3357
    :cond_11
    :goto_b
    aput v2, v8, v7

    .line 3358
    add-int/lit8 v7, v7, 0x1

    .line 3346
    add-int/lit8 v17, v17, 0x1

    goto :goto_a

    .line 3354
    :cond_12
    if-le v2, v13, :cond_11

    .line 3355
    move v2, v13

    goto :goto_b
.end method

.method inverseTransform(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;)V
    .locals 32
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    .prologue
    .line 2916
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    aget-object v18, v28, v29

    .line 2917
    .local v18, "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    aget-object v15, v28, v29

    .line 2918
    .local v15, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    iget-object v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    aget-object v21, v28, v29

    .line 2921
    .local v21, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v28, v0

    and-int/lit8 v16, v28, 0x1f

    .line 2922
    .local v16, "qStyle":I
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v28, v0

    shr-int/lit8 v28, v28, 0x5

    and-int/lit8 v12, v28, 0x7

    .line 2923
    .local v12, "guard":I
    if-nez v16, :cond_1

    .line 2924
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v28, v0

    const/16 v29, 0x0

    aget v28, v28, v29

    shr-int/lit8 v28, v28, 0x3

    and-int/lit8 v11, v28, 0x1f

    .line 2925
    .local v11, "eps":I
    add-int v28, v12, v11

    add-int/lit8 v19, v28, -0x1

    .line 2926
    .local v19, "shift":I
    const-wide/16 v13, 0x0

    .line 2931
    .end local v11    # "eps":I
    .local v13, "mu":D
    :goto_0
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v28, v0

    if-nez v28, :cond_0

    .line 2932
    add-int/lit8 v19, v19, 0x3

    .line 2936
    :cond_0
    move-object/from16 v0, v21

    iget-object v4, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .line 2937
    .local v4, "cb":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    const/4 v5, 0x0

    .line 2938
    .local v5, "cbOffset":I
    const/4 v7, 0x0

    .local v7, "cbY":I
    :goto_1
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v28, v0

    move/from16 v0, v28

    if-lt v7, v0, :cond_2

    .line 2972
    const/16 v17, 0x1

    .local v17, "r":I
    :goto_2
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v28, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    move/from16 v0, v17

    move/from16 v1, v28

    if-le v0, v1, :cond_a

    .line 2980
    return-void

    .line 2928
    .end local v4    # "cb":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v5    # "cbOffset":I
    .end local v7    # "cbY":I
    .end local v13    # "mu":D
    .end local v17    # "r":I
    .end local v19    # "shift":I
    :cond_1
    add-int/lit8 v28, v12, -0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v29, v0

    add-int v19, v28, v29

    .line 2929
    .restart local v19    # "shift":I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v28, v0

    const/16 v29, 0x0

    aget v28, v28, v29

    move/from16 v0, v28

    and-int/lit16 v0, v0, 0x7ff

    move/from16 v28, v0

    move/from16 v0, v28

    add-int/lit16 v0, v0, 0x800

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-double v0, v0

    move-wide/from16 v28, v0

    const-wide/high16 v30, 0x40a0000000000000L    # 2048.0

    div-double v13, v28, v30

    .restart local v13    # "mu":D
    goto :goto_0

    .line 2939
    .restart local v4    # "cb":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .restart local v5    # "cbOffset":I
    .restart local v7    # "cbY":I
    :cond_2
    const/4 v6, 0x0

    .local v6, "cbX":I
    :goto_3
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v28, v0

    move/from16 v0, v28

    if-lt v6, v0, :cond_3

    .line 2938
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 2940
    :cond_3
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v27, v0

    .local v27, "y":I
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v9, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .local v9, "coeff0Offset":I
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget-object v8, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .local v8, "coeff":[I
    const/16 v23, 0x0

    .local v23, "touched0Offset":I
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    move-object/from16 v22, v0

    .line 2941
    .local v22, "touched":[C
    :goto_4
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v28, v0

    .line 2940
    move/from16 v0, v27

    move/from16 v1, v28

    if-lt v0, v1, :cond_4

    .line 2967
    add-int/lit8 v5, v5, 0x1

    .line 2939
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 2942
    :cond_4
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v26, v0

    .local v26, "x":I
    move v10, v9

    .local v10, "coeffOffset":I
    move/from16 v24, v23

    .line 2943
    .local v24, "touchedOffset":I
    :goto_5
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v28, v0

    .line 2942
    move/from16 v0, v26

    move/from16 v1, v28

    if-lt v0, v1, :cond_5

    .line 2941
    add-int/lit8 v27, v27, 0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v28, v0

    add-int v9, v9, v28

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v28, v0

    add-int v23, v23, v28

    goto :goto_4

    .line 2944
    :cond_5
    aget v25, v8, v10

    .line 2945
    .local v25, "val":I
    if-eqz v25, :cond_6

    .line 2946
    aget-object v28, v4, v5

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nZeroBitPlanes:I

    move/from16 v28, v0

    aget-object v29, v4, v5

    move-object/from16 v0, v29

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->len:I

    move/from16 v29, v0

    add-int v28, v28, v29

    aget-char v29, v22, v24

    add-int v28, v28, v29

    sub-int v20, v19, v28

    .line 2947
    .local v20, "shift2":I
    if-lez v20, :cond_8

    .line 2948
    if-gez v25, :cond_7

    .line 2949
    shl-int v28, v25, v20

    const/16 v29, 0x1

    add-int/lit8 v30, v20, -0x1

    shl-int v29, v29, v30

    sub-int v25, v28, v29

    .line 2956
    :goto_6
    if-nez v16, :cond_9

    .line 2957
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v28, v0

    if-nez v28, :cond_6

    .line 2958
    and-int/lit8 v25, v25, -0x8

    .line 2964
    .end local v20    # "shift2":I
    :cond_6
    :goto_7
    aput v25, v8, v10

    .line 2943
    add-int/lit8 v26, v26, 0x1

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v24, v24, 0x1

    goto :goto_5

    .line 2951
    .restart local v20    # "shift2":I
    :cond_7
    shl-int v28, v25, v20

    const/16 v29, 0x1

    add-int/lit8 v30, v20, -0x1

    shl-int v29, v29, v30

    add-int v25, v28, v29

    .line 2953
    goto :goto_6

    .line 2954
    :cond_8
    move/from16 v0, v20

    neg-int v0, v0

    move/from16 v28, v0

    shr-int v25, v25, v28

    goto :goto_6

    .line 2961
    :cond_9
    move/from16 v0, v25

    int-to-double v0, v0

    move-wide/from16 v28, v0

    mul-double v28, v28, v13

    move-wide/from16 v0, v28

    double-to-int v0, v0

    move/from16 v25, v0

    goto :goto_7

    .line 2973
    .end local v6    # "cbX":I
    .end local v8    # "coeff":[I
    .end local v9    # "coeff0Offset":I
    .end local v10    # "coeffOffset":I
    .end local v20    # "shift2":I
    .end local v22    # "touched":[C
    .end local v23    # "touched0Offset":I
    .end local v24    # "touchedOffset":I
    .end local v25    # "val":I
    .end local v26    # "x":I
    .end local v27    # "y":I
    .restart local v17    # "r":I
    :cond_a
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v28, v0

    aget-object v18, v28, v17

    .line 2978
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v17

    move-object/from16 v3, v18

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JPXStream;->inverseTransformLevel(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;ILcom/cerience/reader/pdf/JPXStream$JPXResLevel;)V

    .line 2972
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_2
.end method

.method inverseTransform1D(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;[III)V
    .locals 7
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "data"    # [I
    .param p3, "offset"    # I
    .param p4, "n"    # I

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x4

    .line 3172
    const/4 v3, 0x1

    if-ne p4, v3, :cond_1

    .line 3173
    if-ne p3, v5, :cond_0

    .line 3174
    aget v3, p2, v6

    shr-int/lit8 v3, v3, 0x1

    aput v3, p2, v6

    .line 3255
    :cond_0
    return-void

    .line 3177
    :cond_1
    add-int v0, p3, p4

    .line 3180
    .local v0, "end":I
    add-int/lit8 v3, v0, -0x2

    aget v3, p2, v3

    aput v3, p2, v0

    .line 3181
    const/4 v3, 0x2

    if-ne p4, v3, :cond_4

    .line 3182
    add-int/lit8 v3, v0, 0x1

    add-int/lit8 v4, p3, 0x1

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3183
    add-int/lit8 v3, v0, 0x2

    aget v4, p2, p3

    aput v4, p2, v3

    .line 3184
    add-int/lit8 v3, v0, 0x3

    add-int/lit8 v4, p3, 0x1

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3201
    :goto_0
    add-int/lit8 v3, p3, -0x1

    add-int/lit8 v4, p3, 0x1

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3202
    add-int/lit8 v3, p3, -0x2

    add-int/lit8 v4, p3, 0x2

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3203
    add-int/lit8 v3, p3, -0x3

    add-int/lit8 v4, p3, 0x3

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3204
    if-ne p3, v5, :cond_2

    .line 3205
    add-int/lit8 v3, p3, 0x4

    aget v3, p2, v3

    aput v3, p2, v6

    .line 3210
    :cond_2
    iget v3, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    if-nez v3, :cond_b

    .line 3212
    add-int/lit8 v1, v0, 0x2

    .line 3213
    .local v1, "endLoop":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v1, :cond_7

    .line 3219
    add-int/lit8 v3, v1, 0x1

    if-gt v2, v3, :cond_3

    .line 3220
    aget v3, p2, v2

    mul-int/lit16 v3, v3, 0xd02

    shr-int/lit8 v3, v3, 0xc

    aput v3, p2, v2

    .line 3223
    :cond_3
    add-int/lit8 v1, v0, 0x2

    .line 3224
    const/4 v2, 0x1

    :goto_2
    if-le v2, v1, :cond_8

    .line 3228
    add-int/lit8 v1, v0, 0x1

    .line 3229
    const/4 v2, 0x2

    :goto_3
    if-le v2, v1, :cond_9

    .line 3233
    const/4 v2, 0x3

    :goto_4
    if-le v2, v0, :cond_a

    .line 3237
    add-int/lit8 v1, v0, -0x1

    .line 3238
    const/4 v2, 0x4

    :goto_5
    if-gt v2, v1, :cond_0

    .line 3239
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    mul-int/lit16 v4, v4, -0x1961

    shr-int/lit8 v4, v4, 0xc

    sub-int/2addr v3, v4

    aput v3, p2, v2

    .line 3238
    add-int/lit8 v2, v2, 0x2

    goto :goto_5

    .line 3186
    .end local v1    # "endLoop":I
    .end local v2    # "i":I
    :cond_4
    add-int/lit8 v3, v0, 0x1

    add-int/lit8 v4, v0, -0x3

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3187
    const/4 v3, 0x3

    if-ne p4, v3, :cond_5

    .line 3188
    add-int/lit8 v3, v0, 0x2

    add-int/lit8 v4, p3, 0x1

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3189
    add-int/lit8 v3, v0, 0x3

    add-int/lit8 v4, p3, 0x2

    aget v4, p2, v4

    aput v4, p2, v3

    goto :goto_0

    .line 3191
    :cond_5
    add-int/lit8 v3, v0, 0x2

    add-int/lit8 v4, v0, -0x4

    aget v4, p2, v4

    aput v4, p2, v3

    .line 3192
    if-ne p4, v5, :cond_6

    .line 3193
    add-int/lit8 v3, v0, 0x3

    add-int/lit8 v4, p3, 0x1

    aget v4, p2, v4

    aput v4, p2, v3

    goto/16 :goto_0

    .line 3195
    :cond_6
    add-int/lit8 v3, v0, 0x3

    add-int/lit8 v4, v0, -0x5

    aget v4, p2, v4

    aput v4, p2, v3

    goto/16 :goto_0

    .line 3214
    .restart local v1    # "endLoop":I
    .restart local v2    # "i":I
    :cond_7
    aget v3, p2, v2

    mul-int/lit16 v3, v3, 0xd02

    shr-int/lit8 v3, v3, 0xc

    aput v3, p2, v2

    .line 3215
    add-int/lit8 v2, v2, 0x1

    .line 3216
    aget v3, p2, v2

    mul-int/lit16 v3, v3, 0x13af

    shr-int/lit8 v3, v3, 0xc

    aput v3, p2, v2

    .line 3217
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 3225
    :cond_8
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    mul-int/lit16 v4, v4, 0x719

    shr-int/lit8 v4, v4, 0xc

    sub-int/2addr v3, v4

    aput v3, p2, v2

    .line 3224
    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_2

    .line 3230
    :cond_9
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    mul-int/lit16 v4, v4, 0xe20

    shr-int/lit8 v4, v4, 0xc

    sub-int/2addr v3, v4

    aput v3, p2, v2

    .line 3229
    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_3

    .line 3234
    :cond_a
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    mul-int/lit16 v4, v4, -0xd9

    shr-int/lit8 v4, v4, 0xc

    sub-int/2addr v3, v4

    aput v3, p2, v2

    .line 3233
    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_4

    .line 3246
    .end local v1    # "endLoop":I
    .end local v2    # "i":I
    :cond_b
    const/4 v2, 0x3

    .restart local v2    # "i":I
    :goto_6
    if-le v2, v0, :cond_c

    .line 3250
    const/4 v2, 0x4

    :goto_7
    if-ge v2, v0, :cond_0

    .line 3251
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    aput v3, p2, v2

    .line 3250
    add-int/lit8 v2, v2, 0x2

    goto :goto_7

    .line 3247
    :cond_c
    aget v3, p2, v2

    add-int/lit8 v4, v2, -0x1

    aget v4, p2, v4

    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x2

    shr-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    aput v3, p2, v2

    .line 3246
    add-int/lit8 v2, v2, 0x2

    goto :goto_6
.end method

.method inverseTransformLevel(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;ILcom/cerience/reader/pdf/JPXStream$JPXResLevel;)V
    .locals 31
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "r"    # I
    .param p3, "resLevel"    # Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .prologue
    .line 3005
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v27, v0

    and-int/lit8 v15, v27, 0x1f

    .line 3006
    .local v15, "qStyle":I
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v27, v0

    shr-int/lit8 v27, v27, 0x5

    and-int/lit8 v11, v27, 0x7

    .line 3007
    .local v11, "guard":I
    move-object/from16 v0, p3

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v27, v0

    const/16 v28, 0x0

    aget-object v14, v27, v28

    .line 3008
    .local v14, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    const/16 v16, 0x0

    .local v16, "sb":I
    :goto_0
    const/16 v27, 0x3

    move/from16 v0, v16

    move/from16 v1, v27

    if-lt v0, v1, :cond_0

    .line 3067
    invoke-virtual/range {p0 .. p3}, Lcom/cerience/reader/pdf/JPXStream;->inverseTransformPrepareData(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;ILcom/cerience/reader/pdf/JPXStream$JPXResLevel;)V

    .line 3068
    return-void

    .line 3010
    :cond_0
    if-nez v15, :cond_2

    .line 3011
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v27, v0

    mul-int/lit8 v28, p2, 0x3

    add-int/lit8 v28, v28, -0x2

    add-int v28, v28, v16

    aget v27, v27, v28

    shr-int/lit8 v27, v27, 0x3

    and-int/lit8 v10, v27, 0x1f

    .line 3012
    .local v10, "eps":I
    add-int v27, v11, v10

    add-int/lit8 v17, v27, -0x1

    .line 3013
    .local v17, "shift":I
    const-wide/16 v12, 0x0

    .line 3022
    .end local v10    # "eps":I
    .local v12, "mu":D
    :goto_1
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v27, v0

    if-nez v27, :cond_1

    .line 3023
    add-int/lit8 v17, v17, 0x3

    .line 3027
    :cond_1
    iget-object v0, v14, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v27, v0

    aget-object v19, v27, v16

    .line 3028
    .local v19, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    move-object/from16 v0, v19

    iget-object v6, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    .line 3029
    .local v6, "cbs":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    const/4 v3, 0x0

    .line 3030
    .local v3, "cbOffset":I
    const/4 v5, 0x0

    .local v5, "cbY":I
    :goto_2
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v27, v0

    move/from16 v0, v27

    if-lt v5, v0, :cond_5

    .line 3008
    add-int/lit8 v16, v16, 0x1

    goto :goto_0

    .line 3015
    .end local v3    # "cbOffset":I
    .end local v5    # "cbY":I
    .end local v6    # "cbs":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v12    # "mu":D
    .end local v17    # "shift":I
    .end local v19    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_2
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    move/from16 v27, v0

    add-int v17, v11, v27

    .line 3016
    .restart local v17    # "shift":I
    const/16 v27, 0x2

    move/from16 v0, v16

    move/from16 v1, v27

    if-ne v0, v1, :cond_3

    .line 3017
    add-int/lit8 v17, v17, 0x1

    .line 3019
    :cond_3
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v28, v0

    const/16 v27, 0x1

    move/from16 v0, v27

    if-ne v15, v0, :cond_4

    const/16 v27, 0x0

    :goto_3
    aget v20, v28, v27

    .line 3020
    .local v20, "t":I
    move/from16 v0, v20

    and-int/lit16 v0, v0, 0x7ff

    move/from16 v27, v0

    move/from16 v0, v27

    add-int/lit16 v0, v0, 0x800

    move/from16 v27, v0

    move/from16 v0, v27

    int-to-double v0, v0

    move-wide/from16 v27, v0

    const-wide/high16 v29, 0x40a0000000000000L    # 2048.0

    div-double v12, v27, v29

    .restart local v12    # "mu":D
    goto :goto_1

    .line 3019
    .end local v12    # "mu":D
    .end local v20    # "t":I
    :cond_4
    mul-int/lit8 v27, p2, 0x3

    add-int/lit8 v27, v27, -0x2

    add-int v27, v27, v16

    goto :goto_3

    .line 3031
    .restart local v3    # "cbOffset":I
    .restart local v5    # "cbY":I
    .restart local v6    # "cbs":[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .restart local v12    # "mu":D
    .restart local v19    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_5
    const/4 v4, 0x0

    .local v4, "cbX":I
    :goto_4
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v27, v0

    move/from16 v0, v27

    if-lt v4, v0, :cond_6

    .line 3030
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 3032
    :cond_6
    aget-object v2, v6, v3

    .line 3033
    .local v2, "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    iget-object v7, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .line 3034
    .local v7, "coeff":[I
    iget-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    move-object/from16 v21, v0

    .line 3035
    .local v21, "touched":[C
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v26, v0

    .local v26, "y":I
    iget v8, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffsOffset:I

    .local v8, "coeff0Offset":I
    const/16 v22, 0x0

    .line 3036
    .local v22, "touched0Offset":I
    :goto_5
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v27, v0

    .line 3035
    move/from16 v0, v26

    move/from16 v1, v27

    if-lt v0, v1, :cond_7

    .line 3062
    const/16 v27, 0x0

    move-object/from16 v0, v27

    iput-object v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    .line 3063
    add-int/lit8 v3, v3, 0x1

    .line 3031
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 3037
    :cond_7
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v25, v0

    .local v25, "x":I
    move v9, v8

    .local v9, "coeffOffset":I
    move/from16 v23, v22

    .line 3038
    .local v23, "touchedOffset":I
    :goto_6
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v27, v0

    .line 3037
    move/from16 v0, v25

    move/from16 v1, v27

    if-lt v0, v1, :cond_8

    .line 3036
    add-int/lit8 v26, v26, 0x1

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v27, v0

    add-int v8, v8, v27

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->cbW:I

    move/from16 v27, v0

    add-int v22, v22, v27

    goto :goto_5

    .line 3039
    :cond_8
    aget v24, v7, v9

    .line 3040
    .local v24, "val":I
    if-eqz v24, :cond_a

    .line 3041
    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nZeroBitPlanes:I

    move/from16 v27, v0

    iget v0, v2, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->len:I

    move/from16 v28, v0

    add-int v27, v27, v28

    aget-char v28, v21, v23

    add-int v27, v27, v28

    sub-int v18, v17, v27

    .line 3042
    .local v18, "shift2":I
    if-lez v18, :cond_c

    .line 3043
    if-gez v24, :cond_b

    .line 3044
    shl-int v27, v24, v18

    const/16 v28, 0x1

    add-int/lit8 v29, v18, -0x1

    shl-int v28, v28, v29

    sub-int v24, v27, v28

    .line 3051
    :goto_7
    if-nez v15, :cond_d

    .line 3052
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v27, v0

    if-nez v27, :cond_9

    .line 3053
    and-int/lit8 v24, v24, -0x8

    .line 3058
    :cond_9
    :goto_8
    aput v24, v7, v9

    .line 3038
    .end local v18    # "shift2":I
    :cond_a
    add-int/lit8 v25, v25, 0x1

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v23, v23, 0x1

    goto :goto_6

    .line 3046
    .restart local v18    # "shift2":I
    :cond_b
    shl-int v27, v24, v18

    const/16 v28, 0x1

    add-int/lit8 v29, v18, -0x1

    shl-int v28, v28, v29

    add-int v24, v27, v28

    .line 3048
    goto :goto_7

    .line 3049
    :cond_c
    move/from16 v0, v18

    neg-int v0, v0

    move/from16 v27, v0

    shr-int v24, v24, v27

    goto :goto_7

    .line 3056
    :cond_d
    move/from16 v0, v24

    int-to-double v0, v0

    move-wide/from16 v27, v0

    mul-double v27, v27, v12

    move-wide/from16 v0, v27

    double-to-int v0, v0

    move/from16 v24, v0

    goto :goto_8
.end method

.method inverseTransformPrepareData(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;ILcom/cerience/reader/pdf/JPXStream$JPXResLevel;)V
    .locals 18
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "r"    # I
    .param p3, "resLevel"    # Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .prologue
    .line 3077
    move-object/from16 v0, p3

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    const/16 v16, 0x0

    aget-object v12, v15, v16

    .line 3091
    .local v12, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x1

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v16, v0

    sub-int v7, v15, v16

    .line 3092
    .local v7, "nx1":I
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x1:I

    add-int/2addr v15, v7

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v16, v0

    sub-int v8, v15, v16

    .line 3093
    .local v8, "nx2":I
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v16, v0

    sub-int v9, v15, v16

    .line 3094
    .local v9, "ny1":I
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x1

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y1:I

    add-int/2addr v15, v9

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v16, v0

    sub-int v10, v15, v16

    .line 3098
    .local v10, "ny2":I
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v0, p2

    if-ne v0, v15, :cond_0

    .line 3099
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->x0:I

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v11, v15, 0x3

    .line 3103
    .local v11, "offset":I
    :goto_0
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->buf:[I

    .line 3104
    .local v2, "bufPtr":[I
    const/4 v14, 0x0

    .local v14, "y":I
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .local v5, "dataPtr":[I
    const/4 v6, 0x0

    .local v6, "dataPtrOffset":I
    :goto_1
    if-lt v14, v10, :cond_1

    .line 3131
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v0, p2

    if-ne v0, v15, :cond_8

    .line 3132
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->y0:I

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v11, v15, 0x3

    .line 3136
    :goto_2
    const/4 v13, 0x0

    .local v13, "x":I
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    const/4 v6, 0x0

    :goto_3
    if-lt v13, v8, :cond_9

    .line 3166
    return-void

    .line 3101
    .end local v2    # "bufPtr":[I
    .end local v5    # "dataPtr":[I
    .end local v6    # "dataPtrOffset":I
    .end local v11    # "offset":I
    .end local v13    # "x":I
    .end local v14    # "y":I
    :cond_0
    move-object/from16 v0, p1

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    add-int/lit8 v16, p2, 0x1

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->x0:I

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v11, v15, 0x3

    .restart local v11    # "offset":I
    goto :goto_0

    .line 3105
    .restart local v2    # "bufPtr":[I
    .restart local v5    # "dataPtr":[I
    .restart local v6    # "dataPtrOffset":I
    .restart local v14    # "y":I
    :cond_1
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->x0:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ne v15, v0, :cond_5

    .line 3107
    const/4 v13, 0x0

    .restart local v13    # "x":I
    move v3, v11

    .local v3, "bufPtrOffset":I
    :goto_4
    if-lt v13, v7, :cond_3

    .line 3111
    move v13, v7

    add-int/lit8 v3, v11, 0x1

    :goto_5
    if-lt v13, v8, :cond_4

    .line 3124
    :cond_2
    move-object/from16 v0, p1

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->buf:[I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v15, v11, v8}, Lcom/cerience/reader/pdf/JPXStream;->inverseTransform1D(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;[III)V

    .line 3125
    const/4 v13, 0x0

    move v3, v11

    :goto_6
    if-lt v13, v8, :cond_7

    .line 3104
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v6, v15

    goto :goto_1

    .line 3108
    :cond_3
    add-int v15, v6, v13

    aget v15, v5, v15

    aput v15, v2, v3

    .line 3107
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v3, v3, 0x2

    goto :goto_4

    .line 3112
    :cond_4
    add-int v15, v6, v13

    aget v15, v5, v15

    aput v15, v2, v3

    .line 3111
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v3, v3, 0x2

    goto :goto_5

    .line 3116
    .end local v3    # "bufPtrOffset":I
    .end local v13    # "x":I
    :cond_5
    const/4 v13, 0x0

    .restart local v13    # "x":I
    add-int/lit8 v3, v11, 0x1

    .restart local v3    # "bufPtrOffset":I
    :goto_7
    if-lt v13, v7, :cond_6

    .line 3120
    move v13, v7

    move v3, v11

    :goto_8
    if-ge v13, v8, :cond_2

    .line 3121
    add-int v15, v6, v13

    aget v15, v5, v15

    aput v15, v2, v3

    .line 3120
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v3, v3, 0x2

    goto :goto_8

    .line 3117
    :cond_6
    add-int v15, v6, v13

    aget v15, v5, v15

    aput v15, v2, v3

    .line 3116
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v3, v3, 0x2

    goto :goto_7

    .line 3126
    :cond_7
    add-int v15, v6, v13

    aget v16, v2, v3

    aput v16, v5, v15

    .line 3125
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 3134
    .end local v3    # "bufPtrOffset":I
    .end local v13    # "x":I
    :cond_8
    move-object/from16 v0, p1

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    add-int/lit8 v16, p2, 0x1

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->y0:I

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v11, v15, 0x3

    goto/16 :goto_2

    .line 3137
    .restart local v13    # "x":I
    :cond_9
    iget-object v15, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    const/16 v16, 0x1

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    iget-object v0, v12, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->y0:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ne v15, v0, :cond_d

    .line 3139
    move v4, v6

    .line 3140
    .local v4, "dOffset":I
    const/4 v14, 0x0

    move v3, v11

    .restart local v3    # "bufPtrOffset":I
    :goto_9
    if-lt v14, v9, :cond_b

    .line 3144
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    mul-int/2addr v15, v9

    add-int v4, v6, v15

    .line 3145
    move v14, v9

    add-int/lit8 v3, v11, 0x1

    :goto_a
    if-lt v14, v10, :cond_c

    .line 3160
    :cond_a
    move-object/from16 v0, p1

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->buf:[I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v15, v11, v10}, Lcom/cerience/reader/pdf/JPXStream;->inverseTransform1D(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;[III)V

    .line 3161
    move v4, v6

    .line 3162
    const/4 v14, 0x0

    move v3, v11

    :goto_b
    if-lt v14, v10, :cond_f

    .line 3136
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3

    .line 3141
    :cond_b
    aget v15, v5, v4

    aput v15, v2, v3

    .line 3140
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v4, v15

    goto :goto_9

    .line 3146
    :cond_c
    aget v15, v5, v4

    aput v15, v2, v3

    .line 3145
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v4, v15

    goto :goto_a

    .line 3150
    .end local v3    # "bufPtrOffset":I
    .end local v4    # "dOffset":I
    :cond_d
    move v4, v6

    .line 3151
    .restart local v4    # "dOffset":I
    const/4 v14, 0x0

    add-int/lit8 v3, v11, 0x1

    .restart local v3    # "bufPtrOffset":I
    :goto_c
    if-lt v14, v9, :cond_e

    .line 3155
    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    mul-int/2addr v15, v9

    add-int v4, v6, v15

    .line 3156
    move v14, v9

    move v3, v11

    :goto_d
    if-ge v14, v10, :cond_a

    .line 3157
    aget v15, v5, v4

    aput v15, v2, v3

    .line 3156
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v4, v15

    goto :goto_d

    .line 3152
    :cond_e
    aget v15, v5, v4

    aput v15, v2, v3

    .line 3151
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v4, v15

    goto :goto_c

    .line 3163
    :cond_f
    aget v15, v2, v3

    aput v15, v5, v4

    .line 3162
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    add-int/2addr v4, v15

    goto :goto_b
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 820
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 1

    .prologue
    .line 636
    const/16 v0, 0x7f

    return v0
.end method

.method readBits(I)I
    .locals 6
    .param p1, "nBits"    # I

    .prologue
    const/4 v4, 0x1

    .line 3490
    const v1, 0x7fffffff

    .line 3492
    .local v1, "x":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    if-lt v3, p1, :cond_0

    .line 3506
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    iget v5, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    sub-int/2addr v5, p1

    ushr-int/2addr v3, v5

    shl-int/2addr v4, p1

    add-int/lit8 v4, v4, -0x1

    and-int v1, v3, v4

    .line 3507
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    sub-int/2addr v3, p1

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    move v2, v1

    .line 3508
    .end local v1    # "x":I
    .local v2, "x":I
    :goto_1
    return v2

    .line 3493
    .end local v2    # "x":I
    .restart local v1    # "x":I
    :cond_0
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c":I
    const/4 v3, -0x1

    if-ne v0, v3, :cond_2

    .end local v0    # "c":I
    :cond_1
    move v2, v1

    .line 3494
    .end local v1    # "x":I
    .restart local v2    # "x":I
    goto :goto_1

    .line 3496
    .end local v2    # "x":I
    .restart local v0    # "c":I
    .restart local v1    # "x":I
    :cond_2
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 3497
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    if-eqz v3, :cond_3

    .line 3498
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    shl-int/lit8 v3, v3, 0x7

    and-int/lit8 v5, v0, 0x7f

    or-int/2addr v3, v5

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    .line 3499
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    add-int/lit8 v3, v3, 0x7

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    .line 3504
    :goto_2
    const/16 v3, 0xff

    if-ne v0, v3, :cond_4

    move v3, v4

    :goto_3
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    goto :goto_0

    .line 3501
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    shl-int/lit8 v3, v3, 0x8

    and-int/lit16 v5, v0, 0xff

    or-int/2addr v3, v5

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBuf:I

    .line 3502
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    goto :goto_2

    .line 3504
    :cond_4
    const/4 v3, 0x0

    goto :goto_3
.end method

.method readBoxHdr()Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    .locals 6

    .prologue
    const/4 v3, 0x0

    const v5, 0x7fffffff

    .line 3369
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;-><init>()V

    .line 3370
    .local v0, "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    .local v1, "len":I
    if-eq v1, v5, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v4

    iput v4, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    if-ne v4, v5, :cond_1

    :cond_0
    move-object v0, v3

    .line 3387
    .end local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    :goto_0
    return-object v0

    .line 3373
    .restart local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    :cond_1
    const/4 v4, 0x1

    if-ne v1, v4, :cond_5

    .line 3374
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v2

    .local v2, "lenH":I
    if-eq v2, v5, :cond_2

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    if-ne v1, v5, :cond_3

    :cond_2
    move-object v0, v3

    .line 3375
    goto :goto_0

    .line 3377
    :cond_3
    if-eqz v2, :cond_4

    move-object v0, v3

    .line 3379
    goto :goto_0

    .line 3381
    :cond_4
    add-int/lit8 v3, v1, -0x10

    iput v3, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    goto :goto_0

    .line 3382
    .end local v2    # "lenH":I
    :cond_5
    if-nez v1, :cond_6

    .line 3383
    const/4 v3, 0x0

    iput v3, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    goto :goto_0

    .line 3385
    :cond_6
    add-int/lit8 v3, v1, -0x8

    iput v3, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    goto :goto_0
.end method

.method readBoxes(Lcom/cerience/reader/render/PDFObserver;)Z
    .locals 14
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v8, 0x1

    const/4 v9, 0x0

    const v13, 0x7fffffff

    .line 937
    iput-boolean v9, p0, Lcom/cerience/reader/pdf/JPXStream;->haveImgHdr:Z

    .line 942
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/BufStream;->lookChar()I

    move-result v7

    const/16 v10, 0xff

    if-ne v7, v10, :cond_3

    .line 944
    invoke-virtual {p0, v9, p1}, Lcom/cerience/reader/pdf/JPXStream;->readCodestream(ILcom/cerience/reader/render/PDFObserver;)Z

    .line 945
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    .line 946
    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    new-array v7, v7, [I

    iput-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    .line 947
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-lt v3, v7, :cond_1

    .line 950
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v9, v9, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    sub-int/2addr v7, v9

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->width:I

    .line 951
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v9, v9, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    sub-int/2addr v7, v9

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->height:I

    move v9, v8

    .line 1075
    .end local v3    # "i":I
    :cond_0
    :goto_1
    return v9

    .line 948
    .restart local v3    # "i":I
    :cond_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v10, v10, v9

    iget-object v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v10, v10, v3

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    aput v10, v7, v3

    .line 947
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 956
    .end local v3    # "i":I
    .local v0, "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    :cond_2
    iget v7, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    sparse-switch v7, :sswitch_data_0

    .line 1066
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_2
    iget v7, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    if-lt v3, v7, :cond_b

    .line 955
    .end local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    .end local v3    # "i":I
    :cond_3
    :goto_3
    :sswitch_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readBoxHdr()Lcom/cerience/reader/pdf/JPXStream$BoxHdr;

    move-result-object v0

    .restart local v0    # "boxHdr":Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
    if-nez v0, :cond_2

    move v9, v8

    .line 1075
    goto :goto_1

    .line 965
    :sswitch_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->height:I

    if-eq v7, v13, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->width:I

    if-eq v7, v13, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-eq v7, v13, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v1

    .local v1, "bpc1":I
    if-eq v1, v13, :cond_0

    .line 966
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v2

    .local v2, "compression":I
    if-eq v2, v13, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v6

    .local v6, "unknownColorspace":I
    if-eq v6, v13, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v4

    .local v4, "ipr":I
    if-eq v4, v13, :cond_0

    .line 970
    const/4 v7, 0x7

    if-ne v2, v7, :cond_0

    .line 974
    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    new-array v7, v7, [I

    iput-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    .line 975
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_4
    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-lt v3, v7, :cond_4

    .line 978
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/JPXStream;->haveImgHdr:Z

    goto :goto_3

    .line 976
    :cond_4
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    aput v1, v7, v3

    .line 975
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 981
    .end local v1    # "bpc1":I
    .end local v2    # "compression":I
    .end local v3    # "i":I
    .end local v4    # "ipr":I
    .end local v6    # "unknownColorspace":I
    :sswitch_2
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/JPXStream;->haveImgHdr:Z

    if-eqz v7, :cond_0

    .line 985
    iget v7, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    iget v10, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-ne v7, v10, :cond_0

    .line 989
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_5
    iget v7, p0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-ge v3, v7, :cond_3

    .line 990
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bpc:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    .line 989
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 997
    .end local v3    # "i":I
    :sswitch_3
    iget v7, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/JPXStream;->readColorSpecBox(I)Z

    move-result v7

    if-nez v7, :cond_3

    goto/16 :goto_1

    .line 1002
    :sswitch_4
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    iput v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nEntries:I

    if-eq v10, v13, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v10

    iput v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    if-eq v10, v13, :cond_0

    .line 1006
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->bpc:[I

    .line 1007
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nEntries:I

    iget-object v11, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v11, v11, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    mul-int/2addr v10, v11

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->c:[I

    .line 1008
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_6
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    if-lt v3, v7, :cond_5

    .line 1015
    const/4 v3, 0x0

    :goto_7
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nEntries:I

    if-lt v3, v7, :cond_6

    .line 1023
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/JPXStream;->havePalette:Z

    goto/16 :goto_3

    .line 1009
    :cond_5
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->bpc:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    .line 1013
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->bpc:[I

    aget v10, v7, v3

    add-int/lit8 v10, v10, 0x1

    aput v10, v7, v3

    .line 1008
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 1016
    :cond_6
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_8
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    if-lt v5, v7, :cond_7

    .line 1015
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1017
    :cond_7
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->c:[I

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->nComps:I

    mul-int/2addr v7, v3

    add-int v11, v7, v5

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->bpc:[I

    aget v7, v7, v5

    and-int/lit8 v7, v7, 0x7f

    add-int/lit8 v7, v7, 0x7

    shr-int/lit8 v12, v7, 0x3

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->palette:Lcom/cerience/reader/pdf/JPXStream$JPXPalette;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXPalette;->bpc:[I

    aget v7, v7, v5

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_8

    move v7, v8

    :goto_9
    invoke-virtual {p0, v12, v7}, Lcom/cerience/reader/pdf/JPXStream;->readNBytes(IZ)I

    move-result v7

    aput v7, v10, v11

    if-eq v7, v13, :cond_0

    .line 1016
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_8
    move v7, v9

    .line 1017
    goto :goto_9

    .line 1026
    .end local v3    # "i":I
    .end local v5    # "j":I
    :sswitch_5
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget v10, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    div-int/lit8 v10, v10, 0x4

    iput v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->nChannels:I

    .line 1027
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->comp:[I

    .line 1028
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->type:[I

    .line 1029
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->pComp:[I

    .line 1030
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_a
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->nChannels:I

    if-lt v3, v7, :cond_9

    .line 1036
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCompMap:Z

    goto/16 :goto_3

    .line 1031
    :cond_9
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->comp:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->type:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->compMap:Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXCompMap;->pComp:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    .line 1030
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1039
    .end local v3    # "i":I
    :sswitch_6
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    iput v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->nChannels:I

    if-eq v10, v13, :cond_0

    .line 1043
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->idx:[I

    .line 1044
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->type:[I

    .line 1045
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v10, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget v10, v10, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->nChannels:I

    new-array v10, v10, [I

    iput-object v10, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->assoc:[I

    .line 1046
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_b
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->nChannels:I

    if-lt v3, v7, :cond_a

    .line 1052
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/JPXStream;->haveChannelDefn:Z

    goto/16 :goto_3

    .line 1047
    :cond_a
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->idx:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->type:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->channelDefn:Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXChannelDefn;->assoc:[I

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v10

    aput v10, v7, v3

    if-eq v10, v13, :cond_0

    .line 1046
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 1061
    .end local v3    # "i":I
    :sswitch_7
    iget v7, v0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    invoke-virtual {p0, v7, p1}, Lcom/cerience/reader/pdf/JPXStream;->readCodestream(ILcom/cerience/reader/render/PDFObserver;)Z

    move-result v7

    if-nez v7, :cond_3

    goto/16 :goto_1

    .line 1067
    .restart local v3    # "i":I
    :cond_b
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v7

    const/4 v10, -0x1

    if-eq v7, v10, :cond_0

    .line 1066
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 956
    :sswitch_data_0
    .sparse-switch
        0x62706363 -> :sswitch_2
        0x63646566 -> :sswitch_6
        0x636d6170 -> :sswitch_5
        0x636f6c72 -> :sswitch_3
        0x69686472 -> :sswitch_1
        0x6a703263 -> :sswitch_7
        0x6a703268 -> :sswitch_0
        0x70636c72 -> :sswitch_4
    .end sparse-switch
.end method

.method readByte()I
    .locals 2

    .prologue
    .line 3431
    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 3432
    const v1, 0x7fffffff

    .line 3437
    :goto_0
    return v1

    .line 3434
    :cond_0
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_1

    .line 3435
    or-int/lit16 v0, v0, -0x100

    :cond_1
    move v1, v0

    .line 3437
    goto :goto_0
.end method

.method readCodeBlockData(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;I)Z
    .locals 9
    .param p1, "tileComp"    # Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .param p2, "res"    # I
    .param p3, "sb"    # I
    .param p4, "cb"    # Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .param p5, "layer"    # I

    .prologue
    const/16 v8, 0x12

    const/16 v7, 0x11

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x0

    .line 2570
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    if-eqz v1, :cond_0

    .line 2571
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    iget-object v2, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    aget-object v2, v2, p5

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->restart(I)V

    .line 2582
    :goto_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    aget v1, v1, p5

    if-lt v0, v1, :cond_1

    .line 2621
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->cleanup()V

    .line 2622
    const/4 v1, 0x1

    return v1

    .line 2573
    .end local v0    # "i":I
    :cond_0
    new-instance v1, Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;-><init>()V

    iput-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    .line 2574
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    iget-object v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    iget-object v3, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    aget-object v3, v3, p5

    aget v3, v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;I)V

    .line 2575
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2576
    new-instance v1, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 2577
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, v4, v6, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    .line 2578
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, v7, v5, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    .line 2579
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    const/16 v2, 0x2e

    invoke-virtual {v1, v8, v2, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    goto :goto_0

    .line 2583
    .restart local v0    # "i":I
    :cond_1
    iget v1, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_2

    if-lez v0, :cond_2

    .line 2584
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    iget-object v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    iget-object v3, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    aget-object v3, v3, p5

    aget v3, v3, v0

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;I)V

    .line 2585
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2589
    :cond_2
    iget v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    packed-switch v1, :pswitch_data_0

    .line 2609
    :goto_2
    iget v1, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_3

    .line 2610
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 2611
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, v4, v6, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    .line 2612
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, v7, v5, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    .line 2613
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    const/16 v2, 0x2e

    invoke-virtual {v1, v8, v2, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->setEntry(III)V

    .line 2616
    :cond_3
    iget v1, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_4

    .line 2617
    iget-object v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->cleanup()V

    .line 2582
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 2592
    :pswitch_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/cerience/reader/pdf/JPXStream;->DoCodeBlockSigPropPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V

    .line 2593
    iget v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    goto :goto_2

    .line 2598
    :pswitch_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/cerience/reader/pdf/JPXStream;->DoCodeBlockMagRefPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V

    .line 2599
    iget v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    goto :goto_2

    .line 2604
    :pswitch_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/cerience/reader/pdf/JPXStream;->DoCodeBlockCleanupPass(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V

    .line 2605
    iput v4, p4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nextPass:I

    goto :goto_2

    .line 2589
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method readCodestream(ILcom/cerience/reader/render/PDFObserver;)Z
    .locals 18
    .param p1, "len"    # I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1209
    const/4 v7, 0x0

    .local v7, "haveSOT":Z
    move v5, v7

    .local v5, "haveQCD":I
    move v4, v7

    .local v4, "haveCOD":I
    move v6, v7

    .line 1211
    .end local v4    # "haveCOD":I
    .end local v5    # "haveQCD":I
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readMarkerHdr()Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;

    move-result-object v10

    .local v10, "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    if-nez v10, :cond_1

    .line 1213
    const/4 v14, 0x0

    .line 1668
    :goto_0
    return v14

    .line 1215
    :cond_1
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    sparse-switch v14, :sswitch_data_0

    .line 1624
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-lt v8, v14, :cond_60

    .line 1631
    .end local v8    # "i":I
    :cond_2
    :goto_2
    :sswitch_0
    if-eqz v7, :cond_0

    .line 1633
    if-nez v6, :cond_61

    .line 1635
    const/4 v14, 0x0

    goto :goto_0

    .line 1220
    :sswitch_1
    if-eqz v6, :cond_3

    .line 1222
    const/4 v14, 0x0

    goto :goto_0

    .line 1224
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v2

    .local v2, "capabilities":I
    const v14, 0x7fffffff

    if-eq v2, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    .line 1225
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    .line 1226
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileOffset:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    .line 1227
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_5

    .line 1229
    :cond_4
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1231
    :cond_5
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/pdf/JPXStream;->haveImgHdr:Z

    if-eqz v14, :cond_6

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    if-eq v14, v15, :cond_6

    .line 1233
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1235
    :cond_6
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    if-eqz v14, :cond_7

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    if-eqz v14, :cond_7

    .line 1236
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    if-ge v14, v15, :cond_7

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    if-ge v14, v15, :cond_7

    .line 1237
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    if-eqz v14, :cond_7

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    if-nez v14, :cond_8

    .line 1239
    :cond_7
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1241
    :cond_8
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xSize:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileOffset:I

    move/from16 v16, v0

    sub-int v15, v15, v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    move/from16 v16, v0

    add-int v15, v15, v16

    add-int/lit8 v15, v15, -0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xTileSize:I

    move/from16 v16, v0

    div-int v15, v15, v16

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    .line 1242
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v16, v0

    sub-int v15, v15, v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v16, v0

    add-int v15, v15, v16

    add-int/lit8 v15, v15, -0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v16, v0

    div-int v15, v15, v16

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    .line 1244
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    if-lez v14, :cond_9

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    if-lez v14, :cond_9

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    const v15, 0x7fffffff

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    move/from16 v16, v0

    div-int v15, v15, v16

    if-lt v14, v15, :cond_a

    .line 1246
    :cond_9
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1248
    :cond_a
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    move/from16 v16, v0

    mul-int v15, v15, v16

    new-array v15, v15, [Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    .line 1249
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_3
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_b

    .line 1257
    const/4 v3, 0x0

    .local v3, "comp":I
    :goto_4
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v3, v14, :cond_d

    .line 1276
    const/4 v6, 0x1

    .line 1277
    .local v6, "haveSIZ":Z
    goto/16 :goto_2

    .line 1250
    .end local v3    # "comp":I
    .end local v6    # "haveSIZ":Z
    :cond_b
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    new-instance v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    invoke-direct/range {v15 .. v16}, Lcom/cerience/reader/pdf/JPXStream$JPXTile;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXTile;)V

    aput-object v15, v14, v8

    .line 1251
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    const/4 v15, 0x0

    iput-boolean v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->init:Z

    .line 1252
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    new-array v15, v15, [Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    .line 1253
    const/4 v3, 0x0

    .restart local v3    # "comp":I
    :goto_5
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v3, v14, :cond_c

    .line 1249
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1254
    :cond_c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    new-instance v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    invoke-direct/range {v15 .. v16}, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;)V

    aput-object v15, v14, v3

    .line 1253
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1258
    :cond_d
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_e

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_e

    .line 1259
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_f

    .line 1261
    :cond_e
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1263
    :cond_f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    if-eqz v14, :cond_10

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    if-nez v14, :cond_11

    .line 1265
    :cond_10
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1267
    :cond_11
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v14, v3

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v14, v14, v16

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    and-int/lit16 v14, v14, 0x80

    if-eqz v14, :cond_12

    const/4 v14, 0x1

    :goto_6
    iput-boolean v14, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->sgned:Z

    .line 1268
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    and-int/lit8 v15, v15, 0x7f

    add-int/lit8 v15, v15, 0x1

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    .line 1269
    const/4 v8, 0x1

    :goto_7
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_13

    .line 1257
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 1267
    :cond_12
    const/4 v14, 0x0

    goto :goto_6

    .line 1270
    :cond_13
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-boolean v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->sgned:Z

    iput-boolean v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->sgned:Z

    .line 1271
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->precision:I

    .line 1272
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    .line 1273
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    .line 1269
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_7

    .line 1279
    .end local v2    # "capabilities":I
    .end local v3    # "comp":I
    .end local v8    # "i":I
    :sswitch_2
    if-nez v6, :cond_14

    .line 1281
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1283
    :cond_14
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->progOrder:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    .line 1284
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->multiComp:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    .line 1285
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    .line 1286
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_15

    .line 1287
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_16

    .line 1289
    :cond_15
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1291
    :cond_16
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const/16 v15, 0x20

    if-gt v14, v15, :cond_17

    .line 1292
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const/16 v15, 0x8

    if-gt v14, v15, :cond_17

    .line 1293
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const/16 v15, 0x8

    if-le v14, v15, :cond_18

    .line 1295
    :cond_17
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1297
    :cond_18
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    add-int/lit8 v15, v15, 0x2

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1298
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    add-int/lit8 v15, v15, 0x2

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1299
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_8
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_19

    .line 1321
    const/4 v12, 0x0

    .local v12, "r":I
    :goto_9
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_1f

    .line 1334
    const/4 v8, 0x0

    :goto_a
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_22

    .line 1344
    const/4 v4, 0x1

    .line 1346
    .local v4, "haveCOD":Z
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/JPXStream;->setDsFactor(I)V

    goto/16 :goto_2

    .line 1300
    .end local v4    # "haveCOD":Z
    .end local v12    # "r":I
    :cond_19
    if-eqz v8, :cond_1a

    .line 1301
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->progOrder:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->progOrder:I

    .line 1302
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    .line 1303
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->multiComp:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->multiComp:I

    .line 1305
    :cond_1a
    const/4 v3, 0x0

    .restart local v3    # "comp":I
    :goto_b
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v3, v14, :cond_1b

    .line 1299
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_8

    .line 1306
    :cond_1b
    if-nez v8, :cond_1c

    if-eqz v3, :cond_1d

    .line 1307
    :cond_1c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    .line 1308
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    .line 1309
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1310
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1311
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    .line 1312
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    .line 1314
    :cond_1d
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v15, v15, v8

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    add-int/lit8 v15, v15, 0x1

    new-array v15, v15, [Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .line 1315
    const/4 v12, 0x0

    .restart local v12    # "r":I
    :goto_c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_1e

    .line 1305
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_b

    .line 1316
    :cond_1e
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    new-instance v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    invoke-direct {v15}, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;-><init>()V

    aput-object v15, v14, v12

    .line 1317
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/4 v15, 0x0

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    .line 1315
    add-int/lit8 v12, v12, 0x1

    goto :goto_c

    .line 1322
    .end local v3    # "comp":I
    :cond_1f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    and-int/lit8 v14, v14, 0x1

    if-eqz v14, :cond_21

    .line 1323
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v11

    .local v11, "precinctSize":I
    const v14, 0x7fffffff

    if-ne v11, v14, :cond_20

    .line 1325
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1327
    :cond_20
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    and-int/lit8 v15, v11, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1328
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    shr-int/lit8 v15, v11, 0x4

    and-int/lit8 v15, v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1321
    .end local v11    # "precinctSize":I
    :goto_d
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_9

    .line 1330
    :cond_21
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/16 v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1331
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/16 v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    goto :goto_d

    .line 1335
    :cond_22
    const/4 v3, 0x0

    .restart local v3    # "comp":I
    :goto_e
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v3, v14, :cond_23

    .line 1334
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_a

    .line 1336
    :cond_23
    if-nez v8, :cond_24

    if-eqz v3, :cond_25

    .line 1337
    :cond_24
    const/4 v12, 0x0

    :goto_f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_26

    .line 1335
    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 1338
    :cond_26
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v15, v15, v12

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1339
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v15, v15, v12

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1337
    add-int/lit8 v12, v12, 0x1

    goto :goto_f

    .line 1349
    .end local v3    # "comp":I
    .end local v8    # "i":I
    .end local v12    # "r":I
    :sswitch_3
    if-nez v4, :cond_27

    .line 1351
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1353
    :cond_27
    const/4 v3, 0x0

    .line 1354
    .restart local v3    # "comp":I
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v15, 0x100

    if-le v14, v15, :cond_28

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v3

    const v14, 0x7fffffff

    if-eq v3, v14, :cond_2a

    :cond_28
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v15, 0x100

    if-gt v14, v15, :cond_29

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v3

    const v14, 0x7fffffff

    if-eq v3, v14, :cond_2a

    .line 1355
    :cond_29
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-ge v3, v14, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v13

    .local v13, "style":I
    const v14, 0x7fffffff

    if-eq v13, v14, :cond_2a

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_2a

    .line 1356
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_2a

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_2a

    .line 1357
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    const v14, 0x7fffffff

    if-eq v15, v14, :cond_2a

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_2b

    .line 1359
    .end local v13    # "style":I
    :cond_2a
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1361
    .restart local v13    # "style":I
    :cond_2b
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const/16 v15, 0x20

    if-gt v14, v15, :cond_2c

    .line 1362
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const/16 v15, 0x8

    if-gt v14, v15, :cond_2c

    .line 1363
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const/16 v15, 0x8

    if-le v14, v15, :cond_2d

    .line 1365
    :cond_2c
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1367
    :cond_2d
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    and-int/lit8 v15, v15, -0x2

    and-int/lit8 v16, v13, 0x1

    or-int v15, v15, v16

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    .line 1368
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    add-int/lit8 v15, v15, 0x2

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1369
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    add-int/lit8 v15, v15, 0x2

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1370
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_10
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_2e

    .line 1386
    const/4 v12, 0x0

    .restart local v12    # "r":I
    :goto_11
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_31

    .line 1399
    const/4 v8, 0x1

    :goto_12
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_34

    .line 1406
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/JPXStream;->setDsFactor(I)V

    goto/16 :goto_2

    .line 1371
    .end local v12    # "r":I
    :cond_2e
    if-eqz v8, :cond_2f

    .line 1372
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    .line 1373
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    .line 1374
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1375
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1376
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    .line 1377
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    .line 1380
    :cond_2f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v15, v15, v8

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v8

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocResLevelArray([Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;I)[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .line 1381
    const/4 v12, 0x0

    .restart local v12    # "r":I
    :goto_13
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_30

    .line 1370
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_10

    .line 1382
    :cond_30
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    new-instance v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    invoke-direct {v15}, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;-><init>()V

    aput-object v15, v14, v12

    .line 1383
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/4 v15, 0x0

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    .line 1381
    add-int/lit8 v12, v12, 0x1

    goto :goto_13

    .line 1387
    :cond_31
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    and-int/lit8 v14, v14, 0x1

    if-eqz v14, :cond_33

    .line 1388
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v11

    .restart local v11    # "precinctSize":I
    const v14, 0x7fffffff

    if-ne v11, v14, :cond_32

    .line 1390
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1392
    :cond_32
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    and-int/lit8 v15, v11, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1393
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    shr-int/lit8 v15, v11, 0x4

    and-int/lit8 v15, v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1386
    .end local v11    # "precinctSize":I
    :goto_14
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_11

    .line 1395
    :cond_33
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/16 v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1396
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    const/16 v15, 0xf

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    goto :goto_14

    .line 1400
    :cond_34
    const/4 v12, 0x0

    :goto_15
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    if-le v12, v14, :cond_35

    .line 1399
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_12

    .line 1401
    :cond_35
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v15, v15, v12

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1402
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v14, v14, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v15, v15, v12

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1400
    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    .line 1409
    .end local v3    # "comp":I
    .end local v8    # "i":I
    .end local v12    # "r":I
    .end local v13    # "style":I
    :sswitch_4
    if-nez v6, :cond_36

    .line 1411
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1413
    :cond_36
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_37

    .line 1415
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1417
    :cond_37
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    if-nez v14, :cond_3c

    .line 1418
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    const/4 v15, 0x3

    if-gt v14, v15, :cond_38

    .line 1420
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1422
    :cond_38
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v15, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v15, v15, -0x3

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1424
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1425
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_16
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-lt v8, v14, :cond_3a

    .line 1457
    .end local v8    # "i":I
    :cond_39
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_17
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-lt v8, v14, :cond_41

    .line 1471
    const/4 v5, 0x1

    .line 1472
    .local v5, "haveQCD":Z
    goto/16 :goto_2

    .line 1426
    .end local v5    # "haveQCD":Z
    :cond_3a
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    aput v15, v14, v8

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_3b

    .line 1428
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1425
    :cond_3b
    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    .line 1431
    .end local v8    # "i":I
    :cond_3c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    const/4 v15, 0x1

    if-ne v14, v15, :cond_3d

    .line 1432
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    const/4 v15, 0x1

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1434
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1435
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    const/4 v15, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v16

    aput v16, v14, v15

    const v14, 0x7fffffff

    move/from16 v0, v16

    if-ne v0, v14, :cond_39

    .line 1437
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1439
    :cond_3d
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    const/4 v15, 0x2

    if-ne v14, v15, :cond_40

    .line 1440
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    const/4 v15, 0x5

    if-ge v14, v15, :cond_3e

    .line 1442
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1444
    :cond_3e
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v15, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v15, v15, -0x3

    div-int/lit8 v15, v15, 0x2

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1446
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1447
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_18
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-ge v8, v14, :cond_39

    .line 1448
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v15

    aput v15, v14, v8

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_3f

    .line 1450
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1447
    :cond_3f
    add-int/lit8 v8, v8, 0x1

    goto :goto_18

    .line 1455
    .end local v8    # "i":I
    :cond_40
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1458
    .restart local v8    # "i":I
    :cond_41
    const/4 v3, 0x0

    .restart local v3    # "comp":I
    :goto_19
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v3, v14, :cond_42

    .line 1457
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_17

    .line 1459
    :cond_42
    if-nez v8, :cond_43

    if-eqz v3, :cond_44

    .line 1460
    :cond_43
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    .line 1461
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1463
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v15, v15, v8

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1464
    const/4 v9, 0x0

    .local v9, "j":I
    :goto_1a
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-lt v9, v14, :cond_45

    .line 1458
    .end local v9    # "j":I
    :cond_44
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_19

    .line 1465
    .restart local v9    # "j":I
    :cond_45
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1466
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    aget v15, v15, v9

    .line 1465
    aput v15, v14, v9

    .line 1464
    add-int/lit8 v9, v9, 0x1

    goto :goto_1a

    .line 1474
    .end local v3    # "comp":I
    .end local v8    # "i":I
    .end local v9    # "j":I
    :sswitch_5
    if-nez v5, :cond_46

    .line 1476
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1478
    :cond_46
    const/4 v3, 0x0

    .line 1479
    .restart local v3    # "comp":I
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v15, 0x100

    if-le v14, v15, :cond_47

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v3

    const v14, 0x7fffffff

    if-eq v3, v14, :cond_49

    :cond_47
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v15, 0x100

    if-gt v14, v15, :cond_48

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v3

    const v14, 0x7fffffff

    if-eq v3, v14, :cond_49

    .line 1480
    :cond_48
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-ge v3, v14, :cond_49

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_4a

    .line 1482
    :cond_49
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1484
    :cond_4a
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    if-nez v14, :cond_51

    .line 1485
    iget v15, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v16, 0x100

    move/from16 v0, v16

    if-le v14, v0, :cond_4b

    const/4 v14, 0x5

    :goto_1b
    if-gt v15, v14, :cond_4c

    .line 1487
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1485
    :cond_4b
    const/4 v14, 0x4

    goto :goto_1b

    .line 1489
    :cond_4c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v14, v3

    iget v0, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v17, 0x100

    move/from16 v0, v17

    if-le v14, v0, :cond_4e

    const/4 v14, 0x5

    :goto_1c
    sub-int v14, v16, v14

    iput v14, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1491
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1492
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_1d
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-lt v8, v14, :cond_4f

    .line 1524
    .end local v8    # "i":I
    :cond_4d
    const/4 v8, 0x1

    .restart local v8    # "i":I
    :goto_1e
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    mul-int/2addr v14, v15

    if-ge v8, v14, :cond_2

    .line 1525
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    .line 1526
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1528
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v15, v15, v8

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1529
    const/4 v9, 0x0

    .restart local v9    # "j":I
    :goto_1f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-lt v9, v14, :cond_58

    .line 1524
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1e

    .line 1489
    .end local v8    # "i":I
    .end local v9    # "j":I
    :cond_4e
    const/4 v14, 0x4

    goto/16 :goto_1c

    .line 1493
    .restart local v8    # "i":I
    :cond_4f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v15

    aput v15, v14, v8

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_50

    .line 1495
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1492
    :cond_50
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1d

    .line 1498
    .end local v8    # "i":I
    :cond_51
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    const/4 v15, 0x1

    if-ne v14, v15, :cond_52

    .line 1499
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    const/4 v15, 0x1

    iput v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1501
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1502
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    const/4 v15, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v16

    aput v16, v14, v15

    const v14, 0x7fffffff

    move/from16 v0, v16

    if-ne v0, v14, :cond_4d

    .line 1504
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1506
    :cond_52
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    and-int/lit8 v14, v14, 0x1f

    const/4 v15, 0x2

    if-ne v14, v15, :cond_57

    .line 1507
    iget v15, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v16, 0x100

    move/from16 v0, v16

    if-le v14, v0, :cond_53

    const/4 v14, 0x5

    :goto_20
    add-int/lit8 v14, v14, 0x2

    if-ge v15, v14, :cond_54

    .line 1509
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1507
    :cond_53
    const/4 v14, 0x4

    goto :goto_20

    .line 1511
    :cond_54
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v14, v3

    iget v0, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    const/16 v17, 0x100

    move/from16 v0, v17

    if-le v14, v0, :cond_55

    const/4 v14, 0x5

    :goto_21
    sub-int v14, v16, v14

    div-int/lit8 v14, v14, 0x2

    iput v14, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1513
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v15

    iput-object v15, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1514
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_22
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    if-ge v8, v14, :cond_4d

    .line 1515
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v15

    aput v15, v14, v8

    const v14, 0x7fffffff

    if-ne v15, v14, :cond_56

    .line 1517
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1511
    .end local v8    # "i":I
    :cond_55
    const/4 v14, 0x4

    goto :goto_21

    .line 1514
    .restart local v8    # "i":I
    :cond_56
    add-int/lit8 v8, v8, 0x1

    goto :goto_22

    .line 1522
    .end local v8    # "i":I
    :cond_57
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1530
    .restart local v8    # "i":I
    .restart local v9    # "j":I
    :cond_58
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    aget-object v14, v14, v8

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v14, v14, v3

    iget-object v14, v14, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v15, v15, v3

    iget-object v15, v15, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    aget v15, v15, v9

    aput v15, v14, v9

    .line 1529
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1f

    .line 1537
    .end local v3    # "comp":I
    .end local v8    # "i":I
    .end local v9    # "j":I
    :sswitch_6
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_23
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1538
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_59

    .line 1540
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1537
    :cond_59
    add-int/lit8 v8, v8, 0x1

    goto :goto_23

    .line 1553
    .end local v8    # "i":I
    :sswitch_7
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_24
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1554
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5a

    .line 1556
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1553
    :cond_5a
    add-int/lit8 v8, v8, 0x1

    goto :goto_24

    .line 1575
    .end local v8    # "i":I
    :sswitch_8
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_25
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1576
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5b

    .line 1578
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1575
    :cond_5b
    add-int/lit8 v8, v8, 0x1

    goto :goto_25

    .line 1585
    .end local v8    # "i":I
    :sswitch_9
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_26
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1586
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5c

    .line 1588
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1585
    :cond_5c
    add-int/lit8 v8, v8, 0x1

    goto :goto_26

    .line 1594
    .end local v8    # "i":I
    :sswitch_a
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_27
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1595
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5d

    .line 1597
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1594
    :cond_5d
    add-int/lit8 v8, v8, 0x1

    goto :goto_27

    .line 1603
    .end local v8    # "i":I
    :sswitch_b
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_28
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1604
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5e

    .line 1606
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1603
    :cond_5e
    add-int/lit8 v8, v8, 0x1

    goto :goto_28

    .line 1612
    .end local v8    # "i":I
    :sswitch_c
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_29
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    add-int/lit8 v14, v14, -0x2

    if-ge v8, v14, :cond_2

    .line 1613
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_5f

    .line 1615
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1612
    :cond_5f
    add-int/lit8 v8, v8, 0x1

    goto :goto_29

    .line 1620
    .end local v8    # "i":I
    :sswitch_d
    const/4 v7, 0x1

    .line 1621
    goto/16 :goto_2

    .line 1625
    .restart local v8    # "i":I
    :cond_60
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_2

    .line 1624
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 1637
    .end local v8    # "i":I
    :cond_61
    if-nez v4, :cond_62

    .line 1639
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1641
    :cond_62
    if-nez v5, :cond_63

    .line 1643
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1648
    :cond_63
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readTilePart(Lcom/cerience/reader/render/PDFObserver;)Z

    move-result v14

    if-nez v14, :cond_64

    .line 1649
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1651
    :cond_64
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readMarkerHdr()Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;

    move-result-object v10

    if-nez v10, :cond_65

    .line 1653
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1655
    :cond_65
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    const/16 v15, 0x90

    if-eq v14, v15, :cond_66

    .line 1663
    iget v14, v10, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    const/16 v15, 0xd9

    if-eq v14, v15, :cond_67

    .line 1665
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1658
    :cond_66
    if-eqz p2, :cond_63

    invoke-interface/range {p2 .. p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v14

    if-eqz v14, :cond_63

    .line 1659
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1668
    :cond_67
    const/4 v14, 0x1

    goto/16 :goto_0

    .line 1215
    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_0
        0x51 -> :sswitch_1
        0x52 -> :sswitch_2
        0x53 -> :sswitch_3
        0x55 -> :sswitch_9
        0x57 -> :sswitch_a
        0x5c -> :sswitch_4
        0x5d -> :sswitch_5
        0x5e -> :sswitch_6
        0x5f -> :sswitch_7
        0x60 -> :sswitch_8
        0x63 -> :sswitch_b
        0x64 -> :sswitch_c
        0x90 -> :sswitch_d
    .end sparse-switch
.end method

.method readColorSpecBox(I)Z
    .locals 11
    .param p1, "dataLen"    # I

    .prologue
    const/16 v10, 0xff

    const/4 v6, 0x1

    const/4 v5, 0x0

    const v9, 0x7fffffff

    .line 1079
    new-instance v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;-><init>()V

    .line 1086
    .local v3, "newCS":Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;
    const/4 v4, 0x0

    .line 1087
    .local v4, "ok":Z
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v7

    iput v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->meth:I

    if-eq v7, v9, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readByte()I

    move-result v7

    iput v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->prec:I

    if-eq v7, v9, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v0

    .local v0, "csApprox":I
    if-ne v0, v9, :cond_1

    .line 1197
    .end local v0    # "csApprox":I
    :cond_0
    :goto_0
    :pswitch_0
    return v5

    .line 1091
    .restart local v0    # "csApprox":I
    :cond_1
    iget v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->meth:I

    packed-switch v7, :pswitch_data_0

    .line 1192
    :cond_2
    :goto_1
    if-eqz v4, :cond_4

    iget-boolean v5, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCS:Z

    if-eqz v5, :cond_3

    iget v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->prec:I

    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->cs:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->prec:I

    if-le v5, v7, :cond_4

    .line 1193
    :cond_3
    iput-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->cs:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;

    .line 1194
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/JPXStream;->haveCS:Z

    :cond_4
    move v5, v6

    .line 1197
    goto :goto_0

    .line 1093
    :pswitch_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v1

    .local v1, "csEnum":I
    if-eq v1, v9, :cond_0

    .line 1097
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iput v1, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->type:I

    .line 1098
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->type:I

    packed-switch v7, :pswitch_data_1

    :pswitch_2
    goto :goto_0

    .line 1100
    :pswitch_3
    const/4 v4, 0x1

    .line 1101
    goto :goto_1

    .line 1103
    :pswitch_4
    const/4 v4, 0x1

    .line 1104
    goto :goto_1

    .line 1106
    :pswitch_5
    const/4 v4, 0x1

    .line 1107
    goto :goto_1

    .line 1109
    :pswitch_6
    const/4 v4, 0x1

    .line 1110
    goto :goto_1

    .line 1112
    :pswitch_7
    const/4 v4, 0x1

    .line 1113
    goto :goto_1

    .line 1115
    :pswitch_8
    const/4 v4, 0x1

    .line 1116
    goto :goto_1

    .line 1118
    :pswitch_9
    const/4 v4, 0x1

    .line 1119
    goto :goto_1

    .line 1121
    :pswitch_a
    const/4 v4, 0x1

    .line 1122
    goto :goto_1

    .line 1124
    :pswitch_b
    const/16 v7, 0x23

    if-ne p1, v7, :cond_5

    .line 1125
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->rl:I

    if-eq v8, v9, :cond_0

    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ol:I

    if-eq v8, v9, :cond_0

    .line 1126
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ra:I

    if-eq v8, v9, :cond_0

    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->oa:I

    if-eq v8, v9, :cond_0

    .line 1127
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->rb:I

    if-eq v8, v9, :cond_0

    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ob:I

    if-eq v8, v9, :cond_0

    .line 1128
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->il:I

    if-eq v8, v9, :cond_0

    .line 1145
    :goto_2
    const/4 v4, 0x1

    .line 1146
    goto/16 :goto_1

    .line 1132
    :cond_5
    const/4 v7, 0x7

    if-ne p1, v7, :cond_0

    .line 1134
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    const/16 v8, 0x64

    iput v8, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->rl:I

    .line 1135
    iget-object v7, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v7, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    iput v5, v7, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ol:I

    .line 1136
    iget-object v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v5, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    iput v10, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ra:I

    .line 1137
    iget-object v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v5, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    const/16 v7, 0x80

    iput v7, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->oa:I

    .line 1138
    iget-object v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v5, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    iput v10, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->rb:I

    .line 1139
    iget-object v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v5, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    const/16 v7, 0x60

    iput v7, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->ob:I

    .line 1140
    iget-object v5, v3, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    iget-object v5, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    const v7, 0x443530

    iput v7, v5, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;->il:I

    goto :goto_2

    .line 1148
    :pswitch_c
    const/4 v4, 0x1

    .line 1149
    goto/16 :goto_1

    .line 1151
    :pswitch_d
    const/4 v4, 0x1

    .line 1152
    goto/16 :goto_1

    .line 1154
    :pswitch_e
    const/4 v4, 0x1

    .line 1155
    goto/16 :goto_1

    .line 1161
    :pswitch_f
    const/4 v4, 0x1

    .line 1162
    goto/16 :goto_1

    .line 1164
    :pswitch_10
    const/4 v4, 0x1

    .line 1165
    goto/16 :goto_1

    .line 1167
    :pswitch_11
    const/4 v4, 0x1

    .line 1168
    goto/16 :goto_1

    .line 1170
    :pswitch_12
    const/4 v4, 0x1

    .line 1171
    goto/16 :goto_1

    .line 1173
    :pswitch_13
    const/4 v4, 0x1

    .line 1174
    goto/16 :goto_1

    .line 1183
    .end local v1    # "csEnum":I
    :pswitch_14
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    add-int/lit8 v7, p1, -0x3

    if-ge v2, v7, :cond_2

    .line 1184
    iget-object v7, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_0

    .line 1183
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1091
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_14
        :pswitch_14
        :pswitch_14
    .end packed-switch

    .line 1098
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_5
        :pswitch_6
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_7
        :pswitch_2
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_2
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_0
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
    .end packed-switch
.end method

.method readLine([ILcom/cerience/reader/render/PDFObserver;)Z
    .locals 47
    .param p1, "buf"    # [I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 652
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    if-nez v42, :cond_0

    .line 653
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v43, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v44, v0

    add-int v43, v43, v44

    add-int/lit8 v43, v43, -0x1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v44, v0

    div-int v43, v43, v44

    mul-int v42, v42, v43

    move/from16 v0, v42

    new-array v0, v0, [I

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    .line 656
    :cond_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    move/from16 v43, v0

    move/from16 v0, v42

    move/from16 v1, v43

    if-lt v0, v1, :cond_1

    .line 657
    const/16 v42, 0x0

    .line 811
    :goto_0
    return v42

    .line 661
    :cond_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v43, v0

    sub-int v42, v42, v43

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v43, v0

    rem-int v42, v42, v43

    if-nez v42, :cond_2

    .line 662
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v43, v0

    sub-int v42, v42, v43

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v43, v0

    div-int v42, v42, v43

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move/from16 v43, v0

    mul-int v32, v42, v43

    .line 663
    .local v32, "tileIdx":I
    const/16 v40, 0x0

    .line 664
    .local v40, "xOffset":I
    const/16 v22, 0x0

    .local v22, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move/from16 v42, v0

    move/from16 v0, v22

    move/from16 v1, v42

    if-lt v0, v1, :cond_3

    .line 806
    .end local v22    # "i":I
    .end local v32    # "tileIdx":I
    .end local v40    # "xOffset":I
    :cond_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileOffset:I

    move/from16 v43, v0

    sub-int v42, v42, v43

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v43, v0

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yTileSize:I

    move/from16 v43, v0

    rem-int v33, v42, v43

    .line 807
    .local v33, "ty":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v42, v0

    div-int v42, v33, v42

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v43, v0

    mul-int v30, v42, v43

    .line 808
    .local v30, "stripOffset":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    const/16 v43, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v44, v0

    move-object/from16 v0, v42

    move/from16 v1, v30

    move-object/from16 v2, p1

    move/from16 v3, v43

    move/from16 v4, v44

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 810
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    move/from16 v42, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    move/from16 v43, v0

    add-int v42, v42, v43

    move/from16 v0, v42

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    .line 811
    const/16 v42, 0x1

    goto/16 :goto_0

    .line 665
    .end local v30    # "stripOffset":I
    .end local v33    # "ty":I
    .restart local v22    # "i":I
    .restart local v32    # "tileIdx":I
    .restart local v40    # "xOffset":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v42, v0

    aget-object v31, v42, v32

    .line 667
    .local v31, "tile":Lcom/cerience/reader/pdf/JPXStream$JPXTile;
    move-object/from16 v0, p0

    move-object/from16 v1, v31

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->transformTile(Lcom/cerience/reader/pdf/JPXStream$JPXTile;Lcom/cerience/reader/render/PDFObserver;)Z

    .line 669
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_7

    .line 670
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v6, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 671
    .local v6, "data0":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v17, v0

    .line 672
    .local v17, "dsW":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v16, v0

    .line 673
    .local v16, "dsH":I
    const/4 v10, 0x0

    .line 674
    .local v10, "dataOffset":I
    const/16 v41, 0x0

    .local v41, "y":I
    :goto_2
    move/from16 v0, v41

    move/from16 v1, v16

    if-lt v0, v1, :cond_5

    .line 680
    add-int v40, v40, v17

    .line 798
    .end local v6    # "data0":[I
    .end local v10    # "dataOffset":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v41    # "y":I
    :cond_4
    :goto_3
    const/4 v5, 0x0

    .local v5, "comp":I
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v42, v0

    move/from16 v0, v42

    if-lt v5, v0, :cond_20

    .line 802
    add-int/lit8 v32, v32, 0x1

    .line 664
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_1

    .line 675
    .end local v5    # "comp":I
    .restart local v6    # "data0":[I
    .restart local v10    # "dataOffset":I
    .restart local v16    # "dsH":I
    .restart local v17    # "dsW":I
    .restart local v41    # "y":I
    :cond_5
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    mul-int v42, v42, v41

    add-int v23, v42, v40

    .line 676
    .local v23, "j":I
    const/16 v39, 0x0

    .local v39, "x":I
    move v11, v10

    .end local v10    # "dataOffset":I
    .local v11, "dataOffset":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .local v24, "j":I
    :goto_5
    move/from16 v0, v39

    move/from16 v1, v17

    if-lt v0, v1, :cond_6

    .line 674
    add-int/lit8 v41, v41, 0x1

    move v10, v11

    .end local v11    # "dataOffset":I
    .restart local v10    # "dataOffset":I
    goto :goto_2

    .line 677
    .end local v10    # "dataOffset":I
    .restart local v11    # "dataOffset":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    add-int/lit8 v23, v24, 0x1

    .end local v24    # "j":I
    .restart local v23    # "j":I
    add-int/lit8 v10, v11, 0x1

    .end local v11    # "dataOffset":I
    .restart local v10    # "dataOffset":I
    aget v43, v6, v11

    aput v43, v42, v24

    .line 676
    add-int/lit8 v39, v39, 0x1

    move v11, v10

    .end local v10    # "dataOffset":I
    .restart local v11    # "dataOffset":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    goto :goto_5

    .line 681
    .end local v6    # "data0":[I
    .end local v11    # "dataOffset":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v24    # "j":I
    .end local v39    # "x":I
    .end local v41    # "y":I
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v42, v0

    const/16 v43, 0x3

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_10

    .line 682
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v6, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 683
    .restart local v6    # "data0":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v7, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 684
    .local v7, "data1":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v8, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 685
    .local v8, "data2":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    .line 686
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_a

    .line 687
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v17, v0

    .line 688
    .restart local v17    # "dsW":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v16, v0

    .line 689
    .restart local v16    # "dsH":I
    const/4 v10, 0x0

    .line 690
    .restart local v10    # "dataOffset":I
    const/16 v41, 0x0

    .restart local v41    # "y":I
    :goto_6
    move/from16 v0, v41

    move/from16 v1, v16

    if-lt v0, v1, :cond_8

    .line 700
    add-int v40, v40, v17

    .line 701
    goto/16 :goto_3

    .line 691
    :cond_8
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    mul-int v42, v42, v41

    add-int v23, v42, v40

    .line 692
    .restart local v23    # "j":I
    const/16 v39, 0x0

    .restart local v39    # "x":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    :goto_7
    move/from16 v0, v39

    move/from16 v1, v17

    if-lt v0, v1, :cond_9

    .line 690
    add-int/lit8 v41, v41, 0x1

    goto :goto_6

    .line 693
    :cond_9
    aget v26, v6, v10

    .line 694
    .local v26, "pix0":I
    aget v27, v7, v10

    .line 695
    .local v27, "pix1":I
    aget v28, v8, v10

    .line 696
    .local v28, "pix2":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    add-int/lit8 v23, v24, 0x1

    .end local v24    # "j":I
    .restart local v23    # "j":I
    const/high16 v43, -0x1000000

    shl-int/lit8 v44, v26, 0x10

    or-int v43, v43, v44

    shl-int/lit8 v44, v27, 0x8

    or-int v43, v43, v44

    or-int v43, v43, v28

    aput v43, v42, v24

    .line 697
    add-int/lit8 v10, v10, 0x1

    .line 692
    add-int/lit8 v39, v39, 0x1

    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    goto :goto_7

    .line 702
    .end local v10    # "dataOffset":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v24    # "j":I
    .end local v26    # "pix0":I
    .end local v27    # "pix1":I
    .end local v28    # "pix2":I
    .end local v39    # "x":I
    .end local v41    # "y":I
    :cond_a
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v18, v0

    .line 703
    .local v18, "hSep0":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v19, v0

    .line 704
    .local v19, "hSep1":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v20, v0

    .line 705
    .local v20, "hSep2":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v34, v0

    .line 706
    .local v34, "vSep0":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v35, v0

    .line 707
    .local v35, "vSep1":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v36, v0

    .line 708
    .local v36, "vSep2":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v42, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v43, v0

    const/16 v44, 0x1

    aget-object v43, v43, v44

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v43, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget-object v44, v44, v45

    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v44, v0

    invoke-static/range {v43 .. v44}, Ljava/lang/Math;->max(II)I

    move-result v43

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 709
    .restart local v17    # "dsW":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v42, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v43, v0

    const/16 v44, 0x1

    aget-object v43, v43, v44

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v43, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget-object v44, v44, v45

    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v44, v0

    invoke-static/range {v43 .. v44}, Ljava/lang/Math;->max(II)I

    move-result v43

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 710
    .restart local v16    # "dsH":I
    const/4 v12, 0x0

    .line 711
    .local v12, "dataOffset0":I
    const/4 v13, 0x0

    .line 712
    .local v13, "dataOffset1":I
    const/4 v14, 0x0

    .line 713
    .local v14, "dataOffset2":I
    const/16 v41, 0x0

    .restart local v41    # "y":I
    :goto_8
    move/from16 v0, v41

    move/from16 v1, v16

    if-lt v0, v1, :cond_b

    .line 725
    add-int v40, v40, v17

    .line 727
    goto/16 :goto_3

    .line 714
    :cond_b
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    mul-int v42, v42, v41

    add-int v23, v42, v40

    .line 715
    .restart local v23    # "j":I
    const/16 v39, 0x0

    .restart local v39    # "x":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    :goto_9
    move/from16 v0, v39

    move/from16 v1, v17

    if-lt v0, v1, :cond_f

    .line 721
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v34

    if-nez v42, :cond_c

    add-int v42, v17, v18

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v18

    add-int v12, v12, v42

    .line 722
    :cond_c
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v35

    if-nez v42, :cond_d

    add-int v42, v17, v19

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v19

    add-int v13, v13, v42

    .line 723
    :cond_d
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v36

    if-nez v42, :cond_e

    add-int v42, v17, v20

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v20

    add-int v14, v14, v42

    .line 713
    :cond_e
    add-int/lit8 v41, v41, 0x1

    goto :goto_8

    .line 716
    :cond_f
    div-int v42, v39, v18

    add-int v42, v42, v12

    aget v26, v6, v42

    .line 717
    .restart local v26    # "pix0":I
    div-int v42, v39, v19

    add-int v42, v42, v13

    aget v27, v7, v42

    .line 718
    .restart local v27    # "pix1":I
    div-int v42, v39, v20

    add-int v42, v42, v14

    aget v28, v8, v42

    .line 719
    .restart local v28    # "pix2":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    add-int/lit8 v23, v24, 0x1

    .end local v24    # "j":I
    .restart local v23    # "j":I
    const/high16 v43, -0x1000000

    shl-int/lit8 v44, v26, 0x10

    or-int v43, v43, v44

    shl-int/lit8 v44, v27, 0x8

    or-int v43, v43, v44

    or-int v43, v43, v28

    aput v43, v42, v24

    .line 715
    add-int/lit8 v39, v39, 0x1

    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    goto :goto_9

    .line 727
    .end local v6    # "data0":[I
    .end local v7    # "data1":[I
    .end local v8    # "data2":[I
    .end local v12    # "dataOffset0":I
    .end local v13    # "dataOffset1":I
    .end local v14    # "dataOffset2":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v18    # "hSep0":I
    .end local v19    # "hSep1":I
    .end local v20    # "hSep2":I
    .end local v24    # "j":I
    .end local v26    # "pix0":I
    .end local v27    # "pix1":I
    .end local v28    # "pix2":I
    .end local v34    # "vSep0":I
    .end local v35    # "vSep1":I
    .end local v36    # "vSep2":I
    .end local v39    # "x":I
    .end local v41    # "y":I
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v42, v0

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v42, v0

    const/16 v43, 0x4

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_4

    .line 728
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v6, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 729
    .restart local v6    # "data0":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v7, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 730
    .restart local v7    # "data1":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v8, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 731
    .restart local v8    # "data2":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x3

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget-object v9, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 732
    .local v9, "data3":[I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x3

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    .line 733
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x3

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v42, v0

    const/16 v43, 0x1

    move/from16 v0, v42

    move/from16 v1, v43

    if-ne v0, v1, :cond_16

    .line 734
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v17, v0

    .line 735
    .restart local v17    # "dsW":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v16, v0

    .line 736
    .restart local v16    # "dsH":I
    const/4 v10, 0x0

    .line 737
    .restart local v10    # "dataOffset":I
    const/16 v41, 0x0

    .restart local v41    # "y":I
    :goto_a
    move/from16 v0, v41

    move/from16 v1, v16

    if-lt v0, v1, :cond_11

    .line 756
    add-int v40, v40, v17

    .line 757
    goto/16 :goto_3

    .line 738
    :cond_11
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    mul-int v42, v42, v41

    add-int v23, v42, v40

    .line 739
    .restart local v23    # "j":I
    const/16 v39, 0x0

    .restart local v39    # "x":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    :goto_b
    move/from16 v0, v39

    move/from16 v1, v17

    if-lt v0, v1, :cond_12

    .line 737
    add-int/lit8 v41, v41, 0x1

    goto :goto_a

    .line 740
    :cond_12
    aget v26, v6, v10

    .line 741
    .restart local v26    # "pix0":I
    aget v27, v7, v10

    .line 742
    .restart local v27    # "pix1":I
    aget v28, v8, v10

    .line 743
    .restart local v28    # "pix2":I
    aget v29, v9, v10

    .line 745
    .local v29, "pix3":I
    const/high16 v38, -0x1000000

    .line 746
    .local v38, "value":I
    move/from16 v0, v26

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    .local v25, "pix":I
    if-lez v25, :cond_13

    .line 747
    shl-int/lit8 v42, v25, 0x10

    add-int v38, v38, v42

    .line 748
    :cond_13
    move/from16 v0, v27

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    if-lez v25, :cond_14

    .line 749
    shl-int/lit8 v42, v25, 0x8

    add-int v38, v38, v42

    .line 750
    :cond_14
    move/from16 v0, v28

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    if-lez v25, :cond_15

    .line 751
    add-int v38, v38, v25

    .line 752
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    add-int/lit8 v23, v24, 0x1

    .end local v24    # "j":I
    .restart local v23    # "j":I
    aput v38, v42, v24

    .line 753
    add-int/lit8 v10, v10, 0x1

    .line 739
    add-int/lit8 v39, v39, 0x1

    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    goto :goto_b

    .line 758
    .end local v10    # "dataOffset":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v24    # "j":I
    .end local v25    # "pix":I
    .end local v26    # "pix0":I
    .end local v27    # "pix1":I
    .end local v28    # "pix2":I
    .end local v29    # "pix3":I
    .end local v38    # "value":I
    .end local v39    # "x":I
    .end local v41    # "y":I
    :cond_16
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v18, v0

    .line 759
    .restart local v18    # "hSep0":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v19, v0

    .line 760
    .restart local v19    # "hSep1":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v20, v0

    .line 761
    .restart local v20    # "hSep2":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x3

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->hSep:I

    move/from16 v21, v0

    .line 762
    .local v21, "hSep3":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v34, v0

    .line 763
    .restart local v34    # "vSep0":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x1

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v35, v0

    .line 764
    .restart local v35    # "vSep1":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x2

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v36, v0

    .line 765
    .restart local v36    # "vSep2":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x3

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->vSep:I

    move/from16 v37, v0

    .line 766
    .local v37, "vSep3":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v42, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v43, v0

    const/16 v44, 0x1

    aget-object v43, v43, v44

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v43, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget-object v44, v44, v45

    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v44, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v45, v0

    const/16 v46, 0x3

    aget-object v45, v45, v46

    move-object/from16 v0, v45

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    move/from16 v45, v0

    invoke-static/range {v44 .. v45}, Ljava/lang/Math;->max(II)I

    move-result v44

    invoke-static/range {v43 .. v44}, Ljava/lang/Math;->max(II)I

    move-result v43

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 767
    .restart local v17    # "dsW":I
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aget-object v42, v42, v43

    move-object/from16 v0, v42

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v42, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v43, v0

    const/16 v44, 0x1

    aget-object v43, v43, v44

    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v43, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget-object v44, v44, v45

    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v44, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v45, v0

    const/16 v46, 0x3

    aget-object v45, v45, v46

    move-object/from16 v0, v45

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    move/from16 v45, v0

    invoke-static/range {v44 .. v45}, Ljava/lang/Math;->max(II)I

    move-result v44

    invoke-static/range {v43 .. v44}, Ljava/lang/Math;->max(II)I

    move-result v43

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 768
    .restart local v16    # "dsH":I
    const/4 v12, 0x0

    .line 769
    .restart local v12    # "dataOffset0":I
    const/4 v13, 0x0

    .line 770
    .restart local v13    # "dataOffset1":I
    const/4 v14, 0x0

    .line 771
    .restart local v14    # "dataOffset2":I
    const/4 v15, 0x0

    .line 772
    .local v15, "dataOffset3":I
    const/16 v41, 0x0

    .restart local v41    # "y":I
    :goto_c
    move/from16 v0, v41

    move/from16 v1, v16

    if-lt v0, v1, :cond_17

    .line 794
    add-int v40, v40, v17

    goto/16 :goto_3

    .line 773
    :cond_17
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    move/from16 v42, v0

    mul-int v42, v42, v41

    add-int v23, v42, v40

    .line 774
    .restart local v23    # "j":I
    const/16 v39, 0x0

    .restart local v39    # "x":I
    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    :goto_d
    move/from16 v0, v39

    move/from16 v1, v17

    if-lt v0, v1, :cond_1c

    .line 789
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v34

    if-nez v42, :cond_18

    add-int v42, v17, v18

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v18

    add-int v12, v12, v42

    .line 790
    :cond_18
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v35

    if-nez v42, :cond_19

    add-int v42, v17, v19

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v19

    add-int v13, v13, v42

    .line 791
    :cond_19
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v36

    if-nez v42, :cond_1a

    add-int v42, v17, v20

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v20

    add-int v14, v14, v42

    .line 792
    :cond_1a
    add-int/lit8 v42, v41, 0x1

    rem-int v42, v42, v37

    if-nez v42, :cond_1b

    add-int v42, v17, v21

    add-int/lit8 v42, v42, -0x1

    div-int v42, v42, v21

    add-int v15, v15, v42

    .line 772
    :cond_1b
    add-int/lit8 v41, v41, 0x1

    goto :goto_c

    .line 775
    :cond_1c
    div-int v42, v39, v18

    add-int v42, v42, v12

    aget v26, v6, v42

    .line 776
    .restart local v26    # "pix0":I
    div-int v42, v39, v19

    add-int v42, v42, v13

    aget v27, v7, v42

    .line 777
    .restart local v27    # "pix1":I
    div-int v42, v39, v20

    add-int v42, v42, v14

    aget v28, v8, v42

    .line 778
    .restart local v28    # "pix2":I
    div-int v42, v39, v21

    add-int v42, v42, v15

    aget v29, v8, v42

    .line 780
    .restart local v29    # "pix3":I
    const/high16 v38, -0x1000000

    .line 781
    .restart local v38    # "value":I
    move/from16 v0, v26

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    .restart local v25    # "pix":I
    if-lez v25, :cond_1d

    .line 782
    shl-int/lit8 v42, v25, 0x10

    add-int v38, v38, v42

    .line 783
    :cond_1d
    move/from16 v0, v27

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    if-lez v25, :cond_1e

    .line 784
    shl-int/lit8 v42, v25, 0x8

    add-int v38, v38, v42

    .line 785
    :cond_1e
    move/from16 v0, v28

    rsub-int v0, v0, 0xff

    move/from16 v42, v0

    sub-int v25, v42, v29

    if-lez v25, :cond_1f

    .line 786
    add-int v38, v38, v25

    .line 787
    :cond_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->stripBuf:[I

    move-object/from16 v42, v0

    add-int/lit8 v23, v24, 0x1

    .end local v24    # "j":I
    .restart local v23    # "j":I
    aput v38, v42, v24

    .line 774
    add-int/lit8 v39, v39, 0x1

    move/from16 v24, v23

    .end local v23    # "j":I
    .restart local v24    # "j":I
    goto/16 :goto_d

    .line 799
    .end local v6    # "data0":[I
    .end local v7    # "data1":[I
    .end local v8    # "data2":[I
    .end local v9    # "data3":[I
    .end local v12    # "dataOffset0":I
    .end local v13    # "dataOffset1":I
    .end local v14    # "dataOffset2":I
    .end local v15    # "dataOffset3":I
    .end local v16    # "dsH":I
    .end local v17    # "dsW":I
    .end local v18    # "hSep0":I
    .end local v19    # "hSep1":I
    .end local v20    # "hSep2":I
    .end local v21    # "hSep3":I
    .end local v24    # "j":I
    .end local v25    # "pix":I
    .end local v26    # "pix0":I
    .end local v27    # "pix1":I
    .end local v28    # "pix2":I
    .end local v29    # "pix3":I
    .end local v34    # "vSep0":I
    .end local v35    # "vSep1":I
    .end local v36    # "vSep2":I
    .end local v37    # "vSep3":I
    .end local v38    # "value":I
    .end local v39    # "x":I
    .end local v41    # "y":I
    .restart local v5    # "comp":I
    :cond_20
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    aget-object v42, v42, v5

    const/16 v43, 0x0

    move-object/from16 v0, v43

    move-object/from16 v1, v42

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 800
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    aput-object v43, v42, v5

    .line 798
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4
.end method

.method readMarkerHdr()Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    .locals 6

    .prologue
    const/16 v5, 0xff

    const/4 v4, -0x1

    const/4 v2, 0x0

    .line 3393
    new-instance v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;-><init>()V

    .line 3396
    .local v1, "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v4, :cond_2

    move-object v1, v2

    .line 3415
    .end local v1    # "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    :cond_1
    :goto_0
    return-object v1

    .line 3399
    .restart local v1    # "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    :cond_2
    if-ne v0, v5, :cond_0

    .line 3401
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    if-ne v0, v4, :cond_4

    move-object v1, v2

    .line 3402
    goto :goto_0

    .line 3404
    :cond_4
    if-eq v0, v5, :cond_3

    .line 3405
    if-eqz v0, :cond_0

    .line 3406
    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    .line 3407
    const/16 v3, 0x30

    if-lt v0, v3, :cond_5

    const/16 v3, 0x3f

    if-le v0, v3, :cond_6

    :cond_5
    const/16 v3, 0x4f

    if-eq v0, v3, :cond_6

    const/16 v3, 0x92

    if-eq v0, v3, :cond_6

    const/16 v3, 0x93

    if-eq v0, v3, :cond_6

    const/16 v3, 0xd9

    if-ne v0, v3, :cond_7

    .line 3408
    :cond_6
    const/4 v2, 0x0

    iput v2, v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    goto :goto_0

    .line 3411
    :cond_7
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v3

    iput v3, v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    .line 3412
    iget v3, v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    const v4, 0x7fffffff

    if-eq v3, v4, :cond_8

    iget v3, v1, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    if-nez v3, :cond_1

    :cond_8
    move-object v1, v2

    .line 3415
    goto :goto_0
.end method

.method readNBytes(IZ)I
    .locals 8
    .param p1, "nBytes"    # I
    .param p2, "signd"    # Z

    .prologue
    const/4 v7, -0x1

    .line 3464
    const v2, 0x7fffffff

    .line 3466
    .local v2, "x":I
    const/4 v4, 0x0

    .line 3467
    .local v4, "y":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, p1, :cond_1

    .line 3473
    if-eqz p2, :cond_0

    .line 3474
    const/4 v5, 0x1

    mul-int/lit8 v6, p1, 0x8

    add-int/lit8 v6, v6, -0x1

    shl-int/2addr v5, v6

    and-int/2addr v5, v4

    if-eqz v5, :cond_0

    .line 3475
    mul-int/lit8 v5, p1, 0x8

    shl-int v5, v7, v5

    or-int/2addr v4, v5

    .line 3478
    :cond_0
    move v2, v4

    move v3, v2

    .line 3479
    .end local v2    # "x":I
    .local v3, "x":I
    :goto_1
    return v3

    .line 3468
    .end local v3    # "x":I
    .restart local v2    # "x":I
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v7, :cond_2

    move v3, v2

    .line 3469
    .end local v2    # "x":I
    .restart local v3    # "x":I
    goto :goto_1

    .line 3471
    .end local v3    # "x":I
    .restart local v2    # "x":I
    :cond_2
    shl-int/lit8 v5, v4, 0x8

    add-int v4, v5, v0

    .line 3467
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method readTilePart(Lcom/cerience/reader/render/PDFObserver;)Z
    .locals 20
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1739
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v12

    .local v12, "tileIdx":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v12, v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readULong()I

    move-result v14

    .local v14, "tilePartLen":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v14, v0, :cond_0

    .line 1740
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v13

    .local v13, "tilePartIdx":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v13, v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v8

    .local v8, "nTileParts":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-ne v8, v0, :cond_1

    .line 1742
    .end local v8    # "nTileParts":I
    .end local v13    # "tilePartIdx":I
    .end local v14    # "tilePartLen":I
    :cond_0
    const/16 v16, 0x0

    .line 2050
    :goto_0
    return v16

    .line 1745
    .restart local v8    # "nTileParts":I
    .restart local v13    # "tilePartIdx":I
    .restart local v14    # "tilePartLen":I
    :cond_1
    if-lez v13, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->init:Z

    move/from16 v16, v0

    if-eqz v16, :cond_3

    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nXTiles:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nYTiles:I

    move/from16 v17, v0

    mul-int v16, v16, v17

    move/from16 v0, v16

    if-lt v12, v0, :cond_4

    .line 1747
    :cond_3
    const/16 v16, 0x0

    goto :goto_0

    .line 1750
    :cond_4
    if-nez v14, :cond_6

    const/4 v15, 0x1

    .line 1751
    .local v15, "tilePartToEOC":Z
    :goto_1
    add-int/lit8 v14, v14, -0xc

    .line 1753
    const/4 v4, 0x0

    .line 1755
    .local v4, "haveSOD":Z
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readMarkerHdr()Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;

    move-result-object v7

    .local v7, "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    if-nez v7, :cond_7

    .line 1757
    const/16 v16, 0x0

    goto :goto_0

    .line 1750
    .end local v4    # "haveSOD":Z
    .end local v7    # "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    .end local v15    # "tilePartToEOC":Z
    :cond_6
    const/4 v15, 0x0

    goto :goto_1

    .line 1759
    .restart local v4    # "haveSOD":Z
    .restart local v7    # "markerHdr":Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
    .restart local v15    # "tilePartToEOC":Z
    :cond_7
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, 0x2

    sub-int v14, v14, v16

    .line 1760
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    move/from16 v16, v0

    sparse-switch v16, :sswitch_data_0

    .line 2035
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-lt v5, v0, :cond_3e

    .line 2042
    .end local v5    # "i":I
    :cond_8
    :goto_3
    if-eqz v4, :cond_5

    .line 2045
    if-nez v13, :cond_9

    .line 2046
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/cerience/reader/pdf/JPXStream;->initializeTile(I)V

    .line 2047
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/cerience/reader/pdf/JPXStream;->initializeTileDsFactor(I)V

    .line 2050
    :cond_9
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v12, v14, v15, v1}, Lcom/cerience/reader/pdf/JPXStream;->readTilePartData(IIZLcom/cerience/reader/render/PDFObserver;)Z

    move-result v16

    goto :goto_0

    .line 1762
    :sswitch_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->progOrder:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    .line 1763
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->multiComp:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    .line 1764
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    .line 1765
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_a

    .line 1766
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_b

    .line 1768
    :cond_a
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1770
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    const/16 v17, 0x20

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_c

    .line 1771
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v16, v0

    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_c

    .line 1772
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v16, v0

    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-le v0, v1, :cond_d

    .line 1774
    :cond_c
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1776
    :cond_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1777
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1778
    const/4 v3, 0x0

    .local v3, "comp":I
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-lt v3, v0, :cond_e

    .line 1794
    const/4 v10, 0x0

    .local v10, "r":I
    :goto_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-le v10, v0, :cond_11

    .line 1807
    const/4 v3, 0x1

    :goto_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v3, v0, :cond_8

    .line 1808
    const/4 v10, 0x0

    :goto_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-le v10, v0, :cond_14

    .line 1807
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 1779
    .end local v10    # "r":I
    :cond_e
    if-eqz v3, :cond_f

    .line 1780
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    .line 1781
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    .line 1782
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1783
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1784
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    .line 1785
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    .line 1788
    :cond_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v18, v18, v3

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocResLevelArray([Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;I)[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .line 1789
    const/4 v10, 0x0

    .restart local v10    # "r":I
    :goto_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-le v10, v0, :cond_10

    .line 1778
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 1790
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    new-instance v17, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;-><init>()V

    aput-object v17, v16, v10

    .line 1791
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    .line 1789
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 1795
    :cond_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1

    if-eqz v16, :cond_13

    .line 1796
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v9

    .local v9, "precinctSize":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-ne v9, v0, :cond_12

    .line 1798
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1800
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    and-int/lit8 v17, v9, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1801
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    shr-int/lit8 v17, v9, 0x4

    and-int/lit8 v17, v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1794
    .end local v9    # "precinctSize":I
    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_5

    .line 1803
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1804
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    goto :goto_9

    .line 1809
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v17, v0

    aget-object v17, v17, v10

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1810
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v17, v0

    aget-object v17, v17, v10

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1808
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_7

    .line 1815
    .end local v3    # "comp":I
    .end local v10    # "r":I
    :sswitch_1
    const/4 v3, 0x0

    .line 1816
    .restart local v3    # "comp":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v17, 0x100

    move/from16 v0, v16

    move/from16 v1, v17

    if-le v0, v1, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v3

    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v3, v0, :cond_17

    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v17, 0x100

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_16

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v3

    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v3, v0, :cond_17

    .line 1817
    :cond_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v3, v0, :cond_17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v11

    .local v11, "style":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v11, v0, :cond_17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_17

    .line 1818
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_17

    .line 1819
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-eq v0, v1, :cond_17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->transform:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_18

    .line 1821
    .end local v11    # "style":I
    :cond_17
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1823
    .restart local v11    # "style":I
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    const/16 v17, 0x20

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_19

    .line 1824
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v16, v0

    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_19

    .line 1825
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v16, v0

    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-le v0, v1, :cond_1a

    .line 1827
    :cond_19
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1829
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v17, v0

    and-int/lit8 v17, v17, -0x2

    and-int/lit8 v18, v11, 0x1

    or-int v17, v17, v18

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    .line 1830
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    .line 1831
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    .line 1833
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v18, v18, v3

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocResLevelArray([Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;I)[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .line 1834
    const/4 v10, 0x0

    .restart local v10    # "r":I
    :goto_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-le v10, v0, :cond_1b

    .line 1838
    const/4 v10, 0x0

    :goto_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-gt v10, v0, :cond_8

    .line 1839
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1

    if-eqz v16, :cond_1d

    .line 1840
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v9

    .restart local v9    # "precinctSize":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-ne v9, v0, :cond_1c

    .line 1842
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1835
    .end local v9    # "precinctSize":I
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    new-instance v17, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;-><init>()V

    aput-object v17, v16, v10

    .line 1836
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    .line 1834
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_a

    .line 1844
    .restart local v9    # "precinctSize":I
    :cond_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    and-int/lit8 v17, v9, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1845
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    shr-int/lit8 v17, v9, 0x4

    and-int/lit8 v17, v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    .line 1838
    .end local v9    # "precinctSize":I
    :goto_c
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_b

    .line 1847
    :cond_1d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctWidth:I

    .line 1848
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v16, v0

    aget-object v16, v16, v10

    const/16 v17, 0xf

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precinctHeight:I

    goto :goto_c

    .line 1853
    .end local v3    # "comp":I
    .end local v10    # "r":I
    .end local v11    # "style":I
    :sswitch_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_1e

    .line 1855
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1857
    :cond_1e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    if-nez v16, :cond_23

    .line 1858
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    const/16 v17, 0x3

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_1f

    .line 1860
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1862
    :cond_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, -0x3

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1864
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-object v18, v18, v19

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1865
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-lt v5, v0, :cond_21

    .line 1897
    .end local v5    # "i":I
    :cond_20
    const/4 v3, 0x1

    .restart local v3    # "comp":I
    :goto_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v3, v0, :cond_8

    .line 1898
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    .line 1899
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1901
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-object v18, v18, v19

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1902
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-lt v6, v0, :cond_28

    .line 1897
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_e

    .line 1866
    .end local v3    # "comp":I
    .end local v6    # "j":I
    .restart local v5    # "i":I
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    aput v17, v16, v5

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_22

    .line 1868
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1865
    :cond_22
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_d

    .line 1871
    .end local v5    # "i":I
    :cond_23
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    const/16 v17, 0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_24

    .line 1872
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1874
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-object v18, v18, v19

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1875
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    const/16 v17, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v18

    aput v18, v16, v17

    const v16, 0x7fffffff

    move/from16 v0, v18

    move/from16 v1, v16

    if-ne v0, v1, :cond_20

    .line 1877
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1879
    :cond_24
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    const/16 v17, 0x2

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_27

    .line 1880
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    const/16 v17, 0x5

    move/from16 v0, v16

    move/from16 v1, v17

    if-ge v0, v1, :cond_25

    .line 1882
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1884
    :cond_25
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v17, v0

    add-int/lit8 v17, v17, -0x3

    div-int/lit8 v17, v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1886
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-object v18, v18, v19

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1887
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v5, v0, :cond_20

    .line 1888
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v17

    aput v17, v16, v5

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_26

    .line 1890
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1887
    :cond_26
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 1895
    .end local v5    # "i":I
    :cond_27
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1903
    .restart local v3    # "comp":I
    .restart local v6    # "j":I
    :cond_28
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    aget-object v17, v17, v18

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    aget v17, v17, v6

    aput v17, v16, v6

    .line 1902
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_f

    .line 1908
    .end local v3    # "comp":I
    .end local v6    # "j":I
    :sswitch_3
    const/4 v3, 0x0

    .line 1909
    .restart local v3    # "comp":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v17, 0x100

    move/from16 v0, v16

    move/from16 v1, v17

    if-le v0, v1, :cond_29

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v3

    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v3, v0, :cond_2b

    :cond_29
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v17, 0x100

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v3

    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v3, v0, :cond_2b

    .line 1910
    :cond_2a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v3, v0, :cond_2b

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_2c

    .line 1912
    :cond_2b
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1914
    :cond_2c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    if-nez v16, :cond_31

    .line 1915
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v18, 0x100

    move/from16 v0, v16

    move/from16 v1, v18

    if-le v0, v1, :cond_2d

    const/16 v16, 0x5

    :goto_11
    move/from16 v0, v17

    move/from16 v1, v16

    if-gt v0, v1, :cond_2e

    .line 1917
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1915
    :cond_2d
    const/16 v16, 0x4

    goto :goto_11

    .line 1919
    :cond_2e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v17, v16, v3

    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v19, 0x100

    move/from16 v0, v16

    move/from16 v1, v19

    if-le v0, v1, :cond_2f

    const/16 v16, 0x5

    :goto_12
    sub-int v16, v18, v16

    move/from16 v0, v16

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1921
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v18, v18, v3

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1922
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 1923
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUByte()I

    move-result v17

    aput v17, v16, v5

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_30

    .line 1925
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1919
    .end local v5    # "i":I
    :cond_2f
    const/16 v16, 0x4

    goto/16 :goto_12

    .line 1922
    .restart local v5    # "i":I
    :cond_30
    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    .line 1928
    .end local v5    # "i":I
    :cond_31
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    const/16 v17, 0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_32

    .line 1929
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1931
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v18, v18, v3

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1932
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    const/16 v17, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v18

    aput v18, v16, v17

    const v16, 0x7fffffff

    move/from16 v0, v18

    move/from16 v1, v16

    if-ne v0, v1, :cond_8

    .line 1934
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1936
    :cond_32
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantStyle:I

    move/from16 v16, v0

    and-int/lit8 v16, v16, 0x1f

    const/16 v17, 0x2

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_37

    .line 1937
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v18, 0x100

    move/from16 v0, v16

    move/from16 v1, v18

    if-le v0, v1, :cond_33

    const/16 v16, 0x5

    :goto_14
    add-int/lit8 v16, v16, 0x2

    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_34

    .line 1939
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1937
    :cond_33
    const/16 v16, 0x4

    goto :goto_14

    .line 1941
    :cond_34
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v17, v16, v3

    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v16, v0

    const/16 v19, 0x100

    move/from16 v0, v16

    move/from16 v1, v19

    if-le v0, v1, :cond_35

    const/16 v16, 0x5

    :goto_15
    sub-int v16, v18, v16

    div-int/lit8 v16, v16, 0x2

    move/from16 v0, v16

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    .line 1943
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v17, v0

    aget-object v17, v17, v12

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v17, v0

    aget-object v17, v17, v3

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v18, v0

    aget-object v18, v18, v12

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v18, v0

    aget-object v18, v18, v3

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reallocIntArray([II)[I

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    .line 1944
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nQuantSteps:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 1945
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v16, v0

    aget-object v16, v16, v12

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v16, v0

    aget-object v16, v16, v3

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->quantSteps:[I

    move-object/from16 v16, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->readUWord()I

    move-result v17

    aput v17, v16, v5

    const v16, 0x7fffffff

    move/from16 v0, v17

    move/from16 v1, v16

    if-ne v0, v1, :cond_36

    .line 1947
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1941
    .end local v5    # "i":I
    :cond_35
    const/16 v16, 0x4

    goto/16 :goto_15

    .line 1944
    .restart local v5    # "i":I
    :cond_36
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 1952
    .end local v5    # "i":I
    :cond_37
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1958
    .end local v3    # "comp":I
    :sswitch_4
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_17
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 1959
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_38

    .line 1961
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1958
    :cond_38
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    .line 1978
    .end local v5    # "i":I
    :sswitch_5
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_18
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 1979
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_39

    .line 1981
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 1978
    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    .line 2005
    .end local v5    # "i":I
    :sswitch_6
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_19
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-lt v5, v0, :cond_3a

    .line 2014
    .end local v5    # "i":I
    :sswitch_7
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1a
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 2015
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3c

    .line 2017
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 2006
    :cond_3a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3b

    .line 2008
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 2005
    :cond_3b
    add-int/lit8 v5, v5, 0x1

    goto :goto_19

    .line 2014
    :cond_3c
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 2023
    .end local v5    # "i":I
    :sswitch_8
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1b
    iget v0, v7, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    move/from16 v0, v16

    if-ge v5, v0, :cond_8

    .line 2024
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3d

    .line 2026
    const/16 v16, 0x0

    goto/16 :goto_0

    .line 2023
    :cond_3d
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 2031
    .end local v5    # "i":I
    :sswitch_9
    const/4 v4, 0x1

    .line 2032
    goto/16 :goto_3

    .line 2036
    .restart local v5    # "i":I
    :cond_3e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v16

    const/16 v17, -0x1

    move/from16 v0, v16

    move/from16 v1, v17

    if-eq v0, v1, :cond_8

    .line 2035
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    .line 1760
    :sswitch_data_0
    .sparse-switch
        0x52 -> :sswitch_0
        0x53 -> :sswitch_1
        0x58 -> :sswitch_7
        0x5c -> :sswitch_2
        0x5d -> :sswitch_3
        0x5e -> :sswitch_4
        0x5f -> :sswitch_5
        0x61 -> :sswitch_6
        0x64 -> :sswitch_8
        0x93 -> :sswitch_9
    .end sparse-switch
.end method

.method readTilePartData(IIZLcom/cerience/reader/render/PDFObserver;)Z
    .locals 28
    .param p1, "tileIdx"    # I
    .param p2, "tilePartLen"    # I
    .param p3, "tilePartToEOC"    # Z
    .param p4, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2275
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

    move-object/from16 v23, v0

    aget-object v20, v23, p1

    .line 2279
    .local v20, "tile":Lcom/cerience/reader/pdf/JPXStream$JPXTile;
    :cond_0
    if-nez p3, :cond_1

    .line 2281
    if-nez p2, :cond_1

    .line 2564
    const/16 v23, 0x1

    :goto_0
    return v23

    .line 2285
    :cond_1
    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v24, v0

    aget-object v21, v23, v24

    .line 2286
    .local v21, "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v24, v0

    aget-object v16, v23, v24

    .line 2287
    .local v16, "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->precinct:I

    move/from16 v24, v0

    aget-object v15, v23, v24

    .line 2292
    .local v15, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->startBitBuf(I)V

    .line 2293
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x2

    if-eqz v23, :cond_2

    .line 2294
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->skipSOP()V

    .line 2298
    :cond_2
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    .local v5, "bits":I
    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_3

    .line 2300
    const/16 v23, 0x0

    goto :goto_0

    .line 2302
    :cond_3
    if-nez v5, :cond_b

    .line 2304
    const/16 v17, 0x0

    .local v17, "sb":I
    :goto_1
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    if-nez v23, :cond_a

    const/16 v23, 0x1

    :goto_2
    move/from16 v0, v17

    move/from16 v1, v23

    if-lt v0, v1, :cond_7

    .line 2472
    :cond_4
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->style:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x4

    if-eqz v23, :cond_5

    .line 2473
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->skipEPH()V

    .line 2475
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JPXStream;->finishBitBuf()I

    move-result p2

    .line 2477
    const/16 v17, 0x0

    :goto_3
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    if-nez v23, :cond_37

    const/16 v23, 0x1

    :goto_4
    move/from16 v0, v17

    move/from16 v1, v23

    if-lt v0, v1, :cond_31

    .line 2500
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->progOrder:I

    move/from16 v23, v0

    packed-switch v23, :pswitch_data_0

    .line 2560
    :cond_6
    :goto_5
    if-eqz p4, :cond_0

    invoke-interface/range {p4 .. p4}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v23

    if-eqz v23, :cond_0

    .line 2561
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2305
    :cond_7
    iget-object v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v23, v0

    aget-object v18, v23, v17

    .line 2306
    .local v18, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    const/4 v8, 0x0

    .local v8, "cbY":I
    :goto_6
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v8, v0, :cond_8

    .line 2304
    add-int/lit8 v17, v17, 0x1

    goto :goto_1

    .line 2307
    :cond_8
    const/4 v7, 0x0

    .local v7, "cbX":I
    :goto_7
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v7, v0, :cond_9

    .line 2306
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 2308
    :cond_9
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    move-object/from16 v23, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v24, v0

    mul-int v24, v24, v8

    add-int v24, v24, v7

    aget-object v6, v23, v24

    .line 2309
    .local v6, "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    const/16 v23, 0x0

    move/from16 v0, v23

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    .line 2307
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 2304
    .end local v6    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v7    # "cbX":I
    .end local v8    # "cbY":I
    .end local v18    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_a
    const/16 v23, 0x3

    goto :goto_2

    .line 2314
    .end local v17    # "sb":I
    :cond_b
    const/16 v17, 0x0

    .restart local v17    # "sb":I
    :goto_8
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    if-nez v23, :cond_30

    const/16 v23, 0x1

    :goto_9
    move/from16 v0, v17

    move/from16 v1, v23

    if-ge v0, v1, :cond_4

    .line 2315
    iget-object v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v23, v0

    aget-object v18, v23, v17

    .line 2316
    .restart local v18    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    const/4 v8, 0x0

    .restart local v8    # "cbY":I
    :goto_a
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v8, v0, :cond_c

    .line 2314
    add-int/lit8 v17, v17, 0x1

    goto :goto_8

    .line 2317
    :cond_c
    const/4 v7, 0x0

    .restart local v7    # "cbX":I
    :goto_b
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v7, v0, :cond_d

    .line 2316
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 2318
    :cond_d
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    move-object/from16 v23, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v24, v0

    mul-int v24, v24, v8

    add-int v24, v24, v7

    aget-object v6, v23, v24

    .line 2320
    .restart local v6    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x0:I

    move/from16 v23, v0

    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->x1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_e

    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y0:I

    move/from16 v23, v0

    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->y1:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_10

    .line 2321
    :cond_e
    const/16 v23, 0x0

    move/from16 v0, v23

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    .line 2317
    :cond_f
    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    .line 2325
    :cond_10
    iget-boolean v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->seen:Z

    move/from16 v23, v0

    if-eqz v23, :cond_11

    .line 2326
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v23

    move/from16 v0, v23

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    const v24, 0x7fffffff

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_13

    .line 2328
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2331
    :cond_11
    const/16 v22, 0x0

    .line 2332
    .local v22, "ttVal":I
    const/4 v9, 0x0

    .line 2333
    .local v9, "i":I
    move-object/from16 v0, v18

    iget v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    .local v11, "level":I
    :goto_c
    if-gez v11, :cond_15

    .line 2359
    :cond_12
    if-gez v11, :cond_1b

    const/16 v23, 0x1

    :goto_d
    move/from16 v0, v23

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    .line 2361
    .end local v9    # "i":I
    .end local v11    # "level":I
    .end local v22    # "ttVal":I
    :cond_13
    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    move/from16 v23, v0

    if-eqz v23, :cond_f

    .line 2363
    iget-boolean v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->seen:Z

    move/from16 v23, v0

    if-nez v23, :cond_14

    .line 2364
    const/16 v22, 0x0

    .line 2365
    .restart local v22    # "ttVal":I
    const/4 v9, 0x0

    .line 2366
    .restart local v9    # "i":I
    move-object/from16 v0, v18

    iget v11, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->maxTTLevel:I

    .restart local v11    # "level":I
    :goto_e
    if-gez v11, :cond_1c

    .line 2389
    move/from16 v0, v22

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nZeroBitPlanes:I

    .line 2393
    .end local v9    # "i":I
    .end local v11    # "level":I
    .end local v22    # "ttVal":I
    :cond_14
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_21

    .line 2395
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2334
    .restart local v9    # "i":I
    .restart local v11    # "level":I
    .restart local v22    # "ttVal":I
    :cond_15
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v23, v0

    const/16 v24, 0x1

    shl-int v24, v24, v11

    add-int v23, v23, v24

    add-int/lit8 v23, v23, -0x1

    shr-int v13, v23, v11

    .line 2335
    .local v13, "nx":I
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v23, v0

    const/16 v24, 0x1

    shl-int v24, v24, v11

    add-int v23, v23, v24

    add-int/lit8 v23, v23, -0x1

    shr-int v14, v23, v11

    .line 2336
    .local v14, "ny":I
    shr-int v23, v8, v11

    mul-int v23, v23, v13

    add-int v23, v23, v9

    shr-int v24, v7, v11

    add-int v10, v23, v24

    .line 2337
    .local v10, "j":I
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    move/from16 v23, v0

    if-nez v23, :cond_17

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    move/from16 v23, v0

    if-nez v23, :cond_17

    .line 2338
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move/from16 v0, v22

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2342
    :goto_f
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    move/from16 v23, v0

    if-nez v23, :cond_16

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-le v0, v1, :cond_18

    .line 2353
    :cond_16
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move/from16 v0, v22

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2354
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-gt v0, v1, :cond_12

    .line 2357
    mul-int v23, v13, v14

    add-int v9, v9, v23

    .line 2333
    add-int/lit8 v11, v11, -0x1

    goto/16 :goto_c

    .line 2340
    :cond_17
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    move/from16 v22, v0

    .line 2342
    goto :goto_f

    .line 2343
    :cond_18
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_19

    .line 2345
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2347
    :cond_19
    const/16 v23, 0x1

    move/from16 v0, v23

    if-ne v5, v0, :cond_1a

    .line 2348
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    const/16 v24, 0x1

    move/from16 v0, v24

    move-object/from16 v1, v23

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    goto :goto_f

    .line 2350
    :cond_1a
    add-int/lit8 v22, v22, 0x1

    goto :goto_f

    .line 2359
    .end local v10    # "j":I
    .end local v13    # "nx":I
    .end local v14    # "ny":I
    :cond_1b
    const/16 v23, 0x0

    goto/16 :goto_d

    .line 2367
    :cond_1c
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v23, v0

    const/16 v24, 0x1

    shl-int v24, v24, v11

    add-int v23, v23, v24

    add-int/lit8 v23, v23, -0x1

    shr-int v13, v23, v11

    .line 2368
    .restart local v13    # "nx":I
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v23, v0

    const/16 v24, 0x1

    shl-int v24, v24, v11

    add-int v23, v23, v24

    add-int/lit8 v23, v23, -0x1

    shr-int v14, v23, v11

    .line 2369
    .restart local v14    # "ny":I
    shr-int v23, v8, v11

    mul-int v23, v23, v13

    add-int v23, v23, v9

    shr-int v24, v7, v11

    add-int v10, v23, v24

    .line 2370
    .restart local v10    # "j":I
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    move/from16 v23, v0

    if-nez v23, :cond_1d

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    move/from16 v23, v0

    if-nez v23, :cond_1d

    .line 2371
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move/from16 v0, v22

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2375
    :goto_10
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    move/from16 v23, v0

    if-eqz v23, :cond_1e

    .line 2386
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move/from16 v0, v22

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    .line 2387
    mul-int v23, v13, v14

    add-int v9, v9, v23

    .line 2366
    add-int/lit8 v11, v11, -0x1

    goto/16 :goto_e

    .line 2373
    :cond_1d
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->val:I

    move/from16 v22, v0

    .line 2375
    goto :goto_10

    .line 2376
    :cond_1e
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_1f

    .line 2378
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2380
    :cond_1f
    const/16 v23, 0x1

    move/from16 v0, v23

    if-ne v5, v0, :cond_20

    .line 2381
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

    move-object/from16 v23, v0

    aget-object v23, v23, v10

    const/16 v24, 0x1

    move/from16 v0, v24

    move-object/from16 v1, v23

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;->finished:Z

    goto :goto_10

    .line 2383
    :cond_20
    add-int/lit8 v22, v22, 0x1

    goto :goto_10

    .line 2397
    .end local v9    # "i":I
    .end local v10    # "j":I
    .end local v11    # "level":I
    .end local v13    # "nx":I
    .end local v14    # "ny":I
    .end local v22    # "ttVal":I
    :cond_21
    if-nez v5, :cond_22

    .line 2398
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    const/16 v25, 0x1

    aput v25, v23, v24

    .line 2432
    :goto_11
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_2a

    .line 2434
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2400
    :cond_22
    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_23

    .line 2402
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2404
    :cond_23
    if-nez v5, :cond_24

    .line 2405
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    const/16 v25, 0x2

    aput v25, v23, v24

    goto :goto_11

    .line 2407
    :cond_24
    const/16 v23, 0x2

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_25

    .line 2409
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2411
    :cond_25
    const/16 v23, 0x3

    move/from16 v0, v23

    if-ge v5, v0, :cond_26

    .line 2412
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    add-int/lit8 v25, v5, 0x3

    aput v25, v23, v24

    goto :goto_11

    .line 2414
    :cond_26
    const/16 v23, 0x5

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_27

    .line 2416
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2418
    :cond_27
    const/16 v23, 0x1f

    move/from16 v0, v23

    if-ge v5, v0, :cond_28

    .line 2419
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    add-int/lit8 v25, v5, 0x6

    aput v25, v23, v24

    goto/16 :goto_11

    .line 2421
    :cond_28
    const/16 v23, 0x7

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v5

    const v23, 0x7fffffff

    move/from16 v0, v23

    if-ne v5, v0, :cond_29

    .line 2423
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2425
    :cond_29
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    add-int/lit8 v25, v5, 0x25

    aput v25, v23, v24

    goto/16 :goto_11

    .line 2436
    :cond_2a
    if-nez v5, :cond_2c

    .line 2442
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x4

    if-eqz v23, :cond_2e

    .line 2443
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget v23, v23, v24

    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLenSize:[I

    move-object/from16 v24, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v25, v0

    aget v24, v24, v25

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_2b

    .line 2445
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget v23, v23, v24

    move/from16 v0, v23

    new-array v0, v0, [I

    move-object/from16 v19, v0

    .line 2446
    .local v19, "temp":[I
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget-object v23, v23, v24

    const/16 v24, 0x0

    const/16 v25, 0x0

    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLenSize:[I

    move-object/from16 v26, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v27, v0

    aget v26, v26, v27

    move-object/from16 v0, v23

    move/from16 v1, v24

    move-object/from16 v2, v19

    move/from16 v3, v25

    move/from16 v4, v26

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2447
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aput-object v19, v23, v24

    .line 2448
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iput-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLenSize:[I

    .line 2452
    .end local v19    # "temp":[I
    :cond_2b
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_12
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget v23, v23, v24

    move/from16 v0, v23

    if-ge v9, v0, :cond_f

    .line 2453
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget-object v23, v23, v24

    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->lBlock:I

    move/from16 v24, v0

    move-object/from16 v0, p0

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v24

    aput v24, v23, v9

    const v23, 0x7fffffff

    move/from16 v0, v24

    move/from16 v1, v23

    if-ne v0, v1, :cond_2d

    .line 2455
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2439
    .end local v9    # "i":I
    :cond_2c
    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->lBlock:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    iput v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->lBlock:I

    goto/16 :goto_11

    .line 2452
    .restart local v9    # "i":I
    :cond_2d
    add-int/lit8 v9, v9, 0x1

    goto :goto_12

    .line 2461
    .end local v9    # "i":I
    :cond_2e
    iget v12, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->lBlock:I

    .local v12, "n":I
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget v23, v23, v24

    shr-int/lit8 v9, v23, 0x1

    .restart local v9    # "i":I
    :goto_13
    if-nez v9, :cond_2f

    .line 2462
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget-object v23, v23, v24

    const/16 v24, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/cerience/reader/pdf/JPXStream;->readBits(I)I

    move-result v25

    aput v25, v23, v24

    const v23, 0x7fffffff

    move/from16 v0, v25

    move/from16 v1, v23

    if-ne v0, v1, :cond_f

    .line 2464
    const/16 v23, 0x0

    goto/16 :goto_0

    .line 2461
    :cond_2f
    add-int/lit8 v12, v12, 0x1

    shr-int/lit8 v9, v9, 0x1

    goto :goto_13

    .line 2314
    .end local v6    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v7    # "cbX":I
    .end local v8    # "cbY":I
    .end local v9    # "i":I
    .end local v12    # "n":I
    .end local v18    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_30
    const/16 v23, 0x3

    goto/16 :goto_9

    .line 2478
    :cond_31
    iget-object v0, v15, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    move-object/from16 v23, v0

    aget-object v18, v23, v17

    .line 2479
    .restart local v18    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    const/4 v8, 0x0

    .restart local v8    # "cbY":I
    :goto_14
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v8, v0, :cond_32

    .line 2477
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_3

    .line 2480
    :cond_32
    const/4 v7, 0x0

    .restart local v7    # "cbX":I
    :goto_15
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v7, v0, :cond_33

    .line 2479
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    .line 2481
    :cond_33
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    move-object/from16 v23, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    move/from16 v24, v0

    mul-int v24, v24, v8

    add-int v24, v24, v7

    aget-object v6, v23, v24

    .line 2482
    .restart local v6    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    iget v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->included:I

    move/from16 v23, v0

    if-eqz v23, :cond_34

    .line 2484
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataOffset:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/pdf/BufStream;->getPos()I

    move-result v25

    aput v25, v23, v24

    .line 2485
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockStyle:I

    move/from16 v23, v0

    and-int/lit8 v23, v23, 0x4

    if-eqz v23, :cond_36

    .line 2486
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_16
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->nCodingPasses:[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget v23, v23, v24

    move/from16 v0, v23

    if-lt v9, v0, :cond_35

    .line 2494
    .end local v9    # "i":I
    :goto_17
    const/16 v23, 0x1

    move/from16 v0, v23

    iput-boolean v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->seen:Z

    .line 2480
    :cond_34
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    .line 2487
    .restart local v9    # "i":I
    :cond_35
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget-object v23, v23, v24

    aget v23, v23, v9

    sub-int p2, p2, v23

    .line 2488
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v23, v0

    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v24, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v25, v0

    aget-object v24, v24, v25

    aget v24, v24, v9

    invoke-virtual/range {v23 .. v24}, Lcom/cerience/reader/pdf/BufStream;->skipChars(I)V

    .line 2486
    add-int/lit8 v9, v9, 0x1

    goto :goto_16

    .line 2491
    .end local v9    # "i":I
    :cond_36
    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v24, v0

    aget-object v23, v23, v24

    const/16 v24, 0x0

    aget v23, v23, v24

    sub-int p2, p2, v23

    .line 2492
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    move-object/from16 v23, v0

    iget-object v0, v6, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataLen:[[I

    move-object/from16 v24, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v25, v0

    aget-object v24, v24, v25

    const/16 v25, 0x0

    aget v24, v24, v25

    invoke-virtual/range {v23 .. v24}, Lcom/cerience/reader/pdf/BufStream;->skipChars(I)V

    goto :goto_17

    .line 2477
    .end local v6    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v7    # "cbX":I
    .end local v8    # "cbY":I
    .end local v18    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_37
    const/16 v23, 0x3

    goto/16 :goto_4

    .line 2502
    :pswitch_0
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2503
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    .line 2504
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2505
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    .line 2506
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2507
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    goto/16 :goto_5

    .line 2513
    :pswitch_1
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2514
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    .line 2515
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2516
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    .line 2517
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2518
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    goto/16 :goto_5

    .line 2525
    :pswitch_2
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2526
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    .line 2527
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2528
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    .line 2529
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2530
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    goto/16 :goto_5

    .line 2537
    :pswitch_3
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2538
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    .line 2539
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2540
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    .line 2541
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2542
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    goto/16 :goto_5

    .line 2549
    :pswitch_4
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2550
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->layer:I

    .line 2551
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->maxNDecompLevels:I

    move/from16 v24, v0

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2552
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->res:I

    .line 2553
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move/from16 v23, v0

    add-int/lit8 v23, v23, 0x1

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_6

    .line 2554
    const/16 v23, 0x0

    move/from16 v0, v23

    move-object/from16 v1, v20

    iput v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->comp:I

    goto/16 :goto_5

    .line 2500
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method readUByte()I
    .locals 2

    .prologue
    .line 3422
    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 3423
    const v0, 0x7fffffff

    .line 3425
    .end local v0    # "c0":I
    :cond_0
    return v0
.end method

.method readULong()I
    .locals 6

    .prologue
    const/4 v5, -0x1

    .line 3453
    iget-object v4, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    if-eq v0, v5, :cond_0

    .line 3454
    iget-object v4, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v1

    .local v1, "c1":I
    if-eq v1, v5, :cond_0

    .line 3455
    iget-object v4, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v2

    .local v2, "c2":I
    if-eq v2, v5, :cond_0

    .line 3456
    iget-object v4, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v3

    .local v3, "c3":I
    if-ne v3, v5, :cond_1

    .line 3457
    .end local v1    # "c1":I
    .end local v2    # "c2":I
    .end local v3    # "c3":I
    :cond_0
    const v4, 0x7fffffff

    .line 3459
    :goto_0
    return v4

    .restart local v1    # "c1":I
    .restart local v2    # "c2":I
    .restart local v3    # "c3":I
    :cond_1
    shl-int/lit8 v4, v0, 0x18

    shl-int/lit8 v5, v1, 0x10

    or-int/2addr v4, v5

    shl-int/lit8 v5, v2, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v3

    goto :goto_0
.end method

.method readUWord()I
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 3443
    iget-object v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    if-eq v0, v3, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    move-result v1

    .local v1, "c1":I
    if-ne v1, v3, :cond_1

    .line 3444
    .end local v1    # "c1":I
    :cond_0
    const v2, 0x7fffffff

    .line 3446
    :goto_0
    return v2

    .restart local v1    # "c1":I
    :cond_1
    shl-int/lit8 v2, v0, 0x8

    or-int/2addr v2, v1

    const v3, 0xffff

    and-int/2addr v2, v3

    goto :goto_0
.end method

.method reallocIntArray([II)[I
    .locals 3
    .param p1, "array1"    # [I
    .param p2, "newSize"    # I

    .prologue
    const/4 v2, 0x0

    .line 3551
    if-eqz p1, :cond_0

    array-length v1, p1

    if-le p2, v1, :cond_2

    .line 3552
    :cond_0
    new-array v0, p2, [I

    .line 3553
    .local v0, "array2":[I
    if-eqz p1, :cond_1

    .line 3554
    array-length v1, p1

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3556
    :cond_1
    move-object p1, v0

    .line 3558
    .end local v0    # "array2":[I
    :cond_2
    return-object p1
.end method

.method reallocResLevelArray([Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;I)[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    .locals 4
    .param p1, "array1"    # [Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    .param p2, "newSize"    # I

    .prologue
    const/4 v3, 0x0

    .line 3562
    if-nez p1, :cond_2

    move v2, v3

    .line 3563
    .local v2, "oldSize":I
    :goto_0
    if-le p2, v2, :cond_1

    .line 3564
    new-array v0, p2, [Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    .line 3565
    .local v0, "array2":[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    if-eqz p1, :cond_0

    .line 3566
    invoke-static {p1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3568
    :cond_0
    move v1, v2

    .local v1, "i":I
    :goto_1
    if-lt v1, p2, :cond_3

    .line 3571
    move-object p1, v0

    .line 3573
    .end local v0    # "array2":[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    .end local v1    # "i":I
    :cond_1
    return-object p1

    .line 3562
    .end local v2    # "oldSize":I
    :cond_2
    array-length v2, p1

    goto :goto_0

    .line 3569
    .restart local v0    # "array2":[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    .restart local v1    # "i":I
    .restart local v2    # "oldSize":I
    :cond_3
    new-instance v3, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;-><init>()V

    aput-object v3, v0, v1

    .line 3568
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method reset(IZLcom/cerience/reader/render/PDFObserver;)I
    .locals 2
    .param p1, "downsampleFactorA"    # I
    .param p2, "bIndexedA"    # Z
    .param p3, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v1, 0x0

    .line 547
    iput p1, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    .line 548
    iput-boolean p2, p0, Lcom/cerience/reader/pdf/JPXStream;->bIndexed:Z

    .line 549
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/BufStream;->reset()V

    .line 550
    invoke-virtual {p0, p3}, Lcom/cerience/reader/pdf/JPXStream;->readBoxes(Lcom/cerience/reader/render/PDFObserver;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 551
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->yOffset:I

    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    .line 556
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->xOffset:I

    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->curX:I

    .line 557
    iput v1, p0, Lcom/cerience/reader/pdf/JPXStream;->curComp:I

    .line 558
    iput v1, p0, Lcom/cerience/reader/pdf/JPXStream;->readBufLen:I

    .line 559
    iget v0, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    return v0

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->ySize:I

    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->curY:I

    goto :goto_0
.end method

.method public reset()V
    .locals 3

    .prologue
    .line 541
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/cerience/reader/pdf/JPXStream;->reset(IZLcom/cerience/reader/render/PDFObserver;)I

    .line 542
    return-void
.end method

.method setDsFactor(I)V
    .locals 4
    .param p1, "nDecompLevelsA"    # I

    .prologue
    .line 566
    iget v0, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    .line 567
    .local v0, "factor":I
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bIndexed:Z

    if-nez v2, :cond_0

    .line 568
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JPXStream;->calcMinScaleFactor()I

    move-result v0

    .line 570
    :cond_0
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/JPXStream;->setMinScaleFactor(I)V

    .line 571
    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    if-le v0, v2, :cond_1

    .line 572
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    .line 575
    :cond_1
    const/4 v1, 0x1

    .line 576
    .local v1, "factor2":I
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    .line 577
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    if-ge v1, v2, :cond_2

    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    if-lt v2, p1, :cond_3

    .line 581
    :cond_2
    iput v1, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    .line 583
    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->width:I

    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    div-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsWidth:I

    .line 584
    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->height:I

    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->dsFactor:I

    div-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsHeight:I

    .line 585
    return-void

    .line 578
    :cond_3
    iget v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    .line 579
    shl-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method setMinScaleFactor(I)V
    .locals 0
    .param p1, "scaleFactor"    # I

    .prologue
    .line 626
    iput p1, p0, Lcom/cerience/reader/pdf/JPXStream;->dsMinScaleFactor:I

    .line 627
    return-void
.end method

.method skipEPH()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 3531
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    .line 3532
    .local v1, "k":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    add-int/lit8 v4, v1, 0x2

    if-lt v3, v4, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/BufStream;->lookChar(I)I

    move-result v3

    const/16 v4, 0xff

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/BufStream;->lookChar(I)I

    move-result v3

    const/16 v4, 0x92

    if-ne v3, v4, :cond_0

    .line 3533
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    add-int/lit8 v3, v1, 0x2

    if-lt v0, v3, :cond_2

    .line 3536
    iget v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    add-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 3537
    iput v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    .line 3538
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    .line 3540
    .end local v0    # "i":I
    :cond_0
    return-void

    .end local v1    # "k":I
    :cond_1
    move v1, v2

    .line 3531
    goto :goto_0

    .line 3534
    .restart local v0    # "i":I
    .restart local v1    # "k":I
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 3533
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method skipSOP()V
    .locals 5

    .prologue
    const/4 v4, 0x6

    const/4 v3, 0x0

    .line 3516
    iget v1, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    if-lt v1, v4, :cond_0

    .line 3517
    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v1, v3}, Lcom/cerience/reader/pdf/BufStream;->lookChar(I)I

    move-result v1

    const/16 v2, 0xff

    if-ne v1, v2, :cond_0

    .line 3518
    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/BufStream;->lookChar(I)I

    move-result v1

    const/16 v2, 0x91

    if-ne v1, v2, :cond_0

    .line 3519
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v4, :cond_1

    .line 3522
    iget v1, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    add-int/lit8 v1, v1, -0x6

    iput v1, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 3523
    iput v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    .line 3524
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    .line 3526
    .end local v0    # "i":I
    :cond_0
    return-void

    .line 3520
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/BufStream;->getChar()I

    .line 3519
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method startBitBuf(I)V
    .locals 1
    .param p1, "byteCountA"    # I

    .prologue
    const/4 v0, 0x0

    .line 3483
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufLen:I

    .line 3484
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bitBufSkip:Z

    .line 3485
    iput p1, p0, Lcom/cerience/reader/pdf/JPXStream;->byteCount:I

    .line 3486
    return-void
.end method

.method transformTile(Lcom/cerience/reader/pdf/JPXStream$JPXTile;Lcom/cerience/reader/render/PDFObserver;)Z
    .locals 14
    .param p1, "tile"    # Lcom/cerience/reader/pdf/JPXStream$JPXTile;
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1674
    iget-boolean v0, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->init:Z

    if-nez v0, :cond_0

    .line 1676
    const/4 v0, 0x0

    .line 1722
    :goto_0
    return v0

    .line 1678
    :cond_0
    const/4 v8, 0x0

    .local v8, "comp":I
    :goto_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->img:Lcom/cerience/reader/pdf/JPXStream$JPXImage;

    iget v0, v0, Lcom/cerience/reader/pdf/JPXStream$JPXImage;->nComps:I

    if-lt v8, v0, :cond_1

    .line 1714
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JPXStream;->inverseMultiCompAndDC(Lcom/cerience/reader/pdf/JPXStream$JPXTile;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1715
    const/4 v0, 0x0

    goto :goto_0

    .line 1679
    :cond_1
    iget-object v0, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->tileComps:[Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;

    aget-object v1, v0, v8

    .line 1681
    .local v1, "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    iget v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsW:I

    iget v12, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->dsH:I

    mul-int/2addr v0, v12

    new-array v0, v0, [I

    iput-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    .line 1683
    const/4 v2, 0x0

    .local v2, "r":I
    :goto_2
    iget v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->nDecompLevels:I

    iget v12, p0, Lcom/cerience/reader/pdf/JPXStream;->dsLevelsToSkip:I

    sub-int/2addr v0, v12

    if-le v2, v0, :cond_2

    .line 1709
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/JPXStream;->inverseTransform(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;)V

    .line 1710
    if-eqz p2, :cond_a

    invoke-interface/range {p2 .. p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1711
    const/4 v0, 0x0

    goto :goto_0

    .line 1684
    :cond_2
    iget-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->resLevels:[Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;

    aget-object v10, v0, v2

    .line 1685
    .local v10, "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    iget-object v0, v10, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

    const/4 v12, 0x0

    aget-object v9, v0, v12

    .line 1686
    .local v9, "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    const/4 v5, 0x0

    .local v5, "lay":I
    :goto_3
    iget v0, p1, Lcom/cerience/reader/pdf/JPXStream$JPXTile;->nLayers:I

    if-lt v5, v0, :cond_3

    .line 1683
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1687
    :cond_3
    const/4 v3, 0x0

    .local v3, "sb":I
    :goto_4
    if-nez v2, :cond_9

    const/4 v0, 0x1

    :goto_5
    if-lt v3, v0, :cond_4

    .line 1686
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 1688
    :cond_4
    iget-object v0, v9, Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;->subbands:[Lcom/cerience/reader/pdf/JPXStream$JPXSubband;

    aget-object v11, v0, v3

    .line 1689
    .local v11, "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    const/4 v7, 0x0

    .local v7, "cbY":I
    :goto_6
    iget v0, v11, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nYCBs:I

    if-lt v7, v0, :cond_5

    .line 1687
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 1690
    :cond_5
    const/4 v6, 0x0

    .local v6, "cbX":I
    :goto_7
    iget v0, v11, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    if-lt v6, v0, :cond_6

    .line 1689
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 1691
    :cond_6
    iget-object v0, v11, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

    iget v12, v11, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;->nXCBs:I

    mul-int/2addr v12, v7

    add-int/2addr v12, v6

    aget-object v4, v0, v12

    .line 1692
    .local v4, "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    if-nez v5, :cond_7

    .line 1693
    const/4 v0, 0x1

    iget v12, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockW:I

    iget v13, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->codeBlockH:I

    add-int/2addr v12, v13

    shl-int/2addr v0, v12

    new-array v0, v0, [C

    iput-object v0, v4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->touched:[C

    .line 1694
    iget-object v0, v1, Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;->data:[I

    iput-object v0, v4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->coeffs:[I

    .line 1696
    :cond_7
    iget-object v0, v4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataOffset:[I

    aget v0, v0, v5

    if-eqz v0, :cond_8

    .line 1698
    iget-object v0, p0, Lcom/cerience/reader/pdf/JPXStream;->bufStr:Lcom/cerience/reader/pdf/BufStream;

    iget-object v12, v4, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;->dataOffset:[I

    aget v12, v12, v5

    invoke-virtual {v0, v12}, Lcom/cerience/reader/pdf/BufStream;->setPos(I)V

    move-object v0, p0

    .line 1699
    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/JPXStream;->readCodeBlockData(Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;IILcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1700
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 1690
    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 1687
    .end local v4    # "cb":Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
    .end local v6    # "cbX":I
    .end local v7    # "cbY":I
    .end local v11    # "subband":Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
    :cond_9
    const/4 v0, 0x3

    goto :goto_5

    .line 1678
    .end local v3    # "sb":I
    .end local v5    # "lay":I
    .end local v9    # "precinct":Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;
    .end local v10    # "resLevel":Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 1717
    .end local v1    # "tileComp":Lcom/cerience/reader/pdf/JPXStream$JPXTileComp;
    .end local v2    # "r":I
    :cond_b
    if-eqz p2, :cond_c

    invoke-interface/range {p2 .. p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1718
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 1722
    :cond_c
    const/4 v0, 0x1

    goto/16 :goto_0
.end method
