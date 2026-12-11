.class public Lcom/cerience/reader/render/PNGWriter;
.super Ljava/lang/Object;
.source "PNGWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/render/PNGWriter$Chunk;
    }
.end annotation


# instance fields
.field bitDepth:I

.field comps:I

.field height:I

.field indexComps:I

.field width:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0
    .param p1, "widthA"    # I
    .param p2, "heightA"    # I
    .param p3, "bitDepthA"    # I
    .param p4, "compsA"    # I

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lcom/cerience/reader/render/PNGWriter;->width:I

    .line 26
    iput p2, p0, Lcom/cerience/reader/render/PNGWriter;->height:I

    .line 27
    iput p3, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    .line 28
    iput p4, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    .line 29
    return-void
.end method

.method private writeIDAT(Ljava/io/DataOutputStream;[BIZ)V
    .locals 16
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "imgData"    # [B
    .param p3, "imageDataSize"    # I
    .param p4, "bCompressed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 40
    if-eqz p4, :cond_0

    add-int/lit8 v12, p3, 0xc

    .line 41
    .local v12, "size":I
    :goto_0
    new-instance v7, Lcom/cerience/reader/render/PNGWriter$Chunk;

    const v14, 0x49444154    # 803861.25f

    move-object/from16 v0, p0

    invoke-direct {v7, v0, v14, v12}, Lcom/cerience/reader/render/PNGWriter$Chunk;-><init>(Lcom/cerience/reader/render/PNGWriter;II)V

    .line 43
    .local v7, "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    if-nez p4, :cond_5

    .line 45
    new-instance v3, Ljava/util/zip/Adler32;

    invoke-direct {v3}, Ljava/util/zip/Adler32;-><init>()V

    .line 46
    .local v3, "adler32":Ljava/util/zip/Adler32;
    const/16 v14, 0x78

    invoke-virtual {v7, v14}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 47
    const/4 v14, 0x1

    invoke-virtual {v7, v14}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 49
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/render/PNGWriter;->width:I

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    mul-int/2addr v14, v15

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    mul-int/2addr v14, v15

    add-int/lit8 v14, v14, 0x7

    div-int/lit8 v13, v14, 0x8

    .line 50
    .local v13, "widthBytes":I
    add-int/lit8 v11, v13, 0x1

    .line 51
    .local v11, "outputWidthBytes":I
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/render/PNGWriter;->height:I

    const/16 v15, 0x7d00

    div-int/2addr v15, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 52
    .local v9, "linesInBlock":I
    mul-int v14, v9, v11

    new-array v5, v14, [B

    .line 53
    .local v5, "buf":[B
    const/4 v10, 0x0

    .line 54
    .local v10, "linesWritten":I
    const/4 v6, 0x0

    .line 55
    .local v6, "bytesInBlock":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/render/PNGWriter;->height:I

    if-lt v8, v14, :cond_1

    .line 86
    invoke-virtual {v3}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v14

    long-to-int v2, v14

    .line 87
    .local v2, "adler":I
    invoke-virtual {v7, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeInt(I)V

    .line 92
    .end local v2    # "adler":I
    .end local v3    # "adler32":Ljava/util/zip/Adler32;
    .end local v5    # "buf":[B
    .end local v6    # "bytesInBlock":I
    .end local v8    # "i":I
    .end local v9    # "linesInBlock":I
    .end local v10    # "linesWritten":I
    .end local v11    # "outputWidthBytes":I
    .end local v13    # "widthBytes":I
    :goto_2
    move-object/from16 v0, p1

    invoke-virtual {v7, v0}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeOut(Ljava/io/DataOutputStream;)V

    .line 93
    return-void

    .line 40
    .end local v7    # "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    .end local v12    # "size":I
    :cond_0
    const/4 v12, 0x0

    goto :goto_0

    .line 56
    .restart local v3    # "adler32":Ljava/util/zip/Adler32;
    .restart local v5    # "buf":[B
    .restart local v6    # "bytesInBlock":I
    .restart local v7    # "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    .restart local v8    # "i":I
    .restart local v9    # "linesInBlock":I
    .restart local v10    # "linesWritten":I
    .restart local v11    # "outputWidthBytes":I
    .restart local v12    # "size":I
    .restart local v13    # "widthBytes":I
    :cond_1
    if-nez v10, :cond_3

    .line 57
    mul-int v6, v9, v11

    .line 59
    const/4 v4, 0x0

    .line 60
    .local v4, "b":B
    add-int v14, v8, v9

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/render/PNGWriter;->height:I

    if-ne v14, v15, :cond_2

    .line 61
    const/4 v4, 0x1

    .line 63
    :cond_2
    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 65
    int-to-byte v4, v6

    .line 66
    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 67
    shr-int/lit8 v14, v6, 0x8

    int-to-byte v4, v14

    .line 68
    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 69
    const v14, 0xffff

    xor-int/2addr v14, v6

    int-to-byte v4, v14

    .line 70
    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 71
    const v14, 0xffff

    xor-int/2addr v14, v6

    shr-int/lit8 v14, v14, 0x8

    int-to-byte v4, v14

    .line 72
    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 75
    .end local v4    # "b":B
    :cond_3
    mul-int v14, v10, v11

    const/4 v15, 0x0

    aput-byte v15, v5, v14

    .line 76
    mul-int v14, v8, v13

    mul-int v15, v10, v11

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p2

    invoke-static {v0, v14, v5, v15, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 77
    add-int/lit8 v10, v10, 0x1

    .line 78
    if-ne v10, v9, :cond_4

    .line 80
    const/4 v14, 0x0

    invoke-virtual {v3, v5, v14, v6}, Ljava/util/zip/Adler32;->update([BII)V

    .line 81
    const/4 v14, 0x0

    invoke-virtual {v7, v5, v14, v6}, Lcom/cerience/reader/render/PNGWriter$Chunk;->write([BII)V

    .line 82
    const/4 v10, 0x0

    .line 83
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/render/PNGWriter;->height:I

    sub-int/2addr v14, v8

    add-int/lit8 v14, v14, -0x1

    const/16 v15, 0x7d00

    div-int/2addr v15, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 55
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 90
    .end local v3    # "adler32":Ljava/util/zip/Adler32;
    .end local v5    # "buf":[B
    .end local v6    # "bytesInBlock":I
    .end local v8    # "i":I
    .end local v9    # "linesInBlock":I
    .end local v10    # "linesWritten":I
    .end local v11    # "outputWidthBytes":I
    .end local v13    # "widthBytes":I
    :cond_5
    const/4 v14, 0x0

    move-object/from16 v0, p2

    move/from16 v1, p3

    invoke-virtual {v7, v0, v14, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->write([BII)V

    goto :goto_2
.end method

.method private writeIEND(Ljava/io/DataOutputStream;)V
    .locals 3
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 33
    new-instance v0, Lcom/cerience/reader/render/PNGWriter$Chunk;

    const v1, 0x49454e44    # 808164.25f

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;-><init>(Lcom/cerience/reader/render/PNGWriter;II)V

    .line 34
    .local v0, "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeOut(Ljava/io/DataOutputStream;)V

    .line 35
    return-void
.end method

.method private writeIHDR(Ljava/io/DataOutputStream;[B)V
    .locals 4
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "color"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 97
    new-instance v0, Lcom/cerience/reader/render/PNGWriter$Chunk;

    const v1, 0x49484452

    invoke-direct {v0, p0, v1, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;-><init>(Lcom/cerience/reader/render/PNGWriter;II)V

    .line 98
    .local v0, "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->width:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeInt(I)V

    .line 99
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->height:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeInt(I)V

    .line 100
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 101
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    if-eq v1, v3, :cond_0

    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    if-ne v1, v3, :cond_1

    if-eqz p2, :cond_1

    .line 103
    :cond_0
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 113
    :goto_0
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 114
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 115
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 116
    invoke-virtual {v0, p1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeOut(Ljava/io/DataOutputStream;)V

    .line 117
    return-void

    .line 105
    :cond_1
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    if-ne v1, v3, :cond_2

    if-nez p2, :cond_2

    .line 107
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 111
    :cond_2
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0
.end method

.method private writePalette(Ljava/io/DataOutputStream;[BZ)V
    .locals 8
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "color"    # [B
    .param p3, "bInvert"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/16 v3, 0xff

    const/4 v4, 0x0

    .line 121
    new-instance v0, Lcom/cerience/reader/render/PNGWriter$Chunk;

    const v2, 0x504c5445

    invoke-direct {v0, p0, v2, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;-><init>(Lcom/cerience/reader/render/PNGWriter;II)V

    .line 122
    .local v0, "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    iget v2, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    if-ne v2, v5, :cond_6

    .line 124
    if-nez p3, :cond_3

    .line 125
    if-eqz p2, :cond_2

    .line 126
    aget-byte v2, p2, v4

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 127
    aget-byte v2, p2, v5

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 128
    aget-byte v2, p2, v6

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 129
    array-length v2, p2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_1

    .line 130
    aget-byte v2, p2, v7

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 131
    const/4 v2, 0x4

    aget-byte v2, p2, v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 132
    const/4 v2, 0x5

    aget-byte v2, p2, v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 179
    :cond_0
    :goto_0
    invoke-virtual {v0, p1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeOut(Ljava/io/DataOutputStream;)V

    .line 180
    return-void

    .line 134
    :cond_1
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 135
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 136
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 140
    :cond_2
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 141
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 142
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 143
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 144
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 145
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 149
    :cond_3
    if-eqz p2, :cond_5

    .line 150
    array-length v2, p2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_4

    .line 151
    aget-byte v2, p2, v7

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 152
    const/4 v2, 0x4

    aget-byte v2, p2, v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 153
    const/4 v2, 0x5

    aget-byte v2, p2, v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 159
    :goto_1
    aget-byte v2, p2, v4

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 160
    aget-byte v2, p2, v5

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 161
    aget-byte v2, p2, v6

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 155
    :cond_4
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 156
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 157
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_1

    .line 164
    :cond_5
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 165
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 166
    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 167
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 168
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 169
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 175
    :cond_6
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    array-length v2, p2

    if-ge v1, v2, :cond_0

    .line 176
    aget-byte v2, p2, v1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 175
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private writeSignature(Ljava/io/DataOutputStream;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/16 v1, 0xa

    .line 239
    const/16 v0, 0x89

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 240
    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 241
    const/16 v0, 0x4e

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 242
    const/16 v0, 0x47

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 243
    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 244
    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 245
    const/16 v0, 0x1a

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 246
    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 247
    return-void
.end method

.method private writeTransparency(Ljava/io/DataOutputStream;[B[BZ)V
    .locals 5
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "color"    # [B
    .param p3, "alpha"    # [B
    .param p4, "bInvert"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/16 v2, 0xff

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 184
    new-instance v0, Lcom/cerience/reader/render/PNGWriter$Chunk;

    const v1, 0x74524e53

    invoke-direct {v0, p0, v1, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;-><init>(Lcom/cerience/reader/render/PNGWriter;II)V

    .line 185
    .local v0, "chunk":Lcom/cerience/reader/render/PNGWriter$Chunk;
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    if-ne v1, v4, :cond_2

    .line 186
    if-nez p4, :cond_1

    .line 187
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 188
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 206
    :cond_0
    :goto_0
    invoke-virtual {v0, p1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeOut(Ljava/io/DataOutputStream;)V

    .line 207
    return-void

    .line 191
    :cond_1
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 192
    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 194
    :cond_2
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 196
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 197
    aget-byte v1, p2, v3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 198
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 199
    aget-byte v1, p2, v4

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 200
    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    .line 201
    const/4 v1, 0x2

    aget-byte v1, p2, v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->writeByte(I)V

    goto :goto_0

    .line 202
    :cond_3
    if-eqz p3, :cond_0

    .line 204
    array-length v1, p3

    invoke-virtual {v0, p3, v3, v1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->write([BII)V

    goto :goto_0
.end method


# virtual methods
.method public writePNG(Ljava/io/DataOutputStream;[BIZ[B[BZZ)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "imgData"    # [B
    .param p3, "imageDataSize"    # I
    .param p4, "bCompressed"    # Z
    .param p5, "color"    # [B
    .param p6, "alpha"    # [B
    .param p7, "bTransparent"    # Z
    .param p8, "bInvert"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 224
    invoke-direct {p0, p1}, Lcom/cerience/reader/render/PNGWriter;->writeSignature(Ljava/io/DataOutputStream;)V

    .line 225
    invoke-direct {p0, p1, p5}, Lcom/cerience/reader/render/PNGWriter;->writeIHDR(Ljava/io/DataOutputStream;[B)V

    .line 227
    iget v0, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    if-ne v0, v1, :cond_1

    if-eqz p5, :cond_1

    .line 228
    :cond_0
    invoke-direct {p0, p1, p5, p8}, Lcom/cerience/reader/render/PNGWriter;->writePalette(Ljava/io/DataOutputStream;[BZ)V

    .line 230
    :cond_1
    if-eqz p7, :cond_2

    .line 231
    invoke-direct {p0, p1, p5, p6, p8}, Lcom/cerience/reader/render/PNGWriter;->writeTransparency(Ljava/io/DataOutputStream;[B[BZ)V

    .line 233
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cerience/reader/render/PNGWriter;->writeIDAT(Ljava/io/DataOutputStream;[BIZ)V

    .line 234
    invoke-direct {p0, p1}, Lcom/cerience/reader/render/PNGWriter;->writeIEND(Ljava/io/DataOutputStream;)V

    .line 235
    return-void
.end method

.method public writePNGHeader(Ljava/io/DataOutputStream;[B[BZZ)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "color"    # [B
    .param p3, "alpha"    # [B
    .param p4, "bTransparent"    # Z
    .param p5, "bInvert"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 211
    invoke-direct {p0, p1}, Lcom/cerience/reader/render/PNGWriter;->writeSignature(Ljava/io/DataOutputStream;)V

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/render/PNGWriter;->writeIHDR(Ljava/io/DataOutputStream;[B)V

    .line 214
    iget v0, p0, Lcom/cerience/reader/render/PNGWriter;->bitDepth:I

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/PNGWriter;->comps:I

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 215
    :cond_0
    invoke-direct {p0, p1, p2, p5}, Lcom/cerience/reader/render/PNGWriter;->writePalette(Ljava/io/DataOutputStream;[BZ)V

    .line 217
    :cond_1
    if-eqz p4, :cond_2

    .line 218
    invoke-direct {p0, p1, p2, p3, p5}, Lcom/cerience/reader/render/PNGWriter;->writeTransparency(Ljava/io/DataOutputStream;[B[BZ)V

    .line 220
    :cond_2
    return-void
.end method
