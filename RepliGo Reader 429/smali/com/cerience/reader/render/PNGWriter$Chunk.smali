.class final Lcom/cerience/reader/render/PNGWriter$Chunk;
.super Ljava/lang/Object;
.source "PNGWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/render/PNGWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Chunk"
.end annotation


# instance fields
.field bos:Ljava/io/ByteArrayOutputStream;

.field crcEngine:Ljava/util/zip/CRC32;

.field dos:Ljava/io/DataOutputStream;

.field final synthetic this$0:Lcom/cerience/reader/render/PNGWriter;

.field type:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/PNGWriter;II)V
    .locals 2
    .param p2, "typeA"    # I
    .param p3, "size"    # I

    .prologue
    .line 258
    iput-object p1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->this$0:Lcom/cerience/reader/render/PNGWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    .line 259
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    .line 260
    if-lez p3, :cond_0

    .line 261
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, p3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->bos:Ljava/io/ByteArrayOutputStream;

    .line 265
    :goto_0
    new-instance v0, Ljava/io/DataOutputStream;

    iget-object v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->bos:Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->dos:Ljava/io/DataOutputStream;

    .line 266
    iput p2, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->type:I

    .line 267
    iget v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->type:I

    invoke-direct {p0, v0}, Lcom/cerience/reader/render/PNGWriter$Chunk;->updateCRC(I)V

    .line 268
    return-void

    .line 263
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->bos:Ljava/io/ByteArrayOutputStream;

    goto :goto_0
.end method

.method private updateCRC(I)V
    .locals 2
    .param p1, "v"    # I

    .prologue
    .line 271
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update(I)V

    .line 272
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update(I)V

    .line 273
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update(I)V

    .line 274
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update(I)V

    .line 275
    return-void
.end method


# virtual methods
.method public write([BII)V
    .locals 1
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 279
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/DataOutputStream;->write([BII)V

    .line 280
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 281
    return-void
.end method

.method public writeByte(I)V
    .locals 1
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 285
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 286
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1}, Ljava/util/zip/CRC32;->update(I)V

    .line 287
    return-void
.end method

.method public writeInt(I)V
    .locals 1
    .param p1, "v"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 291
    iget-object v0, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 292
    invoke-direct {p0, p1}, Lcom/cerience/reader/render/PNGWriter$Chunk;->updateCRC(I)V

    .line 293
    return-void
.end method

.method public writeOut(Ljava/io/DataOutputStream;)V
    .locals 3
    .param p1, "out"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .prologue
    .line 297
    iget-object v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 298
    iget-object v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->bos:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 299
    iget v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->type:I

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 300
    iget-object v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->bos:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 302
    iget-object v1, p0, Lcom/cerience/reader/render/PNGWriter$Chunk;->crcEngine:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int v0, v1

    .line 303
    .local v0, "crc":I
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 305
    return-void
.end method
