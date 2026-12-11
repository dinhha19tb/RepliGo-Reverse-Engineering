.class public Lcom/cerience/reader/pdf/MemStream;
.super Lcom/cerience/reader/pdf/BaseStream;
.source "MemStream.java"


# instance fields
.field buf:[B

.field bufEnd:I

.field bufPtr:I

.field length:I

.field start:I


# direct methods
.method public constructor <init>([BIILcom/cerience/reader/pdf/PDFDict;)V
    .locals 2
    .param p1, "bufA"    # [B
    .param p2, "startA"    # I
    .param p3, "lengthA"    # I
    .param p4, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 37
    invoke-direct {p0, p4}, Lcom/cerience/reader/pdf/BaseStream;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 38
    iput-object p1, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    .line 39
    iput p2, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    .line 40
    iput p3, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    .line 41
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    .line 42
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    array-length v1, v1

    if-le v0, v1, :cond_0

    .line 43
    iget-object v0, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    array-length v0, v0

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    .line 45
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    array-length v1, v1

    if-le v0, v1, :cond_1

    .line 46
    iget-object v0, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    array-length v0, v0

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    .line 48
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 49
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .prologue
    .line 80
    return-void
.end method

.method getChar()I
    .locals 3

    .prologue
    .line 86
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    .line 87
    const/4 v0, -0x1

    .line 89
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method public bridge synthetic getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/BaseStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 152
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    return v0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 127
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    return v0
.end method

.method getStart()I
    .locals 1

    .prologue
    .line 159
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    return v0
.end method

.method lookChar()I
    .locals 2

    .prologue
    .line 96
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    .line 97
    const/4 v0, -0x1

    .line 99
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 4
    .param p1, "startA"    # I
    .param p2, "limited"    # Z
    .param p3, "lengthA"    # I
    .param p4, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 59
    if-eqz p2, :cond_0

    add-int v1, p1, p3

    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v3, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v2, v3

    if-le v1, v2, :cond_1

    .line 60
    :cond_0
    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v1, v2

    sub-int v0, v1, p1

    .line 64
    .local v0, "newLength":I
    :goto_0
    new-instance v1, Lcom/cerience/reader/pdf/MemStream;

    iget-object v2, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    invoke-direct {v1, v2, p1, v0, p4}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    return-object v1

    .line 62
    .end local v0    # "newLength":I
    :cond_1
    move v0, p3

    .restart local v0    # "newLength":I
    goto :goto_0
.end method

.method moveStart(I)V
    .locals 1
    .param p1, "delta"    # I

    .prologue
    .line 166
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    .line 167
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    .line 168
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 169
    return-void
.end method

.method public read([BII)I
    .locals 4
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    .line 106
    const/4 v1, 0x0

    .line 107
    .local v1, "size":I
    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    iget v3, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    if-ge v2, v3, :cond_0

    .line 108
    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->bufEnd:I

    iget v3, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    sub-int/2addr v2, v3

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 110
    .local v0, "copySize":I
    iget-object v2, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    iget v3, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    invoke-static {v2, v3, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 111
    move v1, v0

    .line 112
    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 114
    .end local v0    # "copySize":I
    :cond_0
    if-gtz v1, :cond_1

    if-nez p3, :cond_2

    .line 118
    .end local v1    # "size":I
    :cond_1
    :goto_0
    return v1

    .restart local v1    # "size":I
    :cond_2
    const/4 v1, -0x1

    goto :goto_0
.end method

.method readFully()[B
    .locals 5

    .prologue
    .line 174
    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    new-array v0, v1, [B

    .line 175
    .local v0, "outBuf":[B
    iget-object v1, p0, Lcom/cerience/reader/pdf/MemStream;->buf:[B

    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    const/4 v3, 0x0

    iget v4, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    invoke-static {v1, v2, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 176
    return-object v0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 72
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 73
    return-void
.end method

.method setPos(II)V
    .locals 3
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 135
    if-ltz p2, :cond_1

    .line 136
    iput p1, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 140
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    if-ge v0, v1, :cond_2

    .line 141
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    .line 145
    :cond_0
    :goto_1
    return-void

    .line 138
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    goto :goto_0

    .line 142
    :cond_2
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v2, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v1, v2

    if-le v0, v1, :cond_0

    .line 143
    iget v0, p0, Lcom/cerience/reader/pdf/MemStream;->start:I

    iget v1, p0, Lcom/cerience/reader/pdf/MemStream;->length:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/MemStream;->bufPtr:I

    goto :goto_1
.end method
