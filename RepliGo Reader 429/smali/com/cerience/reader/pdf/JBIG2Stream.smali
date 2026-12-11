.class Lcom/cerience/reader/pdf/JBIG2Stream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;,
        Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    }
.end annotation


# static fields
.field public static final JBIG2READERROR:I = 0x7fffffff

.field static final contextSize:[I

.field private static final huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableB:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableC:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableD:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableE:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableF:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableG:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableH:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableI:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableJ:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableK:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableL:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableM:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field private static final huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field static final jbig2HuffmanEOT:I = -0x1

.field static final jbig2HuffmanLOW:I = -0x3

.field static final jbig2HuffmanOOB:I = -0x2

.field static final jbig2SegBitmap:I = 0x0

.field static final jbig2SegCodeTable:I = 0x3

.field static final jbig2SegPatternDict:I = 0x2

.field static final jbig2SegSymbolDict:I = 0x1

.field static final refContextSize:[I


# instance fields
.field arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

.field bRasterized:Z

.field curPageH:I

.field curStr:Lcom/cerience/reader/pdf/PDFStream;

.field dataEnd:I

.field dataPtr:I

.field defCombOp:I

.field genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field globalSegments:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;",
            ">;"
        }
    .end annotation
.end field

.field globalsStream:Ljava/lang/Object;

.field huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

.field iaaiStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iadhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iadsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iadwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iaexStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iafsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iaitStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iardhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iardwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field iariStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

.field pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

.field pageData:[B

.field pageDefPixel:I

.field pageH:I

.field pageW:I

.field refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field runBuffer:[S

.field runBufferSize:I

.field runLineOne:[S

.field runLineSize:I

.field runLineTwo:[S

.field runLineZero:[S

.field segments:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .prologue
    const/4 v11, 0x2

    const/4 v10, 0x4

    const/4 v9, 0x6

    const/4 v8, 0x5

    const/4 v7, 0x0

    .line 28
    new-array v0, v10, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->contextSize:[I

    .line 29
    new-array v0, v11, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refContextSize:[I

    .line 58
    new-array v0, v8, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 59
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2, v10, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 60
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x10

    const/16 v4, 0x8

    invoke-direct {v2, v3, v11, v4, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 61
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x110

    const/4 v3, 0x3

    const/16 v4, 0x10

    invoke-direct {v1, v2, v3, v4, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 62
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const v3, 0x10110

    const/4 v4, 0x3

    const/16 v5, 0x20

    const/4 v6, 0x7

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 63
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x1

    invoke-direct {v1, v7, v7, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 58
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 66
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 67
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 68
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v11, v7, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 69
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    invoke-direct {v1, v11, v2, v7, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 70
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/4 v4, 0x3

    const/16 v5, 0xe

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 71
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xb

    const/16 v3, 0x1e

    invoke-direct {v1, v2, v8, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 72
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x4b

    const/16 v3, 0x20

    const/16 v4, 0x3e

    invoke-direct {v1, v2, v9, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 73
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x2

    const/16 v3, 0x3f

    invoke-direct {v1, v7, v9, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 74
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 66
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableB:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 77
    const/16 v0, 0xa

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 78
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 79
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v11, v7, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 80
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    invoke-direct {v1, v11, v2, v7, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 81
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/4 v4, 0x3

    const/16 v5, 0xe

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 82
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xb

    const/16 v3, 0x1e

    invoke-direct {v1, v2, v8, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 83
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x2

    const/16 v3, 0x3e

    invoke-direct {v1, v7, v9, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 84
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x4b

    const/4 v3, 0x7

    const/16 v4, 0x20

    const/16 v5, 0xfe

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 85
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x100

    const/16 v4, 0x8

    const/16 v5, 0x8

    const/16 v6, 0xfe

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 86
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x101

    const/16 v4, 0x8

    const/4 v5, -0x3

    const/16 v6, 0xff

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 87
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 77
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableC:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 90
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 91
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 92
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-direct {v2, v11, v11, v7, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 93
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3, v7, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 94
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/16 v4, 0xe

    invoke-direct {v2, v10, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 95
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xc

    const/16 v3, 0x1e

    invoke-direct {v1, v2, v8, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 96
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x4c

    const/16 v3, 0x20

    const/16 v4, 0x1f

    invoke-direct {v1, v2, v8, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 97
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x1

    invoke-direct {v1, v7, v7, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    .line 90
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableD:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 100
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 101
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 102
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-direct {v2, v11, v11, v7, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 103
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3, v7, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 104
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/16 v4, 0xe

    invoke-direct {v2, v10, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 105
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xc

    const/16 v3, 0x1e

    invoke-direct {v1, v2, v8, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 106
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x4c

    const/16 v3, 0x20

    const/16 v4, 0x3e

    invoke-direct {v1, v2, v9, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 107
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0xff

    const/4 v3, 0x7

    const/16 v4, 0x8

    const/16 v5, 0x7e

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 108
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x100

    const/4 v4, 0x7

    const/4 v5, -0x3

    const/16 v6, 0x7f

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 109
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 100
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableE:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 112
    const/16 v0, 0xf

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 113
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x7

    invoke-direct {v1, v7, v11, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 114
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x80

    const/4 v4, 0x3

    const/4 v5, 0x7

    invoke-direct {v2, v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 115
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x100

    const/4 v3, 0x3

    const/16 v4, 0x8

    const/4 v5, 0x3

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 116
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x400

    const/16 v4, 0x9

    const/16 v5, 0x8

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 117
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x200

    const/16 v3, 0x8

    const/16 v4, 0x9

    invoke-direct {v1, v2, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 118
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x100

    const/4 v3, 0x7

    const/16 v4, 0xa

    invoke-direct {v1, v2, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 119
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x20

    const/16 v3, 0xb

    invoke-direct {v1, v2, v10, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 120
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x200

    const/16 v4, 0x9

    const/16 v5, 0xc

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 121
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x400

    const/16 v4, 0xa

    const/16 v5, 0xd

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 122
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x800

    const/16 v4, 0xa

    const/16 v5, 0x1c

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 123
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x80

    const/16 v4, 0x1d

    invoke-direct {v2, v3, v8, v9, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 124
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x40

    const/16 v4, 0x1e

    invoke-direct {v2, v3, v8, v8, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 125
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x801

    const/4 v4, -0x3

    const/16 v5, 0x3e

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 126
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x800

    const/16 v4, 0x20

    const/16 v5, 0x3f

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 127
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 112
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableF:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 130
    const/16 v0, 0x10

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 131
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x200

    const/4 v3, 0x3

    const/16 v4, 0x8

    invoke-direct {v1, v2, v3, v4, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 132
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x100

    const/4 v4, 0x3

    const/16 v5, 0x8

    const/4 v6, 0x1

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 133
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x200

    const/4 v3, 0x3

    const/16 v4, 0x9

    invoke-direct {v1, v2, v3, v4, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 134
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x400

    const/4 v4, 0x3

    const/16 v5, 0xa

    const/4 v6, 0x3

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 135
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x400

    const/16 v3, 0x9

    const/16 v4, 0x8

    invoke-direct {v1, v2, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 136
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x100

    const/4 v3, 0x7

    const/16 v4, 0x9

    invoke-direct {v1, v2, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 137
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, -0x20

    const/16 v3, 0xa

    invoke-direct {v1, v2, v10, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 138
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0xb

    invoke-direct {v2, v7, v10, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 139
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x80

    const/4 v4, 0x7

    const/16 v5, 0xc

    invoke-direct {v2, v3, v10, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 140
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x80

    const/16 v4, 0x1a

    invoke-direct {v2, v3, v8, v9, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 141
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x40

    const/16 v4, 0x1b

    invoke-direct {v2, v3, v8, v8, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 142
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x20

    const/16 v4, 0x1c

    invoke-direct {v2, v3, v8, v8, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 143
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x40

    const/16 v4, 0x1d

    invoke-direct {v2, v3, v8, v9, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 144
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x401

    const/4 v4, -0x3

    const/16 v5, 0x1e

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 145
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x800

    const/16 v4, 0x20

    const/16 v5, 0x1f

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 146
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 130
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableG:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 149
    const/16 v0, 0x16

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 150
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v11, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 151
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x2

    const/4 v4, 0x1

    invoke-direct {v2, v7, v11, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 152
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    invoke-direct {v1, v10, v2, v10, v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 153
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    const/16 v4, 0xa

    invoke-direct {v2, v3, v10, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 154
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x16

    const/16 v3, 0xb

    invoke-direct {v1, v2, v10, v10, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 155
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x26

    const/16 v3, 0xc

    invoke-direct {v1, v2, v10, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 156
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x1a

    invoke-direct {v1, v11, v8, v7, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 157
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x46

    const/16 v4, 0x1b

    invoke-direct {v2, v3, v8, v9, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 158
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x86

    const/4 v4, 0x7

    const/16 v5, 0x1c

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 159
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/16 v4, 0x3a

    invoke-direct {v2, v3, v9, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 160
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x14

    const/4 v4, 0x1

    const/16 v5, 0x3b

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 161
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x106

    const/4 v4, 0x7

    const/16 v5, 0x3c

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 162
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x286

    const/16 v4, 0xa

    const/16 v5, 0x3d

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 163
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x2

    const/4 v4, 0x7

    const/16 v5, 0x7c

    invoke-direct {v2, v3, v4, v7, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 164
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x186

    const/4 v4, 0x7

    const/16 v5, 0x8

    const/16 v6, 0x7d

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 165
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0xf

    const/16 v4, 0x8

    const/4 v5, 0x3

    const/16 v6, 0xfc

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 166
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x5

    const/16 v4, 0x8

    const/4 v5, 0x1

    const/16 v6, 0xfd

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 167
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x7

    const/16 v4, 0x9

    const/4 v5, 0x1

    const/16 v6, 0x1fc

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 168
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x3

    const/16 v4, 0x9

    const/16 v5, 0x1fd

    invoke-direct {v2, v3, v4, v7, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 169
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x10

    const/16 v4, 0x9

    const/4 v5, -0x3

    const/16 v6, 0x1fe

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 170
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x686

    const/16 v4, 0x9

    const/16 v5, 0x20

    const/16 v6, 0x1ff

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 171
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 149
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableH:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 174
    const/16 v0, 0x17

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 175
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x2

    invoke-direct {v1, v7, v11, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 176
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    const/4 v4, 0x3

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 177
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x3

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 178
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x7

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4, v8, v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 179
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x3

    const/4 v3, 0x1

    const/16 v4, 0xa

    invoke-direct {v1, v2, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 180
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x2b

    const/16 v3, 0xb

    invoke-direct {v1, v2, v10, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 181
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x4b

    const/16 v3, 0xc

    invoke-direct {v1, v2, v10, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 182
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/16 v5, 0x1a

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 183
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x8b

    const/4 v4, 0x7

    const/16 v5, 0x1b

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 184
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x10b

    const/16 v4, 0x8

    const/16 v5, 0x1c

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 185
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    const/16 v4, 0x3a

    invoke-direct {v2, v8, v9, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 186
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x27

    const/16 v4, 0x3b

    invoke-direct {v2, v3, v9, v11, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 187
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x20b

    const/16 v4, 0x8

    const/16 v5, 0x3c

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 188
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x50b

    const/16 v4, 0xb

    const/16 v5, 0x3d

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 189
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x5

    const/4 v4, 0x7

    const/4 v5, 0x1

    const/16 v6, 0x7c

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 190
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x30b

    const/4 v4, 0x7

    const/16 v5, 0x9

    const/16 v6, 0x7d

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 191
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x1f

    const/16 v4, 0x8

    const/16 v5, 0xfc

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 192
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0xb

    const/16 v4, 0x8

    const/16 v5, 0xfd

    invoke-direct {v2, v3, v4, v11, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 193
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0xf

    const/16 v4, 0x9

    const/16 v5, 0x1fc

    invoke-direct {v2, v3, v4, v11, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 194
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x7

    const/16 v4, 0x9

    const/4 v5, 0x1

    const/16 v6, 0x1fd

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 195
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x20

    const/16 v4, 0x9

    const/4 v5, -0x3

    const/16 v6, 0x1fe

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 196
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0xd0b

    const/16 v4, 0x9

    const/16 v5, 0x20

    const/16 v6, 0x1ff

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 197
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 174
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableI:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 200
    const/16 v0, 0x16

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 201
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v11, v11, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 202
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    invoke-direct {v2, v9, v11, v9, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 203
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x2

    invoke-direct {v1, v7, v11, v2, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 204
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x3

    const/16 v4, 0x18

    invoke-direct {v2, v3, v8, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 205
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x19

    invoke-direct {v1, v11, v8, v7, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 206
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x46

    const/16 v3, 0x1a

    invoke-direct {v1, v2, v8, v8, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 207
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/16 v3, 0x36

    invoke-direct {v1, v2, v9, v7, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 208
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x66

    const/16 v4, 0x37

    invoke-direct {v2, v3, v9, v8, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 209
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x86

    const/16 v4, 0x38

    invoke-direct {v2, v3, v9, v9, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 210
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0xc6

    const/4 v4, 0x7

    const/16 v5, 0x39

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 211
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x146

    const/16 v4, 0x8

    const/16 v5, 0x3a

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 212
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x246

    const/16 v4, 0x9

    const/16 v5, 0x3b

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 213
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x446

    const/16 v4, 0xa

    const/16 v5, 0x3c

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 214
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x15

    const/4 v4, 0x7

    const/16 v5, 0x7a

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 215
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x4

    const/4 v4, 0x7

    const/16 v5, 0x7b

    invoke-direct {v2, v3, v4, v7, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 216
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x7

    const/16 v4, 0x7c

    invoke-direct {v2, v10, v3, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 217
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x846

    const/4 v4, 0x7

    const/16 v5, 0xb

    const/16 v6, 0x7d

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 218
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x5

    const/16 v4, 0x8

    const/16 v5, 0xfc

    invoke-direct {v2, v3, v4, v7, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 219
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x8

    const/16 v4, 0xfd

    invoke-direct {v2, v8, v3, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 220
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x16

    const/16 v4, 0x8

    const/4 v5, -0x3

    const/16 v6, 0xfe

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 221
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x1046

    const/16 v4, 0x8

    const/16 v5, 0x20

    const/16 v6, 0xff

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 222
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 200
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableJ:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 225
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 226
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 227
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    invoke-direct {v2, v11, v11, v3, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 228
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xc

    invoke-direct {v1, v10, v10, v7, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 229
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    const/16 v4, 0xd

    invoke-direct {v2, v8, v10, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 230
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x7

    const/4 v3, 0x1

    const/16 v4, 0x1c

    invoke-direct {v1, v2, v8, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 231
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x9

    const/16 v3, 0x1d

    invoke-direct {v1, v2, v8, v11, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 232
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xd

    const/16 v3, 0x3c

    invoke-direct {v1, v2, v9, v11, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 233
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x11

    const/4 v4, 0x7

    const/16 v5, 0x7a

    invoke-direct {v2, v3, v4, v11, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 234
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x15

    const/4 v4, 0x7

    const/4 v5, 0x3

    const/16 v6, 0x7b

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 235
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x1d

    const/4 v4, 0x7

    const/16 v5, 0x7c

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 236
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x2d

    const/4 v4, 0x7

    const/16 v5, 0x7d

    invoke-direct {v2, v3, v4, v8, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 237
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x4d

    const/4 v4, 0x7

    const/16 v5, 0x7e

    invoke-direct {v2, v3, v4, v9, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 238
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x8d

    const/4 v4, 0x7

    const/16 v5, 0x20

    const/16 v6, 0x7f

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 239
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 225
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableK:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 242
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 243
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 244
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-direct {v2, v11, v11, v7, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 245
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/4 v3, 0x3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 246
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x1c

    invoke-direct {v2, v8, v8, v7, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 247
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/16 v3, 0x1d

    invoke-direct {v1, v9, v8, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 248
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x8

    const/4 v3, 0x1

    const/16 v4, 0x3c

    invoke-direct {v1, v2, v9, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 249
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xa

    const/4 v3, 0x7

    const/16 v4, 0x7a

    invoke-direct {v1, v2, v3, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 250
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0xb

    const/4 v4, 0x7

    const/4 v5, 0x1

    const/16 v6, 0x7b

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 251
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0xd

    const/4 v4, 0x7

    const/16 v5, 0x7c

    invoke-direct {v2, v3, v4, v11, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 252
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x11

    const/4 v4, 0x7

    const/4 v5, 0x3

    const/16 v6, 0x7d

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 253
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x19

    const/4 v4, 0x7

    const/16 v5, 0x7e

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 254
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x29

    const/16 v4, 0x8

    const/16 v5, 0xfe

    invoke-direct {v2, v3, v4, v8, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 255
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x49

    const/16 v4, 0x8

    const/16 v5, 0x20

    const/16 v6, 0xff

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 256
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 242
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableL:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 259
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 260
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 261
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    invoke-direct {v2, v11, v3, v7, v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 262
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x7

    const/4 v3, 0x3

    const/4 v4, 0x3

    invoke-direct {v1, v2, v3, v4, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 263
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x3

    const/16 v4, 0xc

    invoke-direct {v2, v3, v10, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 264
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/16 v3, 0xd

    invoke-direct {v1, v8, v10, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 265
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0x1c

    invoke-direct {v1, v10, v8, v7, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 266
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xf

    const/4 v3, 0x1

    const/16 v4, 0x3a

    invoke-direct {v1, v2, v9, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 267
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x11

    const/16 v4, 0x3b

    invoke-direct {v2, v3, v9, v11, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 268
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x15

    const/4 v4, 0x3

    const/16 v5, 0x3c

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 269
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x1d

    const/16 v4, 0x3d

    invoke-direct {v2, v3, v9, v10, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 270
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x2d

    const/16 v4, 0x3e

    invoke-direct {v2, v3, v9, v8, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 271
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x4d

    const/4 v4, 0x7

    const/16 v5, 0x7e

    invoke-direct {v2, v3, v4, v9, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 272
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x8d

    const/4 v4, 0x7

    const/16 v5, 0x20

    const/16 v6, 0x7f

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 273
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 259
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableM:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 276
    new-array v0, v9, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 277
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 278
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x2

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4, v7, v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 279
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x1

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3, v7, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 280
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, 0x1

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4, v7, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 281
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/4 v3, 0x7

    invoke-direct {v1, v11, v2, v7, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 282
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x1

    invoke-direct {v1, v7, v7, v2, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 276
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 285
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 286
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2, v7, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v7

    const/4 v1, 0x1

    .line 287
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4, v7, v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 288
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3, v7, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v11

    const/4 v1, 0x3

    .line 289
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x2

    const/16 v4, 0xc

    invoke-direct {v2, v3, v10, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 290
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v2, 0xd

    invoke-direct {v1, v11, v10, v7, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v10

    .line 291
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, -0x4

    const/4 v3, 0x1

    const/16 v4, 0x1c

    invoke-direct {v1, v2, v8, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v8

    .line 292
    new-instance v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/16 v4, 0x1d

    invoke-direct {v1, v2, v8, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v1, v0, v9

    const/4 v1, 0x7

    .line 293
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x8

    const/16 v4, 0x3c

    invoke-direct {v2, v3, v9, v11, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 294
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x3d

    invoke-direct {v2, v8, v9, v11, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 295
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x18

    const/4 v4, 0x7

    const/16 v5, 0x7c

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 296
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x9

    const/4 v4, 0x7

    const/16 v5, 0x7d

    invoke-direct {v2, v3, v4, v10, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 297
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, -0x19

    const/4 v4, 0x7

    const/4 v5, -0x3

    const/16 v6, 0x7e

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 298
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v3, 0x19

    const/4 v4, 0x7

    const/16 v5, 0x20

    const/16 v6, 0x7f

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 299
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v3, -0x1

    invoke-direct {v2, v7, v7, v3, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v2, v0, v1

    .line 285
    sput-object v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 612
    return-void

    .line 28
    :array_0
    .array-data 4
        0x10
        0xd
        0xa
        0xa
    .end array-data

    .line 29
    :array_1
    .array-data 4
        0xd
        0xa
    .end array-data
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;Ljava/lang/Object;)V
    .locals 2
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "globalsA"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 1284
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1285
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 1287
    iput-object p2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalsStream:Ljava/lang/Object;

    .line 1288
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    .line 1289
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 1290
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    .line 1291
    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    .line 1292
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    .line 1293
    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    .line 1294
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    .line 1295
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    .line 1296
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 1297
    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    .line 1298
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    .line 1299
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1387
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    .line 1389
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    .line 1390
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1391
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1392
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1393
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1394
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaexStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1395
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaaiStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1396
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1397
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaitStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1398
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iafsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1399
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1400
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1401
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1402
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1403
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1404
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iariStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1405
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1406
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    .line 1407
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    .line 1409
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 1410
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    .line 1411
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    .line 1412
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    .line 1413
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    .line 1414
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    .line 1415
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    .line 1416
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    .line 1417
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 1418
    return-void
.end method

.method discardSegment(I)V
    .locals 3
    .param p1, "segNum"    # I

    .prologue
    .line 3702
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 3709
    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    .line 3716
    :goto_2
    return-void

    .line 3703
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    .line 3704
    .local v1, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getSegNum()I

    move-result v2

    if-ne v2, p1, :cond_1

    .line 3705
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->removeElementAt(I)V

    goto :goto_2

    .line 3702
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3710
    .end local v1    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    .line 3711
    .restart local v1    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getSegNum()I

    move-result v2

    if-ne v2, p1, :cond_3

    .line 3712
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->removeElementAt(I)V

    goto :goto_2

    .line 3709
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .locals 3
    .param p1, "segNum"    # I

    .prologue
    .line 3683
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 3689
    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    .line 3695
    const/4 v1, 0x0

    :cond_0
    return-object v1

    .line 3684
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    .line 3685
    .local v1, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getSegNum()I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 3683
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3690
    .end local v1    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    .line 3691
    .restart local v1    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getSegNum()I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 3689
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method getChar()I
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 1421
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    if-nez v0, :cond_0

    .line 1422
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->defCombOp:I

    const/4 v6, 0x0

    move-object v0, p0

    move v4, v3

    move v5, v3

    move v7, v3

    move v8, v3

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToBinary(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIILcom/cerience/reader/render/PDFObserver;II)V

    .line 1423
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    .line 1425
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    if-ge v0, v1, :cond_1

    .line 1426
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    aget-byte v0, v0, v1

    xor-int/lit16 v0, v0, 0xff

    and-int/lit16 v0, v0, 0xff

    .line 1428
    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 1584
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method isFastDecode(ZIZZ[I[I)Z
    .locals 8
    .param p1, "mmr"    # Z
    .param p2, "templ"    # I
    .param p3, "tpgdOn"    # Z
    .param p4, "useSkip"    # Z
    .param p5, "atx"    # [I
    .param p6, "aty"    # [I

    .prologue
    const/4 v7, 0x3

    const/4 v6, -0x1

    const/4 v5, -0x2

    const/4 v4, 0x2

    const/4 v3, 0x0

    .line 2783
    const/4 v0, 0x0

    .line 2784
    .local v0, "fast":Z
    if-nez p1, :cond_0

    if-nez p3, :cond_0

    if-nez p4, :cond_0

    .line 2785
    packed-switch p2, :pswitch_data_0

    .line 2800
    :cond_0
    :goto_0
    :pswitch_0
    return v0

    .line 2787
    :pswitch_1
    aget v1, p5, v3

    if-ne v1, v7, :cond_0

    const/4 v1, 0x1

    aget v1, p5, v1

    const/4 v2, -0x3

    if-ne v1, v2, :cond_0

    aget v1, p5, v4

    if-ne v1, v4, :cond_0

    aget v1, p5, v7

    if-ne v1, v5, :cond_0

    aget v1, p6, v3

    if-ne v1, v6, :cond_0

    const/4 v1, 0x1

    aget v1, p6, v1

    if-ne v1, v6, :cond_0

    aget v1, p6, v4

    if-ne v1, v5, :cond_0

    aget v1, p6, v7

    if-ne v1, v5, :cond_0

    .line 2788
    const/4 v0, 0x1

    .line 2790
    goto :goto_0

    .line 2792
    :pswitch_2
    aget v1, p5, v3

    if-ne v1, v4, :cond_0

    aget v1, p6, v3

    if-ne v1, v6, :cond_0

    .line 2793
    const/4 v0, 0x1

    .line 2795
    goto :goto_0

    .line 2785
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method lookChar()I
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 1432
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    if-nez v0, :cond_0

    .line 1433
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->defCombOp:I

    const/4 v6, 0x0

    move-object v0, p0

    move v4, v3

    move v5, v3

    move v7, v3

    move v8, v3

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToBinary(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIILcom/cerience/reader/render/PDFObserver;II)V

    .line 1434
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    .line 1436
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    if-ge v0, v1, :cond_1

    .line 1437
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    aget-byte v0, v0, v1

    xor-int/lit16 v0, v0, 0xff

    and-int/lit16 v0, v0, 0xff

    .line 1439
    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method rasterizeBitmapToBinary(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIILcom/cerience/reader/render/PDFObserver;II)V
    .locals 18
    .param p1, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p2, "combOpA"    # I
    .param p3, "xOffset"    # I
    .param p4, "yOffset"    # I
    .param p5, "offsetA"    # I
    .param p6, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p7, "startPercent"    # I
    .param p8, "stopPercent"    # I

    .prologue
    .line 1561
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    if-eqz v1, :cond_0

    .line 1562
    const/4 v15, 0x0

    .local v15, "j":I
    :goto_0
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v15, v1, :cond_3

    .line 1567
    .end local v15    # "j":I
    :cond_0
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    if-eqz v1, :cond_1

    .line 1568
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget v1, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    add-int/lit8 v1, v1, 0x7

    div-int/lit8 v16, v1, 0x8

    .line 1569
    .local v16, "outImageWidth":I
    mul-int v1, p4, v16

    div-int/lit8 v2, p3, 0x8

    add-int/2addr v1, v2

    add-int v6, v1, p5

    .line 1570
    .local v6, "bitmapPtr":I
    rem-int/lit8 v7, p3, 0x8

    .line 1571
    .local v7, "pixOffset":I
    const/4 v3, 0x0

    .line 1572
    .local v3, "runPtr":I
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    move-object/from16 v0, p1

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lt v14, v1, :cond_4

    .line 1578
    .end local v3    # "runPtr":I
    .end local v6    # "bitmapPtr":I
    .end local v7    # "pixOffset":I
    .end local v14    # "i":I
    .end local v16    # "outImageWidth":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v0, p1

    if-eq v0, v1, :cond_2

    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-eqz v1, :cond_2

    .line 1579
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v9, p1

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p2

    move-object/from16 v13, p6

    invoke-virtual/range {v8 .. v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combine(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIILcom/cerience/reader/render/PDFObserver;)V

    .line 1581
    :cond_2
    return-void

    .line 1563
    .restart local v15    # "j":I
    :cond_3
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    invoke-virtual {v1, v15}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;

    .line 1564
    .local v17, "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->bitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v0, v17

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->combOp:I

    move-object/from16 v0, v17

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->x:I

    add-int v4, p3, v1

    move-object/from16 v0, v17

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->y:I

    add-int v5, p4, v1

    move-object/from16 v1, p0

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToBinary(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIILcom/cerience/reader/render/PDFObserver;II)V

    .line 1562
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 1574
    .end local v15    # "j":I
    .end local v17    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    .restart local v3    # "runPtr":I
    .restart local v6    # "bitmapPtr":I
    .restart local v7    # "pixOffset":I
    .restart local v14    # "i":I
    .restart local v16    # "outImageWidth":I
    :cond_4
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget-object v5, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLine([SII[BII)I

    move-result v1

    add-int/2addr v3, v1

    .line 1575
    add-int v6, v6, v16

    .line 1572
    add-int/lit8 v14, v14, 0x1

    goto :goto_1
.end method

.method rasterizeBitmapToGray(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[BIIIILcom/cerience/reader/render/PDFObserver;II)V
    .locals 22
    .param p1, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p2, "xOffset"    # I
    .param p3, "yOffset"    # I
    .param p4, "outImageData"    # [B
    .param p5, "offsetA"    # I
    .param p6, "widthA"    # I
    .param p7, "heightA"    # I
    .param p8, "scaleFactor"    # I
    .param p9, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p10, "startPercent"    # I
    .param p11, "stopPercent"    # I

    .prologue
    .line 1510
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    if-eqz v2, :cond_0

    .line 1511
    const/16 v18, 0x0

    .local v18, "j":I
    :goto_0
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    move/from16 v0, v18

    if-lt v0, v2, :cond_3

    .line 1516
    .end local v18    # "j":I
    :cond_0
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    if-eqz v2, :cond_1

    .line 1518
    add-int/lit8 v2, p8, -0x1

    add-int v2, v2, p6

    div-int v9, v2, p8

    .line 1519
    .local v9, "outImageWidth":I
    const/4 v4, 0x0

    .line 1520
    .local v4, "runPtr":I
    const/16 v17, 0x0

    .local v17, "i":I
    :goto_1
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v0, v17

    if-lt v0, v2, :cond_4

    .line 1534
    .end local v4    # "runPtr":I
    .end local v9    # "outImageWidth":I
    .end local v17    # "i":I
    :cond_1
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-eqz v2, :cond_2

    .line 1536
    add-int/lit8 v2, p8, -0x1

    add-int v2, v2, p6

    div-int v9, v2, p8

    .line 1537
    .restart local v9    # "outImageWidth":I
    const/4 v11, 0x0

    .line 1538
    .local v11, "inPtr":I
    div-int v20, p2, p8

    .line 1539
    .local v20, "xx":I
    const/16 v17, 0x0

    .restart local v17    # "i":I
    :goto_2
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v0, v17

    if-lt v0, v2, :cond_7

    .line 1554
    .end local v9    # "outImageWidth":I
    .end local v11    # "inPtr":I
    .end local v17    # "i":I
    .end local v20    # "xx":I
    :cond_2
    return-void

    .line 1512
    .restart local v18    # "j":I
    :cond_3
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    move/from16 v0, v18

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;

    .line 1513
    .local v19, "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->bitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v0, v19

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->x:I

    add-int v4, p2, v2

    move-object/from16 v0, v19

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->y:I

    add-int v5, p3, v2

    move-object/from16 v2, p0

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    invoke-virtual/range {v2 .. v13}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToGray(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[BIIIILcom/cerience/reader/render/PDFObserver;II)V

    .line 1511
    add-int/lit8 v18, v18, 0x1

    goto :goto_0

    .line 1522
    .end local v18    # "j":I
    .end local v19    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    .restart local v4    # "runPtr":I
    .restart local v9    # "outImageWidth":I
    .restart local v17    # "i":I
    :cond_4
    add-int v21, p3, v17

    .line 1523
    .local v21, "yy":I
    if-ltz v21, :cond_5

    move/from16 v0, v21

    move/from16 v1, p7

    if-ge v0, v1, :cond_5

    .line 1524
    div-int v2, v21, p8

    mul-int/2addr v2, v9

    add-int v7, v2, p5

    .line 1525
    .local v7, "outPtr":I
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v2, p0

    move-object/from16 v6, p4

    move/from16 v8, p2

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLineToGray([SII[BIIII)I

    move-result v2

    add-int/2addr v4, v2

    .line 1527
    .end local v7    # "outPtr":I
    :cond_5
    rem-int/lit8 v2, v17, 0x8

    if-nez v2, :cond_6

    .line 1528
    if-eqz p9, :cond_6

    invoke-interface/range {p9 .. p9}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1520
    :cond_6
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_1

    .line 1541
    .end local v4    # "runPtr":I
    .end local v21    # "yy":I
    .restart local v11    # "inPtr":I
    .restart local v20    # "xx":I
    :cond_7
    add-int v21, p3, v17

    .line 1542
    .restart local v21    # "yy":I
    if-ltz v21, :cond_8

    move/from16 v0, v21

    move/from16 v1, p7

    if-ge v0, v1, :cond_8

    .line 1543
    div-int v2, v21, p8

    mul-int/2addr v2, v9

    add-int v2, v2, v20

    add-int v7, v2, p5

    .line 1544
    .restart local v7    # "outPtr":I
    move-object/from16 v0, p1

    iget-object v10, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    move-object/from16 v0, p1

    iget v12, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    const/16 v16, 0x1

    move-object/from16 v13, p4

    move v14, v7

    move/from16 v15, p8

    invoke-static/range {v10 .. v16}, Lcom/cerience/reader/pdf/EncImageObj;->downsampleBinaryLineToGray([BII[BIIZ)V

    .line 1546
    .end local v7    # "outPtr":I
    :cond_8
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    add-int/2addr v11, v2

    .line 1547
    rem-int/lit8 v2, v17, 0x8

    if-nez v2, :cond_9

    .line 1548
    if-eqz p9, :cond_9

    invoke-interface/range {p9 .. p9}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1539
    :cond_9
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_2
.end method

.method rasterizeRunLine([SII[BII)I
    .locals 11
    .param p1, "runs"    # [S
    .param p2, "runsPtr"    # I
    .param p3, "width"    # I
    .param p4, "bitmapData"    # [B
    .param p5, "bitmapDataPtr"    # I
    .param p6, "pixOffset"    # I

    .prologue
    .line 2869
    move v2, p2

    .line 2870
    .local v2, "ptr":I
    move/from16 v6, p6

    .line 2871
    .local v6, "x":I
    add-int v7, p6, p3

    .line 2872
    .local v7, "xStop":I
    :cond_0
    :goto_0
    if-lt v6, v7, :cond_1

    .line 2897
    sub-int v8, v2, p2

    return v8

    .line 2874
    :cond_1
    aget-short v8, p1, v2

    add-int/2addr v6, v8

    .line 2875
    add-int/lit8 v2, v2, 0x1

    .line 2876
    if-ge v6, v7, :cond_0

    .line 2877
    aget-short v3, p1, v2

    .line 2878
    .local v3, "runLength":I
    add-int/lit8 v2, v2, 0x1

    .line 2879
    div-int/lit8 v4, v6, 0x8

    .line 2880
    .local v4, "startByte":I
    add-int v8, v6, v3

    add-int/lit8 v8, v8, -0x1

    div-int/lit8 v0, v8, 0x8

    .line 2881
    .local v0, "endByte":I
    const/16 v8, 0xff

    rem-int/lit8 v9, v6, 0x8

    shr-int v5, v8, v9

    .line 2882
    .local v5, "startMask":I
    const/16 v8, 0xff

    add-int v9, v6, v3

    add-int/lit8 v9, v9, -0x1

    rem-int/lit8 v9, v9, 0x8

    rsub-int/lit8 v9, v9, 0x7

    shl-int v1, v8, v9

    .line 2883
    .local v1, "endMask":I
    if-ne v4, v0, :cond_2

    .line 2884
    add-int v8, p5, v4

    aget-byte v9, p4, v8

    and-int v10, v5, v1

    int-to-byte v10, v10

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, p4, v8

    .line 2894
    :goto_1
    add-int/2addr v6, v3

    goto :goto_0

    .line 2886
    :cond_2
    add-int v8, p5, v4

    aget-byte v9, p4, v8

    int-to-byte v10, v5

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, p4, v8

    .line 2887
    add-int/lit8 v4, v4, 0x1

    .line 2888
    :goto_2
    if-lt v4, v0, :cond_3

    .line 2892
    add-int v8, p5, v4

    aget-byte v9, p4, v8

    int-to-byte v10, v1

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, p4, v8

    goto :goto_1

    .line 2889
    :cond_3
    add-int v8, p5, v4

    aget-byte v9, p4, v8

    or-int/lit8 v9, v9, -0x1

    int-to-byte v9, v9

    aput-byte v9, p4, v8

    .line 2890
    add-int/lit8 v4, v4, 0x1

    goto :goto_2
.end method

.method rasterizeRunLineToGray([SII[BIIII)I
    .locals 14
    .param p1, "runs"    # [S
    .param p2, "runsPtr"    # I
    .param p3, "width"    # I
    .param p4, "bitmapData"    # [B
    .param p5, "bitmapDataPtr"    # I
    .param p6, "xOffset"    # I
    .param p7, "outWidth"    # I
    .param p8, "scaleFactor"    # I

    .prologue
    .line 2903
    const/16 v11, 0xff

    mul-int v12, p8, p8

    div-int v3, v11, v12

    .line 2904
    .local v3, "multiplier":I
    move/from16 v4, p2

    .line 2905
    .local v4, "ptr":I
    move/from16 v9, p6

    .line 2906
    .local v9, "x":I
    add-int v10, p6, p3

    .line 2908
    .local v10, "xStop":I
    aget-short v11, p1, v4

    add-int/2addr v9, v11

    .line 2909
    add-int/lit8 v4, v4, 0x1

    .line 2910
    :cond_0
    :goto_0
    if-lt v9, v10, :cond_1

    .line 2939
    sub-int v11, v4, p2

    return v11

    .line 2911
    :cond_1
    aget-short v5, p1, v4

    .line 2912
    .local v5, "runLength":I
    add-int/lit8 v4, v4, 0x1

    .line 2913
    div-int v6, v9, p8

    .line 2914
    .local v6, "startByte":I
    if-gez v6, :cond_2

    const/4 v6, 0x0

    .line 2915
    :cond_2
    add-int v11, v9, v5

    add-int/lit8 v11, v11, -0x1

    div-int v1, v11, p8

    .line 2916
    .local v1, "endByte":I
    move/from16 v0, p7

    if-lt v1, v0, :cond_3

    add-int/lit8 v1, p7, -0x1

    .line 2918
    :cond_3
    rem-int v11, v9, p8

    sub-int v7, p8, v11

    .line 2919
    .local v7, "startInc":I
    add-int v11, v9, v5

    add-int/lit8 v11, v11, -0x1

    rem-int v11, v11, p8

    add-int/lit8 v12, p8, -0x1

    sub-int v2, v11, v12

    .line 2920
    .local v2, "endInc":I
    if-ne v6, v1, :cond_4

    .line 2921
    add-int v11, p5, v6

    aget-byte v12, p4, v11

    add-int v13, v7, v2

    mul-int/2addr v13, v3

    int-to-byte v13, v13

    add-int/2addr v12, v13

    int-to-byte v12, v12

    aput-byte v12, p4, v11

    .line 2932
    :goto_1
    add-int/2addr v9, v5

    .line 2933
    if-ge v9, v10, :cond_0

    .line 2935
    aget-short v11, p1, v4

    add-int/2addr v9, v11

    .line 2936
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2923
    :cond_4
    add-int v11, p5, v6

    aget-byte v12, p4, v11

    mul-int v13, v7, v3

    int-to-byte v13, v13

    add-int/2addr v12, v13

    int-to-byte v12, v12

    aput-byte v12, p4, v11

    .line 2924
    add-int/lit8 v6, v6, 0x1

    .line 2925
    mul-int v11, p8, v3

    int-to-byte v8, v11

    .line 2926
    .local v8, "value":B
    :goto_2
    if-lt v6, v1, :cond_5

    .line 2930
    add-int v11, p5, v6

    aget-byte v12, p4, v11

    add-int v13, p8, v2

    mul-int/2addr v13, v3

    int-to-byte v13, v13

    add-int/2addr v12, v13

    int-to-byte v12, v12

    aput-byte v12, p4, v11

    goto :goto_1

    .line 2927
    :cond_5
    add-int v11, p5, v6

    aget-byte v12, p4, v11

    add-int/2addr v12, v8

    int-to-byte v12, v12

    aput-byte v12, p4, v11

    .line 2928
    add-int/lit8 v6, v6, 0x1

    goto :goto_2
.end method

.method public read([BII)I
    .locals 9
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    const/4 v3, 0x0

    .line 1446
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    if-nez v0, :cond_0

    .line 1447
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->defCombOp:I

    const/4 v6, 0x0

    move-object v0, p0

    move v4, v3

    move v5, v3

    move v7, v3

    move v8, v3

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToBinary(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIILcom/cerience/reader/render/PDFObserver;II)V

    .line 1448
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->bRasterized:Z

    .line 1450
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    add-int/2addr v0, p3

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    if-gt v0, v1, :cond_1

    .line 1451
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1452
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    .line 1455
    .end local p3    # "len":I
    :goto_0
    return p3

    .restart local p3    # "len":I
    :cond_1
    const/4 p3, -0x1

    goto :goto_0
.end method

.method readByte()I
    .locals 2

    .prologue
    .line 3790
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 3791
    const v1, 0x7fffffff

    .line 3796
    :goto_0
    return v1

    .line 3793
    :cond_0
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_1

    .line 3794
    or-int/lit16 v0, v0, -0x100

    :cond_1
    move v1, v0

    .line 3796
    goto :goto_0
.end method

.method readCodeTableSeg(II)V
    .locals 21
    .param p1, "segNum"    # I
    .param p2, "length"    # I

    .prologue
    .line 3601
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v3

    .local v3, "flags":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v3, v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readLong()I

    move-result v9

    .local v9, "lowVal":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-eq v9, v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readLong()I

    move-result v4

    .local v4, "highVal":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    if-ne v4, v0, :cond_1

    .line 3667
    .end local v4    # "highVal":I
    .end local v9    # "lowVal":I
    :cond_0
    :goto_0
    return-void

    .line 3605
    .restart local v4    # "highVal":I
    .restart local v9    # "lowVal":I
    :cond_1
    and-int/lit8 v12, v3, 0x1

    .line 3606
    .local v12, "oob":I
    shr-int/lit8 v16, v3, 0x1

    and-int/lit8 v16, v16, 0x7

    add-int/lit8 v13, v16, 0x1

    .line 3607
    .local v13, "prefixBits":I
    shr-int/lit8 v16, v3, 0x4

    and-int/lit8 v16, v16, 0x7

    add-int/lit8 v14, v16, 0x1

    .line 3609
    .local v14, "rangeBits":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 3610
    const/16 v6, 0x8

    .line 3611
    .local v6, "huffTabSize":I
    new-array v5, v6, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 3612
    .local v5, "huffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_1
    if-lt v8, v6, :cond_4

    .line 3615
    const/4 v7, 0x0

    .line 3616
    .local v7, "i":I
    move v15, v9

    .line 3617
    .local v15, "val":I
    :goto_2
    if-lt v15, v4, :cond_5

    .line 3635
    add-int v16, v7, v12

    add-int/lit8 v16, v16, 0x3

    move/from16 v0, v16

    if-le v0, v6, :cond_2

    .line 3636
    add-int v16, v7, v12

    add-int/lit8 v11, v16, 0x3

    .line 3637
    .local v11, "newHuffTabSize":I
    new-array v10, v11, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 3638
    .local v10, "newHuffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-static {v5, v0, v10, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3639
    move v8, v6

    :goto_3
    if-lt v8, v11, :cond_8

    .line 3642
    move-object v5, v10

    .line 3643
    move v6, v11

    .line 3645
    .end local v10    # "newHuffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v11    # "newHuffTabSize":I
    :cond_2
    aget-object v16, v5, v7

    add-int/lit8 v17, v9, -0x1

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 3646
    aget-object v16, v5, v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 3647
    aget-object v16, v5, v7

    const/16 v17, -0x3

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 3648
    add-int/lit8 v7, v7, 0x1

    .line 3649
    aget-object v16, v5, v7

    move-object/from16 v0, v16

    iput v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 3650
    aget-object v16, v5, v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 3651
    aget-object v16, v5, v7

    const/16 v17, 0x20

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 3652
    add-int/lit8 v7, v7, 0x1

    .line 3653
    if-eqz v12, :cond_3

    .line 3654
    aget-object v16, v5, v7

    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 3655
    aget-object v16, v5, v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 3656
    aget-object v16, v5, v7

    const/16 v17, -0x2

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 3657
    add-int/lit8 v7, v7, 0x1

    .line 3659
    :cond_3
    aget-object v16, v5, v7

    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 3660
    aget-object v16, v5, v7

    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 3661
    aget-object v16, v5, v7

    const/16 v17, -0x1

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 3662
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    invoke-virtual {v0, v5, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buildTable([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I)V

    .line 3665
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    move-object/from16 v16, v0

    new-instance v17, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-direct {v0, v1, v2, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)V

    invoke-virtual/range {v16 .. v17}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 3613
    .end local v7    # "i":I
    .end local v15    # "val":I
    :cond_4
    new-instance v16, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v16, v5, v8

    .line 3612
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 3618
    .restart local v7    # "i":I
    .restart local v15    # "val":I
    :cond_5
    if-ne v7, v6, :cond_6

    .line 3620
    mul-int/lit8 v11, v6, 0x2

    .line 3621
    .restart local v11    # "newHuffTabSize":I
    new-array v10, v11, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 3622
    .restart local v10    # "newHuffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-static {v5, v0, v10, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3623
    move v8, v6

    :goto_4
    if-lt v8, v11, :cond_7

    .line 3626
    move-object v5, v10

    .line 3627
    move v6, v11

    .line 3629
    .end local v10    # "newHuffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v11    # "newHuffTabSize":I
    :cond_6
    aget-object v16, v5, v7

    move-object/from16 v0, v16

    iput v15, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 3630
    aget-object v16, v5, v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 3631
    aget-object v16, v5, v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 3632
    const/16 v16, 0x1

    aget-object v17, v5, v7

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    move/from16 v17, v0

    shl-int v16, v16, v17

    add-int v15, v15, v16

    .line 3633
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    .line 3624
    .restart local v10    # "newHuffTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .restart local v11    # "newHuffTabSize":I
    :cond_7
    new-instance v16, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v16, v10, v8

    .line 3623
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 3640
    :cond_8
    new-instance v16, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v16, v10, v8

    .line 3639
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_3
.end method

.method readEndOfStripeSeg(I)V
    .locals 2
    .param p1, "length"    # I

    .prologue
    .line 3581
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 3584
    return-void

    .line 3582
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 3581
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method readExtensionSeg(I)V
    .locals 2
    .param p1, "length"    # I

    .prologue
    .line 3674
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 3677
    return-void

    .line 3675
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 3674
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 36
    .param p1, "mmr"    # Z
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "templ"    # I
    .param p5, "tpgdOn"    # Z
    .param p6, "useSkip"    # Z
    .param p7, "skip"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p8, "atx"    # [I
    .param p9, "aty"    # [I
    .param p10, "mmrDataLength"    # I
    .param p11, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2947
    new-instance v25, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v25 .. v25}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2948
    .local v25, "cxPtr0":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v26, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v26 .. v26}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2949
    .local v26, "cxPtr1":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v11, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct {v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2950
    .local v11, "atPtr0":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v12, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct {v12}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2951
    .local v12, "atPtr1":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v13, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct {v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2952
    .local v13, "atPtr2":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v14, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct {v14}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 2957
    .local v14, "atPtr3":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v5, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object/from16 v4, p0

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2961
    .local v3, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz p1, :cond_12

    .line 2962
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->reset()V

    .line 2963
    add-int/lit8 v4, p2, 0x2

    new-array v0, v4, [I

    move-object/from16 v33, v0

    .line 2964
    .local v33, "refLine":[I
    add-int/lit8 v4, p2, 0x2

    new-array v0, v4, [I

    move-object/from16 v20, v0

    .line 2965
    .local v20, "codingLine":[I
    const/4 v4, 0x0

    const/4 v5, 0x1

    aput p2, v20, v5

    aput p2, v20, v4

    .line 2966
    const/16 v35, 0x0

    .local v35, "y":I
    :goto_0
    move/from16 v0, v35

    move/from16 v1, p3

    if-lt v0, v1, :cond_1

    .line 3096
    if-ltz p10, :cond_11

    .line 3097
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    move/from16 v0, p10

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->skipTo(I)V

    .line 3282
    .end local v20    # "codingLine":[I
    .end local v33    # "refLine":[I
    :cond_0
    :goto_1
    return-object v3

    .line 2968
    .restart local v20    # "codingLine":[I
    .restart local v33    # "refLine":[I
    :cond_1
    const/16 v27, 0x0

    .local v27, "i":I
    :goto_2
    aget v4, v20, v27

    move/from16 v0, p2

    if-lt v4, v0, :cond_4

    .line 2971
    add-int/lit8 v4, v27, 0x1

    aput p2, v33, v4

    aput p2, v33, v27

    .line 2974
    const/16 v32, 0x0

    .line 2975
    .local v32, "refI":I
    const/16 v18, 0x0

    .line 2976
    .local v18, "codingI":I
    const/4 v10, 0x0

    .line 2978
    .local v10, "a0":I
    :goto_3
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->get2DCode()I

    move-result v15

    .line 2979
    .local v15, "code1":I
    packed-switch v15, :pswitch_data_0

    :cond_2
    move/from16 v19, v18

    .line 2977
    .end local v18    # "codingI":I
    .local v19, "codingI":I
    :cond_3
    :goto_4
    move/from16 v0, p2

    if-lt v10, v0, :cond_22

    .line 3085
    add-int/lit8 v18, v19, 0x1

    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    aput p2, v20, v19

    .line 3088
    const/16 v27, 0x0

    .line 3089
    :goto_5
    aget v4, v20, v27

    move/from16 v0, p2

    if-lt v4, v0, :cond_f

    .line 2966
    add-int/lit8 v35, v35, 0x1

    goto :goto_0

    .line 2969
    .end local v10    # "a0":I
    .end local v15    # "code1":I
    .end local v18    # "codingI":I
    .end local v32    # "refI":I
    :cond_4
    aget v4, v20, v27

    aput v4, v33, v27

    .line 2968
    add-int/lit8 v27, v27, 0x1

    goto :goto_2

    .line 2981
    .restart local v10    # "a0":I
    .restart local v15    # "code1":I
    .restart local v18    # "codingI":I
    .restart local v32    # "refI":I
    :pswitch_0
    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_2

    .line 2982
    add-int/lit8 v4, v32, 0x1

    aget v10, v33, v4

    .line 2983
    add-int/lit8 v32, v32, 0x2

    move/from16 v19, v18

    .line 2985
    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    goto :goto_4

    .line 2987
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_1
    and-int/lit8 v4, v18, 0x1

    if-eqz v4, :cond_8

    .line 2988
    const/4 v15, 0x0

    .line 2990
    :cond_5
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->getBlackCode()I

    move-result v17

    .local v17, "code3":I
    add-int v15, v15, v17

    .line 2991
    const/16 v4, 0x40

    .line 2989
    move/from16 v0, v17

    if-ge v0, v4, :cond_5

    .line 2992
    const/16 v16, 0x0

    .line 2994
    .local v16, "code2":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->getWhiteCode()I

    move-result v17

    add-int v16, v16, v17

    .line 2995
    const/16 v4, 0x40

    .line 2993
    move/from16 v0, v17

    if-ge v0, v4, :cond_6

    .line 3006
    :goto_6
    if-gtz v15, :cond_7

    if-lez v16, :cond_2

    .line 3007
    :cond_7
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    add-int/2addr v10, v15

    aput v10, v20, v18

    .line 3008
    add-int/lit8 v18, v19, 0x1

    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    add-int v10, v10, v16

    aput v10, v20, v19

    .line 3009
    :goto_7
    aget v4, v33, v32

    if-gt v4, v10, :cond_2

    aget v4, v33, v32

    move/from16 v0, p2

    if-lt v4, v0, :cond_b

    move/from16 v19, v18

    .line 3013
    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    goto :goto_4

    .line 2997
    .end local v16    # "code2":I
    .end local v17    # "code3":I
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :cond_8
    const/4 v15, 0x0

    .line 2999
    :cond_9
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->getWhiteCode()I

    move-result v17

    .restart local v17    # "code3":I
    add-int v15, v15, v17

    .line 3000
    const/16 v4, 0x40

    .line 2998
    move/from16 v0, v17

    if-ge v0, v4, :cond_9

    .line 3001
    const/16 v16, 0x0

    .line 3003
    .restart local v16    # "code2":I
    :cond_a
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->getBlackCode()I

    move-result v17

    add-int v16, v16, v17

    .line 3004
    const/16 v4, 0x40

    .line 3002
    move/from16 v0, v17

    if-ge v0, v4, :cond_a

    goto :goto_6

    .line 3010
    :cond_b
    add-int/lit8 v32, v32, 0x2

    goto :goto_7

    .line 3015
    .end local v16    # "code2":I
    .end local v17    # "code3":I
    :pswitch_2
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v10, v33, v32

    .end local v10    # "a0":I
    aput v10, v20, v18

    .line 3016
    .restart local v10    # "a0":I
    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3017
    add-int/lit8 v32, v32, 0x1

    .line 3019
    goto/16 :goto_4

    .line 3021
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_3
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, 0x1

    aput v10, v20, v18

    .line 3022
    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3023
    add-int/lit8 v32, v32, 0x1

    .line 3024
    :goto_8
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3025
    add-int/lit8 v32, v32, 0x2

    goto :goto_8

    .line 3030
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_4
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, 0x2

    aput v10, v20, v18

    .line 3031
    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3032
    add-int/lit8 v32, v32, 0x1

    .line 3033
    :goto_9
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3034
    add-int/lit8 v32, v32, 0x2

    goto :goto_9

    .line 3039
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_5
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, 0x3

    aput v10, v20, v18

    .line 3040
    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3041
    add-int/lit8 v32, v32, 0x1

    .line 3042
    :goto_a
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3043
    add-int/lit8 v32, v32, 0x2

    goto :goto_a

    .line 3048
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_6
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, -0x1

    aput v10, v20, v18

    .line 3049
    if-lez v32, :cond_c

    .line 3050
    add-int/lit8 v32, v32, -0x1

    .line 3054
    :goto_b
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3055
    add-int/lit8 v32, v32, 0x2

    goto :goto_b

    .line 3052
    :cond_c
    add-int/lit8 v32, v32, 0x1

    .line 3054
    goto :goto_b

    .line 3059
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_7
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, -0x2

    aput v10, v20, v18

    .line 3060
    if-lez v32, :cond_d

    .line 3061
    add-int/lit8 v32, v32, -0x1

    .line 3065
    :goto_c
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3066
    add-int/lit8 v32, v32, 0x2

    goto :goto_c

    .line 3063
    :cond_d
    add-int/lit8 v32, v32, 0x1

    .line 3065
    goto :goto_c

    .line 3070
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :pswitch_8
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "codingI":I
    .restart local v19    # "codingI":I
    aget v4, v33, v32

    add-int/lit8 v10, v4, -0x3

    aput v10, v20, v18

    .line 3071
    if-lez v32, :cond_e

    .line 3072
    add-int/lit8 v32, v32, -0x1

    .line 3076
    :goto_d
    aget v4, v33, v32

    if-gt v4, v10, :cond_3

    aget v4, v33, v32

    move/from16 v0, p2

    if-ge v4, v0, :cond_3

    .line 3077
    add-int/lit8 v32, v32, 0x2

    goto :goto_d

    .line 3074
    :cond_e
    add-int/lit8 v32, v32, 0x1

    .line 3076
    goto :goto_d

    .line 3090
    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    :cond_f
    aget v34, v20, v27

    .local v34, "x":I
    :goto_e
    add-int/lit8 v4, v27, 0x1

    aget v4, v20, v4

    move/from16 v0, v34

    if-lt v0, v4, :cond_10

    .line 3093
    add-int/lit8 v27, v27, 0x2

    goto/16 :goto_5

    .line 3091
    :cond_10
    move/from16 v0, v34

    move/from16 v1, v35

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    .line 3090
    add-int/lit8 v34, v34, 0x1

    goto :goto_e

    .line 3099
    .end local v10    # "a0":I
    .end local v15    # "code1":I
    .end local v18    # "codingI":I
    .end local v27    # "i":I
    .end local v32    # "refI":I
    .end local v34    # "x":I
    :cond_11
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->get24Bits()I

    goto/16 :goto_1

    .line 3108
    .end local v20    # "codingLine":[I
    .end local v33    # "refLine":[I
    .end local v35    # "y":I
    :cond_12
    const/16 v29, 0x0

    .line 3109
    .local v29, "ltpCX":I
    if-eqz p5, :cond_13

    .line 3110
    packed-switch p4, :pswitch_data_1

    .line 3126
    :cond_13
    :goto_f
    const/16 v28, 0x0

    .line 3127
    .local v28, "ltp":Z
    const/16 v24, 0x0

    .local v24, "cx2":I
    move/from16 v23, v24

    .local v23, "cx1":I
    move/from16 v22, v24

    .local v22, "cx0":I
    move/from16 v21, v24

    .line 3128
    .local v21, "cx":I
    const/16 v31, 0x0

    .line 3129
    .local v31, "progressCount":I
    const/16 v35, 0x0

    .restart local v35    # "y":I
    :goto_10
    move/from16 v0, v35

    move/from16 v1, p3

    if-ge v0, v1, :cond_0

    .line 3130
    add-int/lit8 v31, v31, 0x1

    .line 3131
    const/16 v4, 0x32

    move/from16 v0, v31

    if-le v0, v4, :cond_15

    .line 3132
    if-eqz p11, :cond_14

    invoke-interface/range {p11 .. p11}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-nez v4, :cond_0

    .line 3135
    :cond_14
    const/16 v31, 0x0

    .line 3138
    :cond_15
    if-eqz p5, :cond_19

    .line 3139
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v29

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v4

    if-eqz v4, :cond_16

    .line 3140
    if-eqz v28, :cond_18

    const/16 v28, 0x0

    .line 3142
    :cond_16
    :goto_11
    if-eqz v28, :cond_19

    .line 3143
    add-int/lit8 v4, v35, -0x1

    move/from16 v0, v35

    invoke-virtual {v3, v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->duplicateRow(II)V

    .line 3129
    :cond_17
    :goto_12
    add-int/lit8 v35, v35, 0x1

    goto :goto_10

    .line 3112
    .end local v21    # "cx":I
    .end local v22    # "cx0":I
    .end local v23    # "cx1":I
    .end local v24    # "cx2":I
    .end local v28    # "ltp":Z
    .end local v31    # "progressCount":I
    .end local v35    # "y":I
    :pswitch_9
    const/16 v29, 0x3953

    .line 3113
    goto :goto_f

    .line 3115
    :pswitch_a
    const/16 v29, 0x79a

    .line 3116
    goto :goto_f

    .line 3118
    :pswitch_b
    const/16 v29, 0xe3

    .line 3119
    goto :goto_f

    .line 3121
    :pswitch_c
    const/16 v29, 0x18a

    goto :goto_f

    .line 3140
    .restart local v21    # "cx":I
    .restart local v22    # "cx0":I
    .restart local v23    # "cx1":I
    .restart local v24    # "cx2":I
    .restart local v28    # "ltp":Z
    .restart local v31    # "progressCount":I
    .restart local v35    # "y":I
    :cond_18
    const/16 v28, 0x1

    goto :goto_11

    .line 3148
    :cond_19
    packed-switch p4, :pswitch_data_2

    goto :goto_12

    .line 3152
    :pswitch_d
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x2

    move-object/from16 v0, v25

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3153
    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v22

    .line 3154
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v22, v4, v5

    .line 3155
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3156
    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v23

    .line 3157
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3158
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3159
    const/16 v24, 0x0

    .line 3160
    const/4 v4, 0x0

    aget v4, p8, v4

    const/4 v5, 0x0

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3161
    const/4 v4, 0x1

    aget v4, p8, v4

    const/4 v5, 0x1

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v12}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3162
    const/4 v4, 0x2

    aget v4, p8, v4

    const/4 v5, 0x2

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3163
    const/4 v4, 0x3

    aget v4, p8, v4

    const/4 v5, 0x3

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v14}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3166
    const/16 v34, 0x0

    .restart local v34    # "x":I
    :goto_13
    move/from16 v0, v34

    move/from16 v1, p2

    if-ge v0, v1, :cond_17

    .line 3168
    shl-int/lit8 v4, v22, 0xd

    shl-int/lit8 v5, v23, 0x8

    or-int/2addr v4, v5

    shl-int/lit8 v5, v24, 0x4

    or-int/2addr v4, v5

    .line 3169
    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    shl-int/lit8 v5, v5, 0x3

    .line 3168
    or-int/2addr v4, v5

    .line 3170
    invoke-virtual {v3, v12}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    shl-int/lit8 v5, v5, 0x2

    .line 3168
    or-int/2addr v4, v5

    .line 3171
    invoke-virtual {v3, v13}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    shl-int/lit8 v5, v5, 0x1

    .line 3168
    or-int/2addr v4, v5

    .line 3172
    invoke-virtual {v3, v14}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    .line 3168
    or-int v21, v4, v5

    .line 3175
    if-eqz p6, :cond_1b

    move-object/from16 v0, p7

    move/from16 v1, v34

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    if-eqz v4, :cond_1b

    .line 3176
    const/16 v30, 0x0

    .line 3183
    .local v30, "pix":I
    :cond_1a
    :goto_14
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v22, v4, 0x7

    .line 3184
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v23, v4, 0x1f

    .line 3185
    shl-int/lit8 v4, v24, 0x1

    or-int v4, v4, v30

    and-int/lit8 v24, v4, 0xf

    .line 3166
    add-int/lit8 v34, v34, 0x1

    goto :goto_13

    .line 3178
    .end local v30    # "pix":I
    :cond_1b
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v21

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v30

    .restart local v30    # "pix":I
    if-eqz v30, :cond_1a

    .line 3179
    move/from16 v0, v34

    move/from16 v1, v35

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_14

    .line 3192
    .end local v30    # "pix":I
    .end local v34    # "x":I
    :pswitch_e
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x2

    move-object/from16 v0, v25

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3193
    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v22

    .line 3194
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v22, v4, v5

    .line 3195
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v22, v4, v5

    .line 3196
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3197
    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v23

    .line 3198
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3199
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3200
    const/16 v24, 0x0

    .line 3201
    const/4 v4, 0x0

    aget v4, p8, v4

    const/4 v5, 0x0

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3204
    const/16 v34, 0x0

    .restart local v34    # "x":I
    :goto_15
    move/from16 v0, v34

    move/from16 v1, p2

    if-ge v0, v1, :cond_17

    .line 3206
    shl-int/lit8 v4, v22, 0x9

    shl-int/lit8 v5, v23, 0x4

    or-int/2addr v4, v5

    shl-int/lit8 v5, v24, 0x1

    or-int/2addr v4, v5

    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v21, v4, v5

    .line 3208
    if-eqz p6, :cond_1d

    move-object/from16 v0, p7

    move/from16 v1, v34

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    if-eqz v4, :cond_1d

    .line 3209
    const/16 v30, 0x0

    .line 3215
    .restart local v30    # "pix":I
    :cond_1c
    :goto_16
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v22, v4, 0xf

    .line 3216
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v23, v4, 0x1f

    .line 3217
    shl-int/lit8 v4, v24, 0x1

    or-int v4, v4, v30

    and-int/lit8 v24, v4, 0x7

    .line 3204
    add-int/lit8 v34, v34, 0x1

    goto :goto_15

    .line 3211
    .end local v30    # "pix":I
    :cond_1d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v21

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v30

    .restart local v30    # "pix":I
    if-eqz v30, :cond_1c

    .line 3212
    move/from16 v0, v34

    move/from16 v1, v35

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_16

    .line 3224
    .end local v30    # "pix":I
    .end local v34    # "x":I
    :pswitch_f
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x2

    move-object/from16 v0, v25

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3225
    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v22

    .line 3226
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v22, v4, v5

    .line 3227
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3228
    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v23

    .line 3229
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3230
    const/16 v24, 0x0

    .line 3231
    const/4 v4, 0x0

    aget v4, p8, v4

    const/4 v5, 0x0

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3234
    const/16 v34, 0x0

    .restart local v34    # "x":I
    :goto_17
    move/from16 v0, v34

    move/from16 v1, p2

    if-ge v0, v1, :cond_17

    .line 3237
    shl-int/lit8 v4, v22, 0x7

    shl-int/lit8 v5, v23, 0x3

    or-int/2addr v4, v5

    shl-int/lit8 v5, v24, 0x1

    or-int/2addr v4, v5

    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v21, v4, v5

    .line 3239
    if-eqz p6, :cond_1f

    move-object/from16 v0, p7

    move/from16 v1, v34

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    if-eqz v4, :cond_1f

    .line 3240
    const/16 v30, 0x0

    .line 3247
    .restart local v30    # "pix":I
    :cond_1e
    :goto_18
    shl-int/lit8 v4, v22, 0x1

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v22, v4, 0x7

    .line 3248
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v23, v4, 0xf

    .line 3249
    shl-int/lit8 v4, v24, 0x1

    or-int v4, v4, v30

    and-int/lit8 v24, v4, 0x3

    .line 3234
    add-int/lit8 v34, v34, 0x1

    goto :goto_17

    .line 3242
    .end local v30    # "pix":I
    :cond_1f
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v21

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v30

    .restart local v30    # "pix":I
    if-eqz v30, :cond_1e

    .line 3243
    move/from16 v0, v34

    move/from16 v1, v35

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_18

    .line 3256
    .end local v30    # "pix":I
    .end local v34    # "x":I
    :pswitch_10
    const/4 v4, 0x0

    add-int/lit8 v5, v35, -0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v4, v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3257
    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v23

    .line 3258
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v23, v4, v5

    .line 3259
    const/16 v24, 0x0

    .line 3260
    const/4 v4, 0x0

    aget v4, p8, v4

    const/4 v5, 0x0

    aget v5, p9, v5

    add-int v5, v5, v35

    invoke-virtual {v3, v4, v5, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3263
    const/16 v34, 0x0

    .restart local v34    # "x":I
    :goto_19
    move/from16 v0, v34

    move/from16 v1, p2

    if-ge v0, v1, :cond_17

    .line 3265
    shl-int/lit8 v4, v23, 0x5

    shl-int/lit8 v5, v24, 0x1

    or-int/2addr v4, v5

    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int v21, v4, v5

    .line 3267
    if-eqz p6, :cond_21

    move-object/from16 v0, p7

    move/from16 v1, v34

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    if-eqz v4, :cond_21

    .line 3268
    const/16 v30, 0x0

    .line 3274
    .restart local v30    # "pix":I
    :cond_20
    :goto_1a
    shl-int/lit8 v4, v23, 0x1

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v5

    or-int/2addr v4, v5

    and-int/lit8 v23, v4, 0x1f

    .line 3275
    shl-int/lit8 v4, v24, 0x1

    or-int v4, v4, v30

    and-int/lit8 v24, v4, 0xf

    .line 3263
    add-int/lit8 v34, v34, 0x1

    goto :goto_19

    .line 3270
    .end local v30    # "pix":I
    :cond_21
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v21

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v30

    .restart local v30    # "pix":I
    if-eqz v30, :cond_20

    .line 3271
    move/from16 v0, v34

    move/from16 v1, v35

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_1a

    .end local v21    # "cx":I
    .end local v22    # "cx0":I
    .end local v23    # "cx1":I
    .end local v24    # "cx2":I
    .end local v28    # "ltp":Z
    .end local v29    # "ltpCX":I
    .end local v30    # "pix":I
    .end local v31    # "progressCount":I
    .end local v34    # "x":I
    .restart local v10    # "a0":I
    .restart local v15    # "code1":I
    .restart local v19    # "codingI":I
    .restart local v20    # "codingLine":[I
    .restart local v27    # "i":I
    .restart local v32    # "refI":I
    .restart local v33    # "refLine":[I
    :cond_22
    move/from16 v18, v19

    .end local v19    # "codingI":I
    .restart local v18    # "codingI":I
    goto/16 :goto_3

    .line 2979
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_6
        :pswitch_4
        :pswitch_7
        :pswitch_5
        :pswitch_8
    .end packed-switch

    .line 3110
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
    .end packed-switch

    .line 3148
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_d
        :pswitch_e
        :pswitch_f
        :pswitch_10
    .end packed-switch
.end method

.method readGenericBitmapFast(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;ILcom/cerience/reader/render/PDFObserver;)V
    .locals 18
    .param p1, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p2, "template"    # I
    .param p3, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2806
    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    .line 2807
    .local v6, "w":I
    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    .line 2809
    .local v11, "h":I
    add-int/lit8 v1, v6, 0x2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    if-le v1, v2, :cond_0

    .line 2810
    add-int/lit8 v1, v6, 0x2

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    .line 2811
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v1, v1, [S

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    .line 2812
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v1, v1, [S

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    .line 2813
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v1, v1, [S

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 2817
    :cond_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    const/4 v2, 0x0

    add-int/lit8 v3, v6, 0x8

    int-to-short v3, v3

    aput-short v3, v1, v2

    .line 2818
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    const/4 v2, 0x0

    add-int/lit8 v3, v6, 0x8

    int-to-short v3, v3

    aput-short v3, v1, v2

    .line 2819
    const/4 v8, 0x0

    .line 2820
    .local v8, "bitmapPtr":I
    add-int/lit8 v1, v6, 0x7

    div-int/lit8 v10, v1, 0x8

    .line 2822
    .local v10, "bytesPerLine":I
    const/4 v13, 0x0

    .line 2823
    .local v13, "progressCount":I
    const/16 v16, 0x0

    .line 2824
    .local v16, "totalNumberRuns":I
    const/16 v17, 0x0

    .local v17, "y":I
    :goto_0
    move/from16 v0, v17

    if-lt v0, v11, :cond_3

    .line 2851
    :cond_1
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-nez v1, :cond_7

    .line 2853
    move/from16 v0, v16

    new-array v1, v0, [S

    move-object/from16 v0, p1

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    .line 2854
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    const/4 v2, 0x0

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    const/4 v4, 0x0

    move/from16 v0, v16

    invoke-static {v1, v2, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2864
    :cond_2
    return-void

    .line 2825
    :cond_3
    add-int/lit8 v13, v13, 0x1

    .line 2826
    const/16 v1, 0x32

    if-le v13, v1, :cond_5

    .line 2827
    if-eqz p3, :cond_4

    invoke-interface/range {p3 .. p3}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 2830
    :cond_4
    const/4 v13, 0x0

    .line 2833
    :cond_5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v5, p2

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeFastRuns([S[S[SIILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v12

    .line 2836
    .local v12, "numberRuns":I
    add-int v1, v16, v12

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    if-le v1, v2, :cond_6

    .line 2838
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    const v2, 0xc350

    add-int/2addr v1, v2

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    .line 2839
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    new-array v15, v1, [S

    .line 2840
    .local v15, "tempRunBuffer":[S
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 v0, v16

    invoke-static {v1, v2, v15, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2841
    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    .line 2843
    .end local v15    # "tempRunBuffer":[S
    :cond_6
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    move/from16 v0, v16

    invoke-static {v1, v2, v3, v0, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2844
    add-int v16, v16, v12

    .line 2846
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 2847
    .local v14, "temp":[S
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 2848
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    .line 2849
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    .line 2824
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_0

    .line 2857
    .end local v12    # "numberRuns":I
    .end local v14    # "temp":[S
    :cond_7
    const/4 v5, 0x0

    .line 2858
    .local v5, "runPtr":I
    const/16 v17, 0x0

    :goto_1
    move/from16 v0, v17

    if-ge v0, v11, :cond_2

    .line 2860
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    const/4 v9, 0x0

    move-object/from16 v3, p0

    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLine([SII[BII)I

    move-result v1

    add-int/2addr v5, v1

    .line 2861
    add-int/2addr v8, v10

    .line 2858
    add-int/lit8 v17, v17, 0x1

    goto :goto_1
.end method

.method readGenericRefinementRegion(IIIZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[I[I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 32
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "templ"    # I
    .param p4, "tpgrOn"    # Z
    .param p5, "refBitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p6, "refDX"    # I
    .param p7, "refDY"    # I
    .param p8, "atx"    # [I
    .param p9, "aty"    # [I

    .prologue
    .line 3374
    new-instance v15, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct {v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3375
    .local v15, "cxPtr0":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v16, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v16 .. v16}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3376
    .local v16, "cxPtr1":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v17, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3377
    .local v17, "cxPtr2":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v18, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v18 .. v18}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3378
    .local v18, "cxPtr3":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v19, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v19 .. v19}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3379
    .local v19, "cxPtr4":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v20, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v20 .. v20}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3380
    .local v20, "cxPtr5":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v21, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v21 .. v21}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3381
    .local v21, "cxPtr6":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v27, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v27 .. v27}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3382
    .local v27, "tpgrCXPtr0":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v28, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v28 .. v28}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3383
    .local v28, "tpgrCXPtr1":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v29, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    invoke-direct/range {v29 .. v29}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;-><init>()V

    .line 3386
    .local v29, "tpgrCXPtr2":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object/from16 v3, p0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 3389
    .local v2, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    move-object/from16 v0, p5

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-nez v3, :cond_0

    .line 3391
    move-object/from16 v0, p5

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    move-object/from16 v0, p5

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    mul-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [B

    move-object/from16 v0, p5

    iput-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 3393
    const/4 v8, 0x0

    .line 3394
    .local v8, "bitmapPtr":I
    const/4 v5, 0x0

    .line 3395
    .local v5, "runPtr":I
    const/16 v31, 0x0

    .local v31, "y":I
    :goto_0
    move-object/from16 v0, p5

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v0, v31

    if-lt v0, v3, :cond_1

    .line 3401
    .end local v5    # "runPtr":I
    .end local v8    # "bitmapPtr":I
    .end local v31    # "y":I
    :cond_0
    const/4 v3, 0x0

    move-object/from16 v0, p5

    iput-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    .line 3404
    if-eqz p3, :cond_2

    .line 3405
    const/16 v23, 0x8

    .line 3410
    .local v23, "ltpCX":I
    :goto_1
    const/16 v22, 0x0

    .line 3411
    .local v22, "ltp":Z
    const/16 v31, 0x0

    .restart local v31    # "y":I
    :goto_2
    move/from16 v0, v31

    move/from16 v1, p2

    if-lt v0, v1, :cond_3

    .line 3549
    return-object v2

    .line 3397
    .end local v22    # "ltp":Z
    .end local v23    # "ltpCX":I
    .restart local v5    # "runPtr":I
    .restart local v8    # "bitmapPtr":I
    :cond_1
    move-object/from16 v0, p5

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    move-object/from16 v0, p5

    iget v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p5

    iget-object v7, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    const/4 v9, 0x0

    move-object/from16 v3, p0

    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLine([SII[BII)I

    move-result v3

    add-int/2addr v5, v3

    .line 3398
    move-object/from16 v0, p5

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    add-int/2addr v8, v3

    .line 3395
    add-int/lit8 v31, v31, 0x1

    goto :goto_0

    .line 3407
    .end local v5    # "runPtr":I
    .end local v8    # "bitmapPtr":I
    .end local v31    # "y":I
    :cond_2
    const/16 v23, 0x10

    .restart local v23    # "ltpCX":I
    goto :goto_1

    .line 3413
    .restart local v22    # "ltp":Z
    .restart local v31    # "y":I
    :cond_3
    if-eqz p3, :cond_c

    .line 3416
    const/4 v3, 0x0

    add-int/lit8 v4, v31, -0x1

    invoke-virtual {v2, v3, v4, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3417
    invoke-virtual {v2, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v11

    .line 3418
    .local v11, "cx0":I
    const/4 v3, -0x1

    move/from16 v0, v31

    move-object/from16 v1, v16

    invoke-virtual {v2, v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3419
    move/from16 v0, p6

    neg-int v3, v0

    add-int/lit8 v4, v31, -0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v17

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3420
    rsub-int/lit8 v3, p6, -0x1

    sub-int v4, v31, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3421
    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v13

    .line 3422
    .local v13, "cx3":I
    shl-int/lit8 v3, v13, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v13, v3, v4

    .line 3423
    move/from16 v0, p6

    neg-int v3, v0

    add-int/lit8 v4, v31, 0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3424
    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v14

    .line 3427
    .local v14, "cx4":I
    const/16 v26, 0x0

    .local v26, "tpgrCX2":I
    move/from16 v25, v26

    .local v25, "tpgrCX1":I
    move/from16 v24, v26

    .line 3428
    .local v24, "tpgrCX0":I
    if-eqz p4, :cond_4

    .line 3429
    rsub-int/lit8 v3, p6, -0x1

    add-int/lit8 v4, v31, -0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3430
    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v24

    .line 3431
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v24, v3, v4

    .line 3432
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v24, v3, v4

    .line 3433
    rsub-int/lit8 v3, p6, -0x1

    sub-int v4, v31, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3434
    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v25

    .line 3435
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v25, v3, v4

    .line 3436
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v25, v3, v4

    .line 3437
    rsub-int/lit8 v3, p6, -0x1

    add-int/lit8 v4, v31, 0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3438
    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v26

    .line 3439
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v26, v3, v4

    .line 3440
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v26, v3, v4

    .line 3443
    :cond_4
    const/16 v30, 0x0

    .local v30, "x":I
    :goto_3
    move/from16 v0, v30

    move/from16 v1, p1

    if-lt v0, v1, :cond_6

    .line 3411
    :cond_5
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_2

    .line 3446
    :cond_6
    shl-int/lit8 v3, v11, 0x1

    invoke-virtual {v2, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v11, v3, 0x7

    .line 3447
    shl-int/lit8 v3, v13, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v13, v3, 0x7

    .line 3448
    shl-int/lit8 v3, v14, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v14, v3, 0x3

    .line 3450
    if-eqz p4, :cond_b

    .line 3452
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v24, v3, 0x7

    .line 3453
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v25, v3, 0x7

    .line 3454
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v26, v3, 0x7

    .line 3457
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v23

    invoke-virtual {v3, v0, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    if-eqz v3, :cond_7

    .line 3458
    if-eqz v22, :cond_9

    const/16 v22, 0x0

    .line 3460
    :cond_7
    :goto_4
    if-nez v24, :cond_a

    if-nez v25, :cond_a

    if-nez v26, :cond_a

    .line 3461
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->clearPixel(II)V

    .line 3443
    :cond_8
    :goto_5
    add-int/lit8 v30, v30, 0x1

    goto :goto_3

    .line 3458
    :cond_9
    const/16 v22, 0x1

    goto :goto_4

    .line 3463
    :cond_a
    const/4 v3, 0x7

    move/from16 v0, v24

    if-ne v0, v3, :cond_b

    const/4 v3, 0x7

    move/from16 v0, v25

    if-ne v0, v3, :cond_b

    const/4 v3, 0x7

    move/from16 v0, v26

    if-ne v0, v3, :cond_b

    .line 3464
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_5

    .line 3470
    :cond_b
    shl-int/lit8 v3, v11, 0x7

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v3, v4

    move-object/from16 v0, p5

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    shl-int/lit8 v4, v4, 0x5

    or-int/2addr v3, v4

    shl-int/lit8 v4, v13, 0x2

    or-int/2addr v3, v4

    or-int v10, v3, v14

    .line 3472
    .local v10, "cx":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v3, v10, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    if-eqz v3, :cond_8

    .line 3473
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_5

    .line 3479
    .end local v10    # "cx":I
    .end local v11    # "cx0":I
    .end local v13    # "cx3":I
    .end local v14    # "cx4":I
    .end local v24    # "tpgrCX0":I
    .end local v25    # "tpgrCX1":I
    .end local v26    # "tpgrCX2":I
    .end local v30    # "x":I
    :cond_c
    const/4 v3, 0x0

    add-int/lit8 v4, v31, -0x1

    invoke-virtual {v2, v3, v4, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3480
    invoke-virtual {v2, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v11

    .line 3481
    .restart local v11    # "cx0":I
    const/4 v3, -0x1

    move/from16 v0, v31

    move-object/from16 v1, v16

    invoke-virtual {v2, v3, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3482
    move/from16 v0, p6

    neg-int v3, v0

    add-int/lit8 v4, v31, -0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v17

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3483
    move-object/from16 v0, p5

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v12

    .line 3484
    .local v12, "cx2":I
    rsub-int/lit8 v3, p6, -0x1

    sub-int v4, v31, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3485
    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v13

    .line 3486
    .restart local v13    # "cx3":I
    shl-int/lit8 v3, v13, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v13, v3, v4

    .line 3487
    rsub-int/lit8 v3, p6, -0x1

    add-int/lit8 v4, v31, 0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3488
    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v14

    .line 3489
    .restart local v14    # "cx4":I
    shl-int/lit8 v3, v14, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v14, v3, v4

    .line 3490
    const/4 v3, 0x0

    aget v3, p8, v3

    const/4 v4, 0x0

    aget v4, p9, v4

    add-int v4, v4, v31

    move-object/from16 v0, v20

    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3491
    const/4 v3, 0x1

    aget v3, p8, v3

    sub-int v3, v3, p6

    const/4 v4, 0x1

    aget v4, p9, v4

    add-int v4, v4, v31

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v21

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3494
    const/16 v26, 0x0

    .restart local v26    # "tpgrCX2":I
    move/from16 v25, v26

    .restart local v25    # "tpgrCX1":I
    move/from16 v24, v26

    .line 3495
    .restart local v24    # "tpgrCX0":I
    if-eqz p4, :cond_d

    .line 3496
    rsub-int/lit8 v3, p6, -0x1

    add-int/lit8 v4, v31, -0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3497
    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v24

    .line 3498
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v24, v3, v4

    .line 3499
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v24, v3, v4

    .line 3500
    rsub-int/lit8 v3, p6, -0x1

    sub-int v4, v31, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3501
    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v25

    .line 3502
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v25, v3, v4

    .line 3503
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v25, v3, v4

    .line 3504
    rsub-int/lit8 v3, p6, -0x1

    add-int/lit8 v4, v31, 0x1

    sub-int v4, v4, p7

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V

    .line 3505
    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v26

    .line 3506
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v26, v3, v4

    .line 3507
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int v26, v3, v4

    .line 3510
    :cond_d
    const/16 v30, 0x0

    .restart local v30    # "x":I
    :goto_6
    move/from16 v0, v30

    move/from16 v1, p1

    if-ge v0, v1, :cond_5

    .line 3513
    shl-int/lit8 v3, v11, 0x1

    invoke-virtual {v2, v15}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v11, v3, 0x3

    .line 3514
    shl-int/lit8 v3, v12, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v12, v3, 0x3

    .line 3515
    shl-int/lit8 v3, v13, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v13, v3, 0x7

    .line 3516
    shl-int/lit8 v3, v14, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v14, v3, 0x7

    .line 3518
    if-eqz p4, :cond_12

    .line 3520
    shl-int/lit8 v3, v24, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v24, v3, 0x7

    .line 3521
    shl-int/lit8 v3, v25, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v25, v3, 0x7

    .line 3522
    shl-int/lit8 v3, v26, 0x1

    move-object/from16 v0, p5

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v26, v3, 0x7

    .line 3525
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v23

    invoke-virtual {v3, v0, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    if-eqz v3, :cond_e

    .line 3526
    if-eqz v22, :cond_10

    const/16 v22, 0x0

    .line 3528
    :cond_e
    :goto_7
    if-nez v24, :cond_11

    if-nez v25, :cond_11

    if-nez v26, :cond_11

    .line 3529
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->clearPixel(II)V

    .line 3510
    :cond_f
    :goto_8
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_6

    .line 3526
    :cond_10
    const/16 v22, 0x1

    goto :goto_7

    .line 3531
    :cond_11
    const/4 v3, 0x7

    move/from16 v0, v24

    if-ne v0, v3, :cond_12

    const/4 v3, 0x7

    move/from16 v0, v25

    if-ne v0, v3, :cond_12

    const/4 v3, 0x7

    move/from16 v0, v26

    if-ne v0, v3, :cond_12

    .line 3532
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_8

    .line 3538
    :cond_12
    shl-int/lit8 v3, v11, 0xb

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    shl-int/lit8 v4, v4, 0xa

    or-int/2addr v3, v4

    shl-int/lit8 v4, v12, 0x8

    or-int/2addr v3, v4

    shl-int/lit8 v4, v13, 0x5

    or-int/2addr v3, v4

    shl-int/lit8 v4, v14, 0x2

    or-int/2addr v3, v4

    .line 3539
    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    shl-int/lit8 v4, v4, 0x1

    .line 3538
    or-int/2addr v3, v4

    .line 3539
    move-object/from16 v0, p5

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I

    move-result v4

    .line 3538
    or-int v10, v3, v4

    .line 3542
    .restart local v10    # "cx":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v3, v10, v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeBit(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v3

    if-eqz v3, :cond_f

    .line 3543
    move/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    goto :goto_8
.end method

.method readGenericRefinementRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V
    .locals 21
    .param p1, "segNum"    # I
    .param p2, "imm"    # Z
    .param p3, "lossless"    # Z
    .param p4, "length"    # I
    .param p5, "refSegs"    # [I
    .param p6, "nRefSegs"    # I
    .param p7, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 3289
    const/4 v1, 0x2

    new-array v9, v1, [I

    .line 3290
    .local v9, "atx":[I
    const/4 v1, 0x2

    new-array v10, v1, [I

    .line 3294
    .local v10, "aty":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v2

    .local v2, "w":I
    const v1, 0x7fffffff

    if-eq v2, v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v3

    .local v3, "h":I
    const v1, 0x7fffffff

    if-eq v3, v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v13

    .local v13, "x":I
    const v1, 0x7fffffff

    if-eq v13, v1, :cond_0

    .line 3295
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v14

    .local v14, "y":I
    const v1, 0x7fffffff

    if-eq v14, v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v19

    .local v19, "segInfoFlags":I
    const v1, 0x7fffffff

    move/from16 v0, v19

    if-ne v0, v1, :cond_1

    .line 3366
    .end local v3    # "h":I
    .end local v13    # "x":I
    .end local v14    # "y":I
    .end local v19    # "segInfoFlags":I
    :cond_0
    :goto_0
    return-void

    .line 3299
    .restart local v3    # "h":I
    .restart local v13    # "x":I
    .restart local v14    # "y":I
    .restart local v19    # "segInfoFlags":I
    :cond_1
    and-int/lit8 v15, v19, 0x7

    .line 3302
    .local v15, "extCombOp":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v17

    .local v17, "flags":I
    const v1, 0x7fffffff

    move/from16 v0, v17

    if-eq v0, v1, :cond_0

    .line 3306
    and-int/lit8 v4, v17, 0x1

    .line 3307
    .local v4, "templ":I
    shr-int/lit8 v1, v17, 0x1

    and-int/lit8 v20, v1, 0x1

    .line 3310
    .local v20, "tpgrOn":I
    if-eqz v4, :cond_2

    .line 3311
    const/4 v1, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v9, v1

    const v1, 0x7fffffff

    if-eq v5, v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v10, v1

    const v1, 0x7fffffff

    if-eq v5, v1, :cond_0

    .line 3312
    const/4 v1, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v9, v1

    const v1, 0x7fffffff

    if-eq v5, v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v10, v1

    const v1, 0x7fffffff

    if-eq v5, v1, :cond_0

    .line 3319
    :cond_2
    if-eqz p6, :cond_3

    if-eqz p2, :cond_4

    .line 3320
    :cond_3
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    const/4 v5, -0x1

    if-ne v1, v5, :cond_4

    add-int v1, v14, v3

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    if-le v1, v5, :cond_4

    .line 3321
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    add-int v5, v14, v3

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    invoke-virtual {v1, v5, v7}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->expand(II)V

    .line 3326
    :cond_4
    const/4 v1, 0x1

    move/from16 v0, p6

    if-gt v0, v1, :cond_0

    .line 3330
    const/4 v1, 0x1

    move/from16 v0, p6

    if-ne v0, v1, :cond_5

    .line 3331
    const/4 v1, 0x0

    aget v1, p5, v1

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v18

    .line 3332
    .local v18, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v1

    if-nez v1, :cond_0

    move-object/from16 v6, v18

    .line 3336
    check-cast v6, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 3342
    .end local v18    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .local v6, "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :goto_1
    const/4 v1, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetRefinementStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 3343
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 3346
    if-eqz v20, :cond_6

    const/4 v5, 0x1

    :goto_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v10}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegion(IIIZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[I[I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v12

    .line 3349
    .local v12, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz p2, :cond_7

    .line 3350
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v16, p7

    invoke-virtual/range {v11 .. v16}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combine(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIILcom/cerience/reader/render/PDFObserver;)V

    .line 3351
    const/4 v12, 0x0

    .line 3360
    :goto_3
    const/4 v1, 0x1

    move/from16 v0, p6

    if-ne v0, v1, :cond_8

    .line 3361
    const/4 v1, 0x0

    aget v1, p5, v1

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->discardSegment(I)V

    goto/16 :goto_0

    .line 3338
    .end local v6    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v12    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    invoke-virtual {v1, v13, v14, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getSlice(IIII)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v6

    .restart local v6    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    goto :goto_1

    .line 3346
    :cond_6
    const/4 v5, 0x0

    goto :goto_2

    .line 3355
    .restart local v12    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_7
    move/from16 v0, p1

    invoke-virtual {v12, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setSegNum(I)V

    .line 3356
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v1, v12}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_3

    .line 3363
    :cond_8
    const/4 v6, 0x0

    goto/16 :goto_0
.end method

.method readGenericRegionSeg(IZZILcom/cerience/reader/render/PDFObserver;)V
    .locals 30
    .param p1, "segNum"    # I
    .param p2, "imm"    # Z
    .param p3, "lossless"    # Z
    .param p4, "length"    # I
    .param p5, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2715
    const/4 v3, 0x4

    new-array v8, v3, [I

    .line 2716
    .local v8, "atx":[I
    const/4 v3, 0x4

    new-array v9, v3, [I

    .line 2719
    .local v9, "aty":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v13

    .local v13, "w":I
    const v3, 0x7fffffff

    if-eq v13, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v14

    .local v14, "h":I
    const v3, 0x7fffffff

    if-eq v14, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v28

    .local v28, "x":I
    const v3, 0x7fffffff

    move/from16 v0, v28

    if-eq v0, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v29

    .local v29, "y":I
    const v3, 0x7fffffff

    move/from16 v0, v29

    if-eq v0, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v26

    .local v26, "segInfoFlags":I
    const v3, 0x7fffffff

    move/from16 v0, v26

    if-ne v0, v3, :cond_1

    .line 2777
    .end local v14    # "h":I
    .end local v26    # "segInfoFlags":I
    .end local v28    # "x":I
    .end local v29    # "y":I
    :cond_0
    :goto_0
    return-void

    .line 2723
    .restart local v14    # "h":I
    .restart local v26    # "segInfoFlags":I
    .restart local v28    # "x":I
    .restart local v29    # "y":I
    :cond_1
    and-int/lit8 v23, v26, 0x7

    .line 2726
    .local v23, "extCombOp":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v24

    .local v24, "flags":I
    const v3, 0x7fffffff

    move/from16 v0, v24

    if-eq v0, v3, :cond_0

    .line 2730
    and-int/lit8 v25, v24, 0x1

    .line 2731
    .local v25, "mmr":I
    shr-int/lit8 v3, v24, 0x1

    and-int/lit8 v5, v3, 0x3

    .line 2732
    .local v5, "templ":I
    shr-int/lit8 v3, v24, 0x3

    and-int/lit8 v27, v3, 0x1

    .line 2735
    .local v27, "tpgdOn":I
    if-nez v25, :cond_2

    .line 2736
    if-nez v5, :cond_5

    .line 2737
    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v8, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v9, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v8, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    .line 2738
    const/4 v3, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v9, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v8, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v9, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    .line 2739
    const/4 v3, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v8, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v9, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    .line 2751
    :cond_2
    if-nez v25, :cond_3

    .line 2752
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v3}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2753
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2757
    :cond_3
    if-eqz v25, :cond_6

    const/4 v4, 0x1

    :goto_1
    if-eqz v27, :cond_7

    const/4 v6, 0x1

    :goto_2
    const/4 v7, 0x0

    move-object/from16 v3, p0

    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream;->isFastDecode(ZIZZ[I[I)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 2758
    new-instance v10, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v11, p0

    invoke-direct/range {v10 .. v16}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2759
    .local v10, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual {v0, v10, v5, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmapFast(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;ILcom/cerience/reader/render/PDFObserver;)V

    .line 2765
    :goto_3
    if-eqz p2, :cond_c

    .line 2766
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_4

    add-int v3, v29, v14

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    if-le v3, v4, :cond_4

    .line 2767
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    add-int v4, v29, v14

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    invoke-virtual {v3, v4, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->expand(II)V

    .line 2769
    :cond_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move/from16 v0, v28

    move/from16 v1, v29

    move/from16 v2, v23

    invoke-virtual {v3, v10, v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    .line 2770
    const/4 v10, 0x0

    .line 2773
    goto/16 :goto_0

    .line 2744
    .end local v10    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_5
    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v8, v3

    const v3, 0x7fffffff

    if-eq v4, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v4

    aput v4, v9, v3

    const v3, 0x7fffffff

    if-ne v4, v3, :cond_2

    goto/16 :goto_0

    .line 2757
    :cond_6
    const/4 v4, 0x0

    goto :goto_1

    :cond_7
    const/4 v6, 0x0

    goto :goto_2

    .line 2761
    :cond_8
    if-eqz v25, :cond_9

    const/4 v12, 0x1

    :goto_4
    if-eqz v27, :cond_a

    const/16 v16, 0x1

    :goto_5
    const/16 v17, 0x0

    const/16 v18, 0x0

    if-eqz v25, :cond_b

    const/16 v21, 0x0

    :goto_6
    move-object/from16 v11, p0

    move v15, v5

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v22, p5

    invoke-virtual/range {v11 .. v22}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v10

    .restart local v10    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    goto :goto_3

    .end local v10    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_9
    const/4 v12, 0x0

    goto :goto_4

    :cond_a
    const/16 v16, 0x0

    goto :goto_5

    :cond_b
    add-int/lit8 v21, p4, -0x12

    goto :goto_6

    .line 2774
    .restart local v10    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_c
    move/from16 v0, p1

    invoke-virtual {v10, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setSegNum(I)V

    .line 2775
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v3, v10}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method readHalftoneRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V
    .locals 52
    .param p1, "segNum"    # I
    .param p2, "imm"    # Z
    .param p3, "lossless"    # Z
    .param p4, "length"    # I
    .param p5, "refSegs"    # [I
    .param p6, "nRefSegs"    # I
    .param p7, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2583
    const/4 v4, 0x4

    new-array v0, v4, [I

    move-object/from16 v17, v0

    .line 2584
    .local v17, "atx":[I
    const/4 v4, 0x4

    new-array v0, v4, [I

    move-object/from16 v18, v0

    .line 2587
    .local v18, "aty":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v6

    .local v6, "w":I
    const v4, 0x7fffffff

    if-eq v6, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v7

    .local v7, "h":I
    const v4, 0x7fffffff

    if-eq v7, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v26

    .local v26, "x":I
    const v4, 0x7fffffff

    move/from16 v0, v26

    if-eq v0, v4, :cond_0

    .line 2588
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v27

    .local v27, "y":I
    const v4, 0x7fffffff

    move/from16 v0, v27

    if-eq v0, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v46

    .local v46, "segInfoFlags":I
    const v4, 0x7fffffff

    move/from16 v0, v46

    if-ne v0, v4, :cond_1

    .line 2707
    .end local v7    # "h":I
    .end local v26    # "x":I
    .end local v27    # "y":I
    .end local v46    # "segInfoFlags":I
    :cond_0
    :goto_0
    return-void

    .line 2592
    .restart local v7    # "h":I
    .restart local v26    # "x":I
    .restart local v27    # "y":I
    .restart local v46    # "segInfoFlags":I
    :cond_1
    and-int/lit8 v28, v46, 0x7

    .line 2595
    .local v28, "extCombOp":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v32

    .local v32, "flags":I
    const v4, 0x7fffffff

    move/from16 v0, v32

    if-eq v0, v4, :cond_0

    .line 2599
    and-int/lit8 v4, v32, 0x1

    if-eqz v4, :cond_5

    const/16 v40, 0x1

    .line 2600
    .local v40, "mmr":Z
    :goto_1
    shr-int/lit8 v4, v32, 0x1

    and-int/lit8 v49, v4, 0x3

    .line 2601
    .local v49, "templ":I
    shr-int/lit8 v4, v32, 0x3

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_6

    const/4 v15, 0x1

    .line 2602
    .local v15, "enableSkip":Z
    :goto_2
    shr-int/lit8 v4, v32, 0x4

    and-int/lit8 v23, v4, 0x7

    .line 2603
    .local v23, "combOp":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v11

    .local v11, "gridW":I
    const v4, 0x7fffffff

    if-eq v11, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v12

    .local v12, "gridH":I
    const v4, 0x7fffffff

    if-eq v12, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readLong()I

    move-result v35

    .local v35, "gridX":I
    const v4, 0x7fffffff

    move/from16 v0, v35

    if-eq v0, v4, :cond_0

    .line 2604
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readLong()I

    move-result v36

    .local v36, "gridY":I
    const v4, 0x7fffffff

    move/from16 v0, v36

    if-eq v0, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v47

    .local v47, "stepX":I
    const v4, 0x7fffffff

    move/from16 v0, v47

    if-eq v0, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v48

    .local v48, "stepY":I
    const v4, 0x7fffffff

    move/from16 v0, v48

    if-eq v0, v4, :cond_0

    .line 2608
    if-eqz v6, :cond_0

    if-eqz v7, :cond_0

    const v4, 0x7fffffff

    div-int/2addr v4, v7

    if-ge v6, v4, :cond_0

    .line 2612
    if-eqz v12, :cond_0

    const v4, 0x7fffffff

    div-int/2addr v4, v12

    if-ge v11, v4, :cond_0

    .line 2618
    const/4 v4, 0x1

    move/from16 v0, p6

    if-ne v0, v4, :cond_0

    .line 2622
    const/4 v4, 0x0

    aget v4, p5, v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v45

    .line 2623
    .local v45, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v45 .. v45}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    move-object/from16 v44, v45

    .line 2627
    check-cast v44, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;

    .line 2628
    .local v44, "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    const/16 v31, 0x0

    .line 2629
    .local v31, "bpp":I
    const/16 v37, 0x1

    .line 2630
    .local v37, "i":I
    :goto_3
    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->getSize()I

    move-result v4

    move/from16 v0, v37

    if-lt v0, v4, :cond_7

    .line 2634
    const/4 v4, 0x0

    move-object/from16 v0, v44

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getWidth()I

    move-result v43

    .line 2635
    .local v43, "patW":I
    const/4 v4, 0x0

    move-object/from16 v0, v44

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getHeight()I

    move-result v42

    .line 2638
    .local v42, "patH":I
    if-nez v40, :cond_2

    .line 2639
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v49

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2640
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2644
    :cond_2
    new-instance v3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v8, 0x1

    move/from16 v0, v32

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_8

    const/4 v9, 0x1

    :goto_4
    move-object/from16 v4, p0

    move/from16 v5, p1

    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2647
    .local v3, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/4 v8, 0x0

    .line 2648
    .local v8, "skipBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz v15, :cond_3

    .line 2649
    new-instance v8, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .end local v8    # "skipBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/4 v10, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    move-object/from16 v9, p0

    invoke-direct/range {v8 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2650
    .restart local v8    # "skipBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/16 v39, 0x0

    .local v39, "m":I
    :goto_5
    move/from16 v0, v39

    if-lt v0, v12, :cond_9

    .line 2662
    .end local v39    # "m":I
    :cond_3
    mul-int v4, v11, v12

    new-array v0, v4, [I

    move-object/from16 v34, v0

    .line 2663
    .local v34, "grayImg":[I
    const/4 v5, 0x0

    const/4 v4, 0x1

    move/from16 v0, v49

    if-gt v0, v4, :cond_d

    const/4 v4, 0x3

    :goto_6
    aput v4, v17, v5

    const/4 v4, 0x0

    const/4 v5, -0x1

    aput v5, v18, v4

    .line 2664
    const/4 v4, 0x1

    const/4 v5, -0x3

    aput v5, v17, v4

    const/4 v4, 0x1

    const/4 v5, -0x1

    aput v5, v18, v4

    .line 2665
    const/4 v4, 0x2

    const/4 v5, 0x2

    aput v5, v17, v4

    const/4 v4, 0x2

    const/4 v5, -0x2

    aput v5, v18, v4

    .line 2666
    const/4 v4, 0x3

    const/4 v5, -0x2

    aput v5, v17, v4

    const/4 v4, 0x3

    const/4 v5, -0x2

    aput v5, v18, v4

    .line 2667
    add-int/lit8 v38, v31, -0x1

    .local v38, "j":I
    :goto_7
    if-gez v38, :cond_e

    .line 2680
    const/16 v37, 0x0

    .line 2681
    const/16 v39, 0x0

    .restart local v39    # "m":I
    :goto_8
    move/from16 v0, v39

    if-lt v0, v12, :cond_11

    .line 2696
    if-eqz p2, :cond_15

    .line 2697
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4

    add-int v4, v27, v7

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    if-le v4, v5, :cond_4

    .line 2698
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    add-int v5, v27, v7

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    invoke-virtual {v4, v5, v9}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->expand(II)V

    .line 2700
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v29, p7

    invoke-virtual/range {v24 .. v29}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combine(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_0

    .line 2599
    .end local v3    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v8    # "skipBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v11    # "gridW":I
    .end local v12    # "gridH":I
    .end local v15    # "enableSkip":Z
    .end local v23    # "combOp":I
    .end local v31    # "bpp":I
    .end local v34    # "grayImg":[I
    .end local v35    # "gridX":I
    .end local v36    # "gridY":I
    .end local v37    # "i":I
    .end local v38    # "j":I
    .end local v39    # "m":I
    .end local v40    # "mmr":Z
    .end local v42    # "patH":I
    .end local v43    # "patW":I
    .end local v44    # "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    .end local v45    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .end local v47    # "stepX":I
    .end local v48    # "stepY":I
    .end local v49    # "templ":I
    :cond_5
    const/16 v40, 0x0

    goto/16 :goto_1

    .line 2601
    .restart local v40    # "mmr":Z
    .restart local v49    # "templ":I
    :cond_6
    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2631
    .restart local v11    # "gridW":I
    .restart local v12    # "gridH":I
    .restart local v15    # "enableSkip":Z
    .restart local v23    # "combOp":I
    .restart local v31    # "bpp":I
    .restart local v35    # "gridX":I
    .restart local v36    # "gridY":I
    .restart local v37    # "i":I
    .restart local v44    # "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    .restart local v45    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .restart local v47    # "stepX":I
    .restart local v48    # "stepY":I
    :cond_7
    add-int/lit8 v31, v31, 0x1

    .line 2632
    shl-int/lit8 v37, v37, 0x1

    goto/16 :goto_3

    .line 2644
    .restart local v42    # "patH":I
    .restart local v43    # "patW":I
    :cond_8
    const/4 v9, 0x0

    goto/16 :goto_4

    .line 2651
    .restart local v3    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .restart local v8    # "skipBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .restart local v39    # "m":I
    :cond_9
    const/16 v41, 0x0

    .local v41, "n":I
    :goto_9
    move/from16 v0, v41

    if-lt v0, v11, :cond_a

    .line 2650
    add-int/lit8 v39, v39, 0x1

    goto :goto_5

    .line 2652
    :cond_a
    mul-int v4, v39, v48

    add-int v4, v4, v35

    mul-int v5, v41, v47

    add-int v50, v4, v5

    .line 2653
    .local v50, "xx":I
    mul-int v4, v39, v47

    add-int v4, v4, v36

    mul-int v5, v41, v48

    sub-int v51, v4, v5

    .line 2654
    .local v51, "yy":I
    add-int v4, v50, v43

    shr-int/lit8 v4, v4, 0x8

    if-lez v4, :cond_b

    shr-int/lit8 v4, v50, 0x8

    if-ge v4, v6, :cond_b

    add-int v4, v51, v42

    shr-int/lit8 v4, v4, 0x8

    if-lez v4, :cond_b

    shr-int/lit8 v4, v51, 0x8

    if-lt v4, v7, :cond_c

    .line 2655
    :cond_b
    move/from16 v0, v41

    move/from16 v1, v39

    invoke-virtual {v8, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    .line 2651
    :cond_c
    add-int/lit8 v41, v41, 0x1

    goto :goto_9

    .line 2663
    .end local v39    # "m":I
    .end local v41    # "n":I
    .end local v50    # "xx":I
    .end local v51    # "yy":I
    .restart local v34    # "grayImg":[I
    :cond_d
    const/4 v4, 0x2

    goto/16 :goto_6

    .line 2668
    .restart local v38    # "j":I
    :cond_e
    const/4 v14, 0x0

    const/16 v19, -0x1

    move-object/from16 v9, p0

    move/from16 v10, v40

    move/from16 v13, v49

    move-object/from16 v16, v8

    move-object/from16 v20, p7

    invoke-virtual/range {v9 .. v20}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v33

    .line 2669
    .local v33, "grayBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/16 v37, 0x0

    .line 2670
    const/16 v39, 0x0

    .restart local v39    # "m":I
    :goto_a
    move/from16 v0, v39

    if-lt v0, v12, :cond_f

    .line 2667
    add-int/lit8 v38, v38, -0x1

    goto/16 :goto_7

    .line 2671
    :cond_f
    const/16 v41, 0x0

    .restart local v41    # "n":I
    :goto_b
    move/from16 v0, v41

    if-lt v0, v11, :cond_10

    .line 2670
    add-int/lit8 v39, v39, 0x1

    goto :goto_a

    .line 2672
    :cond_10
    move-object/from16 v0, v33

    move/from16 v1, v41

    move/from16 v2, v39

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    aget v5, v34, v37

    and-int/lit8 v5, v5, 0x1

    xor-int v30, v4, v5

    .line 2673
    .local v30, "bit":I
    aget v4, v34, v37

    shl-int/lit8 v4, v4, 0x1

    or-int v4, v4, v30

    aput v4, v34, v37

    .line 2674
    add-int/lit8 v37, v37, 0x1

    .line 2671
    add-int/lit8 v41, v41, 0x1

    goto :goto_b

    .line 2682
    .end local v30    # "bit":I
    .end local v33    # "grayBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v41    # "n":I
    :cond_11
    mul-int v4, v39, v48

    add-int v50, v35, v4

    .line 2683
    .restart local v50    # "xx":I
    mul-int v4, v39, v47

    add-int v51, v36, v4

    .line 2684
    .restart local v51    # "yy":I
    const/16 v41, 0x0

    .restart local v41    # "n":I
    :goto_c
    move/from16 v0, v41

    if-lt v0, v11, :cond_12

    .line 2681
    add-int/lit8 v39, v39, 0x1

    goto/16 :goto_8

    .line 2685
    :cond_12
    if-eqz v15, :cond_13

    move/from16 v0, v41

    move/from16 v1, v39

    invoke-virtual {v8, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v4

    if-nez v4, :cond_14

    .line 2686
    :cond_13
    aget v4, v34, v37

    move-object/from16 v0, v44

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v20

    .line 2687
    .local v20, "patternBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    shr-int/lit8 v21, v50, 0x8

    shr-int/lit8 v22, v51, 0x8

    move-object/from16 v19, v3

    move-object/from16 v24, p7

    invoke-virtual/range {v19 .. v24}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combine(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIILcom/cerience/reader/render/PDFObserver;)V

    .line 2689
    .end local v20    # "patternBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_14
    add-int v50, v50, v47

    .line 2690
    sub-int v51, v51, v48

    .line 2691
    add-int/lit8 v37, v37, 0x1

    .line 2684
    add-int/lit8 v41, v41, 0x1

    goto :goto_c

    .line 2704
    .end local v41    # "n":I
    .end local v50    # "xx":I
    .end local v51    # "yy":I
    :cond_15
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public readImage([BIIIILcom/cerience/reader/render/PDFObserver;II)I
    .locals 28
    .param p1, "outImageData"    # [B
    .param p2, "offsetA"    # I
    .param p3, "widthA"    # I
    .param p4, "heightA"    # I
    .param p5, "scaleFactor"    # I
    .param p6, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p7, "startPercent"    # I
    .param p8, "stopPercent"    # I

    .prologue
    .line 1464
    const/4 v10, 0x0

    .line 1465
    .local v10, "curProgress":I
    move/from16 v6, p2

    .line 1466
    .local v6, "offset":I
    add-int/lit8 v3, p3, 0x7

    div-int/lit8 v27, v3, 0x8

    .line 1467
    .local v27, "widthBytes":I
    add-int/lit8 v3, p5, -0x1

    add-int v3, v3, p3

    div-int v26, v3, p5

    .line 1468
    .local v26, "outImageWidth":I
    add-int/lit8 v3, p5, -0x1

    add-int v3, v3, p4

    div-int v25, v3, p5

    .line 1469
    .local v25, "outImageHeight":I
    mul-int v24, v26, v25

    .line 1470
    .local v24, "length":I
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->reset(Lcom/cerience/reader/render/PDFObserver;)V

    .line 1471
    div-int/lit8 v3, p3, 0x8

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageW:I

    div-int/lit8 v4, v4, 0x8

    if-ne v3, v4, :cond_0

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    move/from16 v0, p4

    if-eq v0, v3, :cond_1

    .line 1472
    :cond_0
    const/4 v3, -0x1

    .line 1502
    :goto_0
    return v3

    .line 1475
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget-object v3, v3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    if-eqz v3, :cond_2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->defCombOp:I

    if-eqz v3, :cond_9

    .line 1476
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget-object v3, v3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-nez v3, :cond_3

    .line 1477
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    mul-int v4, v27, p4

    new-array v4, v4, [B

    iput-object v4, v3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 1479
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getDataPtr()[B

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    .line 1481
    move/from16 v0, v27

    new-array v2, v0, [B

    .line 1482
    .local v2, "lineBuf":[B
    const/16 v23, 0x0

    .local v23, "i":I
    :goto_1
    move/from16 v0, v23

    move/from16 v1, p4

    if-lt v0, v1, :cond_6

    .line 1498
    .end local v2    # "lineBuf":[B
    .end local v23    # "i":I
    :cond_4
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->close()V

    .line 1499
    if-eqz p6, :cond_5

    invoke-interface/range {p6 .. p6}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1500
    const/16 v24, -0x1

    :cond_5
    move/from16 v3, v24

    .line 1502
    goto :goto_0

    .line 1483
    .restart local v2    # "lineBuf":[B
    .restart local v23    # "i":I
    :cond_6
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v27

    invoke-virtual {v0, v2, v3, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->read([BII)I

    .line 1484
    const/4 v3, 0x0

    const/4 v8, 0x1

    move/from16 v4, p3

    move-object/from16 v5, p1

    move/from16 v7, p5

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->downsampleBinaryLineToGray([BII[BIIZ)V

    .line 1485
    rem-int v3, v23, p5

    add-int/lit8 v4, p5, -0x1

    if-ne v3, v4, :cond_7

    .line 1486
    add-int v6, v6, v26

    .line 1488
    :cond_7
    rem-int/lit8 v3, v23, 0x8

    if-nez v3, :cond_8

    move-object/from16 v7, p6

    move/from16 v8, v23

    move/from16 v9, p4

    move/from16 v11, p7

    move/from16 v12, p8

    .line 1489
    invoke-static/range {v7 .. v12}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v10

    .line 1490
    if-eqz p6, :cond_8

    invoke-interface/range {p6 .. p6}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1482
    :cond_8
    add-int/lit8 v23, v23, 0x1

    goto :goto_1

    .line 1496
    .end local v2    # "lineBuf":[B
    .end local v23    # "i":I
    :cond_9
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v11, p0

    move-object/from16 v15, p1

    move/from16 v16, p2

    move/from16 v17, p3

    move/from16 v18, p4

    move/from16 v19, p5

    move-object/from16 v20, p6

    move/from16 v21, p7

    move/from16 v22, p8

    invoke-virtual/range {v11 .. v22}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeBitmapToGray(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[BIIIILcom/cerience/reader/render/PDFObserver;II)V

    goto :goto_2
.end method

.method readLong()I
    .locals 7

    .prologue
    const/4 v6, -0x1

    .line 3824
    iget-object v5, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c0":I
    if-eq v1, v6, :cond_0

    .line 3825
    iget-object v5, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .local v2, "c1":I
    if-eq v2, v6, :cond_0

    .line 3826
    iget-object v5, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    .local v3, "c2":I
    if-eq v3, v6, :cond_0

    .line 3827
    iget-object v5, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    .local v4, "c3":I
    if-ne v4, v6, :cond_2

    .line 3828
    .end local v2    # "c1":I
    .end local v3    # "c2":I
    .end local v4    # "c3":I
    :cond_0
    const v0, 0x7fffffff

    .line 3834
    :cond_1
    :goto_0
    return v0

    .line 3830
    .restart local v2    # "c1":I
    .restart local v3    # "c2":I
    .restart local v4    # "c3":I
    :cond_2
    shl-int/lit8 v5, v1, 0x18

    shl-int/lit8 v6, v2, 0x10

    or-int/2addr v5, v6

    shl-int/lit8 v6, v3, 0x8

    or-int/2addr v5, v6

    or-int v0, v5, v4

    .line 3831
    .local v0, "c":I
    and-int/lit16 v5, v1, 0x80

    if-eqz v5, :cond_1

    .line 3832
    or-int/lit8 v0, v0, 0x0

    goto :goto_0
.end method

.method readPageInfoSeg(I)V
    .locals 11
    .param p1, "length"    # I

    .prologue
    const/4 v2, 0x0

    const v1, 0x7fffffff

    .line 3556
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageW:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    if-eq v0, v1, :cond_0

    .line 3557
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v9

    .local v9, "xRes":I
    if-eq v9, v1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v10

    .local v10, "yRes":I
    if-eq v10, v1, :cond_0

    .line 3558
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v7

    .local v7, "flags":I
    if-eq v7, v1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v8

    .local v8, "striping":I
    if-ne v8, v1, :cond_1

    .line 3573
    .end local v7    # "flags":I
    .end local v8    # "striping":I
    .end local v9    # "xRes":I
    .end local v10    # "yRes":I
    :cond_0
    :goto_0
    return-void

    .line 3562
    .restart local v7    # "flags":I
    .restart local v8    # "striping":I
    .restart local v9    # "xRes":I
    .restart local v10    # "yRes":I
    :cond_1
    shr-int/lit8 v0, v7, 0x2

    and-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    .line 3563
    shr-int/lit8 v0, v7, 0x3

    and-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->defCombOp:I

    .line 3566
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 3567
    and-int/lit16 v0, v8, 0x7fff

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    .line 3571
    :goto_1
    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageW:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    if-eqz v1, :cond_3

    const/4 v6, 0x1

    :goto_2
    move-object v1, p0

    move v5, v2

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    goto :goto_0

    .line 3569
    :cond_2
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    goto :goto_1

    :cond_3
    move v6, v2

    .line 3571
    goto :goto_2
.end method

.method readPatternDictSeg(IILcom/cerience/reader/render/PDFObserver;)V
    .locals 23
    .param p1, "segNum"    # I
    .param p2, "length"    # I
    .param p3, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2528
    const/4 v3, 0x4

    new-array v11, v3, [I

    .line 2529
    .local v11, "atx":[I
    const/4 v3, 0x4

    new-array v12, v3, [I

    .line 2532
    .local v12, "aty":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v16

    .local v16, "flags":I
    const v3, 0x7fffffff

    move/from16 v0, v16

    if-eq v0, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v21

    .local v21, "patternW":I
    const v3, 0x7fffffff

    move/from16 v0, v21

    if-eq v0, v3, :cond_0

    .line 2533
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v6

    .local v6, "patternH":I
    const v3, 0x7fffffff

    if-eq v6, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v17

    .local v17, "grayMax":I
    const v3, 0x7fffffff

    move/from16 v0, v17

    if-ne v0, v3, :cond_1

    .line 2566
    .end local v6    # "patternH":I
    .end local v17    # "grayMax":I
    .end local v21    # "patternW":I
    :cond_0
    :goto_0
    return-void

    .line 2537
    .restart local v6    # "patternH":I
    .restart local v17    # "grayMax":I
    .restart local v21    # "patternW":I
    :cond_1
    shr-int/lit8 v3, v16, 0x1

    and-int/lit8 v7, v3, 0x3

    .line 2538
    .local v7, "templ":I
    and-int/lit8 v19, v16, 0x1

    .line 2541
    .local v19, "mmr":I
    if-nez v19, :cond_2

    .line 2542
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v3}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2543
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2547
    :cond_2
    const/4 v3, 0x0

    move/from16 v0, v21

    neg-int v4, v0

    aput v4, v11, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v12, v3

    .line 2548
    const/4 v3, 0x1

    const/4 v4, -0x3

    aput v4, v11, v3

    const/4 v3, 0x1

    const/4 v4, -0x1

    aput v4, v12, v3

    .line 2549
    const/4 v3, 0x2

    const/4 v4, 0x2

    aput v4, v11, v3

    const/4 v3, 0x2

    const/4 v4, -0x2

    aput v4, v12, v3

    .line 2550
    const/4 v3, 0x3

    const/4 v4, -0x2

    aput v4, v11, v3

    const/4 v3, 0x3

    const/4 v4, -0x2

    aput v4, v12, v3

    .line 2551
    if-eqz v19, :cond_3

    const/4 v4, 0x1

    :goto_1
    add-int/lit8 v3, v17, 0x1

    mul-int v5, v3, v21

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    add-int/lit8 v13, p2, -0x7

    move-object/from16 v3, p0

    move-object/from16 v14, p3

    invoke-virtual/range {v3 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v15

    .line 2554
    .local v15, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    new-instance v20, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;

    add-int/lit8 v3, v17, 0x1

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;II)V

    .line 2557
    .local v20, "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    const/16 v22, 0x0

    .line 2558
    .local v22, "x":I
    const/16 v18, 0x0

    .local v18, "i":I
    :goto_2
    move/from16 v0, v18

    move/from16 v1, v17

    if-le v0, v1, :cond_4

    .line 2564
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    move-object/from16 v0, v20

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 2551
    .end local v15    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v18    # "i":I
    .end local v20    # "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    .end local v22    # "x":I
    :cond_3
    const/4 v4, 0x0

    goto :goto_1

    .line 2559
    .restart local v15    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .restart local v18    # "i":I
    .restart local v20    # "patternDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
    .restart local v22    # "x":I
    :cond_4
    const/4 v3, 0x0

    move/from16 v0, v22

    move/from16 v1, v21

    invoke-virtual {v15, v0, v3, v1, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getSlice(IIII)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v3

    move-object/from16 v0, v20

    move/from16 v1, v18

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->setBitmap(ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V

    .line 2560
    add-int v22, v22, v21

    .line 2558
    add-int/lit8 v18, v18, 0x1

    goto :goto_2
.end method

.method readProfilesSeg(I)V
    .locals 2
    .param p1, "length"    # I

    .prologue
    .line 3590
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 3593
    return-void

    .line 3591
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 3590
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method readSegments(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 22
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1595
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v3

    .local v3, "segNum":I
    const v2, 0x7fffffff

    if-ne v3, v2, :cond_2

    .line 1744
    :cond_1
    :goto_0
    const/4 v5, 0x0

    .line 1745
    .local v5, "refSegs":[I
    return-void

    .line 1598
    .end local v5    # "refSegs":[I
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v20

    .local v20, "segFlags":I
    const v2, 0x7fffffff

    move/from16 v0, v20

    if-eq v0, v2, :cond_1

    .line 1602
    and-int/lit8 v21, v20, 0x3f

    .line 1605
    .local v21, "segType":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v19

    .local v19, "refFlags":I
    const v2, 0x7fffffff

    move/from16 v0, v19

    if-eq v0, v2, :cond_1

    .line 1609
    shr-int/lit8 v6, v19, 0x5

    .line 1610
    .local v6, "nRefSegs":I
    const/4 v2, 0x7

    if-ne v6, v2, :cond_3

    .line 1611
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v15

    .local v15, "c1":I
    const/4 v2, -0x1

    if-eq v15, v2, :cond_1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v16

    .local v16, "c2":I
    const/4 v2, -0x1

    move/from16 v0, v16

    if-eq v0, v2, :cond_1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v17

    .local v17, "c3":I
    const/4 v2, -0x1

    move/from16 v0, v17

    if-eq v0, v2, :cond_1

    .line 1615
    shl-int/lit8 v2, v19, 0x18

    shl-int/lit8 v7, v15, 0x10

    or-int/2addr v2, v7

    shl-int/lit8 v7, v16, 0x8

    or-int/2addr v2, v7

    or-int v19, v2, v17

    .line 1616
    const v2, 0x1fffffff

    and-int v6, v19, v2

    .line 1617
    const/16 v18, 0x0

    .local v18, "i":I
    :goto_1
    add-int/lit8 v2, v6, 0x9

    shr-int/lit8 v2, v2, 0x3

    move/from16 v0, v18

    if-lt v0, v2, :cond_7

    .line 1623
    .end local v15    # "c1":I
    .end local v16    # "c2":I
    .end local v17    # "c3":I
    .end local v18    # "i":I
    :cond_3
    new-array v5, v6, [I

    .line 1624
    .restart local v5    # "refSegs":[I
    const/16 v2, 0x100

    if-gt v3, v2, :cond_9

    .line 1625
    const/16 v18, 0x0

    .restart local v18    # "i":I
    :goto_2
    move/from16 v0, v18

    if-lt v0, v6, :cond_8

    .line 1648
    :cond_4
    and-int/lit8 v2, v20, 0x40

    if-eqz v2, :cond_b

    .line 1649
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v2

    const v7, 0x7fffffff

    if-eq v2, v7, :cond_1

    .line 1661
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v4

    .local v4, "segLength":I
    const v2, 0x7fffffff

    if-eq v4, v2, :cond_1

    .line 1667
    sparse-switch v21, :sswitch_data_0

    .line 1730
    const/16 v18, 0x0

    :goto_3
    move/from16 v0, v18

    if-lt v0, v4, :cond_c

    .line 1739
    :cond_6
    :goto_4
    const/4 v5, 0x0

    .line 1740
    if-eqz p1, :cond_0

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_0

    .line 1618
    .end local v4    # "segLength":I
    .end local v5    # "refSegs":[I
    .restart local v15    # "c1":I
    .restart local v16    # "c2":I
    .restart local v17    # "c3":I
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v15

    .line 1617
    add-int/lit8 v18, v18, 0x1

    goto :goto_1

    .line 1626
    .end local v15    # "c1":I
    .end local v16    # "c2":I
    .end local v17    # "c3":I
    .restart local v5    # "refSegs":[I
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v2

    aput v2, v5, v18

    const v7, 0x7fffffff

    if-eq v2, v7, :cond_4

    .line 1625
    add-int/lit8 v18, v18, 0x1

    goto :goto_2

    .line 1631
    .end local v18    # "i":I
    :cond_9
    const/high16 v2, 0x10000

    if-gt v3, v2, :cond_a

    .line 1632
    const/16 v18, 0x0

    .restart local v18    # "i":I
    :goto_5
    move/from16 v0, v18

    if-ge v0, v6, :cond_4

    .line 1633
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v2

    aput v2, v5, v18

    const v7, 0x7fffffff

    if-eq v2, v7, :cond_4

    .line 1632
    add-int/lit8 v18, v18, 0x1

    goto :goto_5

    .line 1639
    .end local v18    # "i":I
    :cond_a
    const/16 v18, 0x0

    .restart local v18    # "i":I
    :goto_6
    move/from16 v0, v18

    if-ge v0, v6, :cond_4

    .line 1640
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v2

    aput v2, v5, v18

    const v7, 0x7fffffff

    if-eq v2, v7, :cond_4

    .line 1639
    add-int/lit8 v18, v18, 0x1

    goto :goto_6

    .line 1654
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v2

    const v7, 0x7fffffff

    if-ne v2, v7, :cond_5

    goto/16 :goto_0

    .restart local v4    # "segLength":I
    :sswitch_0
    move-object/from16 v2, p0

    move-object/from16 v7, p1

    .line 1669
    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/pdf/JBIG2Stream;->readSymbolDictSeg(II[IILcom/cerience/reader/render/PDFObserver;)Z

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_0

    .line 1675
    :sswitch_1
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readTextRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto :goto_4

    .line 1678
    :sswitch_2
    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readTextRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1681
    :sswitch_3
    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readTextRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1684
    :sswitch_4
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->readPatternDictSeg(IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1687
    :sswitch_5
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readHalftoneRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1690
    :sswitch_6
    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readHalftoneRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1693
    :sswitch_7
    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readHalftoneRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1696
    :sswitch_8
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object/from16 v12, p1

    invoke-virtual/range {v7 .. v12}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRegionSeg(IZZILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1699
    :sswitch_9
    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object/from16 v12, p1

    invoke-virtual/range {v7 .. v12}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRegionSeg(IZZILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1702
    :sswitch_a
    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object/from16 v12, p1

    invoke-virtual/range {v7 .. v12}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRegionSeg(IZZILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1705
    :sswitch_b
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1708
    :sswitch_c
    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1711
    :sswitch_d
    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object/from16 v7, p0

    move v8, v3

    move v11, v4

    move-object v12, v5

    move v13, v6

    move-object/from16 v14, p1

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_4

    .line 1714
    :sswitch_e
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->readPageInfoSeg(I)V

    goto/16 :goto_4

    .line 1717
    :sswitch_f
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->readEndOfStripeSeg(I)V

    goto/16 :goto_4

    .line 1720
    :sswitch_10
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->readProfilesSeg(I)V

    goto/16 :goto_4

    .line 1723
    :sswitch_11
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->readCodeTableSeg(II)V

    goto/16 :goto_4

    .line 1726
    :sswitch_12
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->readExtensionSeg(I)V

    goto/16 :goto_4

    .line 1731
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v15

    .restart local v15    # "c1":I
    const/4 v2, -0x1

    if-eq v15, v2, :cond_1

    .line 1730
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_3

    .line 1667
    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x4 -> :sswitch_1
        0x6 -> :sswitch_2
        0x7 -> :sswitch_3
        0x10 -> :sswitch_4
        0x14 -> :sswitch_5
        0x16 -> :sswitch_6
        0x17 -> :sswitch_7
        0x24 -> :sswitch_8
        0x26 -> :sswitch_9
        0x27 -> :sswitch_a
        0x28 -> :sswitch_b
        0x2a -> :sswitch_c
        0x2b -> :sswitch_d
        0x30 -> :sswitch_e
        0x32 -> :sswitch_f
        0x34 -> :sswitch_10
        0x35 -> :sswitch_11
        0x3e -> :sswitch_12
    .end sparse-switch
.end method

.method readSymbolDictSeg(II[IILcom/cerience/reader/render/PDFObserver;)Z
    .locals 81
    .param p1, "segNum"    # I
    .param p2, "length"    # I
    .param p3, "refSegs"    # [I
    .param p4, "nRefSegs"    # I
    .param p5, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1758
    const/4 v4, 0x4

    new-array v0, v4, [I

    move-object/from16 v72, v0

    .line 1759
    .local v72, "sdATX":[I
    const/4 v4, 0x4

    new-array v0, v4, [I

    move-object/from16 v73, v0

    .line 1760
    .local v73, "sdATY":[I
    const/4 v4, 0x2

    new-array v12, v4, [I

    .line 1761
    .local v12, "sdrATX":[I
    const/4 v4, 0x2

    new-array v13, v4, [I

    .line 1774
    .local v13, "sdrATY":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v49

    .local v49, "flags":I
    const v4, 0x7fffffff

    move/from16 v0, v49

    if-ne v0, v4, :cond_0

    .line 1776
    const/4 v4, 0x0

    .line 2077
    :goto_0
    return v4

    .line 1778
    :cond_0
    shr-int/lit8 v4, v49, 0xa

    and-int/lit8 v74, v4, 0x3

    .line 1779
    .local v74, "sdTemplate":I
    shr-int/lit8 v4, v49, 0xc

    and-int/lit8 v7, v4, 0x1

    .line 1780
    .local v7, "sdrTemplate":I
    and-int/lit8 v50, v49, 0x1

    .line 1781
    .local v50, "huff":I
    shr-int/lit8 v4, v49, 0x1

    and-int/lit8 v70, v4, 0x1

    .line 1782
    .local v70, "refAgg":I
    shr-int/lit8 v4, v49, 0x2

    and-int/lit8 v55, v4, 0x3

    .line 1783
    .local v55, "huffDH":I
    shr-int/lit8 v4, v49, 0x4

    and-int/lit8 v57, v4, 0x3

    .line 1784
    .local v57, "huffDW":I
    shr-int/lit8 v4, v49, 0x6

    and-int/lit8 v53, v4, 0x1

    .line 1785
    .local v53, "huffBMSize":I
    shr-int/lit8 v4, v49, 0x7

    and-int/lit8 v51, v4, 0x1

    .line 1786
    .local v51, "huffAggInst":I
    shr-int/lit8 v4, v49, 0x8

    and-int/lit8 v45, v4, 0x1

    .line 1787
    .local v45, "contextUsed":I
    shr-int/lit8 v4, v49, 0x9

    and-int/lit8 v44, v4, 0x1

    .line 1790
    .local v44, "contextRetained":I
    if-nez v50, :cond_4

    .line 1791
    if-nez v74, :cond_2

    .line 1792
    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v72, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v73, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    .line 1793
    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v72, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v73, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    .line 1794
    const/4 v4, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v72, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    const/4 v4, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v73, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    .line 1795
    const/4 v4, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v72, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_1

    const/4 v4, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v73, v4

    const v4, 0x7fffffff

    if-ne v8, v4, :cond_4

    .line 1797
    :cond_1
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1800
    :cond_2
    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v72, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_3

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v73, v4

    const v4, 0x7fffffff

    if-ne v8, v4, :cond_4

    .line 1802
    :cond_3
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1808
    :cond_4
    if-eqz v70, :cond_6

    if-nez v7, :cond_6

    .line 1809
    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v12, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_5

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v13, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_5

    .line 1810
    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v12, v4

    const v4, 0x7fffffff

    if-eq v8, v4, :cond_5

    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v8

    aput v8, v13, v4

    const v4, 0x7fffffff

    if-ne v8, v4, :cond_6

    .line 1812
    :cond_5
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1817
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v66

    .local v66, "numExSyms":I
    const v4, 0x7fffffff

    move/from16 v0, v66

    if-eq v0, v4, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v68

    .local v68, "numNewSyms":I
    const v4, 0x7fffffff

    move/from16 v0, v68

    if-ne v0, v4, :cond_8

    .line 1819
    .end local v68    # "numNewSyms":I
    :cond_7
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1823
    .restart local v68    # "numNewSyms":I
    :cond_8
    new-instance v43, Ljava/util/Vector;

    invoke-direct/range {v43 .. v43}, Ljava/util/Vector;-><init>()V

    .line 1824
    .local v43, "codeTables":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;>;"
    const/16 v67, 0x0

    .line 1825
    .local v67, "numInputSyms":I
    const/16 v59, 0x0

    .local v59, "i":I
    :goto_1
    move/from16 v0, v59

    move/from16 v1, p4

    if-lt v0, v1, :cond_e

    .line 1835
    const/16 v23, 0x0

    .line 1836
    .local v23, "symCodeLen":I
    const/16 v59, 0x1

    .line 1837
    :goto_2
    add-int v4, v67, v68

    move/from16 v0, v59

    if-lt v0, v4, :cond_11

    .line 1843
    add-int v4, v67, v68

    new-array v0, v4, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v24, v0

    .line 1844
    .local v24, "bitmaps":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/16 v59, 0x0

    :goto_3
    add-int v4, v67, v68

    move/from16 v0, v59

    if-lt v0, v4, :cond_12

    .line 1847
    const/16 v64, 0x0

    .line 1848
    .local v64, "k":I
    const/16 v61, 0x0

    .line 1849
    .local v61, "inputSymbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    const/16 v59, 0x0

    :goto_4
    move/from16 v0, v59

    move/from16 v1, p4

    if-lt v0, v1, :cond_13

    .line 1860
    const/16 v58, 0x0

    .local v58, "huffDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v56, v58

    .line 1861
    .local v56, "huffDHTable":Ljava/lang/Object;
    const/16 v52, 0x0

    .local v52, "huffAggInstTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v54, v52

    .line 1862
    .local v54, "huffBMSizeTable":Ljava/lang/Object;
    const/16 v59, 0x0

    .line 1863
    if-eqz v50, :cond_9

    .line 1864
    if-nez v55, :cond_16

    .line 1865
    sget-object v56, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableD:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .local v56, "huffDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v60, v59

    .line 1871
    .end local v59    # "i":I
    .local v60, "i":I
    :goto_5
    if-nez v57, :cond_18

    .line 1872
    sget-object v58, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableB:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 1878
    :goto_6
    if-nez v53, :cond_1a

    .line 1879
    sget-object v54, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 1883
    .local v54, "huffBMSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :goto_7
    if-nez v51, :cond_1b

    .line 1884
    sget-object v52, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move/from16 v59, v60

    .line 1891
    .end local v54    # "huffBMSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v56    # "huffDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v60    # "i":I
    .restart local v59    # "i":I
    :cond_9
    :goto_8
    if-eqz v50, :cond_1c

    .line 1892
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 1905
    :goto_9
    if-eqz v70, :cond_a

    .line 1906
    if-eqz v45, :cond_1e

    if-eqz v61, :cond_1e

    .line 1907
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getRefinementRegionStats()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetRefinementStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 1914
    :cond_a
    :goto_a
    const/16 v77, 0x0

    .line 1915
    .local v77, "symWidths":[I
    if-eqz v50, :cond_b

    if-nez v70, :cond_b

    .line 1916
    move/from16 v0, v68

    new-array v0, v0, [I

    move-object/from16 v77, v0

    .line 1919
    :cond_b
    const/4 v6, 0x0

    .line 1920
    .local v6, "symHeight":I
    const/16 v59, 0x0

    .line 1921
    :cond_c
    move/from16 v0, v59

    move/from16 v1, v68

    if-lt v0, v1, :cond_1f

    .line 2045
    new-instance v78, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;

    move-object/from16 v0, v78

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, v66

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;II)V

    .line 2048
    .local v78, "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    const/16 v62, 0x0

    .local v62, "j":I
    move/from16 v59, v62

    .line 2049
    const/16 v48, 0x0

    .line 2050
    .local v48, "ex":Z
    :goto_b
    add-int v4, v67, v68

    move/from16 v0, v59

    if-lt v0, v4, :cond_32

    .line 2067
    if-nez v50, :cond_d

    if-eqz v44, :cond_d

    .line 2068
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copy()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v4

    move-object/from16 v0, v78

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->setGenericRegionStats(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2069
    if-eqz v70, :cond_d

    .line 2070
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copy()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v4

    move-object/from16 v0, v78

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->setRefinementRegionStats(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2075
    :cond_d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    move-object/from16 v0, v78

    invoke-virtual {v4, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2077
    const/4 v4, 0x1

    goto/16 :goto_0

    .line 1826
    .end local v6    # "symHeight":I
    .end local v23    # "symCodeLen":I
    .end local v24    # "bitmaps":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v48    # "ex":Z
    .end local v52    # "huffAggInstTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v58    # "huffDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v61    # "inputSymbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    .end local v62    # "j":I
    .end local v64    # "k":I
    .end local v77    # "symWidths":[I
    .end local v78    # "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    :cond_e
    aget v4, p3, v59

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v75

    .line 1827
    .local v75, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v75 .. v75}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v8, 0x1

    if-ne v4, v8, :cond_10

    .line 1828
    check-cast v75, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;

    .end local v75    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v75 .. v75}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getSize()I

    move-result v4

    add-int v67, v67, v4

    .line 1825
    :cond_f
    :goto_c
    add-int/lit8 v59, v59, 0x1

    goto/16 :goto_1

    .line 1829
    .restart local v75    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    :cond_10
    invoke-virtual/range {v75 .. v75}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v8, 0x3

    if-ne v4, v8, :cond_f

    .line 1830
    move-object/from16 v0, v43

    move-object/from16 v1, v75

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_c

    .line 1838
    .end local v75    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .restart local v23    # "symCodeLen":I
    :cond_11
    add-int/lit8 v23, v23, 0x1

    .line 1839
    shl-int/lit8 v59, v59, 0x1

    goto/16 :goto_2

    .line 1845
    .restart local v24    # "bitmaps":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_12
    const/4 v4, 0x0

    aput-object v4, v24, v59

    .line 1844
    add-int/lit8 v59, v59, 0x1

    goto/16 :goto_3

    .line 1850
    .restart local v61    # "inputSymbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    .restart local v64    # "k":I
    :cond_13
    aget v4, p3, v59

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v75

    .line 1851
    .restart local v75    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v75 .. v75}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v8, 0x1

    if-ne v4, v8, :cond_14

    move-object/from16 v61, v75

    .line 1852
    check-cast v61, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;

    .line 1853
    const/16 v62, 0x0

    .restart local v62    # "j":I
    :goto_d
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getSize()I

    move-result v4

    move/from16 v0, v62

    if-lt v0, v4, :cond_15

    .line 1849
    .end local v62    # "j":I
    :cond_14
    add-int/lit8 v59, v59, 0x1

    goto/16 :goto_4

    .line 1854
    .restart local v62    # "j":I
    :cond_15
    add-int/lit8 v65, v64, 0x1

    .end local v64    # "k":I
    .local v65, "k":I
    invoke-virtual/range {v61 .. v62}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v4

    aput-object v4, v24, v64

    .line 1853
    add-int/lit8 v62, v62, 0x1

    move/from16 v64, v65

    .end local v65    # "k":I
    .restart local v64    # "k":I
    goto :goto_d

    .line 1866
    .end local v62    # "j":I
    .end local v75    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .restart local v52    # "huffAggInstTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .local v54, "huffBMSizeTable":Ljava/lang/Object;
    .local v56, "huffDHTable":Ljava/lang/Object;
    .restart local v58    # "huffDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_16
    const/4 v4, 0x1

    move/from16 v0, v55

    if-ne v0, v4, :cond_17

    .line 1867
    sget-object v56, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableE:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .local v56, "huffDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v60, v59

    .line 1868
    .end local v59    # "i":I
    .restart local v60    # "i":I
    goto/16 :goto_5

    .line 1869
    .end local v60    # "i":I
    .local v56, "huffDHTable":Ljava/lang/Object;
    .restart local v59    # "i":I
    :cond_17
    add-int/lit8 v60, v59, 0x1

    .end local v59    # "i":I
    .restart local v60    # "i":I
    move-object/from16 v0, v43

    move/from16 v1, v59

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v56

    .local v56, "huffDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_5

    .line 1873
    :cond_18
    const/4 v4, 0x1

    move/from16 v0, v57

    if-ne v0, v4, :cond_19

    .line 1874
    sget-object v58, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableC:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 1875
    goto/16 :goto_6

    .line 1876
    :cond_19
    add-int/lit8 v59, v60, 0x1

    .end local v60    # "i":I
    .restart local v59    # "i":I
    move-object/from16 v0, v43

    move/from16 v1, v60

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v58

    move/from16 v60, v59

    .end local v59    # "i":I
    .restart local v60    # "i":I
    goto/16 :goto_6

    .line 1881
    :cond_1a
    add-int/lit8 v59, v60, 0x1

    .end local v60    # "i":I
    .restart local v59    # "i":I
    move-object/from16 v0, v43

    move/from16 v1, v60

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v54

    .local v54, "huffBMSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v60, v59

    .end local v59    # "i":I
    .restart local v60    # "i":I
    goto/16 :goto_7

    .line 1886
    :cond_1b
    add-int/lit8 v59, v60, 0x1

    .end local v60    # "i":I
    .restart local v59    # "i":I
    move-object/from16 v0, v43

    move/from16 v1, v60

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v52

    goto/16 :goto_8

    .line 1895
    .end local v54    # "huffBMSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v56    # "huffDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_1c
    if-eqz v45, :cond_1d

    if-eqz v61, :cond_1d

    .line 1896
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getGenericRegionStats()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v4

    move-object/from16 v0, p0

    move/from16 v1, v74

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 1900
    :goto_e
    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetIntStats(I)V

    .line 1901
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    goto/16 :goto_9

    .line 1898
    :cond_1d
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v74

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    goto :goto_e

    .line 1909
    :cond_1e
    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetRefinementStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    goto/16 :goto_a

    .line 1923
    .restart local v6    # "symHeight":I
    .restart local v77    # "symWidths":[I
    :cond_1f
    if-eqz v50, :cond_20

    .line 1924
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, v56

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v46

    .line 1928
    .local v46, "dh":I
    :goto_f
    if-gez v46, :cond_21

    move/from16 v0, v46

    neg-int v4, v0

    if-lt v4, v6, :cond_21

    .line 1931
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1926
    .end local v46    # "dh":I
    :cond_20
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v46

    .restart local v46    # "dh":I
    goto :goto_f

    .line 1933
    :cond_21
    add-int v6, v6, v46

    .line 1934
    const/4 v5, 0x0

    .line 1935
    .local v5, "symWidth":I
    const/16 v79, 0x0

    .line 1936
    .local v79, "totalWidth":I
    move/from16 v62, v59

    .line 1942
    .restart local v62    # "j":I
    :goto_10
    if-eqz v50, :cond_23

    .line 1943
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, v58

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v47

    .local v47, "dw":I
    const v4, 0x7fffffff

    move/from16 v0, v47

    if-ne v0, v4, :cond_24

    .line 2020
    :cond_22
    :goto_11
    if-eqz v50, :cond_c

    if-nez v70, :cond_c

    .line 2021
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, v54

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v36

    .line 2022
    .local v36, "bmSize":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 2023
    if-nez v36, :cond_30

    .line 2024
    new-instance v25, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/16 v27, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    move-object/from16 v26, p0

    move/from16 v28, v79

    move/from16 v29, v6

    invoke-direct/range {v25 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2025
    .local v25, "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    add-int/lit8 v4, v79, 0x7

    shr-int/lit8 v4, v4, 0x3

    mul-int v36, v6, v4

    .line 2026
    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getDataPtr()[B

    move-result-object v69

    .line 2027
    .local v69, "p":[B
    const/16 v64, 0x0

    :goto_12
    move/from16 v0, v64

    move/from16 v1, v36

    if-lt v0, v1, :cond_2f

    .line 2033
    .end local v69    # "p":[B
    :goto_13
    if-eqz p5, :cond_31

    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_31

    .line 2034
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1947
    .end local v25    # "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v36    # "bmSize":I
    .end local v47    # "dw":I
    :cond_23
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v47

    .restart local v47    # "dw":I
    const v4, 0x7fffffff

    move/from16 v0, v47

    if-eq v0, v4, :cond_22

    .line 1951
    :cond_24
    if-gez v47, :cond_25

    move/from16 v0, v47

    neg-int v4, v0

    if-lt v4, v5, :cond_25

    .line 1954
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1956
    :cond_25
    add-int v5, v5, v47

    .line 1959
    if-eqz v50, :cond_26

    if-nez v70, :cond_26

    .line 1960
    aput v5, v77, v59

    .line 1961
    add-int v79, v79, v5

    .line 2013
    :goto_14
    if-eqz p5, :cond_2e

    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 2014
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 1963
    :cond_26
    if-eqz v70, :cond_2c

    .line 1964
    if-eqz v50, :cond_28

    .line 1965
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, v52

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v19

    .local v19, "refAggNum":I
    const v4, 0x7fffffff

    move/from16 v0, v19

    if-eq v0, v4, :cond_22

    .line 1978
    :cond_27
    const/4 v4, 0x1

    move/from16 v0, v19

    if-ne v0, v4, :cond_2a

    .line 1980
    if-eqz v50, :cond_29

    .line 1981
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move/from16 v0, v23

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v76

    .line 1982
    .local v76, "symID":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    sget-object v8, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v10

    .line 1983
    .local v10, "refDX":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    sget-object v8, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v11

    .line 1984
    .local v11, "refDY":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    sget-object v8, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v36

    .line 1985
    .restart local v36    # "bmSize":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 1986
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 1992
    .end local v36    # "bmSize":I
    :goto_15
    aget-object v9, v24, v76

    .line 1993
    .local v9, "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    add-int v14, v67, v59

    .line 1994
    const/4 v8, 0x0

    move-object/from16 v4, p0

    invoke-virtual/range {v4 .. v13}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegion(IIIZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[I[I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v4

    .line 1993
    aput-object v4, v24, v14

    goto :goto_14

    .line 1969
    .end local v9    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v10    # "refDX":I
    .end local v11    # "refDY":I
    .end local v19    # "refAggNum":I
    .end local v76    # "symID":I
    :cond_28
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaaiStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v19

    .restart local v19    # "refAggNum":I
    const v4, 0x7fffffff

    move/from16 v0, v19

    if-ne v0, v4, :cond_27

    goto/16 :goto_11

    .line 1988
    :cond_29
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, v23

    invoke-virtual {v4, v0, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIAID(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v76

    .line 1989
    .restart local v76    # "symID":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v10

    .line 1990
    .restart local v10    # "refDX":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v11

    .restart local v11    # "refDY":I
    goto :goto_15

    .line 1997
    .end local v10    # "refDX":I
    .end local v11    # "refDY":I
    .end local v76    # "symID":I
    :cond_2a
    add-int v4, v67, v59

    .line 1998
    if-eqz v50, :cond_2b

    const/4 v15, 0x1

    :goto_16
    const/16 v16, 0x1

    .line 1999
    const/16 v20, 0x0

    add-int v21, v67, v59

    const/16 v22, 0x0

    .line 2000
    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    sget-object v30, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableF:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v31, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableH:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v32, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableK:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v33, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2001
    sget-object v34, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v35, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v36, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    sget-object v37, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-object/from16 v14, p0

    move/from16 v17, v5

    move/from16 v18, v6

    move/from16 v38, v7

    move-object/from16 v39, v12

    move-object/from16 v40, v13

    move-object/from16 v41, p5

    .line 1998
    invoke-virtual/range {v14 .. v41}, Lcom/cerience/reader/pdf/JBIG2Stream;->readTextRegion(ZZIIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[I[ILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v8

    .line 1997
    aput-object v8, v24, v4

    goto/16 :goto_14

    .line 1998
    :cond_2b
    const/4 v15, 0x0

    goto :goto_16

    .line 2006
    .end local v19    # "refAggNum":I
    :cond_2c
    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v25, p0

    move/from16 v27, v74

    move-object/from16 v30, v72

    move-object/from16 v31, v73

    invoke-virtual/range {v25 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream;->isFastDecode(ZIZZ[I[I)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 2007
    add-int v4, v67, v59

    new-instance v25, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/16 v27, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v26, p0

    move/from16 v28, v5

    move/from16 v29, v6

    invoke-direct/range {v25 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    aput-object v25, v24, v4

    .line 2008
    add-int v4, v67, v59

    aget-object v4, v24, v4

    move-object/from16 v0, p0

    move/from16 v1, v74

    move-object/from16 v2, p5

    invoke-virtual {v0, v4, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmapFast(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;ILcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_14

    .line 2010
    :cond_2d
    add-int v4, v67, v59

    const/16 v26, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v35, 0x0

    move-object/from16 v25, p0

    move/from16 v27, v5

    move/from16 v28, v6

    move/from16 v29, v74

    move-object/from16 v33, v72

    move-object/from16 v34, v73

    move-object/from16 v36, p5

    invoke-virtual/range {v25 .. v36}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v8

    aput-object v8, v24, v4

    goto/16 :goto_14

    .line 2016
    :cond_2e
    add-int/lit8 v59, v59, 0x1

    .line 1939
    goto/16 :goto_10

    .line 2028
    .restart local v25    # "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .restart local v36    # "bmSize":I
    .restart local v69    # "p":[B
    :cond_2f
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v69, v64

    .line 2027
    add-int/lit8 v64, v64, 0x1

    goto/16 :goto_12

    .line 2031
    .end local v25    # "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v69    # "p":[B
    :cond_30
    const/16 v27, 0x1

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v26, p0

    move/from16 v28, v79

    move/from16 v29, v6

    move-object/from16 v37, p5

    invoke-virtual/range {v26 .. v37}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericBitmap(ZIIIZZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;[I[IILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v25

    .restart local v25    # "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    goto/16 :goto_13

    .line 2036
    :cond_31
    const/16 v80, 0x0

    .line 2037
    .local v80, "x":I
    :goto_17
    move/from16 v0, v62

    move/from16 v1, v59

    if-ge v0, v1, :cond_c

    .line 2038
    add-int v4, v67, v62

    const/4 v8, 0x0

    aget v14, v77, v62

    move-object/from16 v0, v25

    move/from16 v1, v80

    invoke-virtual {v0, v1, v8, v14, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getSlice(IIII)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v8

    aput-object v8, v24, v4

    .line 2039
    aget v4, v77, v62

    add-int v80, v80, v4

    .line 2037
    add-int/lit8 v62, v62, 0x1

    goto :goto_17

    .line 2051
    .end local v5    # "symWidth":I
    .end local v25    # "collBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v36    # "bmSize":I
    .end local v46    # "dh":I
    .end local v47    # "dw":I
    .end local v79    # "totalWidth":I
    .end local v80    # "x":I
    .restart local v48    # "ex":Z
    .restart local v78    # "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    :cond_32
    if-eqz v50, :cond_33

    .line 2052
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    sget-object v8, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v71

    .line 2056
    .local v71, "run":I
    :goto_18
    if-eqz v48, :cond_35

    .line 2057
    const/16 v42, 0x0

    .local v42, "cnt":I
    move/from16 v63, v62

    .end local v62    # "j":I
    .local v63, "j":I
    move/from16 v60, v59

    .end local v59    # "i":I
    .restart local v60    # "i":I
    :goto_19
    move/from16 v0, v42

    move/from16 v1, v71

    if-lt v0, v1, :cond_34

    move/from16 v62, v63

    .end local v63    # "j":I
    .restart local v62    # "j":I
    move/from16 v59, v60

    .line 2063
    .end local v42    # "cnt":I
    .end local v60    # "i":I
    .restart local v59    # "i":I
    :goto_1a
    if-eqz v48, :cond_36

    const/16 v48, 0x0

    :goto_1b
    goto/16 :goto_b

    .line 2054
    .end local v71    # "run":I
    :cond_33
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaexStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v71

    .restart local v71    # "run":I
    goto :goto_18

    .line 2058
    .end local v59    # "i":I
    .end local v62    # "j":I
    .restart local v42    # "cnt":I
    .restart local v60    # "i":I
    .restart local v63    # "j":I
    :cond_34
    add-int/lit8 v62, v63, 0x1

    .end local v63    # "j":I
    .restart local v62    # "j":I
    add-int/lit8 v59, v60, 0x1

    .end local v60    # "i":I
    .restart local v59    # "i":I
    aget-object v4, v24, v60

    move-object/from16 v0, v78

    move/from16 v1, v63

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->setBitmap(ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V

    .line 2057
    add-int/lit8 v42, v42, 0x1

    move/from16 v63, v62

    .end local v62    # "j":I
    .restart local v63    # "j":I
    move/from16 v60, v59

    .end local v59    # "i":I
    .restart local v60    # "i":I
    goto :goto_19

    .line 2061
    .end local v42    # "cnt":I
    .end local v60    # "i":I
    .end local v63    # "j":I
    .restart local v59    # "i":I
    .restart local v62    # "j":I
    :cond_35
    add-int v59, v59, v71

    goto :goto_1a

    .line 2063
    :cond_36
    const/16 v48, 0x1

    goto :goto_1b
.end method

.method readTextRegion(ZZIIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[I[ILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 34
    .param p1, "huff"    # Z
    .param p2, "refine"    # Z
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "numInstances"    # I
    .param p6, "logStrips"    # I
    .param p7, "numSyms"    # I
    .param p8, "symCodeTab"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p9, "symCodeLen"    # I
    .param p10, "syms"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p11, "defPixel"    # I
    .param p12, "combOp"    # I
    .param p13, "transposed"    # I
    .param p14, "refCorner"    # I
    .param p15, "sOffset"    # I
    .param p16, "huffFSTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p17, "huffDSTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p18, "huffDTTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p19, "huffRDWTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p20, "huffRDHTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p21, "huffRDXTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p22, "huffRDYTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p23, "huffRSizeTable"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p24, "templ"    # I
    .param p25, "atx"    # [I
    .param p26, "aty"    # [I
    .param p27, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2362
    const/4 v5, 0x1

    shl-int v29, v5, p6

    .line 2365
    .local v29, "strips":I
    new-instance v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object/from16 v5, p0

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v10, p11

    invoke-direct/range {v4 .. v10}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 2368
    .local v4, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz p1, :cond_1

    .line 2369
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p18

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v32

    .line 2373
    .local v32, "t":I
    :goto_0
    move/from16 v0, v29

    neg-int v5, v0

    mul-int v32, v32, v5

    .line 2375
    const/16 v20, 0x0

    .line 2376
    .local v20, "inst":I
    const/16 v28, 0x0

    .line 2377
    .local v28, "sFirst":I
    :cond_0
    :goto_1
    move/from16 v0, v20

    move/from16 v1, p5

    if-lt v0, v1, :cond_2

    .line 2520
    return-object v4

    .line 2371
    .end local v20    # "inst":I
    .end local v28    # "sFirst":I
    .end local v32    # "t":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v32

    .restart local v32    # "t":I
    goto :goto_0

    .line 2380
    .restart local v20    # "inst":I
    .restart local v28    # "sFirst":I
    :cond_2
    if-eqz p1, :cond_6

    .line 2381
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p18

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v19

    .line 2385
    .local v19, "dt":I
    :goto_2
    mul-int v5, v19, v29

    add-int v32, v32, v5

    .line 2388
    if-eqz p1, :cond_7

    .line 2389
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p16

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v18

    .line 2393
    .local v18, "ds":I
    :goto_3
    add-int v28, v28, v18

    .line 2394
    move/from16 v27, v28

    .line 2400
    .local v27, "s":I
    :cond_3
    const/4 v5, 0x1

    move/from16 v0, v29

    if-ne v0, v5, :cond_8

    .line 2401
    const/16 v19, 0x0

    .line 2407
    :goto_4
    add-int v33, v32, v19

    .line 2410
    .local v33, "tt":I
    if-eqz p1, :cond_b

    .line 2411
    if-eqz p8, :cond_a

    .line 2412
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p8

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v21

    .line 2413
    .local v21, "j":I
    move/from16 v30, v21

    .line 2421
    .end local v21    # "j":I
    .local v30, "symID":I
    :goto_5
    move/from16 v0, v30

    move/from16 v1, p7

    if-ge v0, v1, :cond_4

    .line 2425
    const/16 v31, 0x0

    .line 2426
    .local v31, "symbolBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz p2, :cond_d

    .line 2427
    if-eqz p1, :cond_c

    .line 2428
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBit()I

    move-result v26

    .line 2435
    .local v26, "ri":I
    :goto_6
    if-eqz v26, :cond_11

    .line 2436
    if-eqz p1, :cond_e

    .line 2437
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p19

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v23

    .line 2438
    .local v23, "rdw":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p20

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v22

    .line 2439
    .local v22, "rdh":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p21

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v24

    .line 2440
    .local v24, "rdx":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p22

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v25

    .line 2441
    .local v25, "rdy":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p23

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v16

    .line 2442
    .local v16, "bmSize":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 2443
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    .line 2450
    .end local v16    # "bmSize":I
    :goto_7
    if-ltz v23, :cond_f

    move/from16 v5, v23

    :goto_8
    div-int/lit8 v5, v5, 0x2

    add-int v11, v5, v24

    .line 2451
    .local v11, "refDX":I
    if-ltz v22, :cond_10

    move/from16 v5, v22

    :goto_9
    div-int/lit8 v5, v5, 0x2

    add-int v12, v5, v25

    .line 2453
    .local v12, "refDY":I
    aget-object v5, p10, v30

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getWidth()I

    move-result v5

    add-int v6, v23, v5

    aget-object v5, p10, v30

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getHeight()I

    move-result v5

    add-int v7, v22, v5

    .line 2454
    const/4 v9, 0x0

    aget-object v10, p10, v30

    move-object/from16 v5, p0

    move/from16 v8, p24

    move-object/from16 v13, p25

    move-object/from16 v14, p26

    .line 2453
    invoke-virtual/range {v5 .. v14}, Lcom/cerience/reader/pdf/JBIG2Stream;->readGenericRefinementRegion(IIIZLcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;II[I[I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v31

    .line 2463
    .end local v11    # "refDX":I
    .end local v12    # "refDY":I
    .end local v22    # "rdh":I
    .end local v23    # "rdw":I
    .end local v24    # "rdx":I
    .end local v25    # "rdy":I
    :goto_a
    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getWidth()I

    move-result v5

    add-int/lit8 v17, v5, -0x1

    .line 2464
    .local v17, "bw":I
    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getHeight()I

    move-result v5

    add-int/lit8 v15, v5, -0x1

    .line 2465
    .local v15, "bh":I
    if-eqz p13, :cond_12

    .line 2466
    packed-switch p14, :pswitch_data_0

    .line 2480
    :goto_b
    add-int v27, v27, v15

    .line 2501
    .end local v15    # "bh":I
    .end local v17    # "bw":I
    .end local v26    # "ri":I
    .end local v31    # "symbolBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_4
    :goto_c
    add-int/lit8 v20, v20, 0x1

    .line 2504
    if-eqz p1, :cond_13

    .line 2505
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, p17

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v18

    const v5, 0x7fffffff

    move/from16 v0, v18

    if-eq v0, v5, :cond_0

    .line 2513
    :cond_5
    add-int v5, p15, v18

    add-int v27, v27, v5

    .line 2514
    if-eqz p27, :cond_3

    invoke-interface/range {p27 .. p27}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v5

    if-eqz v5, :cond_3

    goto/16 :goto_1

    .line 2383
    .end local v18    # "ds":I
    .end local v19    # "dt":I
    .end local v27    # "s":I
    .end local v30    # "symID":I
    .end local v33    # "tt":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v19

    .restart local v19    # "dt":I
    goto/16 :goto_2

    .line 2391
    :cond_7
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iafsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v18

    .restart local v18    # "ds":I
    goto/16 :goto_3

    .line 2402
    .restart local v27    # "s":I
    :cond_8
    if-eqz p1, :cond_9

    .line 2403
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move/from16 v0, p6

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v19

    .line 2404
    goto/16 :goto_4

    .line 2405
    :cond_9
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaitStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v19

    goto/16 :goto_4

    .line 2415
    .restart local v33    # "tt":I
    :cond_a
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move/from16 v0, p9

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v30

    .line 2417
    .restart local v30    # "symID":I
    goto/16 :goto_5

    .line 2418
    .end local v30    # "symID":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move/from16 v0, p9

    invoke-virtual {v5, v0, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeIAID(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v30

    .restart local v30    # "symID":I
    goto/16 :goto_5

    .line 2430
    .restart local v31    # "symbolBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_c
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iariStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v26

    .line 2432
    .restart local v26    # "ri":I
    goto/16 :goto_6

    .line 2433
    .end local v26    # "ri":I
    :cond_d
    const/16 v26, 0x0

    .restart local v26    # "ri":I
    goto/16 :goto_6

    .line 2445
    :cond_e
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v23

    .line 2446
    .restart local v23    # "rdw":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v22

    .line 2447
    .restart local v22    # "rdh":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v24

    .line 2448
    .restart local v24    # "rdx":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v25

    .restart local v25    # "rdy":I
    goto/16 :goto_7

    .line 2450
    :cond_f
    add-int/lit8 v5, v23, -0x1

    goto/16 :goto_8

    .line 2451
    .restart local v11    # "refDX":I
    :cond_10
    add-int/lit8 v5, v22, -0x1

    goto/16 :goto_9

    .line 2457
    .end local v11    # "refDX":I
    .end local v22    # "rdh":I
    .end local v23    # "rdw":I
    .end local v24    # "rdx":I
    .end local v25    # "rdy":I
    :cond_11
    aget-object v31, p10, v30

    goto/16 :goto_a

    .line 2468
    .restart local v15    # "bh":I
    .restart local v17    # "bw":I
    :pswitch_0
    move-object/from16 v0, v31

    move/from16 v1, v33

    move/from16 v2, v27

    move/from16 v3, p12

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto/16 :goto_b

    .line 2471
    :pswitch_1
    move-object/from16 v0, v31

    move/from16 v1, v33

    move/from16 v2, v27

    move/from16 v3, p12

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto/16 :goto_b

    .line 2474
    :pswitch_2
    sub-int v5, v33, v17

    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, p12

    invoke-virtual {v4, v0, v5, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto/16 :goto_b

    .line 2477
    :pswitch_3
    sub-int v5, v33, v17

    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, p12

    invoke-virtual {v4, v0, v5, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto/16 :goto_b

    .line 2482
    :cond_12
    packed-switch p14, :pswitch_data_1

    .line 2496
    :goto_d
    add-int v27, v27, v17

    goto/16 :goto_c

    .line 2484
    :pswitch_4
    sub-int v5, v33, v15

    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, p12

    invoke-virtual {v4, v0, v1, v5, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto :goto_d

    .line 2487
    :pswitch_5
    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, v33

    move/from16 v3, p12

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto :goto_d

    .line 2490
    :pswitch_6
    sub-int v5, v33, v15

    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, p12

    invoke-virtual {v4, v0, v1, v5, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto :goto_d

    .line 2493
    :pswitch_7
    move-object/from16 v0, v31

    move/from16 v1, v27

    move/from16 v2, v33

    move/from16 v3, p12

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto :goto_d

    .line 2509
    .end local v15    # "bh":I
    .end local v17    # "bw":I
    .end local v26    # "ri":I
    .end local v31    # "symbolBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_13
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->decodeInt(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)I

    move-result v18

    const v5, 0x7fffffff

    move/from16 v0, v18

    if-ne v0, v5, :cond_5

    goto/16 :goto_1

    .line 2466
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch

    .line 2482
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method readTextRegionSeg(IZZI[IILcom/cerience/reader/render/PDFObserver;)V
    .locals 60
    .param p1, "segNum"    # I
    .param p2, "imm"    # Z
    .param p3, "lossless"    # Z
    .param p4, "length"    # I
    .param p5, "refSegs"    # [I
    .param p6, "nRefSegs"    # I
    .param p7, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2082
    const/16 v4, 0x24

    new-array v0, v4, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-object/from16 v53, v0

    .line 2100
    .local v53, "runLengthTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    const/4 v4, 0x2

    new-array v0, v4, [I

    move-object/from16 v29, v0

    .line 2101
    .local v29, "atx":[I
    const/4 v4, 0x2

    new-array v0, v4, [I

    move-object/from16 v30, v0

    .line 2104
    .local v30, "aty":[I
    const/16 v48, 0x0

    .local v48, "j":I
    :goto_0
    const/16 v4, 0x24

    move/from16 v0, v48

    if-lt v0, v4, :cond_1

    .line 2108
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v7

    .local v7, "w":I
    const v4, 0x7fffffff

    if-eq v7, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v8

    .local v8, "h":I
    const v4, 0x7fffffff

    if-eq v8, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v57

    .local v57, "x":I
    const v4, 0x7fffffff

    move/from16 v0, v57

    if-eq v0, v4, :cond_0

    .line 2109
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v58

    .local v58, "y":I
    const v4, 0x7fffffff

    move/from16 v0, v58

    if-eq v0, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUByte()I

    move-result v55

    .local v55, "segInfoFlags":I
    const v4, 0x7fffffff

    move/from16 v0, v55

    if-ne v0, v4, :cond_2

    .line 2341
    .end local v8    # "h":I
    .end local v55    # "segInfoFlags":I
    .end local v57    # "x":I
    .end local v58    # "y":I
    :cond_0
    :goto_1
    return-void

    .line 2105
    .end local v7    # "w":I
    :cond_1
    new-instance v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v31, 0x0

    const/16 v59, 0x0

    move/from16 v0, v31

    move/from16 v1, v59

    invoke-direct {v4, v5, v6, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v4, v53, v48

    .line 2104
    add-int/lit8 v48, v48, 0x1

    goto :goto_0

    .line 2113
    .restart local v7    # "w":I
    .restart local v8    # "h":I
    .restart local v55    # "segInfoFlags":I
    .restart local v57    # "x":I
    .restart local v58    # "y":I
    :cond_2
    and-int/lit8 v34, v55, 0x7

    .line 2116
    .local v34, "extCombOp":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v35

    .local v35, "flags":I
    const v4, 0x7fffffff

    move/from16 v0, v35

    if-eq v0, v4, :cond_0

    .line 2120
    and-int/lit8 v36, v35, 0x1

    .line 2121
    .local v36, "huff":I
    shr-int/lit8 v4, v35, 0x1

    and-int/lit8 v52, v4, 0x1

    .line 2122
    .local v52, "refine":I
    shr-int/lit8 v4, v35, 0x2

    and-int/lit8 v10, v4, 0x3

    .line 2123
    .local v10, "logStrips":I
    shr-int/lit8 v4, v35, 0x4

    and-int/lit8 v18, v4, 0x3

    .line 2124
    .local v18, "refCorner":I
    shr-int/lit8 v4, v35, 0x6

    and-int/lit8 v17, v4, 0x1

    .line 2125
    .local v17, "transposed":I
    shr-int/lit8 v4, v35, 0x7

    and-int/lit8 v16, v4, 0x3

    .line 2126
    .local v16, "combOp":I
    shr-int/lit8 v4, v35, 0x9

    and-int/lit8 v15, v4, 0x1

    .line 2127
    .local v15, "defPixel":I
    shr-int/lit8 v4, v35, 0xa

    and-int/lit8 v19, v4, 0x1f

    .line 2128
    .local v19, "sOffset":I
    and-int/lit8 v4, v19, 0x10

    if-eqz v4, :cond_3

    .line 2129
    or-int/lit8 v19, v19, -0x10

    .line 2131
    :cond_3
    shr-int/lit8 v4, v35, 0xf

    and-int/lit8 v28, v4, 0x1

    .line 2132
    .local v28, "templ":I
    const/16 v38, 0x0

    .local v38, "huffDT":I
    move/from16 v37, v38

    .local v37, "huffDS":I
    move/from16 v39, v38

    .line 2133
    .local v39, "huffFS":I
    const/16 v45, 0x0

    .local v45, "huffRSize":I
    move/from16 v44, v45

    .local v44, "huffRDY":I
    move/from16 v43, v45

    .local v43, "huffRDX":I
    move/from16 v41, v45

    .local v41, "huffRDH":I
    move/from16 v42, v45

    .line 2134
    .local v42, "huffRDW":I
    if-eqz v36, :cond_4

    .line 2135
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readUWord()I

    move-result v40

    .local v40, "huffFlags":I
    const v4, 0x7fffffff

    move/from16 v0, v40

    if-eq v0, v4, :cond_0

    .line 2139
    and-int/lit8 v39, v40, 0x3

    .line 2140
    shr-int/lit8 v4, v40, 0x2

    and-int/lit8 v37, v4, 0x3

    .line 2141
    shr-int/lit8 v4, v40, 0x4

    and-int/lit8 v38, v4, 0x3

    .line 2142
    shr-int/lit8 v4, v40, 0x6

    and-int/lit8 v42, v4, 0x3

    .line 2143
    shr-int/lit8 v4, v40, 0x8

    and-int/lit8 v41, v4, 0x3

    .line 2144
    shr-int/lit8 v4, v40, 0xa

    and-int/lit8 v43, v4, 0x3

    .line 2145
    shr-int/lit8 v4, v40, 0xc

    and-int/lit8 v44, v4, 0x3

    .line 2146
    shr-int/lit8 v4, v40, 0xe

    and-int/lit8 v45, v4, 0x1

    .line 2148
    .end local v40    # "huffFlags":I
    :cond_4
    if-eqz v52, :cond_5

    if-nez v28, :cond_5

    .line 2149
    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v29, v4

    const v4, 0x7fffffff

    if-eq v5, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v30, v4

    const v4, 0x7fffffff

    if-eq v5, v4, :cond_0

    .line 2150
    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v29, v4

    const v4, 0x7fffffff

    if-eq v5, v4, :cond_0

    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readByte()I

    move-result v5

    aput v5, v30, v4

    const v4, 0x7fffffff

    if-eq v5, v4, :cond_0

    .line 2155
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream;->readULong()I

    move-result v9

    .local v9, "numInstances":I
    const v4, 0x7fffffff

    if-eq v9, v4, :cond_0

    .line 2161
    new-instance v33, Ljava/util/Vector;

    const/16 v4, 0x32

    move-object/from16 v0, v33

    invoke-direct {v0, v4}, Ljava/util/Vector;-><init>(I)V

    .line 2162
    .local v33, "codeTables":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;>;"
    const/4 v11, 0x0

    .line 2163
    .local v11, "numSyms":I
    const/16 v46, 0x0

    .local v46, "i":I
    :goto_2
    move/from16 v0, v46

    move/from16 v1, p6

    if-lt v0, v1, :cond_a

    .line 2174
    const/4 v13, 0x0

    .line 2175
    .local v13, "symCodeLen":I
    const/16 v46, 0x1

    .line 2176
    :goto_3
    move/from16 v0, v46

    if-lt v0, v11, :cond_d

    .line 2182
    new-array v14, v11, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 2183
    .local v14, "syms":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/16 v50, 0x0

    .line 2184
    .local v50, "kk":I
    const/16 v46, 0x0

    :goto_4
    move/from16 v0, v46

    move/from16 v1, p6

    if-lt v0, v1, :cond_e

    .line 2196
    const/16 v22, 0x0

    .local v22, "huffDTTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v21, v22

    .local v21, "huffDSTable":Ljava/lang/Object;
    move-object/from16 v20, v22

    .line 2197
    .local v20, "huffFSTable":Ljava/lang/Object;
    const/16 v24, 0x0

    .local v24, "huffRDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v23, v24

    .line 2198
    .local v23, "huffRDWTable":Ljava/lang/Object;
    const/16 v27, 0x0

    .local v27, "huffRSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v26, v27

    .local v26, "huffRDYTable":Ljava/lang/Object;
    move-object/from16 v25, v27

    .line 2199
    .local v25, "huffRDXTable":Ljava/lang/Object;
    const/16 v46, 0x0

    .line 2200
    if-eqz v36, :cond_6

    .line 2201
    if-nez v39, :cond_11

    .line 2202
    sget-object v20, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableF:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .local v20, "huffFSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .line 2208
    .end local v46    # "i":I
    .local v47, "i":I
    :goto_5
    if-nez v37, :cond_13

    .line 2209
    sget-object v21, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableH:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2217
    .local v21, "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :goto_6
    if-nez v38, :cond_16

    .line 2218
    sget-object v22, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableK:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2226
    :goto_7
    if-nez v42, :cond_19

    .line 2227
    sget-object v23, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2233
    .local v23, "huffRDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :goto_8
    if-nez v41, :cond_1b

    .line 2234
    sget-object v24, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2240
    :goto_9
    if-nez v43, :cond_1d

    .line 2241
    sget-object v25, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2247
    .local v25, "huffRDXTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :goto_a
    if-nez v44, :cond_1f

    .line 2248
    sget-object v26, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableN:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2254
    .local v26, "huffRDYTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :goto_b
    if-nez v45, :cond_21

    .line 2255
    sget-object v27, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableA:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move/from16 v46, v47

    .line 2260
    .end local v20    # "huffFSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v21    # "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v23    # "huffRDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v25    # "huffRDXTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v26    # "huffRDYTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v47    # "i":I
    .restart local v46    # "i":I
    :cond_6
    :goto_c
    const/16 v33, 0x0

    .line 2263
    if-eqz v36, :cond_29

    .line 2264
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 2265
    const/16 v46, 0x0

    :goto_d
    const/16 v4, 0x20

    move/from16 v0, v46

    if-lt v0, v4, :cond_22

    .line 2270
    const/16 v4, 0x20

    aget-object v4, v53, v4

    const/16 v5, 0x103

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 2271
    const/16 v4, 0x20

    aget-object v4, v53, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2272
    const/16 v4, 0x20

    aget-object v4, v53, v4

    const/4 v5, 0x2

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2273
    const/16 v4, 0x21

    aget-object v4, v53, v4

    const/16 v5, 0x203

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 2274
    const/16 v4, 0x21

    aget-object v4, v53, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2275
    const/16 v4, 0x21

    aget-object v4, v53, v4

    const/4 v5, 0x3

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2276
    const/16 v4, 0x22

    aget-object v4, v53, v4

    const/16 v5, 0x20b

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 2277
    const/16 v4, 0x22

    aget-object v4, v53, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2278
    const/16 v4, 0x22

    aget-object v4, v53, v4

    const/4 v5, 0x7

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2279
    const/16 v4, 0x23

    aget-object v4, v53, v4

    const/4 v5, 0x0

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2280
    const/16 v4, 0x23

    aget-object v4, v53, v4

    const/4 v5, -0x1

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2281
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    const/16 v5, 0x23

    move-object/from16 v0, v53

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buildTable([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I)V

    .line 2282
    add-int/lit8 v4, v11, 0x1

    new-array v12, v4, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2283
    .local v12, "symCodeTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    const/16 v46, 0x0

    :goto_e
    move/from16 v0, v46

    if-lt v0, v11, :cond_23

    .line 2288
    new-instance v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v31, 0x0

    const/16 v59, 0x0

    move/from16 v0, v31

    move/from16 v1, v59

    invoke-direct {v4, v5, v6, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v4, v12, v11

    .line 2289
    const/16 v46, 0x0

    move/from16 v47, v46

    .line 2290
    .end local v46    # "i":I
    .restart local v47    # "i":I
    :cond_7
    :goto_f
    move/from16 v0, v47

    if-lt v0, v11, :cond_24

    .line 2305
    aget-object v4, v12, v11

    const/4 v5, 0x0

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2306
    aget-object v4, v12, v11

    const/4 v5, -0x1

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2307
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4, v12, v11}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buildTable([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I)V

    .line 2308
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    move/from16 v46, v47

    .line 2316
    .end local v47    # "i":I
    .restart local v46    # "i":I
    :goto_10
    if-eqz v52, :cond_8

    .line 2317
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v28

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetRefinementStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 2320
    :cond_8
    if-eqz v36, :cond_2a

    const/4 v5, 0x1

    :goto_11
    if-eqz v52, :cond_2b

    const/4 v6, 0x1

    :goto_12
    move-object/from16 v4, p0

    move-object/from16 v31, p7

    invoke-virtual/range {v4 .. v31}, Lcom/cerience/reader/pdf/JBIG2Stream;->readTextRegion(ZZIIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIIII[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I[I[ILcom/cerience/reader/render/PDFObserver;)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v32

    .line 2329
    .local v32, "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    if-eqz p2, :cond_2c

    .line 2330
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageH:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_9

    add-int v4, v58, v8

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->curPageH:I

    if-le v4, v5, :cond_9

    .line 2331
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    add-int v5, v58, v8

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    invoke-virtual {v4, v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->expand(II)V

    .line 2333
    :cond_9
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v0, v32

    move/from16 v1, v57

    move/from16 v2, v58

    move/from16 v3, v34

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    goto/16 :goto_1

    .line 2164
    .end local v12    # "symCodeTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v13    # "symCodeLen":I
    .end local v14    # "syms":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v22    # "huffDTTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v24    # "huffRDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v27    # "huffRSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v32    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v50    # "kk":I
    :cond_a
    aget v4, p5, v46

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v54

    .local v54, "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    if-eqz v54, :cond_b

    .line 2165
    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_c

    .line 2166
    check-cast v54, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;

    .end local v54    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getSize()I

    move-result v4

    add-int/2addr v11, v4

    .line 2163
    :cond_b
    :goto_13
    add-int/lit8 v46, v46, 0x1

    goto/16 :goto_2

    .line 2167
    .restart local v54    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    :cond_c
    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_b

    .line 2168
    move-object/from16 v0, v33

    move-object/from16 v1, v54

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_13

    .line 2177
    .end local v54    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .restart local v13    # "symCodeLen":I
    :cond_d
    add-int/lit8 v13, v13, 0x1

    .line 2178
    shl-int/lit8 v46, v46, 0x1

    goto/16 :goto_3

    .line 2185
    .restart local v14    # "syms":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .restart local v50    # "kk":I
    :cond_e
    aget v4, p5, v46

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/JBIG2Stream;->findSegment(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;

    move-result-object v54

    .restart local v54    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    if-eqz v54, :cond_f

    .line 2186
    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->getType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_f

    move-object/from16 v56, v54

    .line 2187
    check-cast v56, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;

    .line 2188
    .local v56, "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    const/16 v49, 0x0

    .local v49, "k":I
    :goto_14
    invoke-virtual/range {v56 .. v56}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getSize()I

    move-result v4

    move/from16 v0, v49

    if-lt v0, v4, :cond_10

    .line 2184
    .end local v49    # "k":I
    .end local v56    # "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    :cond_f
    add-int/lit8 v46, v46, 0x1

    goto/16 :goto_4

    .line 2189
    .restart local v49    # "k":I
    .restart local v56    # "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    :cond_10
    add-int/lit8 v51, v50, 0x1

    .end local v50    # "kk":I
    .local v51, "kk":I
    move-object/from16 v0, v56

    move/from16 v1, v49

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-result-object v4

    aput-object v4, v14, v50

    .line 2188
    add-int/lit8 v49, v49, 0x1

    move/from16 v50, v51

    .end local v51    # "kk":I
    .restart local v50    # "kk":I
    goto :goto_14

    .line 2203
    .end local v49    # "k":I
    .end local v54    # "seg":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
    .end local v56    # "symbolDict":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
    .local v20, "huffFSTable":Ljava/lang/Object;
    .local v21, "huffDSTable":Ljava/lang/Object;
    .restart local v22    # "huffDTTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .local v23, "huffRDWTable":Ljava/lang/Object;
    .restart local v24    # "huffRDHTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .local v25, "huffRDXTable":Ljava/lang/Object;
    .local v26, "huffRDYTable":Ljava/lang/Object;
    .restart local v27    # "huffRSizeTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_11
    const/4 v4, 0x1

    move/from16 v0, v39

    if-ne v0, v4, :cond_12

    .line 2204
    sget-object v20, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableG:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .local v20, "huffFSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .line 2205
    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_5

    .line 2206
    .end local v47    # "i":I
    .local v20, "huffFSTable":Ljava/lang/Object;
    .restart local v46    # "i":I
    :cond_12
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "i":I
    .restart local v47    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v46

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v20

    .local v20, "huffFSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_5

    .line 2210
    :cond_13
    const/4 v4, 0x1

    move/from16 v0, v37

    if-ne v0, v4, :cond_14

    .line 2211
    sget-object v21, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableI:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2212
    .local v21, "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_6

    .local v21, "huffDSTable":Ljava/lang/Object;
    :cond_14
    const/4 v4, 0x2

    move/from16 v0, v37

    if-ne v0, v4, :cond_15

    .line 2213
    sget-object v21, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableJ:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2214
    .local v21, "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_6

    .line 2215
    .local v21, "huffDSTable":Ljava/lang/Object;
    :cond_15
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v21

    .local v21, "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_6

    .line 2219
    :cond_16
    const/4 v4, 0x1

    move/from16 v0, v38

    if-ne v0, v4, :cond_17

    .line 2220
    sget-object v22, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableL:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2221
    goto/16 :goto_7

    :cond_17
    const/4 v4, 0x2

    move/from16 v0, v38

    if-ne v0, v4, :cond_18

    .line 2222
    sget-object v22, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableM:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2223
    goto/16 :goto_7

    .line 2224
    :cond_18
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v22

    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_7

    .line 2228
    :cond_19
    const/4 v4, 0x1

    move/from16 v0, v42

    if-ne v0, v4, :cond_1a

    .line 2229
    sget-object v23, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2230
    .local v23, "huffRDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_8

    .line 2231
    .local v23, "huffRDWTable":Ljava/lang/Object;
    :cond_1a
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v23

    .local v23, "huffRDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_8

    .line 2235
    :cond_1b
    const/4 v4, 0x1

    move/from16 v0, v41

    if-ne v0, v4, :cond_1c

    .line 2236
    sget-object v24, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2237
    goto/16 :goto_9

    .line 2238
    :cond_1c
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v24

    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_9

    .line 2242
    :cond_1d
    const/4 v4, 0x1

    move/from16 v0, v43

    if-ne v0, v4, :cond_1e

    .line 2243
    sget-object v25, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2244
    .local v25, "huffRDXTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_a

    .line 2245
    .local v25, "huffRDXTable":Ljava/lang/Object;
    :cond_1e
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v25

    .local v25, "huffRDXTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_a

    .line 2249
    :cond_1f
    const/4 v4, 0x1

    move/from16 v0, v44

    if-ne v0, v4, :cond_20

    .line 2250
    sget-object v26, Lcom/cerience/reader/pdf/JBIG2Stream;->huffTableO:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 2251
    .local v26, "huffRDYTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    goto/16 :goto_b

    .line 2252
    .local v26, "huffRDYTable":Ljava/lang/Object;
    :cond_20
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v26

    .local v26, "huffRDYTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_b

    .line 2257
    :cond_21
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    move-object/from16 v0, v33

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    move-result-object v27

    goto/16 :goto_c

    .line 2266
    .end local v20    # "huffFSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v21    # "huffDSTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v23    # "huffRDWTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v25    # "huffRDXTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v26    # "huffRDYTable":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_22
    aget-object v4, v53, v46

    move/from16 v0, v46

    iput v0, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 2267
    aget-object v4, v53, v46

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2268
    aget-object v4, v53, v46

    const/4 v5, 0x0

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2265
    add-int/lit8 v46, v46, 0x1

    goto/16 :goto_d

    .line 2284
    .restart local v12    # "symCodeTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_23
    new-instance v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v31, 0x0

    const/16 v59, 0x0

    move/from16 v0, v31

    move/from16 v1, v59

    invoke-direct {v4, v5, v6, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;-><init>(IIII)V

    aput-object v4, v12, v46

    .line 2285
    aget-object v4, v12, v46

    move/from16 v0, v46

    iput v0, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 2286
    aget-object v4, v12, v46

    const/4 v5, 0x0

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 2283
    add-int/lit8 v46, v46, 0x1

    goto/16 :goto_e

    .line 2291
    .end local v46    # "i":I
    .restart local v47    # "i":I
    :cond_24
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    move-object/from16 v0, v53

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I

    move-result v48

    .line 2292
    const/16 v4, 0x200

    move/from16 v0, v48

    if-le v0, v4, :cond_25

    .line 2293
    move/from16 v0, v48

    add-int/lit16 v0, v0, -0x200

    move/from16 v48, v0

    :goto_15
    if-eqz v48, :cond_7

    move/from16 v0, v47

    if-ge v0, v11, :cond_7

    .line 2294
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    aget-object v4, v12, v47

    const/4 v5, 0x0

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2293
    add-int/lit8 v48, v48, -0x1

    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto :goto_15

    .line 2296
    :cond_25
    const/16 v4, 0x100

    move/from16 v0, v48

    if-le v0, v4, :cond_27

    .line 2297
    move/from16 v0, v48

    add-int/lit16 v0, v0, -0x100

    move/from16 v48, v0

    move/from16 v46, v47

    .end local v47    # "i":I
    .restart local v46    # "i":I
    :goto_16
    if-eqz v48, :cond_28

    move/from16 v0, v46

    if-lt v0, v11, :cond_26

    move/from16 v47, v46

    .line 2301
    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_f

    .line 2298
    .end local v47    # "i":I
    .restart local v46    # "i":I
    :cond_26
    aget-object v4, v12, v46

    add-int/lit8 v5, v46, -0x1

    aget-object v5, v12, v5

    iget v5, v5, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    iput v5, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 2299
    add-int/lit8 v46, v46, 0x1

    .line 2297
    add-int/lit8 v48, v48, -0x1

    goto :goto_16

    .line 2302
    .end local v46    # "i":I
    .restart local v47    # "i":I
    :cond_27
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "i":I
    .restart local v46    # "i":I
    aget-object v4, v12, v47

    move/from16 v0, v48

    iput v0, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    :cond_28
    move/from16 v47, v46

    .end local v46    # "i":I
    .restart local v47    # "i":I
    goto/16 :goto_f

    .line 2312
    .end local v12    # "symCodeTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .end local v47    # "i":I
    .restart local v46    # "i":I
    :cond_29
    const/4 v12, 0x0

    .line 2313
    .restart local v12    # "symCodeTab":[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/JBIG2Stream;->resetIntStats(I)V

    .line 2314
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->start()V

    goto/16 :goto_10

    .line 2320
    :cond_2a
    const/4 v5, 0x0

    goto/16 :goto_11

    :cond_2b
    const/4 v6, 0x0

    goto/16 :goto_12

    .line 2337
    .restart local v32    # "bitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    :cond_2c
    move-object/from16 v0, v32

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setSegNum(I)V

    .line 2338
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    move-object/from16 v0, v32

    invoke-virtual {v4, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_1
.end method

.method readUByte()I
    .locals 2

    .prologue
    .line 3781
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 3782
    const v0, 0x7fffffff

    .line 3784
    .end local v0    # "c0":I
    :cond_0
    return v0
.end method

.method readULong()I
    .locals 6

    .prologue
    const/4 v5, -0x1

    .line 3812
    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    if-eq v0, v5, :cond_0

    .line 3813
    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c1":I
    if-eq v1, v5, :cond_0

    .line 3814
    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    .local v2, "c2":I
    if-eq v2, v5, :cond_0

    .line 3815
    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    .local v3, "c3":I
    if-ne v3, v5, :cond_1

    .line 3816
    .end local v1    # "c1":I
    .end local v2    # "c2":I
    .end local v3    # "c3":I
    :cond_0
    const v4, 0x7fffffff

    .line 3818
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

    .line 3802
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c0":I
    if-eq v0, v3, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c1":I
    if-ne v1, v3, :cond_1

    .line 3803
    .end local v1    # "c1":I
    :cond_0
    const v2, 0x7fffffff

    .line 3805
    :goto_0
    return v2

    .restart local v1    # "c1":I
    :cond_1
    shl-int/lit8 v2, v0, 0x8

    or-int/2addr v2, v1

    goto :goto_0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 1310
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/JBIG2Stream;->reset(Lcom/cerience/reader/render/PDFObserver;)V

    .line 1311
    return-void
.end method

.method reset(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 4
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x2

    const/16 v1, 0x200

    .line 1319
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoder;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoder;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    .line 1320
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1321
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1322
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1323
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1324
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaexStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1325
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaaiStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1326
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1327
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaitStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1328
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iafsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1329
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1330
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1331
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1332
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1333
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1334
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iariStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1335
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-direct {v0, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1336
    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    .line 1337
    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    .line 1339
    const/16 v0, 0x2710

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    .line 1340
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBufferSize:I

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runBuffer:[S

    .line 1342
    const/16 v0, 0xbb8

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    .line 1343
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineZero:[S

    .line 1344
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineOne:[S

    .line 1345
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineSize:I

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->runLineTwo:[S

    .line 1347
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    .line 1348
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalsStream:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v0, :cond_0

    .line 1349
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalSegments:Ljava/util/Vector;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    .line 1350
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->globalsStream:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFStream;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 1351
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 1352
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1353
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1354
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1355
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JBIG2Stream;->readSegments(Lcom/cerience/reader/render/PDFObserver;)V

    .line 1356
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 1359
    :cond_0
    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1383
    :cond_1
    :goto_0
    return-void

    .line 1363
    :cond_2
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->segments:Ljava/util/Vector;

    .line 1364
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 1365
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 1366
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1367
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->huffDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1368
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->mmrDecoder:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->setStream(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 1369
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/JBIG2Stream;->readSegments(Lcom/cerience/reader/render/PDFObserver;)V

    .line 1370
    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1374
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    if-eqz v0, :cond_4

    .line 1375
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getDataPtr()[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    .line 1376
    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    .line 1377
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageBitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getDataSize()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    goto :goto_0

    .line 1379
    :cond_4
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->pageData:[B

    .line 1380
    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataPtr:I

    .line 1381
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->dataEnd:I

    goto :goto_0
.end method

.method resetGenericStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V
    .locals 3
    .param p1, "templ"    # I
    .param p2, "prevStats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 3721
    sget-object v1, Lcom/cerience/reader/pdf/JBIG2Stream;->contextSize:[I

    aget v0, v1, p1

    .line 3722
    .local v0, "size":I
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_1

    .line 3723
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 3724
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copyFrom(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 3735
    :goto_0
    return-void

    .line 3726
    :cond_0
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copy()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    goto :goto_0

    .line 3729
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_2

    .line 3730
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    goto :goto_0

    .line 3732
    :cond_2
    new-instance v1, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    goto :goto_0
.end method

.method resetIntStats(I)V
    .locals 3
    .param p1, "symCodeLen"    # I

    .prologue
    const/4 v2, 0x1

    .line 3757
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3758
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3759
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaexStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3760
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaaiStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3761
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadtStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3762
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaitStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3763
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iafsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3764
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iadsStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3765
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardxStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3766
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardyStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3767
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardwStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3768
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iardhStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3769
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iariStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3770
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    shl-int v1, v2, v1

    if-ne v0, v1, :cond_0

    .line 3771
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 3775
    :goto_0
    return-void

    .line 3773
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    add-int/lit8 v1, p1, 0x1

    shl-int v1, v2, v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->iaidStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    goto :goto_0
.end method

.method resetRefinementStats(ILcom/cerience/reader/pdf/JArithmeticDecoderStats;)V
    .locals 3
    .param p1, "templ"    # I
    .param p2, "prevStats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 3740
    sget-object v1, Lcom/cerience/reader/pdf/JBIG2Stream;->refContextSize:[I

    aget v0, v1, p1

    .line 3741
    .local v0, "size":I
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_1

    .line 3742
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 3743
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copyFrom(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V

    .line 3754
    :goto_0
    return-void

    .line 3745
    :cond_0
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->copy()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    goto :goto_0

    .line 3748
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->getContextSize()I

    move-result v1

    if-ne v1, v0, :cond_2

    .line 3749
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    goto :goto_0

    .line 3751
    :cond_2
    new-instance v1, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    goto :goto_0
.end method
