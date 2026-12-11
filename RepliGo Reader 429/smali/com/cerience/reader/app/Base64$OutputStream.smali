.class public Lcom/cerience/reader/app/Base64$OutputStream;
.super Ljava/io/FilterOutputStream;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OutputStream"
.end annotation


# instance fields
.field private alphabet:[B

.field private b4:[B

.field private breakLines:Z

.field private buffer:[B

.field private bufferLength:I

.field private decodabet:[B

.field private encode:Z

.field private lineLength:I

.field private options:I

.field private position:I

.field private suspendEncoding:Z


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1
    .param p1, "out"    # Ljava/io/OutputStream;

    .prologue
    .line 1788
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/app/Base64$OutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 1789
    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 4
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # I

    .prologue
    const/4 v3, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1812
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1813
    and-int/lit8 v0, p2, 0x8

    if-lez v0, :cond_0

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->breakLines:Z

    .line 1814
    and-int/lit8 v0, p2, 0x1

    if-lez v0, :cond_1

    :goto_1
    iput-boolean v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->encode:Z

    .line 1815
    iget-boolean v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->encode:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    :goto_2
    iput v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->bufferLength:I

    .line 1816
    iget v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->bufferLength:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    .line 1817
    iput v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    .line 1818
    iput v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->lineLength:I

    .line 1819
    iput-boolean v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->suspendEncoding:Z

    .line 1820
    new-array v0, v3, [B

    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->b4:[B

    .line 1821
    iput p2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->options:I

    .line 1822
    invoke-static {p2}, Lcom/cerience/reader/app/Base64;->access$0(I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->alphabet:[B

    .line 1823
    invoke-static {p2}, Lcom/cerience/reader/app/Base64;->access$1(I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->decodabet:[B

    .line 1824
    return-void

    :cond_0
    move v0, v2

    .line 1813
    goto :goto_0

    :cond_1
    move v1, v2

    .line 1814
    goto :goto_1

    :cond_2
    move v0, v3

    .line 1815
    goto :goto_2
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 1948
    invoke-virtual {p0}, Lcom/cerience/reader/app/Base64$OutputStream;->flush()V

    .line 1952
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    .line 1954
    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    .line 1955
    iput-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->out:Ljava/io/OutputStream;

    .line 1956
    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1936
    invoke-virtual {p0}, Lcom/cerience/reader/app/Base64$OutputStream;->flushBase64()V

    .line 1937
    invoke-super {p0}, Ljava/io/FilterOutputStream;->flush()V

    .line 1938
    return-void
.end method

.method public flushBase64()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1917
    iget v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    if-lez v0, :cond_0

    .line 1918
    iget-boolean v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->encode:Z

    if-eqz v0, :cond_1

    .line 1919
    iget-object v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->b4:[B

    iget-object v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    iget v3, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    iget v4, p0, Lcom/cerience/reader/app/Base64$OutputStream;->options:I

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/app/Base64;->access$4([B[BII)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 1920
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    .line 1927
    :cond_0
    return-void

    .line 1923
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Base64 input not properly padded."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public resumeEncoding()V
    .locals 1

    .prologue
    .line 1982
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->suspendEncoding:Z

    .line 1983
    return-void
.end method

.method public suspendEncoding()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1969
    invoke-virtual {p0}, Lcom/cerience/reader/app/Base64$OutputStream;->flushBase64()V

    .line 1970
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/Base64$OutputStream;->suspendEncoding:Z

    .line 1971
    return-void
.end method

.method public write(I)V
    .locals 7
    .param p1, "theByte"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, -0x5

    const/4 v6, 0x0

    .line 1843
    iget-boolean v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->suspendEncoding:Z

    if-eqz v1, :cond_1

    .line 1844
    iget-object v1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write(I)V

    .line 1881
    :cond_0
    :goto_0
    return-void

    .line 1849
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->encode:Z

    if-eqz v1, :cond_3

    .line 1850
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    iget v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    int-to-byte v3, p1

    aput-byte v3, v1, v2

    .line 1851
    iget v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    iget v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->bufferLength:I

    if-lt v1, v2, :cond_0

    .line 1853
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->b4:[B

    iget-object v3, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    iget v4, p0, Lcom/cerience/reader/app/Base64$OutputStream;->bufferLength:I

    iget v5, p0, Lcom/cerience/reader/app/Base64$OutputStream;->options:I

    invoke-static {v2, v3, v4, v5}, Lcom/cerience/reader/app/Base64;->access$4([B[BII)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1855
    iget v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->lineLength:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->lineLength:I

    .line 1856
    iget-boolean v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->breakLines:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->lineLength:I

    const/16 v2, 0x4c

    if-lt v1, v2, :cond_2

    .line 1857
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->out:Ljava/io/OutputStream;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write(I)V

    .line 1858
    iput v6, p0, Lcom/cerience/reader/app/Base64$OutputStream;->lineLength:I

    .line 1861
    :cond_2
    iput v6, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    goto :goto_0

    .line 1868
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->decodabet:[B

    and-int/lit8 v2, p1, 0x7f

    aget-byte v1, v1, v2

    if-le v1, v3, :cond_4

    .line 1869
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    iget v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    int-to-byte v3, p1

    aput-byte v3, v1, v2

    .line 1870
    iget v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    iget v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->bufferLength:I

    if-lt v1, v2, :cond_0

    .line 1872
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->buffer:[B

    iget-object v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->b4:[B

    iget v3, p0, Lcom/cerience/reader/app/Base64$OutputStream;->options:I

    invoke-static {v1, v6, v2, v6, v3}, Lcom/cerience/reader/app/Base64;->access$3([BI[BII)I

    move-result v0

    .line 1873
    .local v0, "len":I
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/cerience/reader/app/Base64$OutputStream;->b4:[B

    invoke-virtual {v1, v2, v6, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 1874
    iput v6, p0, Lcom/cerience/reader/app/Base64$OutputStream;->position:I

    goto :goto_0

    .line 1877
    .end local v0    # "len":I
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->decodabet:[B

    and-int/lit8 v2, p1, 0x7f

    aget-byte v1, v1, v2

    if-eq v1, v3, :cond_0

    .line 1878
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid character in Base64 data."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public write([BII)V
    .locals 2
    .param p1, "theBytes"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1898
    iget-boolean v1, p0, Lcom/cerience/reader/app/Base64$OutputStream;->suspendEncoding:Z

    if-eqz v1, :cond_1

    .line 1899
    iget-object v1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 1907
    :cond_0
    return-void

    .line 1903
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 1904
    add-int v1, p2, v0

    aget-byte v1, p1, v1

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/Base64$OutputStream;->write(I)V

    .line 1903
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
