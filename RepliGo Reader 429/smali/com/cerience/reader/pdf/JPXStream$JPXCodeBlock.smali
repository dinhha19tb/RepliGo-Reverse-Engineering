.class Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXCodeBlock"
.end annotation


# instance fields
.field arithDecoder:Lcom/cerience/reader/pdf/JArithmeticDecoder;

.field coeffs:[I

.field coeffsOffset:I

.field dataLen:[[I

.field dataLenSize:[I

.field dataOffset:[I

.field included:I

.field lBlock:I

.field len:I

.field nCodingPasses:[I

.field nZeroBitPlanes:I

.field nextPass:I

.field seen:Z

.field stats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field touched:[C

.field x0:I

.field x1:I

.field y0:I

.field y1:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;)V
    .locals 0

    .prologue
    .line 302
    invoke-direct {p0}, Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;-><init>()V

    return-void
.end method
