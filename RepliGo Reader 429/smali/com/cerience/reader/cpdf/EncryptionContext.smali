.class public Lcom/cerience/reader/cpdf/EncryptionContext;
.super Ljava/lang/Object;
.source "EncryptionContext.java"


# instance fields
.field private _gen:I

.field private _num:I

.field private _xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;II)V
    .locals 0
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "objNum"    # I
    .param p3, "objGen"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    .line 25
    iput p2, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_num:I

    .line 26
    iput p3, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_gen:I

    .line 27
    return-void
.end method


# virtual methods
.method public encryptData([B)[B
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 38
    iget-object v0, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    iget v1, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_num:I

    iget v2, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_gen:I

    invoke-virtual {v0, p1, v1, v2}, Lcom/cerience/reader/pdf/XRef;->encryptData([BII)[B

    move-result-object v0

    return-object v0
.end method

.method public getXRef()Lcom/cerience/reader/pdf/XRef;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    return-object v0
.end method

.method public isEncrypting()Z
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v0

    return v0
.end method

.method public writePdfLongDate(JLjava/io/DataOutput;)V
    .locals 9
    .param p1, "date"    # J
    .param p3, "out"    # Ljava/io/DataOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 57
    const/4 v6, 0x2

    new-array v4, v6, [B

    fill-array-data v4, :array_0

    .line 58
    .local v4, "parens":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 60
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-static {p1, p2}, Lcom/cerience/reader/cpdf/PdfUtils;->longToPdfDate(J)Ljava/lang/String;

    move-result-object v5

    .line 61
    .local v5, "str":Ljava/lang/String;
    const/4 v6, 0x0

    aget-byte v6, v4, v6

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 62
    iget-object v6, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 63
    iget-object v6, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    iget v7, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_num:I

    iget v8, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_gen:I

    invoke-virtual {v6, v5, v7, v8}, Lcom/cerience/reader/pdf/XRef;->encodeText(Ljava/lang/String;II)[B

    move-result-object v2

    .line 64
    .local v2, "encodedData":[B
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 68
    .end local v2    # "encodedData":[B
    :goto_0
    const/4 v6, 0x1

    aget-byte v6, v4, v6

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 69
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 70
    .local v1, "dataOut":[B
    invoke-interface {p3, v1}, Ljava/io/DataOutput;->write([B)V

    .line 74
    .end local v1    # "dataOut":[B
    .end local v5    # "str":Ljava/lang/String;
    :goto_1
    return-void

    .line 66
    .restart local v5    # "str":Ljava/lang/String;
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 71
    .end local v5    # "str":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 72
    .local v3, "ioex":Ljava/io/IOException;
    invoke-interface {p3, v4}, Ljava/io/DataOutput;->write([B)V

    goto :goto_1

    .line 57
    nop

    :array_0
    .array-data 1
        0x28t
        0x29t
    .end array-data
.end method

.method public writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V
    .locals 8
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/io/DataOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 42
    const/4 v5, 0x2

    new-array v4, v5, [B

    fill-array-data v4, :array_0

    .line 43
    .local v4, "parens":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 45
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    const/4 v5, 0x0

    :try_start_0
    aget-byte v5, v4, v5

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 46
    iget-object v5, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_xref:Lcom/cerience/reader/pdf/XRef;

    iget v6, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_num:I

    iget v7, p0, Lcom/cerience/reader/cpdf/EncryptionContext;->_gen:I

    invoke-virtual {v5, p1, v6, v7}, Lcom/cerience/reader/pdf/XRef;->encodeText(Ljava/lang/String;II)[B

    move-result-object v2

    .line 47
    .local v2, "encodedData":[B
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 48
    const/4 v5, 0x1

    aget-byte v5, v4, v5

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 49
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 50
    .local v1, "dataOut":[B
    invoke-interface {p2, v1}, Ljava/io/DataOutput;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    .end local v1    # "dataOut":[B
    .end local v2    # "encodedData":[B
    :goto_0
    return-void

    .line 51
    :catch_0
    move-exception v3

    .line 52
    .local v3, "ioex":Ljava/io/IOException;
    invoke-interface {p2, v4}, Ljava/io/DataOutput;->write([B)V

    goto :goto_0

    .line 42
    nop

    :array_0
    .array-data 1
        0x28t
        0x29t
    .end array-data
.end method
