.class public Lcom/cerience/reader/pdf/JArithmeticDecoderStats;
.super Ljava/lang/Object;
.source "JArithmeticDecoderStats.java"


# instance fields
.field private contextSize:I

.field iCxTab:[B

.field mpsCxTab:[B


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "contextSizeA"    # I

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    .line 29
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    .line 30
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    .line 31
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->reset()V

    .line 32
    return-void
.end method


# virtual methods
.method copy()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 35
    new-instance v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    iget v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;-><init>(I)V

    .line 36
    .local v0, "stats":Lcom/cerience/reader/pdf/JArithmeticDecoderStats;
    iget-object v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    iget-object v2, v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    iget v3, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 37
    iget-object v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    iget-object v2, v0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    iget v3, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    return-object v0
.end method

.method copyFrom(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V
    .locals 4
    .param p1, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    const/4 v3, 0x0

    .line 51
    iget-object v0, p1, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    iget-object v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    iget-object v0, p1, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    iget-object v1, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    return-void
.end method

.method getContextSize()I
    .locals 1

    .prologue
    .line 47
    iget v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->contextSize:I

    return v0
.end method

.method reset()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 42
    iget-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 43
    iget-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 44
    return-void
.end method

.method setEntry(III)V
    .locals 2
    .param p1, "cx"    # I
    .param p2, "i"    # I
    .param p3, "mps"    # I

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->iCxTab:[B

    int-to-byte v1, p2

    aput-byte v1, v0, p1

    .line 57
    iget-object v0, p0, Lcom/cerience/reader/pdf/JArithmeticDecoderStats;->mpsCxTab:[B

    int-to-byte v1, p3

    aput-byte v1, v0, p1

    .line 58
    return-void
.end method
