.class public Lcom/cerience/reader/pdf/CpdfInfo;
.super Lcom/cerience/reader/pdf/CpdfCommon;
.source "CpdfInfo.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "configFileName"    # Ljava/lang/String;

    .prologue
    .line 64
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfCommon;-><init>(Ljava/lang/String;)V

    .line 65
    return-void
.end method


# virtual methods
.method public getAuthor()Ljava/lang/String;
    .locals 1

    .prologue
    .line 146
    const-string v0, "Author"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCreationDate()Ljava/util/GregorianCalendar;
    .locals 1

    .prologue
    .line 237
    const-string v0, "CreationDate"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoDate(Ljava/lang/String;)Ljava/util/GregorianCalendar;

    move-result-object v0

    return-object v0
.end method

.method public getCreator()Ljava/lang/String;
    .locals 1

    .prologue
    .line 157
    const-string v0, "Creator"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInfoDate(Ljava/lang/String;)Ljava/util/GregorianCalendar;
    .locals 14
    .param p1, "field"    # Ljava/lang/String;

    .prologue
    .line 185
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 186
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getDocInfo()Ljava/lang/Object;

    move-result-object v11

    .local v11, "obj":Ljava/lang/Object;
    instance-of v0, v11, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v0, :cond_1

    .line 189
    const/4 v0, 0x0

    .line 226
    :goto_0
    return-object v0

    :cond_1
    move-object v9, v11

    .line 191
    check-cast v9, Lcom/cerience/reader/pdf/PDFDict;

    .line 192
    .local v9, "info":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .local v13, "val":Ljava/lang/Object;
    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFString;

    if-nez v0, :cond_2

    .line 193
    const/4 v0, 0x0

    goto :goto_0

    .line 195
    :cond_2
    check-cast v13, Lcom/cerience/reader/pdf/PDFString;

    .end local v13    # "val":Ljava/lang/Object;
    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v12

    .line 196
    .local v12, "s":Ljava/lang/String;
    const-string v0, "D:"

    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 197
    const/4 v8, 0x2

    .line 201
    .local v8, "i":I
    :goto_1
    add-int/lit8 v0, v8, 0x4

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-le v0, v2, :cond_4

    .line 202
    const/4 v0, 0x0

    goto :goto_0

    .line 199
    .end local v8    # "i":I
    :cond_3
    const/4 v8, 0x0

    .restart local v8    # "i":I
    goto :goto_1

    .line 205
    :cond_4
    add-int/lit8 v0, v8, 0x4

    :try_start_0
    invoke-virtual {v12, v8, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 206
    .local v1, "year":I
    const/4 v3, 0x1

    .local v3, "day":I
    move v10, v3

    .line 207
    .local v10, "month":I
    const/4 v6, 0x0

    .local v6, "second":I
    move v5, v6

    .local v5, "minute":I
    move v4, v6

    .line 208
    .local v4, "hour":I
    add-int/lit8 v0, v8, 0x6

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 209
    add-int/lit8 v0, v8, 0x4

    add-int/lit8 v2, v8, 0x6

    invoke-virtual {v12, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 210
    add-int/lit8 v0, v8, 0x8

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 211
    add-int/lit8 v0, v8, 0x6

    add-int/lit8 v2, v8, 0x8

    invoke-virtual {v12, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 212
    add-int/lit8 v0, v8, 0xa

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 213
    add-int/lit8 v0, v8, 0x8

    add-int/lit8 v2, v8, 0xa

    invoke-virtual {v12, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 214
    add-int/lit8 v0, v8, 0xc

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 215
    add-int/lit8 v0, v8, 0xa

    add-int/lit8 v2, v8, 0xc

    invoke-virtual {v12, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 216
    add-int/lit8 v0, v8, 0xe

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 217
    add-int/lit8 v0, v8, 0xc

    add-int/lit8 v2, v8, 0xe

    invoke-virtual {v12, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v6

    .line 226
    :cond_5
    new-instance v0, Ljava/util/GregorianCalendar;

    add-int/lit8 v2, v10, -0x1

    invoke-direct/range {v0 .. v6}, Ljava/util/GregorianCalendar;-><init>(IIIIII)V

    goto/16 :goto_0

    .line 223
    .end local v1    # "year":I
    .end local v3    # "day":I
    .end local v4    # "hour":I
    .end local v5    # "minute":I
    .end local v6    # "second":I
    .end local v10    # "month":I
    :catch_0
    move-exception v7

    .line 224
    .local v7, "exc":Ljava/lang/NumberFormatException;
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method public getInfoFieldNames()Ljava/util/Vector;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 261
    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v4, :cond_0

    .line 262
    new-instance v4, Ljava/lang/NullPointerException;

    invoke-direct {v4}, Ljava/lang/NullPointerException;-><init>()V

    throw v4

    .line 264
    :cond_0
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 265
    .local v2, "names":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFDoc;->getDocInfo()Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v4, :cond_2

    .line 272
    :cond_1
    return-object v2

    :cond_2
    move-object v0, v3

    .line 268
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 269
    .local v0, "info":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->keys()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "keys":Ljava/util/Enumeration;
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 270
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getInfoString(Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "field"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 80
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v7, :cond_0

    .line 81
    new-instance v6, Ljava/lang/NullPointerException;

    invoke-direct {v6}, Ljava/lang/NullPointerException;-><init>()V

    throw v6

    .line 83
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFDoc;->getDocInfo()Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    instance-of v7, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v7, :cond_2

    .line 102
    :cond_1
    :goto_0
    return-object v6

    :cond_2
    move-object v1, v2

    .line 86
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 87
    .local v1, "info":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .local v5, "val":Ljava/lang/Object;
    instance-of v7, v5, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v7, :cond_1

    .line 90
    check-cast v5, Lcom/cerience/reader/pdf/PDFString;

    .end local v5    # "val":Ljava/lang/Object;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    .line 91
    .local v3, "s":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 92
    .local v4, "sBuf":Ljava/lang/StringBuffer;
    const-string v6, "\u00fe\u00ff"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 93
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-lt v0, v6, :cond_4

    .line 102
    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 94
    :cond_4
    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    .line 95
    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    int-to-char v6, v6

    .line 94
    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 93
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 98
    .end local v0    # "i":I
    :cond_5
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_3

    .line 99
    sget-object v6, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v7

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    int-to-char v6, v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 98
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method public getKeywords()Ljava/lang/String;
    .locals 1

    .prologue
    .line 135
    const-string v0, "Keywords"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMetadata()Ljava/lang/String;
    .locals 1

    .prologue
    .line 280
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 281
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfInfo;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->readMetadata()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModDate()Ljava/util/GregorianCalendar;
    .locals 1

    .prologue
    .line 248
    const-string v0, "ModDate"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoDate(Ljava/lang/String;)Ljava/util/GregorianCalendar;

    move-result-object v0

    return-object v0
.end method

.method public getProducer()Ljava/lang/String;
    .locals 1

    .prologue
    .line 168
    const-string v0, "Producer"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .prologue
    .line 124
    const-string v0, "Subject"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 113
    const-string v0, "Title"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
