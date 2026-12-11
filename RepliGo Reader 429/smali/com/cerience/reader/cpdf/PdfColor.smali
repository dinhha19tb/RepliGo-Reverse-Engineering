.class public Lcom/cerience/reader/cpdf/PdfColor;
.super Ljava/lang/Object;
.source "PdfColor.java"


# static fields
.field private static final INVALID:I = 0x7fffffff


# instance fields
.field private alpha:I

.field private blue:I

.field private green:I

.field private red:I


# direct methods
.method constructor <init>(DDD)V
    .locals 6
    .param p1, "redA"    # D
    .param p3, "greenA"    # D
    .param p5, "blueA"    # D

    .prologue
    const-wide v4, 0x406fe00000000000L    # 255.0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/16 v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    .line 25
    mul-double v0, p1, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    .line 26
    mul-double v0, p3, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    .line 27
    mul-double v0, p5, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    .line 28
    return-void
.end method

.method constructor <init>(I)V
    .locals 1
    .param p1, "colorA"    # I

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    if-nez p1, :cond_0

    .line 33
    const v0, 0x7fffffff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    .line 40
    :goto_0
    return-void

    .line 35
    :cond_0
    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    .line 36
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    .line 37
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    .line 38
    and-int/lit16 v0, p1, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    goto :goto_0
.end method


# virtual methods
.method public intValue()I
    .locals 2

    .prologue
    .line 43
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 44
    const/4 v0, 0x0

    .line 45
    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    or-int/2addr v0, v1

    goto :goto_0
.end method

.method isGrayscale()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 53
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    const v2, 0x7fffffff

    if-ne v1, v2, :cond_1

    .line 55
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method isValid()Z
    .locals 2

    .prologue
    .line 49
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->alpha:I

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method toGrayString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 69
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    const/16 v1, 0xa

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method toHexString()Ljava/lang/String;
    .locals 4

    .prologue
    const/16 v3, 0x30

    const/16 v2, 0x10

    .line 73
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 74
    .local v0, "sb":Ljava/lang/StringBuffer;
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    if-ge v1, v2, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 75
    :cond_0
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 76
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 77
    :cond_1
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 78
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    if-ge v1, v2, :cond_2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 79
    :cond_2
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 80
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method toPDFString()Ljava/lang/String;
    .locals 5

    .prologue
    const/16 v4, 0x20

    const/16 v3, 0xff

    const/16 v2, 0xa

    .line 85
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 86
    .local v0, "sb":Ljava/lang/StringBuffer;
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 87
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 88
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 89
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 90
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 91
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 92
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 93
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .prologue
    const/16 v4, 0x20

    const/16 v3, 0xff

    const/16 v2, 0xa

    .line 59
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 60
    .local v0, "sb":Ljava/lang/StringBuffer;
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->red:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 61
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 62
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->green:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 63
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 64
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfColor;->blue:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 65
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
