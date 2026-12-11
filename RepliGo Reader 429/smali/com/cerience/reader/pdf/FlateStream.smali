.class public Lcom/cerience/reader/pdf/FlateStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "FlateStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/FlateStream$Decode;,
        Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;
    }
.end annotation


# static fields
.field private static final codeLenCodeMap:[I

.field private static final distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

.field private static final fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

.field private static final fixedDistCodeTabCodes:[[I

.field private static final fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

.field private static final fixedLitCodeTabCodes:[[I

.field private static final lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

.field private static final maxCodeLenCodes:I = 0x13

.field private static final maxDistCodes:I = 0x1e

.field private static final maxLitCodes:I = 0x120

.field private static final windowMask:I = 0x7fff

.field private static final windowSize:I = 0x8000


# instance fields
.field private blockLen:I

.field private buf:[B

.field private codeBuf:I

.field private codeLengths:[I

.field private codeSize:I

.field private compressedBlock:Z

.field private distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

.field private endOfBlock:Z

.field private eof:Z

.field private index:I

.field private litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

.field pred:Lcom/cerience/reader/pdf/StreamPredictor;

.field private remain:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x4

    const/4 v7, 0x5

    const/4 v6, 0x0

    const/4 v5, 0x2

    .line 77
    const/16 v0, 0x13

    new-array v0, v0, [I

    .line 78
    const/16 v1, 0x10

    aput v1, v0, v6

    const/16 v1, 0x11

    aput v1, v0, v9

    const/16 v1, 0x12

    aput v1, v0, v5

    const/16 v1, 0x8

    aput v1, v0, v8

    const/4 v1, 0x7

    aput v1, v0, v7

    const/4 v1, 0x6

    const/16 v2, 0x9

    aput v2, v0, v1

    const/4 v1, 0x7

    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0x9

    aput v7, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0xb

    aput v8, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0xc

    aput v2, v0, v1

    const/16 v1, 0xd

    const/4 v2, 0x3

    aput v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0xd

    aput v2, v0, v1

    const/16 v1, 0xf

    aput v5, v0, v1

    const/16 v1, 0x10

    const/16 v2, 0xe

    aput v2, v0, v1

    const/16 v1, 0x11

    aput v9, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0xf

    aput v2, v0, v1

    .line 77
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->codeLenCodeMap:[I

    .line 81
    const/16 v0, 0x1f

    new-array v0, v0, [Lcom/cerience/reader/pdf/FlateStream$Decode;

    .line 82
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v2, 0x3

    invoke-direct {v1, v6, v2}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v6

    .line 83
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v1, v6, v8}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v9

    .line 84
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v1, v6, v7}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v5

    const/4 v1, 0x3

    .line 85
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x6

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    .line 86
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v2, 0x7

    invoke-direct {v1, v6, v2}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v8

    .line 87
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v2, 0x8

    invoke-direct {v1, v6, v2}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v7

    const/4 v1, 0x6

    .line 88
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x9

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 89
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xa

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 90
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xb

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 91
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xd

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 92
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xf

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 93
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x11

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 94
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x13

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 95
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x17

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 96
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x1b

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 97
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x1f

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 98
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x23

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 99
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x2b

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 100
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x33

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 101
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x3b

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 102
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x43

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 103
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x53

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 104
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x63

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 105
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x73

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 106
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x83

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 107
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xa3

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 108
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xc3

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 109
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xe3

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 110
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x102

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 111
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x102

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 112
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x102

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    .line 81
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    .line 115
    const/16 v0, 0x1e

    new-array v0, v0, [Lcom/cerience/reader/pdf/FlateStream$Decode;

    .line 116
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v1, v6, v9}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v6

    .line 117
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v1, v6, v5}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v9

    .line 118
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v2, 0x3

    invoke-direct {v1, v6, v2}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v5

    const/4 v1, 0x3

    .line 119
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v2, v6, v8}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    .line 120
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    invoke-direct {v1, v9, v7}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v8

    .line 121
    new-instance v1, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v2, 0x7

    invoke-direct {v1, v9, v2}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v1, v0, v7

    const/4 v1, 0x6

    .line 122
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x9

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 123
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xd

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 124
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x11

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 125
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x3

    const/16 v4, 0x19

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 126
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x21

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 127
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x31

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 128
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x41

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 129
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x61

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 130
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x6

    const/16 v4, 0x81

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 131
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x6

    const/16 v4, 0xc1

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 132
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x7

    const/16 v4, 0x101

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 133
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/4 v3, 0x7

    const/16 v4, 0x181

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 134
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x8

    const/16 v4, 0x201

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 135
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x8

    const/16 v4, 0x301

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 136
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x9

    const/16 v4, 0x401

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 137
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0x9

    const/16 v4, 0x601

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 138
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xa

    const/16 v4, 0x801

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 139
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xa

    const/16 v4, 0xc01

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 140
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xb

    const/16 v4, 0x1001

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 141
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xb

    const/16 v4, 0x1801

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 142
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xc

    const/16 v4, 0x2001

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 143
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xc

    const/16 v4, 0x3001

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 144
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xd

    const/16 v4, 0x4001

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 145
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$Decode;

    const/16 v3, 0xd

    const/16 v4, 0x6001

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/FlateStream$Decode;-><init>(II)V

    aput-object v2, v0, v1

    .line 115
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    .line 148
    const/16 v0, 0x200

    new-array v0, v0, [[I

    .line 149
    new-array v1, v5, [I

    fill-array-data v1, :array_0

    aput-object v1, v0, v6

    .line 150
    new-array v1, v5, [I

    fill-array-data v1, :array_1

    aput-object v1, v0, v9

    .line 151
    new-array v1, v5, [I

    fill-array-data v1, :array_2

    aput-object v1, v0, v5

    const/4 v1, 0x3

    .line 152
    new-array v2, v5, [I

    fill-array-data v2, :array_3

    aput-object v2, v0, v1

    .line 153
    new-array v1, v5, [I

    fill-array-data v1, :array_4

    aput-object v1, v0, v8

    .line 154
    new-array v1, v5, [I

    fill-array-data v1, :array_5

    aput-object v1, v0, v7

    const/4 v1, 0x6

    .line 155
    new-array v2, v5, [I

    fill-array-data v2, :array_6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 156
    new-array v2, v5, [I

    fill-array-data v2, :array_7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 157
    new-array v2, v5, [I

    fill-array-data v2, :array_8

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 158
    new-array v2, v5, [I

    fill-array-data v2, :array_9

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 159
    new-array v2, v5, [I

    fill-array-data v2, :array_a

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 160
    new-array v2, v5, [I

    fill-array-data v2, :array_b

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 161
    new-array v2, v5, [I

    const/16 v3, 0x8

    aput v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 162
    new-array v2, v5, [I

    fill-array-data v2, :array_c

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 163
    new-array v2, v5, [I

    fill-array-data v2, :array_d

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 164
    new-array v2, v5, [I

    fill-array-data v2, :array_e

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 165
    new-array v2, v5, [I

    fill-array-data v2, :array_f

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 166
    new-array v2, v5, [I

    fill-array-data v2, :array_10

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 167
    new-array v2, v5, [I

    fill-array-data v2, :array_11

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 168
    new-array v2, v5, [I

    fill-array-data v2, :array_12

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 169
    new-array v2, v5, [I

    fill-array-data v2, :array_13

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 170
    new-array v2, v5, [I

    fill-array-data v2, :array_14

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 171
    new-array v2, v5, [I

    fill-array-data v2, :array_15

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 172
    new-array v2, v5, [I

    fill-array-data v2, :array_16

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 173
    new-array v2, v5, [I

    fill-array-data v2, :array_17

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 174
    new-array v2, v5, [I

    fill-array-data v2, :array_18

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 175
    new-array v2, v5, [I

    fill-array-data v2, :array_19

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 176
    new-array v2, v5, [I

    fill-array-data v2, :array_1a

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 177
    new-array v2, v5, [I

    fill-array-data v2, :array_1b

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 178
    new-array v2, v5, [I

    fill-array-data v2, :array_1c

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 179
    new-array v2, v5, [I

    fill-array-data v2, :array_1d

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 180
    new-array v2, v5, [I

    fill-array-data v2, :array_1e

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 181
    new-array v2, v5, [I

    fill-array-data v2, :array_1f

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 182
    new-array v2, v5, [I

    fill-array-data v2, :array_20

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 183
    new-array v2, v5, [I

    fill-array-data v2, :array_21

    aput-object v2, v0, v1

    const/16 v1, 0x23

    .line 184
    new-array v2, v5, [I

    fill-array-data v2, :array_22

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 185
    new-array v2, v5, [I

    fill-array-data v2, :array_23

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 186
    new-array v2, v5, [I

    fill-array-data v2, :array_24

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 187
    new-array v2, v5, [I

    fill-array-data v2, :array_25

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 188
    new-array v2, v5, [I

    fill-array-data v2, :array_26

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 189
    new-array v2, v5, [I

    fill-array-data v2, :array_27

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 190
    new-array v2, v5, [I

    fill-array-data v2, :array_28

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 191
    new-array v2, v5, [I

    fill-array-data v2, :array_29

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 192
    new-array v2, v5, [I

    fill-array-data v2, :array_2a

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 193
    new-array v2, v5, [I

    fill-array-data v2, :array_2b

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 194
    new-array v2, v5, [I

    fill-array-data v2, :array_2c

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 195
    new-array v2, v5, [I

    fill-array-data v2, :array_2d

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 196
    new-array v2, v5, [I

    fill-array-data v2, :array_2e

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 197
    new-array v2, v5, [I

    fill-array-data v2, :array_2f

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 198
    new-array v2, v5, [I

    fill-array-data v2, :array_30

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 199
    new-array v2, v5, [I

    fill-array-data v2, :array_31

    aput-object v2, v0, v1

    const/16 v1, 0x33

    .line 200
    new-array v2, v5, [I

    fill-array-data v2, :array_32

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 201
    new-array v2, v5, [I

    fill-array-data v2, :array_33

    aput-object v2, v0, v1

    const/16 v1, 0x35

    .line 202
    new-array v2, v5, [I

    fill-array-data v2, :array_34

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 203
    new-array v2, v5, [I

    fill-array-data v2, :array_35

    aput-object v2, v0, v1

    const/16 v1, 0x37

    .line 204
    new-array v2, v5, [I

    fill-array-data v2, :array_36

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 205
    new-array v2, v5, [I

    fill-array-data v2, :array_37

    aput-object v2, v0, v1

    const/16 v1, 0x39

    .line 206
    new-array v2, v5, [I

    fill-array-data v2, :array_38

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 207
    new-array v2, v5, [I

    fill-array-data v2, :array_39

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    .line 208
    new-array v2, v5, [I

    fill-array-data v2, :array_3a

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 209
    new-array v2, v5, [I

    fill-array-data v2, :array_3b

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    .line 210
    new-array v2, v5, [I

    fill-array-data v2, :array_3c

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 211
    new-array v2, v5, [I

    fill-array-data v2, :array_3d

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    .line 212
    new-array v2, v5, [I

    fill-array-data v2, :array_3e

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 213
    new-array v2, v5, [I

    fill-array-data v2, :array_3f

    aput-object v2, v0, v1

    const/16 v1, 0x41

    .line 214
    new-array v2, v5, [I

    fill-array-data v2, :array_40

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 215
    new-array v2, v5, [I

    fill-array-data v2, :array_41

    aput-object v2, v0, v1

    const/16 v1, 0x43

    .line 216
    new-array v2, v5, [I

    fill-array-data v2, :array_42

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 217
    new-array v2, v5, [I

    fill-array-data v2, :array_43

    aput-object v2, v0, v1

    const/16 v1, 0x45

    .line 218
    new-array v2, v5, [I

    fill-array-data v2, :array_44

    aput-object v2, v0, v1

    const/16 v1, 0x46

    .line 219
    new-array v2, v5, [I

    fill-array-data v2, :array_45

    aput-object v2, v0, v1

    const/16 v1, 0x47

    .line 220
    new-array v2, v5, [I

    fill-array-data v2, :array_46

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 221
    new-array v2, v5, [I

    fill-array-data v2, :array_47

    aput-object v2, v0, v1

    const/16 v1, 0x49

    .line 222
    new-array v2, v5, [I

    fill-array-data v2, :array_48

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 223
    new-array v2, v5, [I

    fill-array-data v2, :array_49

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 224
    new-array v2, v5, [I

    fill-array-data v2, :array_4a

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 225
    new-array v2, v5, [I

    fill-array-data v2, :array_4b

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    .line 226
    new-array v2, v5, [I

    fill-array-data v2, :array_4c

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    .line 227
    new-array v2, v5, [I

    fill-array-data v2, :array_4d

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    .line 228
    new-array v2, v5, [I

    fill-array-data v2, :array_4e

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 229
    new-array v2, v5, [I

    fill-array-data v2, :array_4f

    aput-object v2, v0, v1

    const/16 v1, 0x51

    .line 230
    new-array v2, v5, [I

    fill-array-data v2, :array_50

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 231
    new-array v2, v5, [I

    fill-array-data v2, :array_51

    aput-object v2, v0, v1

    const/16 v1, 0x53

    .line 232
    new-array v2, v5, [I

    fill-array-data v2, :array_52

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 233
    new-array v2, v5, [I

    fill-array-data v2, :array_53

    aput-object v2, v0, v1

    const/16 v1, 0x55

    .line 234
    new-array v2, v5, [I

    fill-array-data v2, :array_54

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 235
    new-array v2, v5, [I

    fill-array-data v2, :array_55

    aput-object v2, v0, v1

    const/16 v1, 0x57

    .line 236
    new-array v2, v5, [I

    fill-array-data v2, :array_56

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 237
    new-array v2, v5, [I

    fill-array-data v2, :array_57

    aput-object v2, v0, v1

    const/16 v1, 0x59

    .line 238
    new-array v2, v5, [I

    fill-array-data v2, :array_58

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 239
    new-array v2, v5, [I

    fill-array-data v2, :array_59

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    .line 240
    new-array v2, v5, [I

    fill-array-data v2, :array_5a

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 241
    new-array v2, v5, [I

    fill-array-data v2, :array_5b

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    .line 242
    new-array v2, v5, [I

    fill-array-data v2, :array_5c

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    .line 243
    new-array v2, v5, [I

    fill-array-data v2, :array_5d

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    .line 244
    new-array v2, v5, [I

    fill-array-data v2, :array_5e

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 245
    new-array v2, v5, [I

    fill-array-data v2, :array_5f

    aput-object v2, v0, v1

    const/16 v1, 0x61

    .line 246
    new-array v2, v5, [I

    fill-array-data v2, :array_60

    aput-object v2, v0, v1

    const/16 v1, 0x62

    .line 247
    new-array v2, v5, [I

    fill-array-data v2, :array_61

    aput-object v2, v0, v1

    const/16 v1, 0x63

    .line 248
    new-array v2, v5, [I

    fill-array-data v2, :array_62

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 249
    new-array v2, v5, [I

    fill-array-data v2, :array_63

    aput-object v2, v0, v1

    const/16 v1, 0x65

    .line 250
    new-array v2, v5, [I

    fill-array-data v2, :array_64

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 251
    new-array v2, v5, [I

    fill-array-data v2, :array_65

    aput-object v2, v0, v1

    const/16 v1, 0x67

    .line 252
    new-array v2, v5, [I

    fill-array-data v2, :array_66

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 253
    new-array v2, v5, [I

    fill-array-data v2, :array_67

    aput-object v2, v0, v1

    const/16 v1, 0x69

    .line 254
    new-array v2, v5, [I

    fill-array-data v2, :array_68

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 255
    new-array v2, v5, [I

    fill-array-data v2, :array_69

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    .line 256
    new-array v2, v5, [I

    fill-array-data v2, :array_6a

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 257
    new-array v2, v5, [I

    fill-array-data v2, :array_6b

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    .line 258
    new-array v2, v5, [I

    fill-array-data v2, :array_6c

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 259
    new-array v2, v5, [I

    fill-array-data v2, :array_6d

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    .line 260
    new-array v2, v5, [I

    fill-array-data v2, :array_6e

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 261
    new-array v2, v5, [I

    fill-array-data v2, :array_6f

    aput-object v2, v0, v1

    const/16 v1, 0x71

    .line 262
    new-array v2, v5, [I

    fill-array-data v2, :array_70

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 263
    new-array v2, v5, [I

    fill-array-data v2, :array_71

    aput-object v2, v0, v1

    const/16 v1, 0x73

    .line 264
    new-array v2, v5, [I

    fill-array-data v2, :array_72

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 265
    new-array v2, v5, [I

    fill-array-data v2, :array_73

    aput-object v2, v0, v1

    const/16 v1, 0x75

    .line 266
    new-array v2, v5, [I

    fill-array-data v2, :array_74

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 267
    new-array v2, v5, [I

    fill-array-data v2, :array_75

    aput-object v2, v0, v1

    const/16 v1, 0x77

    .line 268
    new-array v2, v5, [I

    fill-array-data v2, :array_76

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 269
    new-array v2, v5, [I

    fill-array-data v2, :array_77

    aput-object v2, v0, v1

    const/16 v1, 0x79

    .line 270
    new-array v2, v5, [I

    fill-array-data v2, :array_78

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    .line 271
    new-array v2, v5, [I

    fill-array-data v2, :array_79

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    .line 272
    new-array v2, v5, [I

    fill-array-data v2, :array_7a

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 273
    new-array v2, v5, [I

    fill-array-data v2, :array_7b

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    .line 274
    new-array v2, v5, [I

    fill-array-data v2, :array_7c

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    .line 275
    new-array v2, v5, [I

    fill-array-data v2, :array_7d

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    .line 276
    new-array v2, v5, [I

    fill-array-data v2, :array_7e

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 277
    new-array v2, v5, [I

    fill-array-data v2, :array_7f

    aput-object v2, v0, v1

    const/16 v1, 0x81

    .line 278
    new-array v2, v5, [I

    fill-array-data v2, :array_80

    aput-object v2, v0, v1

    const/16 v1, 0x82

    .line 279
    new-array v2, v5, [I

    fill-array-data v2, :array_81

    aput-object v2, v0, v1

    const/16 v1, 0x83

    .line 280
    new-array v2, v5, [I

    fill-array-data v2, :array_82

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 281
    new-array v2, v5, [I

    fill-array-data v2, :array_83

    aput-object v2, v0, v1

    const/16 v1, 0x85

    .line 282
    new-array v2, v5, [I

    fill-array-data v2, :array_84

    aput-object v2, v0, v1

    const/16 v1, 0x86

    .line 283
    new-array v2, v5, [I

    fill-array-data v2, :array_85

    aput-object v2, v0, v1

    const/16 v1, 0x87

    .line 284
    new-array v2, v5, [I

    fill-array-data v2, :array_86

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 285
    new-array v2, v5, [I

    fill-array-data v2, :array_87

    aput-object v2, v0, v1

    const/16 v1, 0x89

    .line 286
    new-array v2, v5, [I

    fill-array-data v2, :array_88

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    .line 287
    new-array v2, v5, [I

    fill-array-data v2, :array_89

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    .line 288
    new-array v2, v5, [I

    fill-array-data v2, :array_8a

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 289
    new-array v2, v5, [I

    fill-array-data v2, :array_8b

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    .line 290
    new-array v2, v5, [I

    fill-array-data v2, :array_8c

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    .line 291
    new-array v2, v5, [I

    fill-array-data v2, :array_8d

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    .line 292
    new-array v2, v5, [I

    fill-array-data v2, :array_8e

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 293
    new-array v2, v5, [I

    fill-array-data v2, :array_8f

    aput-object v2, v0, v1

    const/16 v1, 0x91

    .line 294
    new-array v2, v5, [I

    fill-array-data v2, :array_90

    aput-object v2, v0, v1

    const/16 v1, 0x92

    .line 295
    new-array v2, v5, [I

    fill-array-data v2, :array_91

    aput-object v2, v0, v1

    const/16 v1, 0x93

    .line 296
    new-array v2, v5, [I

    fill-array-data v2, :array_92

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 297
    new-array v2, v5, [I

    fill-array-data v2, :array_93

    aput-object v2, v0, v1

    const/16 v1, 0x95

    .line 298
    new-array v2, v5, [I

    fill-array-data v2, :array_94

    aput-object v2, v0, v1

    const/16 v1, 0x96

    .line 299
    new-array v2, v5, [I

    fill-array-data v2, :array_95

    aput-object v2, v0, v1

    const/16 v1, 0x97

    .line 300
    new-array v2, v5, [I

    fill-array-data v2, :array_96

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 301
    new-array v2, v5, [I

    fill-array-data v2, :array_97

    aput-object v2, v0, v1

    const/16 v1, 0x99

    .line 302
    new-array v2, v5, [I

    fill-array-data v2, :array_98

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    .line 303
    new-array v2, v5, [I

    fill-array-data v2, :array_99

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    .line 304
    new-array v2, v5, [I

    fill-array-data v2, :array_9a

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 305
    new-array v2, v5, [I

    fill-array-data v2, :array_9b

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    .line 306
    new-array v2, v5, [I

    fill-array-data v2, :array_9c

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    .line 307
    new-array v2, v5, [I

    fill-array-data v2, :array_9d

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    .line 308
    new-array v2, v5, [I

    fill-array-data v2, :array_9e

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 309
    new-array v2, v5, [I

    fill-array-data v2, :array_9f

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    .line 310
    new-array v2, v5, [I

    fill-array-data v2, :array_a0

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    .line 311
    new-array v2, v5, [I

    fill-array-data v2, :array_a1

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    .line 312
    new-array v2, v5, [I

    fill-array-data v2, :array_a2

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 313
    new-array v2, v5, [I

    fill-array-data v2, :array_a3

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    .line 314
    new-array v2, v5, [I

    fill-array-data v2, :array_a4

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    .line 315
    new-array v2, v5, [I

    fill-array-data v2, :array_a5

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    .line 316
    new-array v2, v5, [I

    fill-array-data v2, :array_a6

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 317
    new-array v2, v5, [I

    fill-array-data v2, :array_a7

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    .line 318
    new-array v2, v5, [I

    fill-array-data v2, :array_a8

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    .line 319
    new-array v2, v5, [I

    fill-array-data v2, :array_a9

    aput-object v2, v0, v1

    const/16 v1, 0xab

    .line 320
    new-array v2, v5, [I

    fill-array-data v2, :array_aa

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 321
    new-array v2, v5, [I

    fill-array-data v2, :array_ab

    aput-object v2, v0, v1

    const/16 v1, 0xad

    .line 322
    new-array v2, v5, [I

    fill-array-data v2, :array_ac

    aput-object v2, v0, v1

    const/16 v1, 0xae

    .line 323
    new-array v2, v5, [I

    fill-array-data v2, :array_ad

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    .line 324
    new-array v2, v5, [I

    fill-array-data v2, :array_ae

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 325
    new-array v2, v5, [I

    fill-array-data v2, :array_af

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    .line 326
    new-array v2, v5, [I

    fill-array-data v2, :array_b0

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    .line 327
    new-array v2, v5, [I

    fill-array-data v2, :array_b1

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    .line 328
    new-array v2, v5, [I

    fill-array-data v2, :array_b2

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 329
    new-array v2, v5, [I

    fill-array-data v2, :array_b3

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    .line 330
    new-array v2, v5, [I

    fill-array-data v2, :array_b4

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    .line 331
    new-array v2, v5, [I

    fill-array-data v2, :array_b5

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    .line 332
    new-array v2, v5, [I

    fill-array-data v2, :array_b6

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 333
    new-array v2, v5, [I

    fill-array-data v2, :array_b7

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    .line 334
    new-array v2, v5, [I

    fill-array-data v2, :array_b8

    aput-object v2, v0, v1

    const/16 v1, 0xba

    .line 335
    new-array v2, v5, [I

    fill-array-data v2, :array_b9

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    .line 336
    new-array v2, v5, [I

    fill-array-data v2, :array_ba

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 337
    new-array v2, v5, [I

    fill-array-data v2, :array_bb

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    .line 338
    new-array v2, v5, [I

    fill-array-data v2, :array_bc

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    .line 339
    new-array v2, v5, [I

    fill-array-data v2, :array_bd

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    .line 340
    new-array v2, v5, [I

    fill-array-data v2, :array_be

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    .line 341
    new-array v2, v5, [I

    fill-array-data v2, :array_bf

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    .line 342
    new-array v2, v5, [I

    fill-array-data v2, :array_c0

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    .line 343
    new-array v2, v5, [I

    fill-array-data v2, :array_c1

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    .line 344
    new-array v2, v5, [I

    fill-array-data v2, :array_c2

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    .line 345
    new-array v2, v5, [I

    fill-array-data v2, :array_c3

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    .line 346
    new-array v2, v5, [I

    fill-array-data v2, :array_c4

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    .line 347
    new-array v2, v5, [I

    fill-array-data v2, :array_c5

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    .line 348
    new-array v2, v5, [I

    fill-array-data v2, :array_c6

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 349
    new-array v2, v5, [I

    fill-array-data v2, :array_c7

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    .line 350
    new-array v2, v5, [I

    fill-array-data v2, :array_c8

    aput-object v2, v0, v1

    const/16 v1, 0xca

    .line 351
    new-array v2, v5, [I

    fill-array-data v2, :array_c9

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    .line 352
    new-array v2, v5, [I

    fill-array-data v2, :array_ca

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    .line 353
    new-array v2, v5, [I

    fill-array-data v2, :array_cb

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    .line 354
    new-array v2, v5, [I

    fill-array-data v2, :array_cc

    aput-object v2, v0, v1

    const/16 v1, 0xce

    .line 355
    new-array v2, v5, [I

    fill-array-data v2, :array_cd

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    .line 356
    new-array v2, v5, [I

    fill-array-data v2, :array_ce

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    .line 357
    new-array v2, v5, [I

    fill-array-data v2, :array_cf

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    .line 358
    new-array v2, v5, [I

    fill-array-data v2, :array_d0

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    .line 359
    new-array v2, v5, [I

    fill-array-data v2, :array_d1

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    .line 360
    new-array v2, v5, [I

    fill-array-data v2, :array_d2

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    .line 361
    new-array v2, v5, [I

    fill-array-data v2, :array_d3

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    .line 362
    new-array v2, v5, [I

    fill-array-data v2, :array_d4

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    .line 363
    new-array v2, v5, [I

    fill-array-data v2, :array_d5

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    .line 364
    new-array v2, v5, [I

    fill-array-data v2, :array_d6

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    .line 365
    new-array v2, v5, [I

    fill-array-data v2, :array_d7

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    .line 366
    new-array v2, v5, [I

    fill-array-data v2, :array_d8

    aput-object v2, v0, v1

    const/16 v1, 0xda

    .line 367
    new-array v2, v5, [I

    fill-array-data v2, :array_d9

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    .line 368
    new-array v2, v5, [I

    fill-array-data v2, :array_da

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    .line 369
    new-array v2, v5, [I

    fill-array-data v2, :array_db

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    .line 370
    new-array v2, v5, [I

    fill-array-data v2, :array_dc

    aput-object v2, v0, v1

    const/16 v1, 0xde

    .line 371
    new-array v2, v5, [I

    fill-array-data v2, :array_dd

    aput-object v2, v0, v1

    const/16 v1, 0xdf

    .line 372
    new-array v2, v5, [I

    fill-array-data v2, :array_de

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    .line 373
    new-array v2, v5, [I

    fill-array-data v2, :array_df

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    .line 374
    new-array v2, v5, [I

    fill-array-data v2, :array_e0

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    .line 375
    new-array v2, v5, [I

    fill-array-data v2, :array_e1

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    .line 376
    new-array v2, v5, [I

    fill-array-data v2, :array_e2

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    .line 377
    new-array v2, v5, [I

    fill-array-data v2, :array_e3

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    .line 378
    new-array v2, v5, [I

    fill-array-data v2, :array_e4

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    .line 379
    new-array v2, v5, [I

    fill-array-data v2, :array_e5

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    .line 380
    new-array v2, v5, [I

    fill-array-data v2, :array_e6

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    .line 381
    new-array v2, v5, [I

    fill-array-data v2, :array_e7

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    .line 382
    new-array v2, v5, [I

    fill-array-data v2, :array_e8

    aput-object v2, v0, v1

    const/16 v1, 0xea

    .line 383
    new-array v2, v5, [I

    fill-array-data v2, :array_e9

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    .line 384
    new-array v2, v5, [I

    fill-array-data v2, :array_ea

    aput-object v2, v0, v1

    const/16 v1, 0xec

    .line 385
    new-array v2, v5, [I

    fill-array-data v2, :array_eb

    aput-object v2, v0, v1

    const/16 v1, 0xed

    .line 386
    new-array v2, v5, [I

    fill-array-data v2, :array_ec

    aput-object v2, v0, v1

    const/16 v1, 0xee

    .line 387
    new-array v2, v5, [I

    fill-array-data v2, :array_ed

    aput-object v2, v0, v1

    const/16 v1, 0xef

    .line 388
    new-array v2, v5, [I

    fill-array-data v2, :array_ee

    aput-object v2, v0, v1

    const/16 v1, 0xf0

    .line 389
    new-array v2, v5, [I

    fill-array-data v2, :array_ef

    aput-object v2, v0, v1

    const/16 v1, 0xf1

    .line 390
    new-array v2, v5, [I

    fill-array-data v2, :array_f0

    aput-object v2, v0, v1

    const/16 v1, 0xf2

    .line 391
    new-array v2, v5, [I

    fill-array-data v2, :array_f1

    aput-object v2, v0, v1

    const/16 v1, 0xf3

    .line 392
    new-array v2, v5, [I

    fill-array-data v2, :array_f2

    aput-object v2, v0, v1

    const/16 v1, 0xf4

    .line 393
    new-array v2, v5, [I

    fill-array-data v2, :array_f3

    aput-object v2, v0, v1

    const/16 v1, 0xf5

    .line 394
    new-array v2, v5, [I

    fill-array-data v2, :array_f4

    aput-object v2, v0, v1

    const/16 v1, 0xf6

    .line 395
    new-array v2, v5, [I

    fill-array-data v2, :array_f5

    aput-object v2, v0, v1

    const/16 v1, 0xf7

    .line 396
    new-array v2, v5, [I

    fill-array-data v2, :array_f6

    aput-object v2, v0, v1

    const/16 v1, 0xf8

    .line 397
    new-array v2, v5, [I

    fill-array-data v2, :array_f7

    aput-object v2, v0, v1

    const/16 v1, 0xf9

    .line 398
    new-array v2, v5, [I

    fill-array-data v2, :array_f8

    aput-object v2, v0, v1

    const/16 v1, 0xfa

    .line 399
    new-array v2, v5, [I

    fill-array-data v2, :array_f9

    aput-object v2, v0, v1

    const/16 v1, 0xfb

    .line 400
    new-array v2, v5, [I

    fill-array-data v2, :array_fa

    aput-object v2, v0, v1

    const/16 v1, 0xfc

    .line 401
    new-array v2, v5, [I

    fill-array-data v2, :array_fb

    aput-object v2, v0, v1

    const/16 v1, 0xfd

    .line 402
    new-array v2, v5, [I

    fill-array-data v2, :array_fc

    aput-object v2, v0, v1

    const/16 v1, 0xfe

    .line 403
    new-array v2, v5, [I

    fill-array-data v2, :array_fd

    aput-object v2, v0, v1

    const/16 v1, 0xff

    .line 404
    new-array v2, v5, [I

    fill-array-data v2, :array_fe

    aput-object v2, v0, v1

    const/16 v1, 0x100

    .line 405
    new-array v2, v5, [I

    fill-array-data v2, :array_ff

    aput-object v2, v0, v1

    const/16 v1, 0x101

    .line 406
    new-array v2, v5, [I

    fill-array-data v2, :array_100

    aput-object v2, v0, v1

    const/16 v1, 0x102

    .line 407
    new-array v2, v5, [I

    fill-array-data v2, :array_101

    aput-object v2, v0, v1

    const/16 v1, 0x103

    .line 408
    new-array v2, v5, [I

    fill-array-data v2, :array_102

    aput-object v2, v0, v1

    const/16 v1, 0x104

    .line 409
    new-array v2, v5, [I

    fill-array-data v2, :array_103

    aput-object v2, v0, v1

    const/16 v1, 0x105

    .line 410
    new-array v2, v5, [I

    fill-array-data v2, :array_104

    aput-object v2, v0, v1

    const/16 v1, 0x106

    .line 411
    new-array v2, v5, [I

    fill-array-data v2, :array_105

    aput-object v2, v0, v1

    const/16 v1, 0x107

    .line 412
    new-array v2, v5, [I

    fill-array-data v2, :array_106

    aput-object v2, v0, v1

    const/16 v1, 0x108

    .line 413
    new-array v2, v5, [I

    fill-array-data v2, :array_107

    aput-object v2, v0, v1

    const/16 v1, 0x109

    .line 414
    new-array v2, v5, [I

    fill-array-data v2, :array_108

    aput-object v2, v0, v1

    const/16 v1, 0x10a

    .line 415
    new-array v2, v5, [I

    fill-array-data v2, :array_109

    aput-object v2, v0, v1

    const/16 v1, 0x10b

    .line 416
    new-array v2, v5, [I

    fill-array-data v2, :array_10a

    aput-object v2, v0, v1

    const/16 v1, 0x10c

    .line 417
    new-array v2, v5, [I

    const/16 v3, 0x8

    aput v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x10d

    .line 418
    new-array v2, v5, [I

    fill-array-data v2, :array_10b

    aput-object v2, v0, v1

    const/16 v1, 0x10e

    .line 419
    new-array v2, v5, [I

    fill-array-data v2, :array_10c

    aput-object v2, v0, v1

    const/16 v1, 0x10f

    .line 420
    new-array v2, v5, [I

    fill-array-data v2, :array_10d

    aput-object v2, v0, v1

    const/16 v1, 0x110

    .line 421
    new-array v2, v5, [I

    fill-array-data v2, :array_10e

    aput-object v2, v0, v1

    const/16 v1, 0x111

    .line 422
    new-array v2, v5, [I

    fill-array-data v2, :array_10f

    aput-object v2, v0, v1

    const/16 v1, 0x112

    .line 423
    new-array v2, v5, [I

    fill-array-data v2, :array_110

    aput-object v2, v0, v1

    const/16 v1, 0x113

    .line 424
    new-array v2, v5, [I

    fill-array-data v2, :array_111

    aput-object v2, v0, v1

    const/16 v1, 0x114

    .line 425
    new-array v2, v5, [I

    fill-array-data v2, :array_112

    aput-object v2, v0, v1

    const/16 v1, 0x115

    .line 426
    new-array v2, v5, [I

    fill-array-data v2, :array_113

    aput-object v2, v0, v1

    const/16 v1, 0x116

    .line 427
    new-array v2, v5, [I

    fill-array-data v2, :array_114

    aput-object v2, v0, v1

    const/16 v1, 0x117

    .line 428
    new-array v2, v5, [I

    fill-array-data v2, :array_115

    aput-object v2, v0, v1

    const/16 v1, 0x118

    .line 429
    new-array v2, v5, [I

    fill-array-data v2, :array_116

    aput-object v2, v0, v1

    const/16 v1, 0x119

    .line 430
    new-array v2, v5, [I

    fill-array-data v2, :array_117

    aput-object v2, v0, v1

    const/16 v1, 0x11a

    .line 431
    new-array v2, v5, [I

    fill-array-data v2, :array_118

    aput-object v2, v0, v1

    const/16 v1, 0x11b

    .line 432
    new-array v2, v5, [I

    fill-array-data v2, :array_119

    aput-object v2, v0, v1

    const/16 v1, 0x11c

    .line 433
    new-array v2, v5, [I

    fill-array-data v2, :array_11a

    aput-object v2, v0, v1

    const/16 v1, 0x11d

    .line 434
    new-array v2, v5, [I

    fill-array-data v2, :array_11b

    aput-object v2, v0, v1

    const/16 v1, 0x11e

    .line 435
    new-array v2, v5, [I

    fill-array-data v2, :array_11c

    aput-object v2, v0, v1

    const/16 v1, 0x11f

    .line 436
    new-array v2, v5, [I

    fill-array-data v2, :array_11d

    aput-object v2, v0, v1

    const/16 v1, 0x120

    .line 437
    new-array v2, v5, [I

    fill-array-data v2, :array_11e

    aput-object v2, v0, v1

    const/16 v1, 0x121

    .line 438
    new-array v2, v5, [I

    fill-array-data v2, :array_11f

    aput-object v2, v0, v1

    const/16 v1, 0x122

    .line 439
    new-array v2, v5, [I

    fill-array-data v2, :array_120

    aput-object v2, v0, v1

    const/16 v1, 0x123

    .line 440
    new-array v2, v5, [I

    fill-array-data v2, :array_121

    aput-object v2, v0, v1

    const/16 v1, 0x124

    .line 441
    new-array v2, v5, [I

    fill-array-data v2, :array_122

    aput-object v2, v0, v1

    const/16 v1, 0x125

    .line 442
    new-array v2, v5, [I

    fill-array-data v2, :array_123

    aput-object v2, v0, v1

    const/16 v1, 0x126

    .line 443
    new-array v2, v5, [I

    fill-array-data v2, :array_124

    aput-object v2, v0, v1

    const/16 v1, 0x127

    .line 444
    new-array v2, v5, [I

    fill-array-data v2, :array_125

    aput-object v2, v0, v1

    const/16 v1, 0x128

    .line 445
    new-array v2, v5, [I

    fill-array-data v2, :array_126

    aput-object v2, v0, v1

    const/16 v1, 0x129

    .line 446
    new-array v2, v5, [I

    fill-array-data v2, :array_127

    aput-object v2, v0, v1

    const/16 v1, 0x12a

    .line 447
    new-array v2, v5, [I

    fill-array-data v2, :array_128

    aput-object v2, v0, v1

    const/16 v1, 0x12b

    .line 448
    new-array v2, v5, [I

    fill-array-data v2, :array_129

    aput-object v2, v0, v1

    const/16 v1, 0x12c

    .line 449
    new-array v2, v5, [I

    fill-array-data v2, :array_12a

    aput-object v2, v0, v1

    const/16 v1, 0x12d

    .line 450
    new-array v2, v5, [I

    fill-array-data v2, :array_12b

    aput-object v2, v0, v1

    const/16 v1, 0x12e

    .line 451
    new-array v2, v5, [I

    fill-array-data v2, :array_12c

    aput-object v2, v0, v1

    const/16 v1, 0x12f

    .line 452
    new-array v2, v5, [I

    fill-array-data v2, :array_12d

    aput-object v2, v0, v1

    const/16 v1, 0x130

    .line 453
    new-array v2, v5, [I

    fill-array-data v2, :array_12e

    aput-object v2, v0, v1

    const/16 v1, 0x131

    .line 454
    new-array v2, v5, [I

    fill-array-data v2, :array_12f

    aput-object v2, v0, v1

    const/16 v1, 0x132

    .line 455
    new-array v2, v5, [I

    fill-array-data v2, :array_130

    aput-object v2, v0, v1

    const/16 v1, 0x133

    .line 456
    new-array v2, v5, [I

    fill-array-data v2, :array_131

    aput-object v2, v0, v1

    const/16 v1, 0x134

    .line 457
    new-array v2, v5, [I

    fill-array-data v2, :array_132

    aput-object v2, v0, v1

    const/16 v1, 0x135

    .line 458
    new-array v2, v5, [I

    fill-array-data v2, :array_133

    aput-object v2, v0, v1

    const/16 v1, 0x136

    .line 459
    new-array v2, v5, [I

    fill-array-data v2, :array_134

    aput-object v2, v0, v1

    const/16 v1, 0x137

    .line 460
    new-array v2, v5, [I

    fill-array-data v2, :array_135

    aput-object v2, v0, v1

    const/16 v1, 0x138

    .line 461
    new-array v2, v5, [I

    fill-array-data v2, :array_136

    aput-object v2, v0, v1

    const/16 v1, 0x139

    .line 462
    new-array v2, v5, [I

    fill-array-data v2, :array_137

    aput-object v2, v0, v1

    const/16 v1, 0x13a

    .line 463
    new-array v2, v5, [I

    fill-array-data v2, :array_138

    aput-object v2, v0, v1

    const/16 v1, 0x13b

    .line 464
    new-array v2, v5, [I

    fill-array-data v2, :array_139

    aput-object v2, v0, v1

    const/16 v1, 0x13c

    .line 465
    new-array v2, v5, [I

    fill-array-data v2, :array_13a

    aput-object v2, v0, v1

    const/16 v1, 0x13d

    .line 466
    new-array v2, v5, [I

    fill-array-data v2, :array_13b

    aput-object v2, v0, v1

    const/16 v1, 0x13e

    .line 467
    new-array v2, v5, [I

    fill-array-data v2, :array_13c

    aput-object v2, v0, v1

    const/16 v1, 0x13f

    .line 468
    new-array v2, v5, [I

    fill-array-data v2, :array_13d

    aput-object v2, v0, v1

    const/16 v1, 0x140

    .line 469
    new-array v2, v5, [I

    fill-array-data v2, :array_13e

    aput-object v2, v0, v1

    const/16 v1, 0x141

    .line 470
    new-array v2, v5, [I

    fill-array-data v2, :array_13f

    aput-object v2, v0, v1

    const/16 v1, 0x142

    .line 471
    new-array v2, v5, [I

    fill-array-data v2, :array_140

    aput-object v2, v0, v1

    const/16 v1, 0x143

    .line 472
    new-array v2, v5, [I

    fill-array-data v2, :array_141

    aput-object v2, v0, v1

    const/16 v1, 0x144

    .line 473
    new-array v2, v5, [I

    fill-array-data v2, :array_142

    aput-object v2, v0, v1

    const/16 v1, 0x145

    .line 474
    new-array v2, v5, [I

    fill-array-data v2, :array_143

    aput-object v2, v0, v1

    const/16 v1, 0x146

    .line 475
    new-array v2, v5, [I

    fill-array-data v2, :array_144

    aput-object v2, v0, v1

    const/16 v1, 0x147

    .line 476
    new-array v2, v5, [I

    fill-array-data v2, :array_145

    aput-object v2, v0, v1

    const/16 v1, 0x148

    .line 477
    new-array v2, v5, [I

    fill-array-data v2, :array_146

    aput-object v2, v0, v1

    const/16 v1, 0x149

    .line 478
    new-array v2, v5, [I

    fill-array-data v2, :array_147

    aput-object v2, v0, v1

    const/16 v1, 0x14a

    .line 479
    new-array v2, v5, [I

    fill-array-data v2, :array_148

    aput-object v2, v0, v1

    const/16 v1, 0x14b

    .line 480
    new-array v2, v5, [I

    fill-array-data v2, :array_149

    aput-object v2, v0, v1

    const/16 v1, 0x14c

    .line 481
    new-array v2, v5, [I

    fill-array-data v2, :array_14a

    aput-object v2, v0, v1

    const/16 v1, 0x14d

    .line 482
    new-array v2, v5, [I

    fill-array-data v2, :array_14b

    aput-object v2, v0, v1

    const/16 v1, 0x14e

    .line 483
    new-array v2, v5, [I

    fill-array-data v2, :array_14c

    aput-object v2, v0, v1

    const/16 v1, 0x14f

    .line 484
    new-array v2, v5, [I

    fill-array-data v2, :array_14d

    aput-object v2, v0, v1

    const/16 v1, 0x150

    .line 485
    new-array v2, v5, [I

    fill-array-data v2, :array_14e

    aput-object v2, v0, v1

    const/16 v1, 0x151

    .line 486
    new-array v2, v5, [I

    fill-array-data v2, :array_14f

    aput-object v2, v0, v1

    const/16 v1, 0x152

    .line 487
    new-array v2, v5, [I

    fill-array-data v2, :array_150

    aput-object v2, v0, v1

    const/16 v1, 0x153

    .line 488
    new-array v2, v5, [I

    fill-array-data v2, :array_151

    aput-object v2, v0, v1

    const/16 v1, 0x154

    .line 489
    new-array v2, v5, [I

    fill-array-data v2, :array_152

    aput-object v2, v0, v1

    const/16 v1, 0x155

    .line 490
    new-array v2, v5, [I

    fill-array-data v2, :array_153

    aput-object v2, v0, v1

    const/16 v1, 0x156

    .line 491
    new-array v2, v5, [I

    fill-array-data v2, :array_154

    aput-object v2, v0, v1

    const/16 v1, 0x157

    .line 492
    new-array v2, v5, [I

    fill-array-data v2, :array_155

    aput-object v2, v0, v1

    const/16 v1, 0x158

    .line 493
    new-array v2, v5, [I

    fill-array-data v2, :array_156

    aput-object v2, v0, v1

    const/16 v1, 0x159

    .line 494
    new-array v2, v5, [I

    fill-array-data v2, :array_157

    aput-object v2, v0, v1

    const/16 v1, 0x15a

    .line 495
    new-array v2, v5, [I

    fill-array-data v2, :array_158

    aput-object v2, v0, v1

    const/16 v1, 0x15b

    .line 496
    new-array v2, v5, [I

    fill-array-data v2, :array_159

    aput-object v2, v0, v1

    const/16 v1, 0x15c

    .line 497
    new-array v2, v5, [I

    fill-array-data v2, :array_15a

    aput-object v2, v0, v1

    const/16 v1, 0x15d

    .line 498
    new-array v2, v5, [I

    fill-array-data v2, :array_15b

    aput-object v2, v0, v1

    const/16 v1, 0x15e

    .line 499
    new-array v2, v5, [I

    fill-array-data v2, :array_15c

    aput-object v2, v0, v1

    const/16 v1, 0x15f

    .line 500
    new-array v2, v5, [I

    fill-array-data v2, :array_15d

    aput-object v2, v0, v1

    const/16 v1, 0x160

    .line 501
    new-array v2, v5, [I

    fill-array-data v2, :array_15e

    aput-object v2, v0, v1

    const/16 v1, 0x161

    .line 502
    new-array v2, v5, [I

    fill-array-data v2, :array_15f

    aput-object v2, v0, v1

    const/16 v1, 0x162

    .line 503
    new-array v2, v5, [I

    fill-array-data v2, :array_160

    aput-object v2, v0, v1

    const/16 v1, 0x163

    .line 504
    new-array v2, v5, [I

    fill-array-data v2, :array_161

    aput-object v2, v0, v1

    const/16 v1, 0x164

    .line 505
    new-array v2, v5, [I

    fill-array-data v2, :array_162

    aput-object v2, v0, v1

    const/16 v1, 0x165

    .line 506
    new-array v2, v5, [I

    fill-array-data v2, :array_163

    aput-object v2, v0, v1

    const/16 v1, 0x166

    .line 507
    new-array v2, v5, [I

    fill-array-data v2, :array_164

    aput-object v2, v0, v1

    const/16 v1, 0x167

    .line 508
    new-array v2, v5, [I

    fill-array-data v2, :array_165

    aput-object v2, v0, v1

    const/16 v1, 0x168

    .line 509
    new-array v2, v5, [I

    fill-array-data v2, :array_166

    aput-object v2, v0, v1

    const/16 v1, 0x169

    .line 510
    new-array v2, v5, [I

    fill-array-data v2, :array_167

    aput-object v2, v0, v1

    const/16 v1, 0x16a

    .line 511
    new-array v2, v5, [I

    fill-array-data v2, :array_168

    aput-object v2, v0, v1

    const/16 v1, 0x16b

    .line 512
    new-array v2, v5, [I

    fill-array-data v2, :array_169

    aput-object v2, v0, v1

    const/16 v1, 0x16c

    .line 513
    new-array v2, v5, [I

    fill-array-data v2, :array_16a

    aput-object v2, v0, v1

    const/16 v1, 0x16d

    .line 514
    new-array v2, v5, [I

    fill-array-data v2, :array_16b

    aput-object v2, v0, v1

    const/16 v1, 0x16e

    .line 515
    new-array v2, v5, [I

    fill-array-data v2, :array_16c

    aput-object v2, v0, v1

    const/16 v1, 0x16f

    .line 516
    new-array v2, v5, [I

    fill-array-data v2, :array_16d

    aput-object v2, v0, v1

    const/16 v1, 0x170

    .line 517
    new-array v2, v5, [I

    fill-array-data v2, :array_16e

    aput-object v2, v0, v1

    const/16 v1, 0x171

    .line 518
    new-array v2, v5, [I

    fill-array-data v2, :array_16f

    aput-object v2, v0, v1

    const/16 v1, 0x172

    .line 519
    new-array v2, v5, [I

    fill-array-data v2, :array_170

    aput-object v2, v0, v1

    const/16 v1, 0x173

    .line 520
    new-array v2, v5, [I

    fill-array-data v2, :array_171

    aput-object v2, v0, v1

    const/16 v1, 0x174

    .line 521
    new-array v2, v5, [I

    fill-array-data v2, :array_172

    aput-object v2, v0, v1

    const/16 v1, 0x175

    .line 522
    new-array v2, v5, [I

    fill-array-data v2, :array_173

    aput-object v2, v0, v1

    const/16 v1, 0x176

    .line 523
    new-array v2, v5, [I

    fill-array-data v2, :array_174

    aput-object v2, v0, v1

    const/16 v1, 0x177

    .line 524
    new-array v2, v5, [I

    fill-array-data v2, :array_175

    aput-object v2, v0, v1

    const/16 v1, 0x178

    .line 525
    new-array v2, v5, [I

    fill-array-data v2, :array_176

    aput-object v2, v0, v1

    const/16 v1, 0x179

    .line 526
    new-array v2, v5, [I

    fill-array-data v2, :array_177

    aput-object v2, v0, v1

    const/16 v1, 0x17a

    .line 527
    new-array v2, v5, [I

    fill-array-data v2, :array_178

    aput-object v2, v0, v1

    const/16 v1, 0x17b

    .line 528
    new-array v2, v5, [I

    fill-array-data v2, :array_179

    aput-object v2, v0, v1

    const/16 v1, 0x17c

    .line 529
    new-array v2, v5, [I

    fill-array-data v2, :array_17a

    aput-object v2, v0, v1

    const/16 v1, 0x17d

    .line 530
    new-array v2, v5, [I

    fill-array-data v2, :array_17b

    aput-object v2, v0, v1

    const/16 v1, 0x17e

    .line 531
    new-array v2, v5, [I

    fill-array-data v2, :array_17c

    aput-object v2, v0, v1

    const/16 v1, 0x17f

    .line 532
    new-array v2, v5, [I

    fill-array-data v2, :array_17d

    aput-object v2, v0, v1

    const/16 v1, 0x180

    .line 533
    new-array v2, v5, [I

    fill-array-data v2, :array_17e

    aput-object v2, v0, v1

    const/16 v1, 0x181

    .line 534
    new-array v2, v5, [I

    fill-array-data v2, :array_17f

    aput-object v2, v0, v1

    const/16 v1, 0x182

    .line 535
    new-array v2, v5, [I

    fill-array-data v2, :array_180

    aput-object v2, v0, v1

    const/16 v1, 0x183

    .line 536
    new-array v2, v5, [I

    fill-array-data v2, :array_181

    aput-object v2, v0, v1

    const/16 v1, 0x184

    .line 537
    new-array v2, v5, [I

    fill-array-data v2, :array_182

    aput-object v2, v0, v1

    const/16 v1, 0x185

    .line 538
    new-array v2, v5, [I

    fill-array-data v2, :array_183

    aput-object v2, v0, v1

    const/16 v1, 0x186

    .line 539
    new-array v2, v5, [I

    fill-array-data v2, :array_184

    aput-object v2, v0, v1

    const/16 v1, 0x187

    .line 540
    new-array v2, v5, [I

    fill-array-data v2, :array_185

    aput-object v2, v0, v1

    const/16 v1, 0x188

    .line 541
    new-array v2, v5, [I

    fill-array-data v2, :array_186

    aput-object v2, v0, v1

    const/16 v1, 0x189

    .line 542
    new-array v2, v5, [I

    fill-array-data v2, :array_187

    aput-object v2, v0, v1

    const/16 v1, 0x18a

    .line 543
    new-array v2, v5, [I

    fill-array-data v2, :array_188

    aput-object v2, v0, v1

    const/16 v1, 0x18b

    .line 544
    new-array v2, v5, [I

    fill-array-data v2, :array_189

    aput-object v2, v0, v1

    const/16 v1, 0x18c

    .line 545
    new-array v2, v5, [I

    fill-array-data v2, :array_18a

    aput-object v2, v0, v1

    const/16 v1, 0x18d

    .line 546
    new-array v2, v5, [I

    fill-array-data v2, :array_18b

    aput-object v2, v0, v1

    const/16 v1, 0x18e

    .line 547
    new-array v2, v5, [I

    fill-array-data v2, :array_18c

    aput-object v2, v0, v1

    const/16 v1, 0x18f

    .line 548
    new-array v2, v5, [I

    fill-array-data v2, :array_18d

    aput-object v2, v0, v1

    const/16 v1, 0x190

    .line 549
    new-array v2, v5, [I

    fill-array-data v2, :array_18e

    aput-object v2, v0, v1

    const/16 v1, 0x191

    .line 550
    new-array v2, v5, [I

    fill-array-data v2, :array_18f

    aput-object v2, v0, v1

    const/16 v1, 0x192

    .line 551
    new-array v2, v5, [I

    fill-array-data v2, :array_190

    aput-object v2, v0, v1

    const/16 v1, 0x193

    .line 552
    new-array v2, v5, [I

    fill-array-data v2, :array_191

    aput-object v2, v0, v1

    const/16 v1, 0x194

    .line 553
    new-array v2, v5, [I

    fill-array-data v2, :array_192

    aput-object v2, v0, v1

    const/16 v1, 0x195

    .line 554
    new-array v2, v5, [I

    fill-array-data v2, :array_193

    aput-object v2, v0, v1

    const/16 v1, 0x196

    .line 555
    new-array v2, v5, [I

    fill-array-data v2, :array_194

    aput-object v2, v0, v1

    const/16 v1, 0x197

    .line 556
    new-array v2, v5, [I

    fill-array-data v2, :array_195

    aput-object v2, v0, v1

    const/16 v1, 0x198

    .line 557
    new-array v2, v5, [I

    fill-array-data v2, :array_196

    aput-object v2, v0, v1

    const/16 v1, 0x199

    .line 558
    new-array v2, v5, [I

    fill-array-data v2, :array_197

    aput-object v2, v0, v1

    const/16 v1, 0x19a

    .line 559
    new-array v2, v5, [I

    fill-array-data v2, :array_198

    aput-object v2, v0, v1

    const/16 v1, 0x19b

    .line 560
    new-array v2, v5, [I

    fill-array-data v2, :array_199

    aput-object v2, v0, v1

    const/16 v1, 0x19c

    .line 561
    new-array v2, v5, [I

    fill-array-data v2, :array_19a

    aput-object v2, v0, v1

    const/16 v1, 0x19d

    .line 562
    new-array v2, v5, [I

    fill-array-data v2, :array_19b

    aput-object v2, v0, v1

    const/16 v1, 0x19e

    .line 563
    new-array v2, v5, [I

    fill-array-data v2, :array_19c

    aput-object v2, v0, v1

    const/16 v1, 0x19f

    .line 564
    new-array v2, v5, [I

    fill-array-data v2, :array_19d

    aput-object v2, v0, v1

    const/16 v1, 0x1a0

    .line 565
    new-array v2, v5, [I

    fill-array-data v2, :array_19e

    aput-object v2, v0, v1

    const/16 v1, 0x1a1

    .line 566
    new-array v2, v5, [I

    fill-array-data v2, :array_19f

    aput-object v2, v0, v1

    const/16 v1, 0x1a2

    .line 567
    new-array v2, v5, [I

    fill-array-data v2, :array_1a0

    aput-object v2, v0, v1

    const/16 v1, 0x1a3

    .line 568
    new-array v2, v5, [I

    fill-array-data v2, :array_1a1

    aput-object v2, v0, v1

    const/16 v1, 0x1a4

    .line 569
    new-array v2, v5, [I

    fill-array-data v2, :array_1a2

    aput-object v2, v0, v1

    const/16 v1, 0x1a5

    .line 570
    new-array v2, v5, [I

    fill-array-data v2, :array_1a3

    aput-object v2, v0, v1

    const/16 v1, 0x1a6

    .line 571
    new-array v2, v5, [I

    fill-array-data v2, :array_1a4

    aput-object v2, v0, v1

    const/16 v1, 0x1a7

    .line 572
    new-array v2, v5, [I

    fill-array-data v2, :array_1a5

    aput-object v2, v0, v1

    const/16 v1, 0x1a8

    .line 573
    new-array v2, v5, [I

    fill-array-data v2, :array_1a6

    aput-object v2, v0, v1

    const/16 v1, 0x1a9

    .line 574
    new-array v2, v5, [I

    fill-array-data v2, :array_1a7

    aput-object v2, v0, v1

    const/16 v1, 0x1aa

    .line 575
    new-array v2, v5, [I

    fill-array-data v2, :array_1a8

    aput-object v2, v0, v1

    const/16 v1, 0x1ab

    .line 576
    new-array v2, v5, [I

    fill-array-data v2, :array_1a9

    aput-object v2, v0, v1

    const/16 v1, 0x1ac

    .line 577
    new-array v2, v5, [I

    fill-array-data v2, :array_1aa

    aput-object v2, v0, v1

    const/16 v1, 0x1ad

    .line 578
    new-array v2, v5, [I

    fill-array-data v2, :array_1ab

    aput-object v2, v0, v1

    const/16 v1, 0x1ae

    .line 579
    new-array v2, v5, [I

    fill-array-data v2, :array_1ac

    aput-object v2, v0, v1

    const/16 v1, 0x1af

    .line 580
    new-array v2, v5, [I

    fill-array-data v2, :array_1ad

    aput-object v2, v0, v1

    const/16 v1, 0x1b0

    .line 581
    new-array v2, v5, [I

    fill-array-data v2, :array_1ae

    aput-object v2, v0, v1

    const/16 v1, 0x1b1

    .line 582
    new-array v2, v5, [I

    fill-array-data v2, :array_1af

    aput-object v2, v0, v1

    const/16 v1, 0x1b2

    .line 583
    new-array v2, v5, [I

    fill-array-data v2, :array_1b0

    aput-object v2, v0, v1

    const/16 v1, 0x1b3

    .line 584
    new-array v2, v5, [I

    fill-array-data v2, :array_1b1

    aput-object v2, v0, v1

    const/16 v1, 0x1b4

    .line 585
    new-array v2, v5, [I

    fill-array-data v2, :array_1b2

    aput-object v2, v0, v1

    const/16 v1, 0x1b5

    .line 586
    new-array v2, v5, [I

    fill-array-data v2, :array_1b3

    aput-object v2, v0, v1

    const/16 v1, 0x1b6

    .line 587
    new-array v2, v5, [I

    fill-array-data v2, :array_1b4

    aput-object v2, v0, v1

    const/16 v1, 0x1b7

    .line 588
    new-array v2, v5, [I

    fill-array-data v2, :array_1b5

    aput-object v2, v0, v1

    const/16 v1, 0x1b8

    .line 589
    new-array v2, v5, [I

    fill-array-data v2, :array_1b6

    aput-object v2, v0, v1

    const/16 v1, 0x1b9

    .line 590
    new-array v2, v5, [I

    fill-array-data v2, :array_1b7

    aput-object v2, v0, v1

    const/16 v1, 0x1ba

    .line 591
    new-array v2, v5, [I

    fill-array-data v2, :array_1b8

    aput-object v2, v0, v1

    const/16 v1, 0x1bb

    .line 592
    new-array v2, v5, [I

    fill-array-data v2, :array_1b9

    aput-object v2, v0, v1

    const/16 v1, 0x1bc

    .line 593
    new-array v2, v5, [I

    fill-array-data v2, :array_1ba

    aput-object v2, v0, v1

    const/16 v1, 0x1bd

    .line 594
    new-array v2, v5, [I

    fill-array-data v2, :array_1bb

    aput-object v2, v0, v1

    const/16 v1, 0x1be

    .line 595
    new-array v2, v5, [I

    fill-array-data v2, :array_1bc

    aput-object v2, v0, v1

    const/16 v1, 0x1bf

    .line 596
    new-array v2, v5, [I

    fill-array-data v2, :array_1bd

    aput-object v2, v0, v1

    const/16 v1, 0x1c0

    .line 597
    new-array v2, v5, [I

    fill-array-data v2, :array_1be

    aput-object v2, v0, v1

    const/16 v1, 0x1c1

    .line 598
    new-array v2, v5, [I

    fill-array-data v2, :array_1bf

    aput-object v2, v0, v1

    const/16 v1, 0x1c2

    .line 599
    new-array v2, v5, [I

    fill-array-data v2, :array_1c0

    aput-object v2, v0, v1

    const/16 v1, 0x1c3

    .line 600
    new-array v2, v5, [I

    fill-array-data v2, :array_1c1

    aput-object v2, v0, v1

    const/16 v1, 0x1c4

    .line 601
    new-array v2, v5, [I

    fill-array-data v2, :array_1c2

    aput-object v2, v0, v1

    const/16 v1, 0x1c5

    .line 602
    new-array v2, v5, [I

    fill-array-data v2, :array_1c3

    aput-object v2, v0, v1

    const/16 v1, 0x1c6

    .line 603
    new-array v2, v5, [I

    fill-array-data v2, :array_1c4

    aput-object v2, v0, v1

    const/16 v1, 0x1c7

    .line 604
    new-array v2, v5, [I

    fill-array-data v2, :array_1c5

    aput-object v2, v0, v1

    const/16 v1, 0x1c8

    .line 605
    new-array v2, v5, [I

    fill-array-data v2, :array_1c6

    aput-object v2, v0, v1

    const/16 v1, 0x1c9

    .line 606
    new-array v2, v5, [I

    fill-array-data v2, :array_1c7

    aput-object v2, v0, v1

    const/16 v1, 0x1ca

    .line 607
    new-array v2, v5, [I

    fill-array-data v2, :array_1c8

    aput-object v2, v0, v1

    const/16 v1, 0x1cb

    .line 608
    new-array v2, v5, [I

    fill-array-data v2, :array_1c9

    aput-object v2, v0, v1

    const/16 v1, 0x1cc

    .line 609
    new-array v2, v5, [I

    fill-array-data v2, :array_1ca

    aput-object v2, v0, v1

    const/16 v1, 0x1cd

    .line 610
    new-array v2, v5, [I

    fill-array-data v2, :array_1cb

    aput-object v2, v0, v1

    const/16 v1, 0x1ce

    .line 611
    new-array v2, v5, [I

    fill-array-data v2, :array_1cc

    aput-object v2, v0, v1

    const/16 v1, 0x1cf

    .line 612
    new-array v2, v5, [I

    fill-array-data v2, :array_1cd

    aput-object v2, v0, v1

    const/16 v1, 0x1d0

    .line 613
    new-array v2, v5, [I

    fill-array-data v2, :array_1ce

    aput-object v2, v0, v1

    const/16 v1, 0x1d1

    .line 614
    new-array v2, v5, [I

    fill-array-data v2, :array_1cf

    aput-object v2, v0, v1

    const/16 v1, 0x1d2

    .line 615
    new-array v2, v5, [I

    fill-array-data v2, :array_1d0

    aput-object v2, v0, v1

    const/16 v1, 0x1d3

    .line 616
    new-array v2, v5, [I

    fill-array-data v2, :array_1d1

    aput-object v2, v0, v1

    const/16 v1, 0x1d4

    .line 617
    new-array v2, v5, [I

    fill-array-data v2, :array_1d2

    aput-object v2, v0, v1

    const/16 v1, 0x1d5

    .line 618
    new-array v2, v5, [I

    fill-array-data v2, :array_1d3

    aput-object v2, v0, v1

    const/16 v1, 0x1d6

    .line 619
    new-array v2, v5, [I

    fill-array-data v2, :array_1d4

    aput-object v2, v0, v1

    const/16 v1, 0x1d7

    .line 620
    new-array v2, v5, [I

    fill-array-data v2, :array_1d5

    aput-object v2, v0, v1

    const/16 v1, 0x1d8

    .line 621
    new-array v2, v5, [I

    fill-array-data v2, :array_1d6

    aput-object v2, v0, v1

    const/16 v1, 0x1d9

    .line 622
    new-array v2, v5, [I

    fill-array-data v2, :array_1d7

    aput-object v2, v0, v1

    const/16 v1, 0x1da

    .line 623
    new-array v2, v5, [I

    fill-array-data v2, :array_1d8

    aput-object v2, v0, v1

    const/16 v1, 0x1db

    .line 624
    new-array v2, v5, [I

    fill-array-data v2, :array_1d9

    aput-object v2, v0, v1

    const/16 v1, 0x1dc

    .line 625
    new-array v2, v5, [I

    fill-array-data v2, :array_1da

    aput-object v2, v0, v1

    const/16 v1, 0x1dd

    .line 626
    new-array v2, v5, [I

    fill-array-data v2, :array_1db

    aput-object v2, v0, v1

    const/16 v1, 0x1de

    .line 627
    new-array v2, v5, [I

    fill-array-data v2, :array_1dc

    aput-object v2, v0, v1

    const/16 v1, 0x1df

    .line 628
    new-array v2, v5, [I

    fill-array-data v2, :array_1dd

    aput-object v2, v0, v1

    const/16 v1, 0x1e0

    .line 629
    new-array v2, v5, [I

    fill-array-data v2, :array_1de

    aput-object v2, v0, v1

    const/16 v1, 0x1e1

    .line 630
    new-array v2, v5, [I

    fill-array-data v2, :array_1df

    aput-object v2, v0, v1

    const/16 v1, 0x1e2

    .line 631
    new-array v2, v5, [I

    fill-array-data v2, :array_1e0

    aput-object v2, v0, v1

    const/16 v1, 0x1e3

    .line 632
    new-array v2, v5, [I

    fill-array-data v2, :array_1e1

    aput-object v2, v0, v1

    const/16 v1, 0x1e4

    .line 633
    new-array v2, v5, [I

    fill-array-data v2, :array_1e2

    aput-object v2, v0, v1

    const/16 v1, 0x1e5

    .line 634
    new-array v2, v5, [I

    fill-array-data v2, :array_1e3

    aput-object v2, v0, v1

    const/16 v1, 0x1e6

    .line 635
    new-array v2, v5, [I

    fill-array-data v2, :array_1e4

    aput-object v2, v0, v1

    const/16 v1, 0x1e7

    .line 636
    new-array v2, v5, [I

    fill-array-data v2, :array_1e5

    aput-object v2, v0, v1

    const/16 v1, 0x1e8

    .line 637
    new-array v2, v5, [I

    fill-array-data v2, :array_1e6

    aput-object v2, v0, v1

    const/16 v1, 0x1e9

    .line 638
    new-array v2, v5, [I

    fill-array-data v2, :array_1e7

    aput-object v2, v0, v1

    const/16 v1, 0x1ea

    .line 639
    new-array v2, v5, [I

    fill-array-data v2, :array_1e8

    aput-object v2, v0, v1

    const/16 v1, 0x1eb

    .line 640
    new-array v2, v5, [I

    fill-array-data v2, :array_1e9

    aput-object v2, v0, v1

    const/16 v1, 0x1ec

    .line 641
    new-array v2, v5, [I

    fill-array-data v2, :array_1ea

    aput-object v2, v0, v1

    const/16 v1, 0x1ed

    .line 642
    new-array v2, v5, [I

    fill-array-data v2, :array_1eb

    aput-object v2, v0, v1

    const/16 v1, 0x1ee

    .line 643
    new-array v2, v5, [I

    fill-array-data v2, :array_1ec

    aput-object v2, v0, v1

    const/16 v1, 0x1ef

    .line 644
    new-array v2, v5, [I

    fill-array-data v2, :array_1ed

    aput-object v2, v0, v1

    const/16 v1, 0x1f0

    .line 645
    new-array v2, v5, [I

    fill-array-data v2, :array_1ee

    aput-object v2, v0, v1

    const/16 v1, 0x1f1

    .line 646
    new-array v2, v5, [I

    fill-array-data v2, :array_1ef

    aput-object v2, v0, v1

    const/16 v1, 0x1f2

    .line 647
    new-array v2, v5, [I

    fill-array-data v2, :array_1f0

    aput-object v2, v0, v1

    const/16 v1, 0x1f3

    .line 648
    new-array v2, v5, [I

    fill-array-data v2, :array_1f1

    aput-object v2, v0, v1

    const/16 v1, 0x1f4

    .line 649
    new-array v2, v5, [I

    fill-array-data v2, :array_1f2

    aput-object v2, v0, v1

    const/16 v1, 0x1f5

    .line 650
    new-array v2, v5, [I

    fill-array-data v2, :array_1f3

    aput-object v2, v0, v1

    const/16 v1, 0x1f6

    .line 651
    new-array v2, v5, [I

    fill-array-data v2, :array_1f4

    aput-object v2, v0, v1

    const/16 v1, 0x1f7

    .line 652
    new-array v2, v5, [I

    fill-array-data v2, :array_1f5

    aput-object v2, v0, v1

    const/16 v1, 0x1f8

    .line 653
    new-array v2, v5, [I

    fill-array-data v2, :array_1f6

    aput-object v2, v0, v1

    const/16 v1, 0x1f9

    .line 654
    new-array v2, v5, [I

    fill-array-data v2, :array_1f7

    aput-object v2, v0, v1

    const/16 v1, 0x1fa

    .line 655
    new-array v2, v5, [I

    fill-array-data v2, :array_1f8

    aput-object v2, v0, v1

    const/16 v1, 0x1fb

    .line 656
    new-array v2, v5, [I

    fill-array-data v2, :array_1f9

    aput-object v2, v0, v1

    const/16 v1, 0x1fc

    .line 657
    new-array v2, v5, [I

    fill-array-data v2, :array_1fa

    aput-object v2, v0, v1

    const/16 v1, 0x1fd

    .line 658
    new-array v2, v5, [I

    fill-array-data v2, :array_1fb

    aput-object v2, v0, v1

    const/16 v1, 0x1fe

    .line 659
    new-array v2, v5, [I

    fill-array-data v2, :array_1fc

    aput-object v2, v0, v1

    const/16 v1, 0x1ff

    .line 660
    new-array v2, v5, [I

    fill-array-data v2, :array_1fd

    aput-object v2, v0, v1

    .line 148
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTabCodes:[[I

    .line 664
    new-instance v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTabCodes:[[I

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;-><init>([[II)V

    .line 663
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 666
    const/16 v0, 0x20

    new-array v0, v0, [[I

    .line 667
    new-array v1, v5, [I

    aput v7, v1, v6

    aput-object v1, v0, v6

    .line 668
    new-array v1, v5, [I

    fill-array-data v1, :array_1fe

    aput-object v1, v0, v9

    .line 669
    new-array v1, v5, [I

    fill-array-data v1, :array_1ff

    aput-object v1, v0, v5

    const/4 v1, 0x3

    .line 670
    new-array v2, v5, [I

    fill-array-data v2, :array_200

    aput-object v2, v0, v1

    .line 671
    new-array v1, v5, [I

    fill-array-data v1, :array_201

    aput-object v1, v0, v8

    .line 672
    new-array v1, v5, [I

    fill-array-data v1, :array_202

    aput-object v1, v0, v7

    const/4 v1, 0x6

    .line 673
    new-array v2, v5, [I

    fill-array-data v2, :array_203

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 674
    new-array v2, v5, [I

    fill-array-data v2, :array_204

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 675
    new-array v2, v5, [I

    fill-array-data v2, :array_205

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 676
    new-array v2, v5, [I

    fill-array-data v2, :array_206

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 677
    new-array v2, v5, [I

    fill-array-data v2, :array_207

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 678
    new-array v2, v5, [I

    fill-array-data v2, :array_208

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 679
    new-array v2, v5, [I

    fill-array-data v2, :array_209

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 680
    new-array v2, v5, [I

    fill-array-data v2, :array_20a

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 681
    new-array v2, v5, [I

    fill-array-data v2, :array_20b

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 682
    new-array v2, v5, [I

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 683
    new-array v2, v5, [I

    fill-array-data v2, :array_20c

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 684
    new-array v2, v5, [I

    fill-array-data v2, :array_20d

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 685
    new-array v2, v5, [I

    fill-array-data v2, :array_20e

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 686
    new-array v2, v5, [I

    fill-array-data v2, :array_20f

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 687
    new-array v2, v5, [I

    fill-array-data v2, :array_210

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 688
    new-array v2, v5, [I

    fill-array-data v2, :array_211

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 689
    new-array v2, v5, [I

    fill-array-data v2, :array_212

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 690
    new-array v2, v5, [I

    fill-array-data v2, :array_213

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 691
    new-array v2, v5, [I

    fill-array-data v2, :array_214

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 692
    new-array v2, v5, [I

    fill-array-data v2, :array_215

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 693
    new-array v2, v5, [I

    fill-array-data v2, :array_216

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 694
    new-array v2, v5, [I

    fill-array-data v2, :array_217

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 695
    new-array v2, v5, [I

    fill-array-data v2, :array_218

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 696
    new-array v2, v5, [I

    fill-array-data v2, :array_219

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 697
    new-array v2, v5, [I

    fill-array-data v2, :array_21a

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 698
    new-array v2, v5, [I

    aput-object v2, v0, v1

    .line 666
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTabCodes:[[I

    .line 702
    new-instance v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTabCodes:[[I

    invoke-direct {v0, v1, v7}, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;-><init>([[II)V

    .line 701
    sput-object v0, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 702
    return-void

    .line 149
    :array_0
    .array-data 4
        0x7
        0x100
    .end array-data

    .line 150
    :array_1
    .array-data 4
        0x8
        0x50
    .end array-data

    .line 151
    :array_2
    .array-data 4
        0x8
        0x10
    .end array-data

    .line 152
    :array_3
    .array-data 4
        0x8
        0x118
    .end array-data

    .line 153
    :array_4
    .array-data 4
        0x7
        0x110
    .end array-data

    .line 154
    :array_5
    .array-data 4
        0x8
        0x70
    .end array-data

    .line 155
    :array_6
    .array-data 4
        0x8
        0x30
    .end array-data

    .line 156
    :array_7
    .array-data 4
        0x9
        0xc0
    .end array-data

    .line 157
    :array_8
    .array-data 4
        0x7
        0x108
    .end array-data

    .line 158
    :array_9
    .array-data 4
        0x8
        0x60
    .end array-data

    .line 159
    :array_a
    .array-data 4
        0x8
        0x20
    .end array-data

    .line 160
    :array_b
    .array-data 4
        0x9
        0xa0
    .end array-data

    .line 162
    :array_c
    .array-data 4
        0x8
        0x80
    .end array-data

    .line 163
    :array_d
    .array-data 4
        0x8
        0x40
    .end array-data

    .line 164
    :array_e
    .array-data 4
        0x9
        0xe0
    .end array-data

    .line 165
    :array_f
    .array-data 4
        0x7
        0x104
    .end array-data

    .line 166
    :array_10
    .array-data 4
        0x8
        0x58
    .end array-data

    .line 167
    :array_11
    .array-data 4
        0x8
        0x18
    .end array-data

    .line 168
    :array_12
    .array-data 4
        0x9
        0x90
    .end array-data

    .line 169
    :array_13
    .array-data 4
        0x7
        0x114
    .end array-data

    .line 170
    :array_14
    .array-data 4
        0x8
        0x78
    .end array-data

    .line 171
    :array_15
    .array-data 4
        0x8
        0x38
    .end array-data

    .line 172
    :array_16
    .array-data 4
        0x9
        0xd0
    .end array-data

    .line 173
    :array_17
    .array-data 4
        0x7
        0x10c
    .end array-data

    .line 174
    :array_18
    .array-data 4
        0x8
        0x68
    .end array-data

    .line 175
    :array_19
    .array-data 4
        0x8
        0x28
    .end array-data

    .line 176
    :array_1a
    .array-data 4
        0x9
        0xb0
    .end array-data

    .line 177
    :array_1b
    .array-data 4
        0x8
        0x8
    .end array-data

    .line 178
    :array_1c
    .array-data 4
        0x8
        0x88
    .end array-data

    .line 179
    :array_1d
    .array-data 4
        0x8
        0x48
    .end array-data

    .line 180
    :array_1e
    .array-data 4
        0x9
        0xf0
    .end array-data

    .line 181
    :array_1f
    .array-data 4
        0x7
        0x102
    .end array-data

    .line 182
    :array_20
    .array-data 4
        0x8
        0x54
    .end array-data

    .line 183
    :array_21
    .array-data 4
        0x8
        0x14
    .end array-data

    .line 184
    :array_22
    .array-data 4
        0x8
        0x11c
    .end array-data

    .line 185
    :array_23
    .array-data 4
        0x7
        0x112
    .end array-data

    .line 186
    :array_24
    .array-data 4
        0x8
        0x74
    .end array-data

    .line 187
    :array_25
    .array-data 4
        0x8
        0x34
    .end array-data

    .line 188
    :array_26
    .array-data 4
        0x9
        0xc8
    .end array-data

    .line 189
    :array_27
    .array-data 4
        0x7
        0x10a
    .end array-data

    .line 190
    :array_28
    .array-data 4
        0x8
        0x64
    .end array-data

    .line 191
    :array_29
    .array-data 4
        0x8
        0x24
    .end array-data

    .line 192
    :array_2a
    .array-data 4
        0x9
        0xa8
    .end array-data

    .line 193
    :array_2b
    .array-data 4
        0x8
        0x4
    .end array-data

    .line 194
    :array_2c
    .array-data 4
        0x8
        0x84
    .end array-data

    .line 195
    :array_2d
    .array-data 4
        0x8
        0x44
    .end array-data

    .line 196
    :array_2e
    .array-data 4
        0x9
        0xe8
    .end array-data

    .line 197
    :array_2f
    .array-data 4
        0x7
        0x106
    .end array-data

    .line 198
    :array_30
    .array-data 4
        0x8
        0x5c
    .end array-data

    .line 199
    :array_31
    .array-data 4
        0x8
        0x1c
    .end array-data

    .line 200
    :array_32
    .array-data 4
        0x9
        0x98
    .end array-data

    .line 201
    :array_33
    .array-data 4
        0x7
        0x116
    .end array-data

    .line 202
    :array_34
    .array-data 4
        0x8
        0x7c
    .end array-data

    .line 203
    :array_35
    .array-data 4
        0x8
        0x3c
    .end array-data

    .line 204
    :array_36
    .array-data 4
        0x9
        0xd8
    .end array-data

    .line 205
    :array_37
    .array-data 4
        0x7
        0x10e
    .end array-data

    .line 206
    :array_38
    .array-data 4
        0x8
        0x6c
    .end array-data

    .line 207
    :array_39
    .array-data 4
        0x8
        0x2c
    .end array-data

    .line 208
    :array_3a
    .array-data 4
        0x9
        0xb8
    .end array-data

    .line 209
    :array_3b
    .array-data 4
        0x8
        0xc
    .end array-data

    .line 210
    :array_3c
    .array-data 4
        0x8
        0x8c
    .end array-data

    .line 211
    :array_3d
    .array-data 4
        0x8
        0x4c
    .end array-data

    .line 212
    :array_3e
    .array-data 4
        0x9
        0xf8
    .end array-data

    .line 213
    :array_3f
    .array-data 4
        0x7
        0x101
    .end array-data

    .line 214
    :array_40
    .array-data 4
        0x8
        0x52
    .end array-data

    .line 215
    :array_41
    .array-data 4
        0x8
        0x12
    .end array-data

    .line 216
    :array_42
    .array-data 4
        0x8
        0x11a
    .end array-data

    .line 217
    :array_43
    .array-data 4
        0x7
        0x111
    .end array-data

    .line 218
    :array_44
    .array-data 4
        0x8
        0x72
    .end array-data

    .line 219
    :array_45
    .array-data 4
        0x8
        0x32
    .end array-data

    .line 220
    :array_46
    .array-data 4
        0x9
        0xc4
    .end array-data

    .line 221
    :array_47
    .array-data 4
        0x7
        0x109
    .end array-data

    .line 222
    :array_48
    .array-data 4
        0x8
        0x62
    .end array-data

    .line 223
    :array_49
    .array-data 4
        0x8
        0x22
    .end array-data

    .line 224
    :array_4a
    .array-data 4
        0x9
        0xa4
    .end array-data

    .line 225
    :array_4b
    .array-data 4
        0x8
        0x2
    .end array-data

    .line 226
    :array_4c
    .array-data 4
        0x8
        0x82
    .end array-data

    .line 227
    :array_4d
    .array-data 4
        0x8
        0x42
    .end array-data

    .line 228
    :array_4e
    .array-data 4
        0x9
        0xe4
    .end array-data

    .line 229
    :array_4f
    .array-data 4
        0x7
        0x105
    .end array-data

    .line 230
    :array_50
    .array-data 4
        0x8
        0x5a
    .end array-data

    .line 231
    :array_51
    .array-data 4
        0x8
        0x1a
    .end array-data

    .line 232
    :array_52
    .array-data 4
        0x9
        0x94
    .end array-data

    .line 233
    :array_53
    .array-data 4
        0x7
        0x115
    .end array-data

    .line 234
    :array_54
    .array-data 4
        0x8
        0x7a
    .end array-data

    .line 235
    :array_55
    .array-data 4
        0x8
        0x3a
    .end array-data

    .line 236
    :array_56
    .array-data 4
        0x9
        0xd4
    .end array-data

    .line 237
    :array_57
    .array-data 4
        0x7
        0x10d
    .end array-data

    .line 238
    :array_58
    .array-data 4
        0x8
        0x6a
    .end array-data

    .line 239
    :array_59
    .array-data 4
        0x8
        0x2a
    .end array-data

    .line 240
    :array_5a
    .array-data 4
        0x9
        0xb4
    .end array-data

    .line 241
    :array_5b
    .array-data 4
        0x8
        0xa
    .end array-data

    .line 242
    :array_5c
    .array-data 4
        0x8
        0x8a
    .end array-data

    .line 243
    :array_5d
    .array-data 4
        0x8
        0x4a
    .end array-data

    .line 244
    :array_5e
    .array-data 4
        0x9
        0xf4
    .end array-data

    .line 245
    :array_5f
    .array-data 4
        0x7
        0x103
    .end array-data

    .line 246
    :array_60
    .array-data 4
        0x8
        0x56
    .end array-data

    .line 247
    :array_61
    .array-data 4
        0x8
        0x16
    .end array-data

    .line 248
    :array_62
    .array-data 4
        0x8
        0x11e
    .end array-data

    .line 249
    :array_63
    .array-data 4
        0x7
        0x113
    .end array-data

    .line 250
    :array_64
    .array-data 4
        0x8
        0x76
    .end array-data

    .line 251
    :array_65
    .array-data 4
        0x8
        0x36
    .end array-data

    .line 252
    :array_66
    .array-data 4
        0x9
        0xcc
    .end array-data

    .line 253
    :array_67
    .array-data 4
        0x7
        0x10b
    .end array-data

    .line 254
    :array_68
    .array-data 4
        0x8
        0x66
    .end array-data

    .line 255
    :array_69
    .array-data 4
        0x8
        0x26
    .end array-data

    .line 256
    :array_6a
    .array-data 4
        0x9
        0xac
    .end array-data

    .line 257
    :array_6b
    .array-data 4
        0x8
        0x6
    .end array-data

    .line 258
    :array_6c
    .array-data 4
        0x8
        0x86
    .end array-data

    .line 259
    :array_6d
    .array-data 4
        0x8
        0x46
    .end array-data

    .line 260
    :array_6e
    .array-data 4
        0x9
        0xec
    .end array-data

    .line 261
    :array_6f
    .array-data 4
        0x7
        0x107
    .end array-data

    .line 262
    :array_70
    .array-data 4
        0x8
        0x5e
    .end array-data

    .line 263
    :array_71
    .array-data 4
        0x8
        0x1e
    .end array-data

    .line 264
    :array_72
    .array-data 4
        0x9
        0x9c
    .end array-data

    .line 265
    :array_73
    .array-data 4
        0x7
        0x117
    .end array-data

    .line 266
    :array_74
    .array-data 4
        0x8
        0x7e
    .end array-data

    .line 267
    :array_75
    .array-data 4
        0x8
        0x3e
    .end array-data

    .line 268
    :array_76
    .array-data 4
        0x9
        0xdc
    .end array-data

    .line 269
    :array_77
    .array-data 4
        0x7
        0x10f
    .end array-data

    .line 270
    :array_78
    .array-data 4
        0x8
        0x6e
    .end array-data

    .line 271
    :array_79
    .array-data 4
        0x8
        0x2e
    .end array-data

    .line 272
    :array_7a
    .array-data 4
        0x9
        0xbc
    .end array-data

    .line 273
    :array_7b
    .array-data 4
        0x8
        0xe
    .end array-data

    .line 274
    :array_7c
    .array-data 4
        0x8
        0x8e
    .end array-data

    .line 275
    :array_7d
    .array-data 4
        0x8
        0x4e
    .end array-data

    .line 276
    :array_7e
    .array-data 4
        0x9
        0xfc
    .end array-data

    .line 277
    :array_7f
    .array-data 4
        0x7
        0x100
    .end array-data

    .line 278
    :array_80
    .array-data 4
        0x8
        0x51
    .end array-data

    .line 279
    :array_81
    .array-data 4
        0x8
        0x11
    .end array-data

    .line 280
    :array_82
    .array-data 4
        0x8
        0x119
    .end array-data

    .line 281
    :array_83
    .array-data 4
        0x7
        0x110
    .end array-data

    .line 282
    :array_84
    .array-data 4
        0x8
        0x71
    .end array-data

    .line 283
    :array_85
    .array-data 4
        0x8
        0x31
    .end array-data

    .line 284
    :array_86
    .array-data 4
        0x9
        0xc2
    .end array-data

    .line 285
    :array_87
    .array-data 4
        0x7
        0x108
    .end array-data

    .line 286
    :array_88
    .array-data 4
        0x8
        0x61
    .end array-data

    .line 287
    :array_89
    .array-data 4
        0x8
        0x21
    .end array-data

    .line 288
    :array_8a
    .array-data 4
        0x9
        0xa2
    .end array-data

    .line 289
    :array_8b
    .array-data 4
        0x8
        0x1
    .end array-data

    .line 290
    :array_8c
    .array-data 4
        0x8
        0x81
    .end array-data

    .line 291
    :array_8d
    .array-data 4
        0x8
        0x41
    .end array-data

    .line 292
    :array_8e
    .array-data 4
        0x9
        0xe2
    .end array-data

    .line 293
    :array_8f
    .array-data 4
        0x7
        0x104
    .end array-data

    .line 294
    :array_90
    .array-data 4
        0x8
        0x59
    .end array-data

    .line 295
    :array_91
    .array-data 4
        0x8
        0x19
    .end array-data

    .line 296
    :array_92
    .array-data 4
        0x9
        0x92
    .end array-data

    .line 297
    :array_93
    .array-data 4
        0x7
        0x114
    .end array-data

    .line 298
    :array_94
    .array-data 4
        0x8
        0x79
    .end array-data

    .line 299
    :array_95
    .array-data 4
        0x8
        0x39
    .end array-data

    .line 300
    :array_96
    .array-data 4
        0x9
        0xd2
    .end array-data

    .line 301
    :array_97
    .array-data 4
        0x7
        0x10c
    .end array-data

    .line 302
    :array_98
    .array-data 4
        0x8
        0x69
    .end array-data

    .line 303
    :array_99
    .array-data 4
        0x8
        0x29
    .end array-data

    .line 304
    :array_9a
    .array-data 4
        0x9
        0xb2
    .end array-data

    .line 305
    :array_9b
    .array-data 4
        0x8
        0x9
    .end array-data

    .line 306
    :array_9c
    .array-data 4
        0x8
        0x89
    .end array-data

    .line 307
    :array_9d
    .array-data 4
        0x8
        0x49
    .end array-data

    .line 308
    :array_9e
    .array-data 4
        0x9
        0xf2
    .end array-data

    .line 309
    :array_9f
    .array-data 4
        0x7
        0x102
    .end array-data

    .line 310
    :array_a0
    .array-data 4
        0x8
        0x55
    .end array-data

    .line 311
    :array_a1
    .array-data 4
        0x8
        0x15
    .end array-data

    .line 312
    :array_a2
    .array-data 4
        0x8
        0x11d
    .end array-data

    .line 313
    :array_a3
    .array-data 4
        0x7
        0x112
    .end array-data

    .line 314
    :array_a4
    .array-data 4
        0x8
        0x75
    .end array-data

    .line 315
    :array_a5
    .array-data 4
        0x8
        0x35
    .end array-data

    .line 316
    :array_a6
    .array-data 4
        0x9
        0xca
    .end array-data

    .line 317
    :array_a7
    .array-data 4
        0x7
        0x10a
    .end array-data

    .line 318
    :array_a8
    .array-data 4
        0x8
        0x65
    .end array-data

    .line 319
    :array_a9
    .array-data 4
        0x8
        0x25
    .end array-data

    .line 320
    :array_aa
    .array-data 4
        0x9
        0xaa
    .end array-data

    .line 321
    :array_ab
    .array-data 4
        0x8
        0x5
    .end array-data

    .line 322
    :array_ac
    .array-data 4
        0x8
        0x85
    .end array-data

    .line 323
    :array_ad
    .array-data 4
        0x8
        0x45
    .end array-data

    .line 324
    :array_ae
    .array-data 4
        0x9
        0xea
    .end array-data

    .line 325
    :array_af
    .array-data 4
        0x7
        0x106
    .end array-data

    .line 326
    :array_b0
    .array-data 4
        0x8
        0x5d
    .end array-data

    .line 327
    :array_b1
    .array-data 4
        0x8
        0x1d
    .end array-data

    .line 328
    :array_b2
    .array-data 4
        0x9
        0x9a
    .end array-data

    .line 329
    :array_b3
    .array-data 4
        0x7
        0x116
    .end array-data

    .line 330
    :array_b4
    .array-data 4
        0x8
        0x7d
    .end array-data

    .line 331
    :array_b5
    .array-data 4
        0x8
        0x3d
    .end array-data

    .line 332
    :array_b6
    .array-data 4
        0x9
        0xda
    .end array-data

    .line 333
    :array_b7
    .array-data 4
        0x7
        0x10e
    .end array-data

    .line 334
    :array_b8
    .array-data 4
        0x8
        0x6d
    .end array-data

    .line 335
    :array_b9
    .array-data 4
        0x8
        0x2d
    .end array-data

    .line 336
    :array_ba
    .array-data 4
        0x9
        0xba
    .end array-data

    .line 337
    :array_bb
    .array-data 4
        0x8
        0xd
    .end array-data

    .line 338
    :array_bc
    .array-data 4
        0x8
        0x8d
    .end array-data

    .line 339
    :array_bd
    .array-data 4
        0x8
        0x4d
    .end array-data

    .line 340
    :array_be
    .array-data 4
        0x9
        0xfa
    .end array-data

    .line 341
    :array_bf
    .array-data 4
        0x7
        0x101
    .end array-data

    .line 342
    :array_c0
    .array-data 4
        0x8
        0x53
    .end array-data

    .line 343
    :array_c1
    .array-data 4
        0x8
        0x13
    .end array-data

    .line 344
    :array_c2
    .array-data 4
        0x8
        0x11b
    .end array-data

    .line 345
    :array_c3
    .array-data 4
        0x7
        0x111
    .end array-data

    .line 346
    :array_c4
    .array-data 4
        0x8
        0x73
    .end array-data

    .line 347
    :array_c5
    .array-data 4
        0x8
        0x33
    .end array-data

    .line 348
    :array_c6
    .array-data 4
        0x9
        0xc6
    .end array-data

    .line 349
    :array_c7
    .array-data 4
        0x7
        0x109
    .end array-data

    .line 350
    :array_c8
    .array-data 4
        0x8
        0x63
    .end array-data

    .line 351
    :array_c9
    .array-data 4
        0x8
        0x23
    .end array-data

    .line 352
    :array_ca
    .array-data 4
        0x9
        0xa6
    .end array-data

    .line 353
    :array_cb
    .array-data 4
        0x8
        0x3
    .end array-data

    .line 354
    :array_cc
    .array-data 4
        0x8
        0x83
    .end array-data

    .line 355
    :array_cd
    .array-data 4
        0x8
        0x43
    .end array-data

    .line 356
    :array_ce
    .array-data 4
        0x9
        0xe6
    .end array-data

    .line 357
    :array_cf
    .array-data 4
        0x7
        0x105
    .end array-data

    .line 358
    :array_d0
    .array-data 4
        0x8
        0x5b
    .end array-data

    .line 359
    :array_d1
    .array-data 4
        0x8
        0x1b
    .end array-data

    .line 360
    :array_d2
    .array-data 4
        0x9
        0x96
    .end array-data

    .line 361
    :array_d3
    .array-data 4
        0x7
        0x115
    .end array-data

    .line 362
    :array_d4
    .array-data 4
        0x8
        0x7b
    .end array-data

    .line 363
    :array_d5
    .array-data 4
        0x8
        0x3b
    .end array-data

    .line 364
    :array_d6
    .array-data 4
        0x9
        0xd6
    .end array-data

    .line 365
    :array_d7
    .array-data 4
        0x7
        0x10d
    .end array-data

    .line 366
    :array_d8
    .array-data 4
        0x8
        0x6b
    .end array-data

    .line 367
    :array_d9
    .array-data 4
        0x8
        0x2b
    .end array-data

    .line 368
    :array_da
    .array-data 4
        0x9
        0xb6
    .end array-data

    .line 369
    :array_db
    .array-data 4
        0x8
        0xb
    .end array-data

    .line 370
    :array_dc
    .array-data 4
        0x8
        0x8b
    .end array-data

    .line 371
    :array_dd
    .array-data 4
        0x8
        0x4b
    .end array-data

    .line 372
    :array_de
    .array-data 4
        0x9
        0xf6
    .end array-data

    .line 373
    :array_df
    .array-data 4
        0x7
        0x103
    .end array-data

    .line 374
    :array_e0
    .array-data 4
        0x8
        0x57
    .end array-data

    .line 375
    :array_e1
    .array-data 4
        0x8
        0x17
    .end array-data

    .line 376
    :array_e2
    .array-data 4
        0x8
        0x11f
    .end array-data

    .line 377
    :array_e3
    .array-data 4
        0x7
        0x113
    .end array-data

    .line 378
    :array_e4
    .array-data 4
        0x8
        0x77
    .end array-data

    .line 379
    :array_e5
    .array-data 4
        0x8
        0x37
    .end array-data

    .line 380
    :array_e6
    .array-data 4
        0x9
        0xce
    .end array-data

    .line 381
    :array_e7
    .array-data 4
        0x7
        0x10b
    .end array-data

    .line 382
    :array_e8
    .array-data 4
        0x8
        0x67
    .end array-data

    .line 383
    :array_e9
    .array-data 4
        0x8
        0x27
    .end array-data

    .line 384
    :array_ea
    .array-data 4
        0x9
        0xae
    .end array-data

    .line 385
    :array_eb
    .array-data 4
        0x8
        0x7
    .end array-data

    .line 386
    :array_ec
    .array-data 4
        0x8
        0x87
    .end array-data

    .line 387
    :array_ed
    .array-data 4
        0x8
        0x47
    .end array-data

    .line 388
    :array_ee
    .array-data 4
        0x9
        0xee
    .end array-data

    .line 389
    :array_ef
    .array-data 4
        0x7
        0x107
    .end array-data

    .line 390
    :array_f0
    .array-data 4
        0x8
        0x5f
    .end array-data

    .line 391
    :array_f1
    .array-data 4
        0x8
        0x1f
    .end array-data

    .line 392
    :array_f2
    .array-data 4
        0x9
        0x9e
    .end array-data

    .line 393
    :array_f3
    .array-data 4
        0x7
        0x117
    .end array-data

    .line 394
    :array_f4
    .array-data 4
        0x8
        0x7f
    .end array-data

    .line 395
    :array_f5
    .array-data 4
        0x8
        0x3f
    .end array-data

    .line 396
    :array_f6
    .array-data 4
        0x9
        0xde
    .end array-data

    .line 397
    :array_f7
    .array-data 4
        0x7
        0x10f
    .end array-data

    .line 398
    :array_f8
    .array-data 4
        0x8
        0x6f
    .end array-data

    .line 399
    :array_f9
    .array-data 4
        0x8
        0x2f
    .end array-data

    .line 400
    :array_fa
    .array-data 4
        0x9
        0xbe
    .end array-data

    .line 401
    :array_fb
    .array-data 4
        0x8
        0xf
    .end array-data

    .line 402
    :array_fc
    .array-data 4
        0x8
        0x8f
    .end array-data

    .line 403
    :array_fd
    .array-data 4
        0x8
        0x4f
    .end array-data

    .line 404
    :array_fe
    .array-data 4
        0x9
        0xfe
    .end array-data

    .line 405
    :array_ff
    .array-data 4
        0x7
        0x100
    .end array-data

    .line 406
    :array_100
    .array-data 4
        0x8
        0x50
    .end array-data

    .line 407
    :array_101
    .array-data 4
        0x8
        0x10
    .end array-data

    .line 408
    :array_102
    .array-data 4
        0x8
        0x118
    .end array-data

    .line 409
    :array_103
    .array-data 4
        0x7
        0x110
    .end array-data

    .line 410
    :array_104
    .array-data 4
        0x8
        0x70
    .end array-data

    .line 411
    :array_105
    .array-data 4
        0x8
        0x30
    .end array-data

    .line 412
    :array_106
    .array-data 4
        0x9
        0xc1
    .end array-data

    .line 413
    :array_107
    .array-data 4
        0x7
        0x108
    .end array-data

    .line 414
    :array_108
    .array-data 4
        0x8
        0x60
    .end array-data

    .line 415
    :array_109
    .array-data 4
        0x8
        0x20
    .end array-data

    .line 416
    :array_10a
    .array-data 4
        0x9
        0xa1
    .end array-data

    .line 418
    :array_10b
    .array-data 4
        0x8
        0x80
    .end array-data

    .line 419
    :array_10c
    .array-data 4
        0x8
        0x40
    .end array-data

    .line 420
    :array_10d
    .array-data 4
        0x9
        0xe1
    .end array-data

    .line 421
    :array_10e
    .array-data 4
        0x7
        0x104
    .end array-data

    .line 422
    :array_10f
    .array-data 4
        0x8
        0x58
    .end array-data

    .line 423
    :array_110
    .array-data 4
        0x8
        0x18
    .end array-data

    .line 424
    :array_111
    .array-data 4
        0x9
        0x91
    .end array-data

    .line 425
    :array_112
    .array-data 4
        0x7
        0x114
    .end array-data

    .line 426
    :array_113
    .array-data 4
        0x8
        0x78
    .end array-data

    .line 427
    :array_114
    .array-data 4
        0x8
        0x38
    .end array-data

    .line 428
    :array_115
    .array-data 4
        0x9
        0xd1
    .end array-data

    .line 429
    :array_116
    .array-data 4
        0x7
        0x10c
    .end array-data

    .line 430
    :array_117
    .array-data 4
        0x8
        0x68
    .end array-data

    .line 431
    :array_118
    .array-data 4
        0x8
        0x28
    .end array-data

    .line 432
    :array_119
    .array-data 4
        0x9
        0xb1
    .end array-data

    .line 433
    :array_11a
    .array-data 4
        0x8
        0x8
    .end array-data

    .line 434
    :array_11b
    .array-data 4
        0x8
        0x88
    .end array-data

    .line 435
    :array_11c
    .array-data 4
        0x8
        0x48
    .end array-data

    .line 436
    :array_11d
    .array-data 4
        0x9
        0xf1
    .end array-data

    .line 437
    :array_11e
    .array-data 4
        0x7
        0x102
    .end array-data

    .line 438
    :array_11f
    .array-data 4
        0x8
        0x54
    .end array-data

    .line 439
    :array_120
    .array-data 4
        0x8
        0x14
    .end array-data

    .line 440
    :array_121
    .array-data 4
        0x8
        0x11c
    .end array-data

    .line 441
    :array_122
    .array-data 4
        0x7
        0x112
    .end array-data

    .line 442
    :array_123
    .array-data 4
        0x8
        0x74
    .end array-data

    .line 443
    :array_124
    .array-data 4
        0x8
        0x34
    .end array-data

    .line 444
    :array_125
    .array-data 4
        0x9
        0xc9
    .end array-data

    .line 445
    :array_126
    .array-data 4
        0x7
        0x10a
    .end array-data

    .line 446
    :array_127
    .array-data 4
        0x8
        0x64
    .end array-data

    .line 447
    :array_128
    .array-data 4
        0x8
        0x24
    .end array-data

    .line 448
    :array_129
    .array-data 4
        0x9
        0xa9
    .end array-data

    .line 449
    :array_12a
    .array-data 4
        0x8
        0x4
    .end array-data

    .line 450
    :array_12b
    .array-data 4
        0x8
        0x84
    .end array-data

    .line 451
    :array_12c
    .array-data 4
        0x8
        0x44
    .end array-data

    .line 452
    :array_12d
    .array-data 4
        0x9
        0xe9
    .end array-data

    .line 453
    :array_12e
    .array-data 4
        0x7
        0x106
    .end array-data

    .line 454
    :array_12f
    .array-data 4
        0x8
        0x5c
    .end array-data

    .line 455
    :array_130
    .array-data 4
        0x8
        0x1c
    .end array-data

    .line 456
    :array_131
    .array-data 4
        0x9
        0x99
    .end array-data

    .line 457
    :array_132
    .array-data 4
        0x7
        0x116
    .end array-data

    .line 458
    :array_133
    .array-data 4
        0x8
        0x7c
    .end array-data

    .line 459
    :array_134
    .array-data 4
        0x8
        0x3c
    .end array-data

    .line 460
    :array_135
    .array-data 4
        0x9
        0xd9
    .end array-data

    .line 461
    :array_136
    .array-data 4
        0x7
        0x10e
    .end array-data

    .line 462
    :array_137
    .array-data 4
        0x8
        0x6c
    .end array-data

    .line 463
    :array_138
    .array-data 4
        0x8
        0x2c
    .end array-data

    .line 464
    :array_139
    .array-data 4
        0x9
        0xb9
    .end array-data

    .line 465
    :array_13a
    .array-data 4
        0x8
        0xc
    .end array-data

    .line 466
    :array_13b
    .array-data 4
        0x8
        0x8c
    .end array-data

    .line 467
    :array_13c
    .array-data 4
        0x8
        0x4c
    .end array-data

    .line 468
    :array_13d
    .array-data 4
        0x9
        0xf9
    .end array-data

    .line 469
    :array_13e
    .array-data 4
        0x7
        0x101
    .end array-data

    .line 470
    :array_13f
    .array-data 4
        0x8
        0x52
    .end array-data

    .line 471
    :array_140
    .array-data 4
        0x8
        0x12
    .end array-data

    .line 472
    :array_141
    .array-data 4
        0x8
        0x11a
    .end array-data

    .line 473
    :array_142
    .array-data 4
        0x7
        0x111
    .end array-data

    .line 474
    :array_143
    .array-data 4
        0x8
        0x72
    .end array-data

    .line 475
    :array_144
    .array-data 4
        0x8
        0x32
    .end array-data

    .line 476
    :array_145
    .array-data 4
        0x9
        0xc5
    .end array-data

    .line 477
    :array_146
    .array-data 4
        0x7
        0x109
    .end array-data

    .line 478
    :array_147
    .array-data 4
        0x8
        0x62
    .end array-data

    .line 479
    :array_148
    .array-data 4
        0x8
        0x22
    .end array-data

    .line 480
    :array_149
    .array-data 4
        0x9
        0xa5
    .end array-data

    .line 481
    :array_14a
    .array-data 4
        0x8
        0x2
    .end array-data

    .line 482
    :array_14b
    .array-data 4
        0x8
        0x82
    .end array-data

    .line 483
    :array_14c
    .array-data 4
        0x8
        0x42
    .end array-data

    .line 484
    :array_14d
    .array-data 4
        0x9
        0xe5
    .end array-data

    .line 485
    :array_14e
    .array-data 4
        0x7
        0x105
    .end array-data

    .line 486
    :array_14f
    .array-data 4
        0x8
        0x5a
    .end array-data

    .line 487
    :array_150
    .array-data 4
        0x8
        0x1a
    .end array-data

    .line 488
    :array_151
    .array-data 4
        0x9
        0x95
    .end array-data

    .line 489
    :array_152
    .array-data 4
        0x7
        0x115
    .end array-data

    .line 490
    :array_153
    .array-data 4
        0x8
        0x7a
    .end array-data

    .line 491
    :array_154
    .array-data 4
        0x8
        0x3a
    .end array-data

    .line 492
    :array_155
    .array-data 4
        0x9
        0xd5
    .end array-data

    .line 493
    :array_156
    .array-data 4
        0x7
        0x10d
    .end array-data

    .line 494
    :array_157
    .array-data 4
        0x8
        0x6a
    .end array-data

    .line 495
    :array_158
    .array-data 4
        0x8
        0x2a
    .end array-data

    .line 496
    :array_159
    .array-data 4
        0x9
        0xb5
    .end array-data

    .line 497
    :array_15a
    .array-data 4
        0x8
        0xa
    .end array-data

    .line 498
    :array_15b
    .array-data 4
        0x8
        0x8a
    .end array-data

    .line 499
    :array_15c
    .array-data 4
        0x8
        0x4a
    .end array-data

    .line 500
    :array_15d
    .array-data 4
        0x9
        0xf5
    .end array-data

    .line 501
    :array_15e
    .array-data 4
        0x7
        0x103
    .end array-data

    .line 502
    :array_15f
    .array-data 4
        0x8
        0x56
    .end array-data

    .line 503
    :array_160
    .array-data 4
        0x8
        0x16
    .end array-data

    .line 504
    :array_161
    .array-data 4
        0x8
        0x11e
    .end array-data

    .line 505
    :array_162
    .array-data 4
        0x7
        0x113
    .end array-data

    .line 506
    :array_163
    .array-data 4
        0x8
        0x76
    .end array-data

    .line 507
    :array_164
    .array-data 4
        0x8
        0x36
    .end array-data

    .line 508
    :array_165
    .array-data 4
        0x9
        0xcd
    .end array-data

    .line 509
    :array_166
    .array-data 4
        0x7
        0x10b
    .end array-data

    .line 510
    :array_167
    .array-data 4
        0x8
        0x66
    .end array-data

    .line 511
    :array_168
    .array-data 4
        0x8
        0x26
    .end array-data

    .line 512
    :array_169
    .array-data 4
        0x9
        0xad
    .end array-data

    .line 513
    :array_16a
    .array-data 4
        0x8
        0x6
    .end array-data

    .line 514
    :array_16b
    .array-data 4
        0x8
        0x86
    .end array-data

    .line 515
    :array_16c
    .array-data 4
        0x8
        0x46
    .end array-data

    .line 516
    :array_16d
    .array-data 4
        0x9
        0xed
    .end array-data

    .line 517
    :array_16e
    .array-data 4
        0x7
        0x107
    .end array-data

    .line 518
    :array_16f
    .array-data 4
        0x8
        0x5e
    .end array-data

    .line 519
    :array_170
    .array-data 4
        0x8
        0x1e
    .end array-data

    .line 520
    :array_171
    .array-data 4
        0x9
        0x9d
    .end array-data

    .line 521
    :array_172
    .array-data 4
        0x7
        0x117
    .end array-data

    .line 522
    :array_173
    .array-data 4
        0x8
        0x7e
    .end array-data

    .line 523
    :array_174
    .array-data 4
        0x8
        0x3e
    .end array-data

    .line 524
    :array_175
    .array-data 4
        0x9
        0xdd
    .end array-data

    .line 525
    :array_176
    .array-data 4
        0x7
        0x10f
    .end array-data

    .line 526
    :array_177
    .array-data 4
        0x8
        0x6e
    .end array-data

    .line 527
    :array_178
    .array-data 4
        0x8
        0x2e
    .end array-data

    .line 528
    :array_179
    .array-data 4
        0x9
        0xbd
    .end array-data

    .line 529
    :array_17a
    .array-data 4
        0x8
        0xe
    .end array-data

    .line 530
    :array_17b
    .array-data 4
        0x8
        0x8e
    .end array-data

    .line 531
    :array_17c
    .array-data 4
        0x8
        0x4e
    .end array-data

    .line 532
    :array_17d
    .array-data 4
        0x9
        0xfd
    .end array-data

    .line 533
    :array_17e
    .array-data 4
        0x7
        0x100
    .end array-data

    .line 534
    :array_17f
    .array-data 4
        0x8
        0x51
    .end array-data

    .line 535
    :array_180
    .array-data 4
        0x8
        0x11
    .end array-data

    .line 536
    :array_181
    .array-data 4
        0x8
        0x119
    .end array-data

    .line 537
    :array_182
    .array-data 4
        0x7
        0x110
    .end array-data

    .line 538
    :array_183
    .array-data 4
        0x8
        0x71
    .end array-data

    .line 539
    :array_184
    .array-data 4
        0x8
        0x31
    .end array-data

    .line 540
    :array_185
    .array-data 4
        0x9
        0xc3
    .end array-data

    .line 541
    :array_186
    .array-data 4
        0x7
        0x108
    .end array-data

    .line 542
    :array_187
    .array-data 4
        0x8
        0x61
    .end array-data

    .line 543
    :array_188
    .array-data 4
        0x8
        0x21
    .end array-data

    .line 544
    :array_189
    .array-data 4
        0x9
        0xa3
    .end array-data

    .line 545
    :array_18a
    .array-data 4
        0x8
        0x1
    .end array-data

    .line 546
    :array_18b
    .array-data 4
        0x8
        0x81
    .end array-data

    .line 547
    :array_18c
    .array-data 4
        0x8
        0x41
    .end array-data

    .line 548
    :array_18d
    .array-data 4
        0x9
        0xe3
    .end array-data

    .line 549
    :array_18e
    .array-data 4
        0x7
        0x104
    .end array-data

    .line 550
    :array_18f
    .array-data 4
        0x8
        0x59
    .end array-data

    .line 551
    :array_190
    .array-data 4
        0x8
        0x19
    .end array-data

    .line 552
    :array_191
    .array-data 4
        0x9
        0x93
    .end array-data

    .line 553
    :array_192
    .array-data 4
        0x7
        0x114
    .end array-data

    .line 554
    :array_193
    .array-data 4
        0x8
        0x79
    .end array-data

    .line 555
    :array_194
    .array-data 4
        0x8
        0x39
    .end array-data

    .line 556
    :array_195
    .array-data 4
        0x9
        0xd3
    .end array-data

    .line 557
    :array_196
    .array-data 4
        0x7
        0x10c
    .end array-data

    .line 558
    :array_197
    .array-data 4
        0x8
        0x69
    .end array-data

    .line 559
    :array_198
    .array-data 4
        0x8
        0x29
    .end array-data

    .line 560
    :array_199
    .array-data 4
        0x9
        0xb3
    .end array-data

    .line 561
    :array_19a
    .array-data 4
        0x8
        0x9
    .end array-data

    .line 562
    :array_19b
    .array-data 4
        0x8
        0x89
    .end array-data

    .line 563
    :array_19c
    .array-data 4
        0x8
        0x49
    .end array-data

    .line 564
    :array_19d
    .array-data 4
        0x9
        0xf3
    .end array-data

    .line 565
    :array_19e
    .array-data 4
        0x7
        0x102
    .end array-data

    .line 566
    :array_19f
    .array-data 4
        0x8
        0x55
    .end array-data

    .line 567
    :array_1a0
    .array-data 4
        0x8
        0x15
    .end array-data

    .line 568
    :array_1a1
    .array-data 4
        0x8
        0x11d
    .end array-data

    .line 569
    :array_1a2
    .array-data 4
        0x7
        0x112
    .end array-data

    .line 570
    :array_1a3
    .array-data 4
        0x8
        0x75
    .end array-data

    .line 571
    :array_1a4
    .array-data 4
        0x8
        0x35
    .end array-data

    .line 572
    :array_1a5
    .array-data 4
        0x9
        0xcb
    .end array-data

    .line 573
    :array_1a6
    .array-data 4
        0x7
        0x10a
    .end array-data

    .line 574
    :array_1a7
    .array-data 4
        0x8
        0x65
    .end array-data

    .line 575
    :array_1a8
    .array-data 4
        0x8
        0x25
    .end array-data

    .line 576
    :array_1a9
    .array-data 4
        0x9
        0xab
    .end array-data

    .line 577
    :array_1aa
    .array-data 4
        0x8
        0x5
    .end array-data

    .line 578
    :array_1ab
    .array-data 4
        0x8
        0x85
    .end array-data

    .line 579
    :array_1ac
    .array-data 4
        0x8
        0x45
    .end array-data

    .line 580
    :array_1ad
    .array-data 4
        0x9
        0xeb
    .end array-data

    .line 581
    :array_1ae
    .array-data 4
        0x7
        0x106
    .end array-data

    .line 582
    :array_1af
    .array-data 4
        0x8
        0x5d
    .end array-data

    .line 583
    :array_1b0
    .array-data 4
        0x8
        0x1d
    .end array-data

    .line 584
    :array_1b1
    .array-data 4
        0x9
        0x9b
    .end array-data

    .line 585
    :array_1b2
    .array-data 4
        0x7
        0x116
    .end array-data

    .line 586
    :array_1b3
    .array-data 4
        0x8
        0x7d
    .end array-data

    .line 587
    :array_1b4
    .array-data 4
        0x8
        0x3d
    .end array-data

    .line 588
    :array_1b5
    .array-data 4
        0x9
        0xdb
    .end array-data

    .line 589
    :array_1b6
    .array-data 4
        0x7
        0x10e
    .end array-data

    .line 590
    :array_1b7
    .array-data 4
        0x8
        0x6d
    .end array-data

    .line 591
    :array_1b8
    .array-data 4
        0x8
        0x2d
    .end array-data

    .line 592
    :array_1b9
    .array-data 4
        0x9
        0xbb
    .end array-data

    .line 593
    :array_1ba
    .array-data 4
        0x8
        0xd
    .end array-data

    .line 594
    :array_1bb
    .array-data 4
        0x8
        0x8d
    .end array-data

    .line 595
    :array_1bc
    .array-data 4
        0x8
        0x4d
    .end array-data

    .line 596
    :array_1bd
    .array-data 4
        0x9
        0xfb
    .end array-data

    .line 597
    :array_1be
    .array-data 4
        0x7
        0x101
    .end array-data

    .line 598
    :array_1bf
    .array-data 4
        0x8
        0x53
    .end array-data

    .line 599
    :array_1c0
    .array-data 4
        0x8
        0x13
    .end array-data

    .line 600
    :array_1c1
    .array-data 4
        0x8
        0x11b
    .end array-data

    .line 601
    :array_1c2
    .array-data 4
        0x7
        0x111
    .end array-data

    .line 602
    :array_1c3
    .array-data 4
        0x8
        0x73
    .end array-data

    .line 603
    :array_1c4
    .array-data 4
        0x8
        0x33
    .end array-data

    .line 604
    :array_1c5
    .array-data 4
        0x9
        0xc7
    .end array-data

    .line 605
    :array_1c6
    .array-data 4
        0x7
        0x109
    .end array-data

    .line 606
    :array_1c7
    .array-data 4
        0x8
        0x63
    .end array-data

    .line 607
    :array_1c8
    .array-data 4
        0x8
        0x23
    .end array-data

    .line 608
    :array_1c9
    .array-data 4
        0x9
        0xa7
    .end array-data

    .line 609
    :array_1ca
    .array-data 4
        0x8
        0x3
    .end array-data

    .line 610
    :array_1cb
    .array-data 4
        0x8
        0x83
    .end array-data

    .line 611
    :array_1cc
    .array-data 4
        0x8
        0x43
    .end array-data

    .line 612
    :array_1cd
    .array-data 4
        0x9
        0xe7
    .end array-data

    .line 613
    :array_1ce
    .array-data 4
        0x7
        0x105
    .end array-data

    .line 614
    :array_1cf
    .array-data 4
        0x8
        0x5b
    .end array-data

    .line 615
    :array_1d0
    .array-data 4
        0x8
        0x1b
    .end array-data

    .line 616
    :array_1d1
    .array-data 4
        0x9
        0x97
    .end array-data

    .line 617
    :array_1d2
    .array-data 4
        0x7
        0x115
    .end array-data

    .line 618
    :array_1d3
    .array-data 4
        0x8
        0x7b
    .end array-data

    .line 619
    :array_1d4
    .array-data 4
        0x8
        0x3b
    .end array-data

    .line 620
    :array_1d5
    .array-data 4
        0x9
        0xd7
    .end array-data

    .line 621
    :array_1d6
    .array-data 4
        0x7
        0x10d
    .end array-data

    .line 622
    :array_1d7
    .array-data 4
        0x8
        0x6b
    .end array-data

    .line 623
    :array_1d8
    .array-data 4
        0x8
        0x2b
    .end array-data

    .line 624
    :array_1d9
    .array-data 4
        0x9
        0xb7
    .end array-data

    .line 625
    :array_1da
    .array-data 4
        0x8
        0xb
    .end array-data

    .line 626
    :array_1db
    .array-data 4
        0x8
        0x8b
    .end array-data

    .line 627
    :array_1dc
    .array-data 4
        0x8
        0x4b
    .end array-data

    .line 628
    :array_1dd
    .array-data 4
        0x9
        0xf7
    .end array-data

    .line 629
    :array_1de
    .array-data 4
        0x7
        0x103
    .end array-data

    .line 630
    :array_1df
    .array-data 4
        0x8
        0x57
    .end array-data

    .line 631
    :array_1e0
    .array-data 4
        0x8
        0x17
    .end array-data

    .line 632
    :array_1e1
    .array-data 4
        0x8
        0x11f
    .end array-data

    .line 633
    :array_1e2
    .array-data 4
        0x7
        0x113
    .end array-data

    .line 634
    :array_1e3
    .array-data 4
        0x8
        0x77
    .end array-data

    .line 635
    :array_1e4
    .array-data 4
        0x8
        0x37
    .end array-data

    .line 636
    :array_1e5
    .array-data 4
        0x9
        0xcf
    .end array-data

    .line 637
    :array_1e6
    .array-data 4
        0x7
        0x10b
    .end array-data

    .line 638
    :array_1e7
    .array-data 4
        0x8
        0x67
    .end array-data

    .line 639
    :array_1e8
    .array-data 4
        0x8
        0x27
    .end array-data

    .line 640
    :array_1e9
    .array-data 4
        0x9
        0xaf
    .end array-data

    .line 641
    :array_1ea
    .array-data 4
        0x8
        0x7
    .end array-data

    .line 642
    :array_1eb
    .array-data 4
        0x8
        0x87
    .end array-data

    .line 643
    :array_1ec
    .array-data 4
        0x8
        0x47
    .end array-data

    .line 644
    :array_1ed
    .array-data 4
        0x9
        0xef
    .end array-data

    .line 645
    :array_1ee
    .array-data 4
        0x7
        0x107
    .end array-data

    .line 646
    :array_1ef
    .array-data 4
        0x8
        0x5f
    .end array-data

    .line 647
    :array_1f0
    .array-data 4
        0x8
        0x1f
    .end array-data

    .line 648
    :array_1f1
    .array-data 4
        0x9
        0x9f
    .end array-data

    .line 649
    :array_1f2
    .array-data 4
        0x7
        0x117
    .end array-data

    .line 650
    :array_1f3
    .array-data 4
        0x8
        0x7f
    .end array-data

    .line 651
    :array_1f4
    .array-data 4
        0x8
        0x3f
    .end array-data

    .line 652
    :array_1f5
    .array-data 4
        0x9
        0xdf
    .end array-data

    .line 653
    :array_1f6
    .array-data 4
        0x7
        0x10f
    .end array-data

    .line 654
    :array_1f7
    .array-data 4
        0x8
        0x6f
    .end array-data

    .line 655
    :array_1f8
    .array-data 4
        0x8
        0x2f
    .end array-data

    .line 656
    :array_1f9
    .array-data 4
        0x9
        0xbf
    .end array-data

    .line 657
    :array_1fa
    .array-data 4
        0x8
        0xf
    .end array-data

    .line 658
    :array_1fb
    .array-data 4
        0x8
        0x8f
    .end array-data

    .line 659
    :array_1fc
    .array-data 4
        0x8
        0x4f
    .end array-data

    .line 660
    :array_1fd
    .array-data 4
        0x9
        0xff
    .end array-data

    .line 668
    :array_1fe
    .array-data 4
        0x5
        0x10
    .end array-data

    .line 669
    :array_1ff
    .array-data 4
        0x5
        0x8
    .end array-data

    .line 670
    :array_200
    .array-data 4
        0x5
        0x18
    .end array-data

    .line 671
    :array_201
    .array-data 4
        0x5
        0x4
    .end array-data

    .line 672
    :array_202
    .array-data 4
        0x5
        0x14
    .end array-data

    .line 673
    :array_203
    .array-data 4
        0x5
        0xc
    .end array-data

    .line 674
    :array_204
    .array-data 4
        0x5
        0x1c
    .end array-data

    .line 675
    :array_205
    .array-data 4
        0x5
        0x2
    .end array-data

    .line 676
    :array_206
    .array-data 4
        0x5
        0x12
    .end array-data

    .line 677
    :array_207
    .array-data 4
        0x5
        0xa
    .end array-data

    .line 678
    :array_208
    .array-data 4
        0x5
        0x1a
    .end array-data

    .line 679
    :array_209
    .array-data 4
        0x5
        0x6
    .end array-data

    .line 680
    :array_20a
    .array-data 4
        0x5
        0x16
    .end array-data

    .line 681
    :array_20b
    .array-data 4
        0x5
        0xe
    .end array-data

    .line 683
    :array_20c
    .array-data 4
        0x5
        0x1
    .end array-data

    .line 684
    :array_20d
    .array-data 4
        0x5
        0x11
    .end array-data

    .line 685
    :array_20e
    .array-data 4
        0x5
        0x9
    .end array-data

    .line 686
    :array_20f
    .array-data 4
        0x5
        0x19
    .end array-data

    .line 687
    :array_210
    .array-data 4
        0x5
        0x5
    .end array-data

    .line 688
    :array_211
    .array-data 4
        0x5
        0x15
    .end array-data

    .line 689
    :array_212
    .array-data 4
        0x5
        0xd
    .end array-data

    .line 690
    :array_213
    .array-data 4
        0x5
        0x1d
    .end array-data

    .line 691
    :array_214
    .array-data 4
        0x5
        0x3
    .end array-data

    .line 692
    :array_215
    .array-data 4
        0x5
        0x13
    .end array-data

    .line 693
    :array_216
    .array-data 4
        0x5
        0xb
    .end array-data

    .line 694
    :array_217
    .array-data 4
        0x5
        0x1b
    .end array-data

    .line 695
    :array_218
    .array-data 4
        0x5
        0x7
    .end array-data

    .line 696
    :array_219
    .array-data 4
        0x5
        0x17
    .end array-data

    .line 697
    :array_21a
    .array-data 4
        0x5
        0xf
    .end array-data
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V
    .locals 7
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "predictor"    # I
    .param p3, "columns"    # I
    .param p4, "colors"    # I
    .param p5, "bits"    # I

    .prologue
    const/4 v6, 0x0

    .line 746
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 747
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    .line 748
    new-instance v0, Lcom/cerience/reader/pdf/StreamPredictor;

    move-object v1, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/StreamPredictor;-><init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    .line 749
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->isOk()Z

    move-result v0

    if-nez v0, :cond_0

    .line 750
    iput-object v6, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    .line 755
    :cond_0
    :goto_0
    return-void

    .line 753
    :cond_1
    iput-object v6, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    goto :goto_0
.end method

.method private compHuffmanCodes([IIILcom/cerience/reader/pdf/FlateStream$HuffmanTab;)V
    .locals 16
    .param p1, "lengths"    # [I
    .param p2, "start"    # I
    .param p3, "n"    # I
    .param p4, "tab"    # Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .prologue
    .line 1338
    const/4 v10, 0x0

    .line 1339
    .local v10, "tabMaxLen":I
    const/4 v13, 0x0

    .local v13, "val":I
    :goto_0
    move/from16 v0, p3

    if-lt v13, v0, :cond_0

    .line 1345
    const/4 v14, 0x1

    shl-int v11, v14, v10

    .line 1346
    .local v11, "tabSize":I
    new-array v9, v11, [I

    .line 1347
    .local v9, "tabLens":[I
    new-array v12, v11, [I

    .line 1350
    .local v12, "tabVals":[I
    const/4 v4, 0x1

    .local v4, "len":I
    const/4 v1, 0x0

    .local v1, "code":I
    const/4 v7, 0x2

    .local v7, "skip":I
    :goto_1
    if-le v4, v10, :cond_2

    .line 1371
    move-object/from16 v0, p4

    iput-object v9, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    .line 1372
    move-object/from16 v0, p4

    iput-object v12, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    .line 1373
    move-object/from16 v0, p4

    iput v10, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    .line 1374
    add-int/lit8 v14, v11, -0x1

    move-object/from16 v0, p4

    iput v14, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    .line 1375
    return-void

    .line 1340
    .end local v1    # "code":I
    .end local v4    # "len":I
    .end local v7    # "skip":I
    .end local v9    # "tabLens":[I
    .end local v11    # "tabSize":I
    .end local v12    # "tabVals":[I
    :cond_0
    add-int v14, p2, v13

    aget v14, p1, v14

    if-le v14, v10, :cond_1

    .line 1341
    add-int v14, p2, v13

    aget v10, p1, v14

    .line 1339
    :cond_1
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 1351
    .restart local v1    # "code":I
    .restart local v4    # "len":I
    .restart local v7    # "skip":I
    .restart local v9    # "tabLens":[I
    .restart local v11    # "tabSize":I
    .restart local v12    # "tabVals":[I
    :cond_2
    add-int v6, p2, p3

    .line 1352
    .local v6, "posEnd":I
    move/from16 v5, p2

    .local v5, "pos":I
    :goto_2
    if-lt v5, v6, :cond_3

    .line 1350
    add-int/lit8 v4, v4, 0x1

    shl-int/lit8 v1, v1, 0x1

    shl-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1353
    :cond_3
    aget v14, p1, v5

    if-ne v14, v4, :cond_4

    .line 1355
    const/4 v2, 0x0

    .line 1356
    .local v2, "code2":I
    move v8, v1

    .line 1357
    .local v8, "t":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3
    if-lt v3, v4, :cond_5

    .line 1362
    sub-int v13, v5, p2

    .line 1363
    move v3, v2

    :goto_4
    if-lt v3, v11, :cond_6

    .line 1367
    add-int/lit8 v1, v1, 0x1

    .line 1352
    .end local v2    # "code2":I
    .end local v3    # "i":I
    .end local v8    # "t":I
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1358
    .restart local v2    # "code2":I
    .restart local v3    # "i":I
    .restart local v8    # "t":I
    :cond_5
    shl-int/lit8 v14, v2, 0x1

    and-int/lit8 v15, v8, 0x1

    or-int v2, v14, v15

    .line 1359
    shr-int/lit8 v8, v8, 0x1

    .line 1357
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 1364
    :cond_6
    aput v4, v9, v3

    .line 1365
    aput v13, v12, v3

    .line 1363
    add-int/2addr v3, v7

    goto :goto_4
.end method

.method private getCodeWord(I)I
    .locals 3
    .param p1, "bits"    # I

    .prologue
    .line 1400
    :goto_0
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    if-lt v1, p1, :cond_0

    .line 1407
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    const/4 v2, 0x1

    shl-int/2addr v2, p1

    add-int/lit8 v2, v2, -0x1

    and-int v0, v1, v2

    .line 1408
    .local v0, "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    ushr-int/2addr v1, p1

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 1409
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    move v1, v0

    .line 1410
    :goto_1
    return v1

    .line 1401
    .end local v0    # "c":I
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .restart local v0    # "c":I
    if-gez v0, :cond_1

    .line 1402
    const/4 v1, -0x1

    goto :goto_1

    .line 1404
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    iget v2, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    shl-int v2, v0, v2

    or-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 1405
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    add-int/lit8 v1, v1, 0x8

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    goto :goto_0
.end method

.method private getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I
    .locals 5
    .param p1, "tab"    # Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .prologue
    .line 1380
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    iget v4, p1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    if-lt v3, v4, :cond_1

    .line 1387
    :cond_0
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    iget v4, p1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    and-int v2, v3, v4

    .line 1388
    .local v2, "x":I
    iget-object v3, p1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    aget v1, v3, v2

    .line 1389
    .local v1, "tabLen":I
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    if-lt v3, v1, :cond_2

    if-lez v1, :cond_2

    .line 1390
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    ushr-int/2addr v3, v1

    iput v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 1391
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    sub-int/2addr v3, v1

    iput v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    .line 1392
    iget-object v3, p1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    aget v3, v3, v2

    .line 1394
    :goto_1
    return v3

    .line 1381
    .end local v1    # "tabLen":I
    .end local v2    # "x":I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ltz v0, :cond_0

    .line 1384
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    iget v4, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    shl-int v4, v0, v4

    or-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 1385
    iget v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    goto :goto_0

    .line 1394
    .end local v0    # "c":I
    .restart local v1    # "tabLen":I
    .restart local v2    # "x":I
    :cond_2
    const/4 v3, -0x1

    goto :goto_1
.end method

.method private loadFixedCodes()V
    .locals 2

    .prologue
    .line 1220
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget-object v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    iput-object v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    .line 1221
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget-object v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    iput-object v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    .line 1222
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    iput v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    .line 1223
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedLitCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    iput v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    .line 1224
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget-object v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    iput-object v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    .line 1225
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget-object v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    iput-object v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    .line 1226
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    iput v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    .line 1227
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    sget-object v1, Lcom/cerience/reader/pdf/FlateStream;->fixedDistCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    iget v1, v1, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    iput v1, v0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    .line 1228
    return-void
.end method

.method private readDynamicCodes()Z
    .locals 15

    .prologue
    const/16 v13, 0x13

    const/4 v14, -0x1

    .line 1234
    new-array v1, v13, [I

    .line 1235
    .local v1, "codeLenCodeLengths":[I
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;-><init>()V

    .line 1240
    .local v2, "codeLenCodeTab":Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;
    const/4 v10, 0x0

    .line 1244
    .local v10, "ret":Z
    const/4 v12, 0x5

    :try_start_0
    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v8

    .local v8, "numLitCodes":I
    if-ne v8, v14, :cond_1

    .line 1245
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_0

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_0
    move v11, v10

    .line 1323
    .end local v10    # "ret":Z
    .local v11, "ret":I
    :goto_0
    return v11

    .line 1247
    .end local v11    # "ret":I
    .restart local v10    # "ret":Z
    :cond_1
    add-int/lit16 v8, v8, 0x101

    .line 1248
    const/4 v12, 0x5

    :try_start_1
    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v7

    .local v7, "numDistCodes":I
    if-ne v7, v14, :cond_3

    .line 1249
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_2

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_2
    move v11, v10

    .line 1249
    .restart local v11    # "ret":I
    goto :goto_0

    .line 1251
    .end local v11    # "ret":I
    :cond_3
    add-int/lit8 v7, v7, 0x1

    .line 1252
    const/4 v12, 0x4

    :try_start_2
    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v6

    .local v6, "numCodeLenCodes":I
    if-ne v6, v14, :cond_5

    .line 1253
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_4

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_4
    move v11, v10

    .line 1253
    .restart local v11    # "ret":I
    goto :goto_0

    .line 1255
    .end local v11    # "ret":I
    :cond_5
    add-int/lit8 v6, v6, 0x4

    .line 1256
    const/16 v12, 0x120

    if-gt v8, v12, :cond_6

    .line 1257
    const/16 v12, 0x1e

    if-gt v7, v12, :cond_6

    .line 1258
    if-le v6, v13, :cond_8

    .line 1259
    :cond_6
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_7

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_7
    move v11, v10

    .line 1259
    .restart local v11    # "ret":I
    goto :goto_0

    .line 1263
    .end local v11    # "ret":I
    :cond_8
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-lt v3, v13, :cond_b

    .line 1266
    const/4 v3, 0x0

    :goto_2
    if-lt v3, v6, :cond_c

    .line 1271
    const/4 v12, 0x0

    const/16 v13, 0x13

    :try_start_3
    invoke-direct {p0, v1, v12, v13, v2}, Lcom/cerience/reader/pdf/FlateStream;->compHuffmanCodes([IIILcom/cerience/reader/pdf/FlateStream$HuffmanTab;)V

    .line 1274
    const/4 v5, 0x0

    .line 1275
    .local v5, "len":I
    const/4 v9, 0x0

    .line 1276
    .local v9, "repeat":I
    const/4 v3, 0x0

    move v4, v3

    .line 1277
    .end local v3    # "i":I
    .local v4, "i":I
    :cond_9
    :goto_3
    add-int v12, v8, v7

    if-lt v4, v12, :cond_f

    .line 1320
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    const/4 v13, 0x0

    iget-object v14, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {p0, v12, v13, v8, v14}, Lcom/cerience/reader/pdf/FlateStream;->compHuffmanCodes([IIILcom/cerience/reader/pdf/FlateStream$HuffmanTab;)V

    .line 1321
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    iget-object v13, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {p0, v12, v8, v7, v13}, Lcom/cerience/reader/pdf/FlateStream;->compHuffmanCodes([IIILcom/cerience/reader/pdf/FlateStream$HuffmanTab;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1323
    const/4 v10, 0x1

    .line 1326
    if-nez v10, :cond_a

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_a
    move v11, v10

    .line 1323
    .restart local v11    # "ret":I
    goto :goto_0

    .line 1264
    .end local v4    # "i":I
    .end local v5    # "len":I
    .end local v9    # "repeat":I
    .end local v11    # "ret":I
    .restart local v3    # "i":I
    :cond_b
    const/4 v12, 0x0

    :try_start_4
    aput v12, v1, v3

    .line 1263
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1267
    :cond_c
    sget-object v12, Lcom/cerience/reader/pdf/FlateStream;->codeLenCodeMap:[I

    aget v12, v12, v3

    const/4 v13, 0x3

    invoke-direct {p0, v13}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v13

    aput v13, v1, v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-ne v13, v14, :cond_e

    .line 1268
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_d

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_d
    move v11, v10

    .line 1268
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1266
    .end local v11    # "ret":I
    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1278
    .end local v3    # "i":I
    .restart local v4    # "i":I
    .restart local v5    # "len":I
    .restart local v9    # "repeat":I
    :cond_f
    :try_start_5
    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/FlateStream;->getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-result v0

    .local v0, "code":I
    if-ne v0, v14, :cond_11

    .line 1279
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_10

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_10
    move v11, v10

    .line 1279
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1281
    .end local v11    # "ret":I
    :cond_11
    const/16 v12, 0x10

    if-ne v0, v12, :cond_17

    .line 1282
    const/4 v12, 0x2

    :try_start_6
    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result v9

    if-ne v9, v14, :cond_13

    .line 1283
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_12

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_12
    move v11, v10

    .line 1283
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1285
    .end local v11    # "ret":I
    :cond_13
    add-int/lit8 v9, v9, 0x3

    .line 1286
    add-int v12, v4, v9

    add-int v13, v8, v7

    if-le v12, v13, :cond_16

    .line 1287
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_14

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_14
    move v11, v10

    .line 1287
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1290
    .end local v11    # "ret":I
    :cond_15
    :try_start_7
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    aput v5, v12, v4

    .line 1289
    add-int/lit8 v9, v9, -0x1

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    :cond_16
    if-gtz v9, :cond_15

    goto/16 :goto_3

    .line 1292
    :cond_17
    const/16 v12, 0x11

    if-ne v0, v12, :cond_1c

    .line 1293
    const/4 v12, 0x3

    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-result v9

    if-ne v9, v14, :cond_19

    .line 1294
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_18

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_18
    move v11, v10

    .line 1294
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1296
    .end local v11    # "ret":I
    :cond_19
    add-int/lit8 v9, v9, 0x3

    .line 1297
    add-int v12, v4, v9

    add-int v13, v8, v7

    if-le v12, v13, :cond_1b

    .line 1298
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_1a

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_1a
    move v11, v10

    .line 1298
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1300
    .end local v11    # "ret":I
    :cond_1b
    const/4 v5, 0x0

    .line 1301
    :goto_4
    if-lez v9, :cond_9

    .line 1302
    :try_start_8
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    const/4 v13, 0x0

    aput v13, v12, v4

    .line 1301
    add-int/lit8 v9, v9, -0x1

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    goto :goto_4

    .line 1304
    :cond_1c
    const/16 v12, 0x12

    if-ne v0, v12, :cond_21

    .line 1305
    const/4 v12, 0x7

    invoke-direct {p0, v12}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-result v9

    if-ne v9, v14, :cond_1e

    .line 1306
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_1d

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_1d
    move v11, v10

    .line 1306
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1308
    .end local v11    # "ret":I
    :cond_1e
    add-int/lit8 v9, v9, 0xb

    .line 1309
    add-int v12, v4, v9

    add-int v13, v8, v7

    if-le v12, v13, :cond_20

    .line 1310
    const/4 v10, 0x0

    .line 1326
    if-nez v10, :cond_1f

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v12

    const-string v13, "Bad dynamic code table in flate stream"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    :cond_1f
    move v11, v10

    .line 1310
    .restart local v11    # "ret":I
    goto/16 :goto_0

    .line 1312
    .end local v11    # "ret":I
    :cond_20
    const/4 v5, 0x0

    .line 1313
    :goto_5
    if-lez v9, :cond_9

    .line 1314
    :try_start_9
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    const/4 v13, 0x0

    aput v13, v12, v4

    .line 1313
    add-int/lit8 v9, v9, -0x1

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    goto :goto_5

    .line 1317
    :cond_21
    iget-object v12, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    move v5, v0

    aput v0, v12, v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    goto/16 :goto_3

    .line 1325
    .end local v0    # "code":I
    .end local v4    # "i":I
    .end local v5    # "len":I
    .end local v6    # "numCodeLenCodes":I
    .end local v7    # "numDistCodes":I
    .end local v8    # "numLitCodes":I
    .end local v9    # "repeat":I
    :catchall_0
    move-exception v12

    .line 1326
    if-nez v10, :cond_22

    .line 1327
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v13

    const-string v14, "Bad dynamic code table in flate stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1329
    :cond_22
    throw v12
.end method

.method private readSome()V
    .locals 13

    .prologue
    const v7, 0x8000

    const/16 v9, 0x100

    const/4 v12, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x1

    .line 1080
    iget-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v8, :cond_1

    .line 1081
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->startBlock()Z

    move-result v8

    if-nez v8, :cond_1

    .line 1148
    :cond_0
    :goto_0
    return-void

    .line 1086
    :cond_1
    iget-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    if-eqz v8, :cond_9

    .line 1087
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {p0, v8}, Lcom/cerience/reader/pdf/FlateStream;->getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I

    move-result v1

    .local v1, "code1":I
    if-ne v1, v10, :cond_2

    .line 1088
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v8

    const-string v9, "Unexpected end of file in flate stream"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1089
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1090
    iput v12, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0

    .line 1093
    :cond_2
    if-ge v1, v9, :cond_3

    .line 1094
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    iget v9, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    int-to-byte v10, v1

    aput-byte v10, v8, v9

    .line 1095
    iput v11, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0

    .line 1096
    :cond_3
    if-ne v1, v9, :cond_4

    .line 1097
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1098
    iput v12, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0

    .line 1100
    :cond_4
    add-int/lit16 v1, v1, -0x101

    .line 1101
    sget-object v8, Lcom/cerience/reader/pdf/FlateStream;->lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v8, v8, v1

    iget v2, v8, Lcom/cerience/reader/pdf/FlateStream$Decode;->bits:I

    .line 1102
    .local v2, "code2":I
    if-lez v2, :cond_5

    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v2

    if-ne v2, v10, :cond_5

    .line 1103
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v8

    const-string v9, "Unexpected end of file in flate stream"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1104
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1105
    iput v12, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0

    .line 1108
    :cond_5
    sget-object v8, Lcom/cerience/reader/pdf/FlateStream;->lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v8, v8, v1

    iget v8, v8, Lcom/cerience/reader/pdf/FlateStream$Decode;->first:I

    add-int v7, v8, v2

    .line 1109
    .local v7, "len":I
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {p0, v8}, Lcom/cerience/reader/pdf/FlateStream;->getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I

    move-result v1

    if-ne v1, v10, :cond_6

    .line 1110
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v8

    const-string v9, "Unexpected end of file in flate stream"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1111
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1112
    iput v12, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0

    .line 1115
    :cond_6
    sget-object v8, Lcom/cerience/reader/pdf/FlateStream;->distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v8, v8, v1

    iget v2, v8, Lcom/cerience/reader/pdf/FlateStream$Decode;->bits:I

    .line 1116
    if-lez v2, :cond_7

    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v2

    if-ne v2, v10, :cond_7

    .line 1117
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v8

    const-string v9, "Unexpected end of file in flate stream"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1118
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1119
    iput v12, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto/16 :goto_0

    .line 1122
    :cond_7
    sget-object v8, Lcom/cerience/reader/pdf/FlateStream;->distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v8, v8, v1

    iget v8, v8, Lcom/cerience/reader/pdf/FlateStream$Decode;->first:I

    add-int v3, v8, v2

    .line 1123
    .local v3, "dist":I
    iget v4, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 1124
    .local v4, "i":I
    iget v8, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    sub-int/2addr v8, v3

    and-int/lit16 v5, v8, 0x7fff

    .line 1125
    .local v5, "j":I
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_1
    if-lt v6, v7, :cond_8

    .line 1130
    iput v7, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto/16 :goto_0

    .line 1126
    :cond_8
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    iget-object v9, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    aget-byte v9, v9, v5

    aput-byte v9, v8, v4

    .line 1127
    add-int/lit8 v8, v4, 0x1

    and-int/lit16 v4, v8, 0x7fff

    .line 1128
    add-int/lit8 v8, v5, 0x1

    and-int/lit16 v5, v8, 0x7fff

    .line 1125
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1134
    .end local v1    # "code1":I
    .end local v2    # "code2":I
    .end local v3    # "dist":I
    .end local v4    # "i":I
    .end local v5    # "j":I
    .end local v6    # "k":I
    .end local v7    # "len":I
    :cond_9
    iget v8, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    if-ge v8, v7, :cond_a

    iget v7, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1135
    .restart local v7    # "len":I
    :cond_a
    const/4 v4, 0x0

    .restart local v4    # "i":I
    iget v5, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .restart local v5    # "j":I
    :goto_2
    if-lt v4, v7, :cond_b

    .line 1142
    :goto_3
    iput v4, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 1143
    iget v8, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    sub-int/2addr v8, v7

    iput v8, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1144
    iget v8, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    if-nez v8, :cond_0

    .line 1145
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    goto/16 :goto_0

    .line 1136
    :cond_b
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v10, :cond_c

    .line 1137
    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v11, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    goto :goto_3

    .line 1140
    :cond_c
    iget-object v8, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    int-to-byte v9, v0

    aput-byte v9, v8, v5

    .line 1135
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    and-int/lit16 v5, v8, 0x7fff

    goto :goto_2
.end method

.method private startBlock()Z
    .locals 9

    .prologue
    const/4 v7, -0x1

    const/4 v8, 0x1

    .line 1156
    const/4 v3, 0x0

    .line 1160
    .local v3, "ret":Z
    const/4 v5, 0x3

    :try_start_0
    invoke-direct {p0, v5}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v0

    .line 1161
    .local v0, "blockHdr":I
    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_0

    .line 1162
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    .line 1164
    :cond_0
    ushr-int/lit8 v0, v0, 0x1

    .line 1167
    if-nez v0, :cond_c

    .line 1168
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    .line 1169
    iget-object v5, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    .local v1, "c":I
    if-ne v1, v7, :cond_2

    .line 1170
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_1

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_1
    move v4, v3

    .line 1209
    .end local v1    # "c":I
    .end local v3    # "ret":Z
    .local v4, "ret":I
    :goto_0
    return v4

    .line 1172
    .end local v4    # "ret":I
    .restart local v1    # "c":I
    .restart local v3    # "ret":Z
    :cond_2
    and-int/lit16 v5, v1, 0xff

    :try_start_1
    iput v5, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1173
    iget-object v5, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v1

    if-ne v1, v7, :cond_4

    .line 1174
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_3

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_3
    move v4, v3

    .line 1174
    .restart local v4    # "ret":I
    goto :goto_0

    .line 1176
    .end local v4    # "ret":I
    :cond_4
    :try_start_2
    iget v5, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    and-int/lit16 v6, v1, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1177
    iget-object v5, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v1

    if-ne v1, v7, :cond_6

    .line 1178
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_5

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_5
    move v4, v3

    .line 1178
    .restart local v4    # "ret":I
    goto :goto_0

    .line 1180
    .end local v4    # "ret":I
    :cond_6
    and-int/lit16 v2, v1, 0xff

    .line 1181
    .local v2, "check":I
    :try_start_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result v1

    if-ne v1, v7, :cond_8

    .line 1182
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_7

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_7
    move v4, v3

    .line 1182
    .restart local v4    # "ret":I
    goto :goto_0

    .line 1184
    .end local v4    # "ret":I
    :cond_8
    and-int/lit16 v5, v1, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v2, v5

    .line 1185
    :try_start_4
    iget v5, p0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    xor-int/lit8 v5, v5, -0x1

    const v6, 0xffff

    and-int/2addr v5, v6

    if-eq v2, v5, :cond_9

    .line 1186
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad uncompressed block length in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1188
    :cond_9
    const/4 v5, 0x0

    iput v5, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 1189
    const/4 v5, 0x0

    iput v5, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    .line 1208
    .end local v1    # "c":I
    .end local v2    # "check":I
    :cond_a
    :goto_1
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1209
    const/4 v3, 0x1

    .line 1212
    if-nez v3, :cond_b

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_b
    move v4, v3

    .line 1209
    .restart local v4    # "ret":I
    goto/16 :goto_0

    .line 1192
    .end local v4    # "ret":I
    :cond_c
    if-ne v0, v8, :cond_e

    .line 1193
    const/4 v5, 0x1

    :try_start_5
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    .line 1194
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->loadFixedCodes()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    .line 1211
    .end local v0    # "blockHdr":I
    :catchall_0
    move-exception v5

    .line 1212
    if-nez v3, :cond_d

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v6

    const-string v7, "Bad block header in flate stream"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 1216
    :cond_d
    throw v5

    .line 1197
    .restart local v0    # "blockHdr":I
    :cond_e
    const/4 v5, 0x2

    if-ne v0, v5, :cond_10

    .line 1198
    const/4 v5, 0x1

    :try_start_6
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    .line 1199
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->readDynamicCodes()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result v5

    if-nez v5, :cond_a

    .line 1200
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_f

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_f
    move v4, v3

    .line 1200
    .restart local v4    # "ret":I
    goto/16 :goto_0

    .line 1205
    .end local v4    # "ret":I
    :cond_10
    const/4 v3, 0x0

    .line 1212
    if-nez v3, :cond_11

    .line 1213
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v5

    const-string v6, "Bad block header in flate stream"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1214
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    iput-boolean v8, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    :cond_11
    move v4, v3

    .line 1205
    .restart local v4    # "ret":I
    goto/16 :goto_0
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 808
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    .line 810
    iput-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    .line 811
    iput-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    .line 812
    iput-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 813
    iput-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 814
    return-void
.end method

.method getChar()I
    .locals 3

    .prologue
    .line 822
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v1, :cond_2

    .line 823
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/StreamPredictor;->getChar()I

    move-result v0

    .line 834
    :goto_0
    return v0

    .line 826
    :cond_0
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    if-eqz v1, :cond_1

    .line 827
    const/4 v0, -0x1

    goto :goto_0

    .line 829
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->readSome()V

    .line 825
    :cond_2
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    if-eqz v1, :cond_0

    .line 831
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    iget v2, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 832
    .local v0, "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    add-int/lit8 v1, v1, 0x1

    and-int/lit16 v1, v1, 0x7fff

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 833
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_0
.end method

.method public bridge synthetic getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNextStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 1419
    const/4 v2, 0x3

    if-lt p1, v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v2, :cond_1

    .line 1425
    :cond_0
    :goto_0
    return-object v1

    .line 1422
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 1425
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/FlateDecode filter\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method getRawChar()I
    .locals 3

    .prologue
    .line 863
    :goto_0
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    if-eqz v1, :cond_0

    .line 869
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    iget v2, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 870
    .local v0, "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    add-int/lit8 v1, v1, 0x1

    and-int/lit16 v1, v1, 0x7fff

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 871
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 872
    .end local v0    # "c":I
    :goto_1
    return v0

    .line 864
    :cond_0
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    if-eqz v1, :cond_1

    .line 865
    const/4 v0, -0x1

    goto :goto_1

    .line 867
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->readSome()V

    goto :goto_0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 1432
    iget-object v0, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 3

    .prologue
    .line 843
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v1, :cond_2

    .line 844
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/StreamPredictor;->lookChar()I

    move-result v0

    .line 853
    :goto_0
    return v0

    .line 847
    :cond_0
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    if-eqz v1, :cond_1

    .line 848
    const/4 v0, -0x1

    goto :goto_0

    .line 850
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FlateStream;->readSome()V

    .line 846
    :cond_2
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    if-eqz v1, :cond_0

    .line 852
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    iget v2, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 853
    .local v0, "c":I
    goto :goto_0
.end method

.method public read([BII)I
    .locals 16
    .param p1, "outBuf"    # [B
    .param p2, "offset"    # I
    .param p3, "outLen"    # I

    .prologue
    .line 887
    const/4 v4, 0x0

    .line 888
    .local v4, "count":I
    :goto_0
    move/from16 v0, p3

    if-lt v4, v0, :cond_5

    .line 1071
    .end local v4    # "count":I
    :cond_0
    :goto_1
    return v4

    .line 890
    .restart local v4    # "count":I
    :cond_1
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v13, :cond_2

    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    if-eqz v13, :cond_2

    .line 891
    if-nez v4, :cond_0

    .line 892
    const/4 v4, -0x1

    goto :goto_1

    .line 896
    :cond_2
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    if-eqz v13, :cond_3

    .line 897
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/FlateStream;->startBlock()Z

    move-result v13

    if-nez v13, :cond_3

    .line 898
    const/4 v4, -0x1

    goto :goto_1

    .line 901
    :cond_3
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    if-eqz v13, :cond_18

    .line 902
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/pdf/FlateStream;->getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I

    move-result v2

    .local v2, "code1":I
    if-gez v2, :cond_4

    .line 903
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v13

    const-string v14, "Unexpected end of file in flate stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 904
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 905
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 906
    const/4 v4, -0x1

    goto :goto_1

    .line 908
    :cond_4
    const/16 v13, 0x100

    if-ge v2, v13, :cond_6

    .line 909
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    int-to-byte v15, v2

    aput-byte v15, v13, v14

    .line 910
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 889
    .end local v2    # "code1":I
    :cond_5
    :goto_2
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    if-eqz v13, :cond_1

    .line 1054
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_1c

    .line 1055
    add-int v13, p2, v4

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    aget-byte v14, v14, v15

    aput-byte v14, p1, v13

    .line 1056
    add-int/lit8 v4, v4, 0x1

    .line 1057
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    add-int/lit8 v13, v13, 0x1

    and-int/lit16 v13, v13, 0x7fff

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 1058
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto/16 :goto_0

    .line 911
    .restart local v2    # "code1":I
    :cond_6
    const/16 v13, 0x100

    if-ne v2, v13, :cond_7

    .line 912
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 913
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto :goto_2

    .line 915
    :cond_7
    add-int/lit16 v2, v2, -0x101

    .line 916
    sget-object v13, Lcom/cerience/reader/pdf/FlateStream;->lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v13, v13, v2

    iget v3, v13, Lcom/cerience/reader/pdf/FlateStream$Decode;->bits:I

    .line 917
    .local v3, "code2":I
    if-lez v3, :cond_8

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v3

    if-gez v3, :cond_8

    .line 918
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v13

    const-string v14, "Unexpected end of file in flate stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 919
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 920
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 921
    const/4 v4, -0x1

    goto/16 :goto_1

    .line 923
    :cond_8
    sget-object v13, Lcom/cerience/reader/pdf/FlateStream;->lengthDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v13, v13, v2

    iget v13, v13, Lcom/cerience/reader/pdf/FlateStream$Decode;->first:I

    add-int v9, v13, v3

    .line 924
    .local v9, "len":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/pdf/FlateStream;->getHuffmanCodeWord(Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;)I

    move-result v2

    if-gez v2, :cond_9

    .line 925
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v13

    const-string v14, "Unexpected end of file in flate stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 926
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 927
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 928
    const/4 v4, -0x1

    goto/16 :goto_1

    .line 930
    :cond_9
    sget-object v13, Lcom/cerience/reader/pdf/FlateStream;->distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v13, v13, v2

    iget v3, v13, Lcom/cerience/reader/pdf/FlateStream$Decode;->bits:I

    .line 931
    if-lez v3, :cond_a

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/FlateStream;->getCodeWord(I)I

    move-result v3

    if-gez v3, :cond_a

    .line 932
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v13

    const-string v14, "Unexpected end of file in flate stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 933
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 934
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 935
    const/4 v4, -0x1

    goto/16 :goto_1

    .line 937
    :cond_a
    sget-object v13, Lcom/cerience/reader/pdf/FlateStream;->distDecode:[Lcom/cerience/reader/pdf/FlateStream$Decode;

    aget-object v13, v13, v2

    iget v13, v13, Lcom/cerience/reader/pdf/FlateStream$Decode;->first:I

    add-int v5, v13, v3

    .line 938
    .local v5, "dist":I
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 939
    .local v6, "i":I
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    sub-int/2addr v13, v5

    and-int/lit16 v7, v13, 0x7fff

    .line 940
    .local v7, "j":I
    move-object/from16 v0, p0

    iput v9, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 941
    move v12, v9

    .line 942
    .local v12, "tranSize":I
    if-ge v7, v6, :cond_12

    .line 943
    const v13, 0x8000

    sub-int/2addr v13, v6

    if-ge v13, v12, :cond_b

    .line 944
    const v13, 0x8000

    sub-int v12, v13, v6

    .line 946
    :cond_b
    add-int v13, v7, v12

    if-gt v13, v6, :cond_10

    .line 948
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v6, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 968
    :cond_c
    :goto_3
    sub-int/2addr v9, v12

    .line 978
    :goto_4
    if-lez v9, :cond_5

    .line 979
    add-int v13, v6, v12

    and-int/lit16 v6, v13, 0x7fff

    .line 980
    add-int v13, v7, v12

    and-int/lit16 v7, v13, 0x7fff

    .line 981
    const v13, 0x8000

    sub-int/2addr v13, v6

    const v14, 0x8000

    sub-int/2addr v14, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 982
    add-int v13, v7, v12

    if-le v13, v6, :cond_d

    if-ge v6, v7, :cond_14

    .line 984
    :cond_d
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v6, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1004
    :cond_e
    :goto_5
    sub-int/2addr v9, v12

    .line 1005
    if-lez v9, :cond_5

    .line 1007
    add-int v13, v6, v12

    and-int/lit16 v6, v13, 0x7fff

    .line 1008
    add-int v13, v7, v12

    and-int/lit16 v7, v13, 0x7fff

    .line 1009
    move v12, v9

    .line 1010
    add-int v13, v7, v12

    if-le v13, v6, :cond_f

    if-ge v6, v7, :cond_16

    .line 1012
    :cond_f
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v6, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_2

    .line 952
    :cond_10
    sub-int v13, v6, v7

    const/4 v14, 0x1

    if-ne v13, v14, :cond_11

    .line 954
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    add-int v14, v6, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    aget-byte v15, v15, v7

    invoke-static {v13, v6, v14, v15}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_3

    .line 958
    :cond_11
    move v8, v6

    .line 959
    .local v8, "k":I
    const/4 v11, 0x0

    .line 960
    .local v11, "sizeTransferred":I
    :goto_6
    if-ge v11, v12, :cond_c

    .line 961
    sub-int v13, v8, v7

    sub-int v14, v12, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 962
    .local v10, "partTranSize":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 963
    add-int/2addr v8, v10

    .line 964
    add-int/2addr v11, v10

    goto :goto_6

    .line 971
    .end local v8    # "k":I
    .end local v10    # "partTranSize":I
    .end local v11    # "sizeTransferred":I
    :cond_12
    const v13, 0x8000

    sub-int/2addr v13, v7

    if-ge v13, v12, :cond_13

    .line 972
    const v13, 0x8000

    sub-int v12, v13, v7

    .line 974
    :cond_13
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v6, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 975
    sub-int/2addr v9, v12

    goto/16 :goto_4

    .line 988
    :cond_14
    sub-int v13, v6, v7

    const/4 v14, 0x1

    if-ne v13, v14, :cond_15

    .line 990
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    add-int v14, v6, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    aget-byte v15, v15, v7

    invoke-static {v13, v6, v14, v15}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_5

    .line 994
    :cond_15
    move v8, v6

    .line 995
    .restart local v8    # "k":I
    const/4 v11, 0x0

    .line 996
    .restart local v11    # "sizeTransferred":I
    :goto_7
    if-ge v11, v12, :cond_e

    .line 997
    sub-int v13, v8, v7

    sub-int v14, v12, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 998
    .restart local v10    # "partTranSize":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 999
    add-int/2addr v8, v10

    .line 1000
    add-int/2addr v11, v10

    goto :goto_7

    .line 1016
    .end local v8    # "k":I
    .end local v10    # "partTranSize":I
    .end local v11    # "sizeTransferred":I
    :cond_16
    sub-int v13, v6, v7

    const/4 v14, 0x1

    if-ne v13, v14, :cond_17

    .line 1018
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    add-int v14, v6, v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    aget-byte v15, v15, v7

    invoke-static {v13, v6, v14, v15}, Ljava/util/Arrays;->fill([BIIB)V

    goto/16 :goto_2

    .line 1022
    :cond_17
    move v8, v6

    .line 1023
    .restart local v8    # "k":I
    const/4 v11, 0x0

    .line 1024
    .restart local v11    # "sizeTransferred":I
    :goto_8
    if-ge v11, v12, :cond_5

    .line 1025
    sub-int v13, v8, v7

    sub-int v14, v12, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 1026
    .restart local v10    # "partTranSize":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    invoke-static {v13, v7, v14, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1027
    add-int/2addr v8, v10

    .line 1028
    add-int/2addr v11, v10

    goto :goto_8

    .line 1038
    .end local v2    # "code1":I
    .end local v3    # "code2":I
    .end local v5    # "dist":I
    .end local v6    # "i":I
    .end local v7    # "j":I
    .end local v8    # "k":I
    .end local v9    # "len":I
    .end local v10    # "partTranSize":I
    .end local v11    # "sizeTransferred":I
    .end local v12    # "tranSize":I
    :cond_18
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    const v14, 0x8000

    if-ge v13, v14, :cond_19

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1039
    .restart local v9    # "len":I
    :goto_9
    const/4 v6, 0x0

    .restart local v6    # "i":I
    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .restart local v7    # "j":I
    :goto_a
    if-lt v6, v9, :cond_1a

    .line 1046
    :goto_b
    move-object/from16 v0, p0

    iput v6, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 1047
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    sub-int/2addr v13, v9

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    .line 1048
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->blockLen:I

    if-nez v13, :cond_5

    .line 1049
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    goto/16 :goto_2

    .line 1038
    .end local v6    # "i":I
    .end local v7    # "j":I
    .end local v9    # "len":I
    :cond_19
    const v9, 0x8000

    goto :goto_9

    .line 1040
    .restart local v6    # "i":I
    .restart local v7    # "j":I
    .restart local v9    # "len":I
    :cond_1a
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    const/4 v13, -0x1

    if-ne v1, v13, :cond_1b

    .line 1041
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    goto :goto_b

    .line 1044
    :cond_1b
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    int-to-byte v14, v1

    aput-byte v14, v13, v7

    .line 1039
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v13, v7, 0x1

    and-int/lit16 v7, v13, 0x7fff

    goto :goto_a

    .line 1060
    .end local v1    # "c":I
    .end local v6    # "i":I
    .end local v7    # "j":I
    .end local v9    # "len":I
    :cond_1c
    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 1061
    .restart local v12    # "tranSize":I
    const v13, 0x8000

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    sub-int/2addr v13, v14

    if-ge v13, v12, :cond_1d

    .line 1062
    const v13, 0x8000

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    sub-int v12, v13, v14

    .line 1063
    :cond_1d
    sub-int v13, p3, v4

    if-ge v13, v12, :cond_1e

    .line 1064
    sub-int v12, p3, v4

    .line 1065
    :cond_1e
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    add-int v15, p2, v4

    move-object/from16 v0, p1

    invoke-static {v13, v14, v0, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1066
    add-int/2addr v4, v12

    .line 1067
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    add-int/2addr v13, v12

    and-int/lit16 v13, v13, 0x7fff

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 1068
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    sub-int/2addr v13, v12

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    goto/16 :goto_0
.end method

.method public reset()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v3, -0x1

    const/4 v4, 0x0

    .line 765
    const v2, 0x8000

    new-array v2, v2, [B

    iput-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->buf:[B

    .line 766
    const/16 v2, 0x13e

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->codeLengths:[I

    .line 767
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->litCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 768
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->distCodeTab:Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;

    .line 770
    iput v4, p0, Lcom/cerience/reader/pdf/FlateStream;->index:I

    .line 771
    iput v4, p0, Lcom/cerience/reader/pdf/FlateStream;->remain:I

    .line 772
    iput v4, p0, Lcom/cerience/reader/pdf/FlateStream;->codeBuf:I

    .line 773
    iput v4, p0, Lcom/cerience/reader/pdf/FlateStream;->codeSize:I

    .line 774
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/FlateStream;->compressedBlock:Z

    .line 775
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->endOfBlock:Z

    .line 776
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    .line 778
    iget-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 782
    iget-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 783
    .local v0, "cmf":I
    iget-object v2, p0, Lcom/cerience/reader/pdf/FlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .line 784
    .local v1, "flg":I
    if-eq v0, v3, :cond_0

    if-ne v1, v3, :cond_1

    .line 801
    :cond_0
    :goto_0
    return-void

    .line 787
    :cond_1
    and-int/lit8 v2, v0, 0xf

    const/16 v3, 0x8

    if-eq v2, v3, :cond_2

    .line 788
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v2

    const-string v3, "Unknown compression method in flate stream"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 791
    :cond_2
    shl-int/lit8 v2, v0, 0x8

    add-int/2addr v2, v1

    rem-int/lit8 v2, v2, 0x1f

    if-eqz v2, :cond_3

    .line 792
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v2

    const-string v3, "Bad FCHECK in flate stream"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 795
    :cond_3
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_4

    .line 796
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/FlateStream;->getPos()I

    move-result v2

    const-string v3, "FDICT bit set in flate stream"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 800
    :cond_4
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/FlateStream;->eof:Z

    goto :goto_0
.end method
