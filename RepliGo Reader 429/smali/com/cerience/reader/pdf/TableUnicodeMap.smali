.class Lcom/cerience/reader/pdf/TableUnicodeMap;
.super Lcom/cerience/reader/pdf/UnicodeMap;
.source "TableUnicodeMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;,
        Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
    }
.end annotation


# instance fields
.field private eMaps:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;",
            ">;"
        }
    .end annotation
.end field

.field private ranges:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;",
            ">;"
        }
    .end annotation
.end field

.field private unicodeOut:Z


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "encodingNameA"    # Ljava/lang/String;

    .prologue
    .line 127
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/UnicodeMap;-><init>(Ljava/lang/String;)V

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->unicodeOut:Z

    .line 129
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    .line 130
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    .line 131
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Z[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;)V
    .locals 3
    .param p1, "encodingNameA"    # Ljava/lang/String;
    .param p2, "unicodeOutA"    # Z
    .param p3, "rangesA"    # [Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .prologue
    .line 138
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/UnicodeMap;-><init>(Ljava/lang/String;)V

    .line 142
    iput-boolean p2, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->unicodeOut:Z

    .line 143
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    .line 144
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-lt v0, v1, :cond_0

    .line 147
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    .line 148
    return-void

    .line 145
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    aget-object v2, p3, v0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 144
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static parse(Ljava/lang/String;)Lcom/cerience/reader/pdf/TableUnicodeMap;
    .locals 20
    .param p0, "encodingNameA"    # Ljava/lang/String;

    .prologue
    .line 67
    sget-object v17, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GlobalParams;->getUnicodeMapFile(Ljava/lang/String;)Ljava/io/RandomAccessFile;

    move-result-object v7

    .local v7, "f":Ljava/io/RandomAccessFile;
    if-nez v7, :cond_0

    .line 68
    const/16 v17, -0x1

    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "Couldn\'t find unicodeMap file for the \'"

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "\' encoding"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 68
    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 70
    const/4 v10, 0x0

    .line 123
    :goto_0
    return-object v10

    .line 73
    :cond_0
    new-instance v10, Lcom/cerience/reader/pdf/TableUnicodeMap;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/cerience/reader/pdf/TableUnicodeMap;-><init>(Ljava/lang/String;)V

    .line 75
    .local v10, "map":Lcom/cerience/reader/pdf/TableUnicodeMap;
    const/4 v9, 0x1

    .line 77
    .local v9, "line":I
    :goto_1
    :try_start_0
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v2

    .local v2, "buf":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 117
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 118
    .end local v2    # "buf":Ljava/lang/String;
    :catch_0
    move-exception v6

    .line 119
    .local v6, "exc":Ljava/io/IOException;
    const/16 v17, -0x1

    invoke-virtual {v6}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 120
    const/4 v10, 0x0

    goto :goto_0

    .line 78
    .end local v6    # "exc":Ljava/io/IOException;
    .restart local v2    # "buf":Ljava/lang/String;
    :cond_1
    :try_start_1
    new-instance v12, Ljava/util/StringTokenizer;

    const-string v17, " \t\r\n"

    move-object/from16 v0, v17

    invoke-direct {v12, v2, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    .local v12, "st":Ljava/util/StringTokenizer;
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v17

    const/16 v18, 0x2

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_6

    .line 80
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v14

    .line 81
    .local v14, "tok1":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v15

    .line 82
    .local v15, "tok2":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v17

    if-eqz v17, :cond_3

    .line 83
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v16

    .line 88
    .local v16, "tok3":Ljava/lang/String;
    :goto_2
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v17

    div-int/lit8 v11, v17, 0x2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 90
    .local v11, "nBytes":I
    const/16 v17, 0x4

    move/from16 v0, v17

    if-gt v11, v0, :cond_4

    .line 91
    const/16 v17, 0x10

    :try_start_2
    move/from16 v0, v17

    invoke-static {v14, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v13

    .line 92
    .local v13, "start":I
    const/16 v17, 0x10

    move/from16 v0, v17

    invoke-static {v15, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    .line 93
    .local v5, "end":I
    const/16 v17, 0x10

    invoke-static/range {v16 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 94
    .local v3, "code":I
    iget-object v0, v10, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    move-object/from16 v17, v0

    new-instance v18, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    move-object/from16 v0, v18

    invoke-direct {v0, v13, v5, v3, v11}, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;-><init>(IIII)V

    invoke-virtual/range {v17 .. v18}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 114
    .end local v3    # "code":I
    .end local v5    # "end":I
    .end local v11    # "nBytes":I
    .end local v13    # "start":I
    .end local v14    # "tok1":Ljava/lang/String;
    .end local v15    # "tok2":Ljava/lang/String;
    .end local v16    # "tok3":Ljava/lang/String;
    :cond_2
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 85
    .restart local v14    # "tok1":Ljava/lang/String;
    .restart local v15    # "tok2":Ljava/lang/String;
    :cond_3
    move-object/from16 v16, v15

    .line 86
    .restart local v16    # "tok3":Ljava/lang/String;
    move-object v15, v14

    goto :goto_2

    .line 95
    .restart local v11    # "nBytes":I
    :cond_4
    if-ne v15, v14, :cond_2

    .line 96
    new-array v4, v11, [B

    .line 97
    .local v4, "codeArray":[B
    const/16 v17, 0x10

    move/from16 v0, v17

    invoke-static {v14, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v13

    .line 98
    .restart local v13    # "start":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    if-lt v8, v11, :cond_5

    .line 102
    iget-object v0, v10, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    move-object/from16 v17, v0

    new-instance v18, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;

    move-object/from16 v0, v18

    invoke-direct {v0, v13, v4}, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;-><init>(I[B)V

    invoke-virtual/range {v17 .. v18}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 104
    .end local v4    # "codeArray":[B
    .end local v8    # "i":I
    .end local v13    # "start":I
    :catch_1
    move-exception v6

    .line 105
    .local v6, "exc":Ljava/lang/NumberFormatException;
    const/16 v17, -0x1

    :try_start_3
    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "Bad line ("

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 106
    const-string v19, ") in unicodeMap file for the \'"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 107
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "\' encoding"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 105
    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    .line 100
    .end local v6    # "exc":Ljava/lang/NumberFormatException;
    .restart local v4    # "codeArray":[B
    .restart local v8    # "i":I
    .restart local v13    # "start":I
    :cond_5
    mul-int/lit8 v17, v8, 0x2

    mul-int/lit8 v18, v8, 0x2

    add-int/lit8 v18, v18, 0x2

    :try_start_4
    invoke-virtual/range {v16 .. v18}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x10

    invoke-static/range {v17 .. v18}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;I)B

    move-result v17

    .line 99
    aput-byte v17, v4, v8
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 98
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 110
    .end local v4    # "codeArray":[B
    .end local v8    # "i":I
    .end local v11    # "nBytes":I
    .end local v13    # "start":I
    .end local v14    # "tok1":Ljava/lang/String;
    .end local v15    # "tok2":Ljava/lang/String;
    .end local v16    # "tok3":Ljava/lang/String;
    :cond_6
    const/16 v17, -0x1

    :try_start_5
    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "Bad line ("

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 111
    const-string v19, ") in unicodeMap file for the \'"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 112
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "\' encoding"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 110
    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    goto/16 :goto_3
.end method


# virtual methods
.method isUnicode()Z
    .locals 1

    .prologue
    .line 151
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->unicodeOut:Z

    return v0
.end method

.method mapUnicode(I)[B
    .locals 10
    .param p1, "u"    # I

    .prologue
    .line 165
    const/4 v0, 0x0

    .line 166
    .local v0, "a":I
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v1

    .line 167
    .local v1, "b":I
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    invoke-virtual {v8, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    iget v8, v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->start:I

    if-lt p1, v8, :cond_4

    .line 169
    :cond_0
    :goto_0
    sub-int v8, v1, v0

    const/4 v9, 0x1

    if-gt v8, v9, :cond_1

    .line 177
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    invoke-virtual {v8, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .line 178
    .local v7, "range":Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
    iget v8, v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->end:I

    if-gt p1, v8, :cond_4

    .line 179
    iget v8, v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->nBytes:I

    new-array v2, v8, [B

    .line 180
    .local v2, "buf":[B
    iget v8, v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->code:I

    iget v9, v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->start:I

    sub-int v9, p1, v9

    add-int v3, v8, v9

    .line 181
    .local v3, "code":I
    iget v8, v7, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->nBytes:I

    add-int/lit8 v5, v8, -0x1

    .local v5, "i":I
    :goto_1
    if-gez v5, :cond_3

    .line 198
    .end local v2    # "buf":[B
    .end local v3    # "code":I
    .end local v5    # "i":I
    .end local v7    # "range":Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
    :goto_2
    return-object v2

    .line 170
    :cond_1
    add-int v8, v0, v1

    div-int/lit8 v6, v8, 0x2

    .line 171
    .local v6, "m":I
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    invoke-virtual {v8, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    iget v8, v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->start:I

    if-lt p1, v8, :cond_2

    .line 172
    move v0, v6

    .line 173
    goto :goto_0

    :cond_2
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->ranges:Ljava/util/Vector;

    invoke-virtual {v8, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    iget v8, v8, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->start:I

    if-ge p1, v8, :cond_0

    .line 174
    move v1, v6

    goto :goto_0

    .line 182
    .end local v6    # "m":I
    .restart local v2    # "buf":[B
    .restart local v3    # "code":I
    .restart local v5    # "i":I
    .restart local v7    # "range":Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
    :cond_3
    and-int/lit16 v8, v3, 0xff

    int-to-byte v8, v8

    aput-byte v8, v2, v5

    .line 183
    shr-int/lit8 v3, v3, 0x8

    .line 181
    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 189
    .end local v2    # "buf":[B
    .end local v3    # "code":I
    .end local v5    # "i":I
    .end local v7    # "range":Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
    :cond_4
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    if-eqz v8, :cond_5

    .line 190
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_3
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v8

    if-lt v5, v8, :cond_6

    .line 198
    .end local v5    # "i":I
    :cond_5
    const/4 v8, 0x0

    new-array v2, v8, [B

    goto :goto_2

    .line 191
    .restart local v5    # "i":I
    :cond_6
    iget-object v8, p0, Lcom/cerience/reader/pdf/TableUnicodeMap;->eMaps:Ljava/util/Vector;

    invoke-virtual {v8, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;

    .line 192
    .local v4, "eMap":Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;
    iget v8, v4, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;->u:I

    if-ne v8, p1, :cond_7

    .line 193
    iget-object v2, v4, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;->code:[B

    goto :goto_2

    .line 190
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3
.end method
