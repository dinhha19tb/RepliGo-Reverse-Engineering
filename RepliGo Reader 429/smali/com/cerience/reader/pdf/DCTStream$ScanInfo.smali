.class Lcom/cerience/reader/pdf/DCTStream$ScanInfo;
.super Ljava/lang/Object;
.source "DCTStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/DCTStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ScanInfo"
.end annotation


# instance fields
.field acHuffTable:[I

.field ah:I

.field al:I

.field comp:[Z

.field dcHuffTable:[I

.field firstCoeff:I

.field lastCoeff:I

.field numComps:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->comp:[Z

    .line 41
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->dcHuffTable:[I

    .line 43
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;->acHuffTable:[I

    .line 36
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/DCTStream$ScanInfo;)V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream$ScanInfo;-><init>()V

    return-void
.end method
