.class Lcom/cerience/reader/pdf/EmbedStream;
.super Lcom/cerience/reader/pdf/BaseStream;
.source "EmbedStream.java"


# instance fields
.field private length:I

.field private lexer:Lcom/cerience/reader/pdf/Lexer;

.field private limited:Z

.field private str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/Lexer;Lcom/cerience/reader/pdf/PDFDict;ZI)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "lexerA"    # Lcom/cerience/reader/pdf/Lexer;
    .param p3, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p4, "limitedA"    # Z
    .param p5, "lengthA"    # I

    .prologue
    .line 39
    invoke-direct {p0, p3}, Lcom/cerience/reader/pdf/BaseStream;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 40
    iput-object p1, p0, Lcom/cerience/reader/pdf/EmbedStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 41
    iput-object p2, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    .line 42
    iput-boolean p4, p0, Lcom/cerience/reader/pdf/EmbedStream;->limited:Z

    .line 43
    iput p5, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    .line 44
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .prologue
    .line 67
    return-void
.end method

.method getChar()I
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v0

    .line 79
    :goto_0
    return v0

    .line 75
    :cond_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->limited:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    if-nez v0, :cond_1

    .line 76
    const/4 v0, -0x1

    goto :goto_0

    .line 78
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    .line 79
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    goto :goto_0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 130
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v0

    .line 132
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v0

    goto :goto_0
.end method

.method getStart()I
    .locals 2

    .prologue
    .line 147
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called getStart() on EmbedStream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method lookChar()I
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->lookRawChar()I

    move-result v0

    .line 91
    :goto_0
    return v0

    .line 88
    :cond_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->limited:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    if-nez v0, :cond_1

    .line 89
    const/4 v0, -0x1

    goto :goto_0

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/EmbedStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v0

    goto :goto_0
.end method

.method makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 2
    .param p1, "start"    # I
    .param p2, "limitedA"    # Z
    .param p3, "lengthA"    # I
    .param p4, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 52
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called makeSubStream() on EmbedStream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method moveStart(I)V
    .locals 2
    .param p1, "delta"    # I

    .prologue
    .line 154
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called moveStart() on EmbedStream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([BII)I
    .locals 6
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, -0x1

    .line 101
    const/4 v2, 0x0

    .line 102
    .local v2, "size":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    if-eqz v5, :cond_2

    move v1, p2

    .line 103
    .end local p2    # "off":I
    .local v1, "off":I
    :goto_0
    if-lt v2, p3, :cond_0

    move p2, v1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    :goto_1
    move v4, v2

    .line 122
    :goto_2
    return v4

    .line 104
    .end local p2    # "off":I
    .restart local v1    # "off":I
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/EmbedStream;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v0

    .line 105
    .local v0, "c":I
    if-ne v0, v4, :cond_1

    .line 106
    if-nez v2, :cond_4

    move p2, v1

    .line 107
    .end local v1    # "off":I
    .restart local p2    # "off":I
    goto :goto_2

    .line 111
    .end local p2    # "off":I
    .restart local v1    # "off":I
    :cond_1
    add-int/lit8 p2, v1, 0x1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    int-to-byte v5, v0

    aput-byte v5, p1, v1

    .line 112
    add-int/lit8 v2, v2, 0x1

    move v1, p2

    .end local p2    # "off":I
    .restart local v1    # "off":I
    goto :goto_0

    .line 115
    .end local v0    # "c":I
    .end local v1    # "off":I
    .restart local p2    # "off":I
    :cond_2
    move v3, p3

    .line 116
    .local v3, "sizeToRead":I
    iget-boolean v4, p0, Lcom/cerience/reader/pdf/EmbedStream;->limited:Z

    if-eqz v4, :cond_3

    iget v4, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    if-ge v4, v3, :cond_3

    .line 117
    iget v3, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    .line 119
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/pdf/EmbedStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4, p1, p2, v3}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v2

    .line 120
    iget v4, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    sub-int/2addr v4, v2

    iput v4, p0, Lcom/cerience/reader/pdf/EmbedStream;->length:I

    goto :goto_1

    .end local v3    # "sizeToRead":I
    .end local p2    # "off":I
    .restart local v0    # "c":I
    .restart local v1    # "off":I
    :cond_4
    move p2, v1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    goto :goto_1
.end method

.method public reset()V
    .locals 0

    .prologue
    .line 60
    return-void
.end method

.method setPos(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 140
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called setPos() on EmbedStream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
