.class public Lcom/cerience/reader/pdf/CharCodeToUnicode;
.super Ljava/lang/Object;
.source "CharCodeToUnicode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    }
.end annotation


# static fields
.field private static final TOKENMAXSIZE:I = 0x400

.field private static final maxUnicodeString:I = 0x8

.field private static final specialChars:[I


# instance fields
.field private buf:[B

.field private bufIndex:I

.field private bufMaxIndex:I

.field private map:[I

.field private ref:Lcom/cerience/reader/pdf/PDFRef;

.field private sMap:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;",
            ">;"
        }
    .end annotation
.end field

.field private tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x2

    .line 38
    const/16 v0, 0x100

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 39
    aput v3, v0, v1

    const/16 v1, 0x9

    aput v3, v0, v1

    const/16 v1, 0xa

    aput v3, v0, v1

    const/16 v1, 0xc

    aput v3, v0, v1

    const/16 v1, 0xd

    aput v3, v0, v1

    const/16 v1, 0x20

    .line 41
    aput v3, v0, v1

    const/16 v1, 0x25

    aput v2, v0, v1

    const/16 v1, 0x28

    aput v2, v0, v1

    const/16 v1, 0x29

    aput v2, v0, v1

    const/16 v1, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x3c

    .line 42
    aput v2, v0, v1

    const/16 v1, 0x3e

    aput v2, v0, v1

    const/16 v1, 0x5b

    .line 44
    aput v2, v0, v1

    const/16 v1, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x7b

    .line 46
    aput v2, v0, v1

    const/16 v1, 0x7d

    aput v2, v0, v1

    .line 38
    sput-object v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    .line 55
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "tagA"    # Ljava/lang/String;
    .param p2, "refA"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 560
    iput-object p1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->tag:Ljava/lang/String;

    .line 561
    iput-object p2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 562
    const/16 v0, 0x100

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    .line 566
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    .line 567
    return-void
.end method

.method constructor <init>(Ljava/lang/String;[ILjava/util/Vector;)V
    .locals 0
    .param p1, "tagA"    # Ljava/lang/String;
    .param p2, "mapA"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[I",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 569
    .local p3, "sMapA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 570
    iput-object p1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->tag:Ljava/lang/String;

    .line 571
    iput-object p2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    .line 572
    iput-object p3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    .line 573
    return-void
.end method

.method static areEqual([CILjava/lang/String;)Z
    .locals 4
    .param p0, "cStr"    # [C
    .param p1, "cStrLen"    # I
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 684
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, p1, :cond_1

    .line 693
    :cond_0
    :goto_0
    return v2

    .line 687
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, p1, :cond_2

    .line 693
    const/4 v2, 0x1

    goto :goto_0

    .line 688
    :cond_2
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 689
    .local v0, "c":C
    aget-char v3, p0, v1

    if-ne v0, v3, :cond_0

    .line 687
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method static make8BitToUnicode([I)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 2
    .param p0, "toUnicode"    # [I

    .prologue
    const/4 v1, 0x0

    .line 217
    new-instance v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;

    invoke-direct {v0, v1, p0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;-><init>(Ljava/lang/String;[ILjava/util/Vector;)V

    return-object v0
.end method

.method static parseCIDToUnicode(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 12
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "collection"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    const/4 v11, -0x1

    const/4 v10, 0x0

    .line 81
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v2, p0, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    .local v2, "f":Ljava/io/RandomAccessFile;
    const v6, 0x8000

    new-array v3, v6, [I

    .line 88
    .local v3, "map1":[I
    const/4 v5, 0x0

    .line 90
    .local v5, "mapLen":I
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v0

    .local v0, "buf":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 105
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    .line 111
    new-array v4, v5, [I

    .line 112
    .local v4, "map2":[I
    invoke-static {v3, v10, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    new-instance v6, Lcom/cerience/reader/pdf/CharCodeToUnicode;

    invoke-direct {v6, p1, v4, v7}, Lcom/cerience/reader/pdf/CharCodeToUnicode;-><init>(Ljava/lang/String;[ILjava/util/Vector;)V

    .end local v0    # "buf":Ljava/lang/String;
    .end local v2    # "f":Ljava/io/RandomAccessFile;
    .end local v3    # "map1":[I
    .end local v4    # "map2":[I
    .end local v5    # "mapLen":I
    :goto_1
    return-object v6

    .line 82
    :catch_0
    move-exception v1

    .line 83
    .local v1, "exc":Ljava/io/FileNotFoundException;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Couldn\'t open cidToUnicode file \'"

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\'"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v6, v7

    .line 84
    goto :goto_1

    .line 91
    .end local v1    # "exc":Ljava/io/FileNotFoundException;
    .restart local v0    # "buf":Ljava/lang/String;
    .restart local v2    # "f":Ljava/io/RandomAccessFile;
    .restart local v3    # "map1":[I
    .restart local v5    # "mapLen":I
    :cond_0
    :try_start_2
    array-length v6, v3

    if-ne v5, v6, :cond_1

    .line 92
    array-length v6, v3

    mul-int/lit8 v6, v6, 0x2

    new-array v4, v6, [I

    .line 93
    .restart local v4    # "map2":[I
    const/4 v6, 0x0

    const/4 v8, 0x0

    array-length v9, v3

    invoke-static {v3, v6, v4, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 94
    move-object v3, v4

    .line 97
    .end local v4    # "map2":[I
    :cond_1
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v6, v8, v9}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I

    move-result v6

    aput v6, v3, v5
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 103
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 98
    :catch_1
    move-exception v1

    .line 99
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v6, -0x1

    :try_start_4
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Bad line ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 100
    const-string v9, ") in cidToUnicode file \'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 99
    invoke-static {v6, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 101
    const/4 v6, 0x0

    aput v6, v3, v5
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    .line 106
    .end local v0    # "buf":Ljava/lang/String;
    .end local v1    # "exc":Ljava/lang/NumberFormatException;
    :catch_2
    move-exception v1

    .line 107
    .local v1, "exc":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v6, v7

    .line 108
    goto :goto_1
.end method

.method static parseCMap(Lcom/cerience/reader/pdf/PDFRef;[BI)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 2
    .param p0, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p1, "buf"    # [B
    .param p2, "nBits"    # I

    .prologue
    .line 226
    new-instance v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/cerience/reader/pdf/CharCodeToUnicode;-><init>(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 227
    .local v0, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    invoke-direct {v0, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseCMap1([BI)V

    .line 228
    return-object v0
.end method

.method private parseCMap1([BI)V
    .locals 26
    .param p1, "bufA"    # [B
    .param p2, "nBits"    # I

    .prologue
    .line 246
    div-int/lit8 v20, p2, 0x4

    .line 248
    .local v20, "nDigits":I
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    .line 249
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 250
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    array-length v2, v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    .line 252
    const/16 v2, 0x400

    new-array v0, v2, [C

    move-object/from16 v21, v0

    .line 253
    .local v21, "tok1":[C
    const/16 v2, 0x400

    new-array v4, v2, [C

    .line 254
    .local v4, "tok2":[C
    const/16 v2, 0x400

    new-array v0, v2, [C

    move-object/from16 v24, v0

    .line 255
    .local v24, "tok3":[C
    const/16 v25, 0x0

    .local v25, "tok3Len":I
    move/from16 v23, v25

    .local v23, "tok2Len":I
    move/from16 v22, v25

    .line 256
    .local v22, "tok1Len":I
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    .line 257
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v23

    if-nez v23, :cond_1

    .line 456
    return-void

    .line 261
    :cond_1
    const-string v2, "usecmap"

    move/from16 v0, v23

    invoke-static {v4, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 262
    const/4 v15, 0x0

    .line 263
    .local v15, "ctuToUse":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    const/16 v2, 0xd

    move/from16 v0, v22

    if-lt v0, v2, :cond_3

    const/16 v2, 0xa

    const-string v5, "/Adobe-GB1"

    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 265
    const-string v2, "Adobe-GB1"

    invoke-static {v2}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v15

    .line 276
    :cond_2
    :goto_1
    if-eqz v15, :cond_0

    .line 277
    iget-object v2, v15, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    goto :goto_0

    .line 266
    :cond_3
    const/16 v2, 0xb

    move/from16 v0, v22

    if-lt v0, v2, :cond_4

    const/16 v2, 0xb

    const-string v5, "/Adobe-CNS1"

    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 268
    const-string v2, "Adobe-CNS1"

    invoke-static {v2}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v15

    .line 269
    goto :goto_1

    :cond_4
    const/16 v2, 0xd

    move/from16 v0, v22

    if-lt v0, v2, :cond_5

    const/16 v2, 0xd

    const-string v5, "/Adobe-Japan1"

    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 271
    const-string v2, "Adobe-Japan1"

    invoke-static {v2}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v15

    .line 272
    goto :goto_1

    :cond_5
    const/16 v2, 0xd

    move/from16 v0, v22

    if-lt v0, v2, :cond_2

    const/16 v2, 0xd

    const-string v5, "/Adobe-Korea1"

    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 274
    const-string v2, "Adobe-Korea1"

    invoke-static {v2}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v15

    goto :goto_1

    .line 279
    .end local v15    # "ctuToUse":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_6
    const-string v2, "beginbfchar"

    move/from16 v0, v23

    invoke-static {v4, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 282
    :cond_7
    :goto_2
    const/4 v3, -0x1

    .line 283
    .local v3, "code1":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    add-int/lit8 v5, v5, -0x8

    if-ge v2, v5, :cond_a

    .line 285
    const/4 v14, 0x0

    .line 287
    .local v14, "comment":Z
    :cond_8
    :goto_3
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    if-lt v2, v5, :cond_c

    .line 288
    const/16 v11, 0x20

    .line 307
    .local v11, "c":I
    :cond_9
    const/16 v2, 0x3c

    if-ne v11, v2, :cond_a

    .line 309
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int v5, v5, v20

    add-int/lit8 v5, v5, 0x1

    aget-byte v2, v2, v5

    const/16 v5, 0x3e

    if-ne v2, v5, :cond_a

    .line 311
    const/4 v3, 0x0

    .line 312
    add-int/lit8 v16, v20, 0x1

    .line 313
    .local v16, "end":I
    const/16 v19, 0x1

    .local v19, "j":I
    :goto_4
    move/from16 v0, v19

    move/from16 v1, v16

    if-lt v0, v1, :cond_10

    .line 327
    :goto_5
    const/4 v2, -0x1

    if-eq v3, v2, :cond_a

    .line 328
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v20, 0x2

    add-int/2addr v2, v5

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 333
    .end local v11    # "c":I
    .end local v14    # "comment":Z
    .end local v16    # "end":I
    .end local v19    # "j":I
    :cond_a
    const/4 v2, -0x1

    if-ne v3, v2, :cond_17

    .line 334
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    if-eqz v22, :cond_b

    const-string v2, "endbfchar"

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 400
    :cond_b
    :goto_6
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    .line 401
    goto/16 :goto_0

    .line 291
    .restart local v14    # "comment":Z
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v2, v2, v5

    and-int/lit16 v11, v2, 0xff

    .line 292
    .restart local v11    # "c":I
    if-eqz v14, :cond_e

    .line 293
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 294
    const/16 v2, 0xd

    if-eq v11, v2, :cond_d

    const/16 v2, 0xa

    if-ne v11, v2, :cond_8

    .line 295
    :cond_d
    const/4 v14, 0x0

    .line 297
    goto :goto_3

    :cond_e
    const/16 v2, 0x25

    if-ne v11, v2, :cond_f

    .line 298
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 299
    const/4 v14, 0x1

    .line 300
    goto/16 :goto_3

    :cond_f
    sget-object v2, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    aget v2, v2, v11

    const/4 v5, 0x1

    if-ne v2, v5, :cond_9

    .line 301
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    goto/16 :goto_3

    .line 314
    .restart local v16    # "end":I
    .restart local v19    # "j":I
    :cond_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int v5, v5, v19

    aget-byte v12, v2, v5

    .line 315
    .local v12, "ch":I
    mul-int/lit8 v3, v3, 0x10

    .line 316
    const/16 v2, 0x30

    if-lt v12, v2, :cond_11

    const/16 v2, 0x39

    if-gt v12, v2, :cond_11

    .line 317
    add-int/lit8 v2, v12, -0x30

    add-int/2addr v3, v2

    .line 313
    :goto_7
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_4

    .line 318
    :cond_11
    const/16 v2, 0x41

    if-lt v12, v2, :cond_12

    const/16 v2, 0x46

    if-gt v12, v2, :cond_12

    .line 319
    add-int/lit8 v2, v12, -0x41

    add-int/lit8 v2, v2, 0xa

    add-int/2addr v3, v2

    .line 320
    goto :goto_7

    :cond_12
    const/16 v2, 0x61

    if-lt v12, v2, :cond_13

    const/16 v2, 0x66

    if-gt v12, v2, :cond_13

    .line 321
    add-int/lit8 v2, v12, -0x61

    add-int/lit8 v2, v2, 0xa

    add-int/2addr v3, v2

    .line 322
    goto :goto_7

    .line 323
    :cond_13
    const/4 v3, -0x1

    .line 324
    goto/16 :goto_5

    .line 337
    .end local v11    # "c":I
    .end local v12    # "ch":I
    .end local v14    # "comment":Z
    .end local v16    # "end":I
    .end local v19    # "j":I
    :cond_14
    add-int/lit8 v2, v20, 0x2

    move/from16 v0, v22

    if-ne v0, v2, :cond_15

    const/4 v2, 0x0

    aget-char v2, v21, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_15

    add-int/lit8 v2, v22, -0x1

    aget-char v2, v21, v2

    const/16 v5, 0x3e

    if-eq v2, v5, :cond_16

    .line 338
    :cond_15
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfchar block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 342
    :cond_16
    const/4 v2, 0x1

    add-int/lit8 v5, v22, -0x1

    :try_start_0
    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 349
    :cond_17
    const/4 v13, -0x1

    .line 350
    .local v13, "code2":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    add-int/lit8 v5, v5, -0x8

    if-ge v2, v5, :cond_19

    .line 351
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v2, v2, v5

    and-int/lit16 v11, v2, 0xff

    .line 353
    .restart local v11    # "c":I
    sget-object v2, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    aget v2, v2, v11

    const/4 v5, 0x1

    if-ne v2, v5, :cond_18

    .line 354
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 355
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v2, v2, v5

    and-int/lit16 v11, v2, 0xff

    .line 356
    sget-object v2, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    aget v2, v2, v11

    const/4 v5, 0x1

    if-ne v2, v5, :cond_18

    .line 357
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 358
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v2, v2, v5

    and-int/lit16 v11, v2, 0xff

    .line 363
    :cond_18
    const/16 v2, 0x3c

    if-ne v11, v2, :cond_19

    .line 364
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v5, 0x5

    aget-byte v2, v2, v5

    const/16 v5, 0x3e

    if-ne v2, v5, :cond_19

    .line 366
    const/4 v13, 0x0

    .line 367
    const/16 v19, 0x1

    .restart local v19    # "j":I
    :goto_8
    const/4 v2, 0x5

    move/from16 v0, v19

    if-lt v0, v2, :cond_1b

    .line 381
    :goto_9
    const/4 v2, -0x1

    if-eq v13, v2, :cond_19

    .line 382
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v13}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->addMapping(II)V

    .line 383
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v2, v2, 0x6

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 388
    .end local v11    # "c":I
    .end local v19    # "j":I
    :cond_19
    const/4 v2, -0x1

    if-ne v13, v2, :cond_7

    .line 389
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v23

    if-eqz v23, :cond_1a

    const-string v2, "endbfchar"

    move/from16 v0, v23

    invoke-static {v4, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 390
    :cond_1a
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfchar block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_6

    .line 343
    .end local v13    # "code2":I
    :catch_0
    move-exception v17

    .line 344
    .local v17, "exc":Ljava/lang/NumberFormatException;
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfchar block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 368
    .end local v17    # "exc":Ljava/lang/NumberFormatException;
    .restart local v11    # "c":I
    .restart local v13    # "code2":I
    .restart local v19    # "j":I
    :cond_1b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int v5, v5, v19

    aget-byte v12, v2, v5

    .line 369
    .restart local v12    # "ch":I
    mul-int/lit8 v13, v13, 0x10

    .line 370
    const/16 v2, 0x30

    if-lt v12, v2, :cond_1c

    const/16 v2, 0x39

    if-gt v12, v2, :cond_1c

    .line 371
    add-int/lit8 v2, v12, -0x30

    add-int/2addr v13, v2

    .line 367
    :goto_a
    add-int/lit8 v19, v19, 0x1

    goto :goto_8

    .line 372
    :cond_1c
    const/16 v2, 0x41

    if-lt v12, v2, :cond_1d

    const/16 v2, 0x46

    if-gt v12, v2, :cond_1d

    .line 373
    add-int/lit8 v2, v12, -0x41

    add-int/lit8 v2, v2, 0xa

    add-int/2addr v13, v2

    .line 374
    goto :goto_a

    :cond_1d
    const/16 v2, 0x61

    if-lt v12, v2, :cond_1e

    const/16 v2, 0x66

    if-gt v12, v2, :cond_1e

    .line 375
    add-int/lit8 v2, v12, -0x61

    add-int/lit8 v2, v2, 0xa

    add-int/2addr v13, v2

    .line 376
    goto :goto_a

    .line 377
    :cond_1e
    const/4 v13, -0x1

    .line 378
    goto :goto_9

    .line 393
    .end local v11    # "c":I
    .end local v12    # "ch":I
    .end local v19    # "j":I
    :cond_1f
    const/4 v2, 0x0

    aget-char v2, v4, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_20

    add-int/lit8 v2, v23, -0x1

    aget-char v2, v4, v2

    const/16 v5, 0x3e

    if-eq v2, v5, :cond_21

    .line 394
    :cond_20
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfchar block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 397
    :cond_21
    const/4 v5, 0x1

    add-int/lit8 v6, v23, -0x1

    const/4 v7, 0x0

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->addMapping(I[CIII)V

    goto/16 :goto_2

    .line 401
    .end local v3    # "code1":I
    .end local v13    # "code2":I
    :cond_22
    const-string v2, "beginbfrange"

    move/from16 v0, v23

    invoke-static {v4, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 402
    :cond_23
    :goto_b
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    if-nez v22, :cond_25

    .line 448
    :cond_24
    :goto_c
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    .line 449
    goto/16 :goto_0

    .line 403
    :cond_25
    const-string v2, "endbfrange"

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_24

    .line 406
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v23

    if-eqz v23, :cond_26

    const-string v2, "endbfrange"

    move/from16 v0, v23

    invoke-static {v4, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_26

    .line 407
    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v25

    if-eqz v25, :cond_26

    const-string v2, "endbfrange"

    move-object/from16 v0, v24

    move/from16 v1, v25

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->areEqual([CILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 408
    :cond_26
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfrange block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_c

    .line 411
    :cond_27
    add-int/lit8 v2, v20, 0x2

    move/from16 v0, v22

    if-ne v0, v2, :cond_28

    const/4 v2, 0x0

    aget-char v2, v21, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_28

    add-int/lit8 v2, v22, -0x1

    aget-char v2, v21, v2

    const/16 v5, 0x3e

    if-ne v2, v5, :cond_28

    .line 412
    add-int/lit8 v2, v20, 0x2

    move/from16 v0, v23

    if-ne v0, v2, :cond_28

    const/4 v2, 0x0

    aget-char v2, v4, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_28

    add-int/lit8 v2, v23, -0x1

    aget-char v2, v4, v2

    const/16 v5, 0x3e

    if-eq v2, v5, :cond_29

    .line 413
    :cond_28
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfrange block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_b

    .line 417
    :cond_29
    const/4 v2, 0x1

    add-int/lit8 v5, v22, -0x1

    :try_start_1
    move-object/from16 v0, v21

    invoke-static {v0, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I

    move-result v3

    .line 418
    .restart local v3    # "code1":I
    const/4 v2, 0x1

    add-int/lit8 v5, v23, -0x1

    invoke-static {v4, v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v13

    .line 423
    .restart local v13    # "code2":I
    const/4 v2, 0x1

    move/from16 v0, v25

    if-ne v0, v2, :cond_2c

    const/4 v2, 0x0

    aget-char v2, v24, v2

    const/16 v5, 0x5b

    if-ne v2, v5, :cond_2c

    .line 424
    const/4 v10, 0x0

    .local v10, "i":I
    move/from16 v18, v10

    .line 425
    .end local v10    # "i":I
    .local v18, "i":I
    :goto_d
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getToken([C)I

    move-result v22

    if-eqz v22, :cond_23

    add-int v2, v3, v18

    if-gt v2, v13, :cond_23

    .line 426
    const/4 v2, 0x1

    move/from16 v0, v22

    if-ne v0, v2, :cond_2a

    const/4 v2, 0x0

    aget-char v2, v21, v2

    const/16 v5, 0x5d

    if-eq v2, v5, :cond_23

    .line 429
    :cond_2a
    const/4 v2, 0x0

    aget-char v2, v21, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_2b

    add-int/lit8 v2, v22, -0x1

    aget-char v2, v21, v2

    const/16 v5, 0x3e

    if-ne v2, v5, :cond_2b

    .line 430
    add-int v6, v3, v18

    const/4 v8, 0x1

    add-int/lit8 v9, v22, -0x1

    const/4 v10, 0x0

    move-object/from16 v5, p0

    move-object/from16 v7, v21

    invoke-virtual/range {v5 .. v10}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->addMapping(I[CIII)V

    .line 434
    :goto_e
    add-int/lit8 v10, v18, 0x1

    .end local v18    # "i":I
    .restart local v10    # "i":I
    move/from16 v18, v10

    .end local v10    # "i":I
    .restart local v18    # "i":I
    goto :goto_d

    .line 419
    .end local v3    # "code1":I
    .end local v13    # "code2":I
    .end local v18    # "i":I
    :catch_1
    move-exception v17

    .line 420
    .restart local v17    # "exc":Ljava/lang/NumberFormatException;
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfrange block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_b

    .line 432
    .end local v17    # "exc":Ljava/lang/NumberFormatException;
    .restart local v3    # "code1":I
    .restart local v13    # "code2":I
    .restart local v18    # "i":I
    :cond_2b
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfrange block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_e

    .line 436
    .end local v18    # "i":I
    :cond_2c
    const/4 v2, 0x0

    aget-char v2, v24, v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_2e

    add-int/lit8 v2, v25, -0x1

    aget-char v2, v24, v2

    const/16 v5, 0x3e

    if-ne v2, v5, :cond_2e

    .line 437
    add-int/lit8 v2, v25, -0x2

    const/4 v5, 0x4

    if-gt v2, v5, :cond_2d

    .line 438
    const/4 v9, 0x1

    add-int/lit8 v10, v25, -0x1

    move-object/from16 v5, p0

    move v6, v3

    move v7, v13

    move-object/from16 v8, v24

    invoke-virtual/range {v5 .. v10}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->addContMapping(II[CII)V

    goto/16 :goto_b

    .line 440
    :cond_2d
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_f
    if-gt v3, v13, :cond_23

    .line 441
    const/4 v8, 0x1

    add-int/lit8 v9, v25, -0x1

    move-object/from16 v5, p0

    move v6, v3

    move-object/from16 v7, v24

    invoke-virtual/range {v5 .. v10}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->addMapping(I[CIII)V

    .line 440
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_f

    .line 445
    .end local v10    # "i":I
    :cond_2e
    const/4 v2, -0x1

    const-string v5, "Illegal entry in bfrange block in ToUnicode CMap"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_b

    .line 451
    .end local v3    # "code1":I
    .end local v13    # "code2":I
    :cond_2f
    move/from16 v22, v23

    .line 452
    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v4, v2, v0, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_0
.end method

.method static parseInt16([CII)I
    .locals 4
    .param p0, "cStr"    # [C
    .param p1, "start"    # I
    .param p2, "end"    # I

    .prologue
    .line 665
    const/4 v2, 0x0

    .line 666
    .local v2, "val":I
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-lt v1, p2, :cond_0

    .line 680
    :goto_1
    return v2

    .line 667
    :cond_0
    aget-char v0, p0, v1

    .line 668
    .local v0, "c":C
    mul-int/lit8 v2, v2, 0x10

    .line 669
    const/16 v3, 0x30

    if-lt v0, v3, :cond_1

    const/16 v3, 0x39

    if-gt v0, v3, :cond_1

    .line 670
    add-int/lit8 v3, v0, -0x30

    add-int/2addr v2, v3

    .line 666
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 671
    :cond_1
    const/16 v3, 0x41

    if-lt v0, v3, :cond_2

    const/16 v3, 0x46

    if-gt v0, v3, :cond_2

    .line 672
    add-int/lit8 v3, v0, -0x41

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    .line 673
    goto :goto_2

    :cond_2
    const/16 v3, 0x61

    if-lt v0, v3, :cond_3

    const/16 v3, 0x66

    if-gt v0, v3, :cond_3

    .line 674
    add-int/lit8 v3, v0, -0x61

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    .line 675
    goto :goto_2

    .line 676
    :cond_3
    const/4 v2, 0x0

    .line 677
    goto :goto_1
.end method

.method static parseUnicodeToUnicode(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 22
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    .line 129
    const/16 v19, 0x8

    move/from16 v0, v19

    new-array v0, v0, [I

    move-object/from16 v18, v0

    .line 133
    .local v18, "uBuf":[I
    :try_start_0
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v19, "r"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v6, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    .local v6, "f":Ljava/io/RandomAccessFile;
    const/16 v19, 0x1000

    move/from16 v0, v19

    new-array v10, v0, [I

    .line 141
    .local v10, "map1":[I
    const/16 v19, 0x0

    move/from16 v0, v19

    invoke-static {v10, v0}, Ljava/util/Arrays;->fill([II)V

    .line 142
    const/4 v8, 0x0

    .line 143
    .local v8, "len":I
    new-instance v15, Ljava/util/Vector;

    invoke-direct {v15}, Ljava/util/Vector;-><init>()V

    .line 145
    .local v15, "sMapA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;>;"
    const/4 v9, 0x0

    .line 147
    .local v9, "line":I
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v3

    .local v3, "buf":Ljava/lang/String;
    if-nez v3, :cond_1

    .line 203
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 208
    new-instance v19, Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v10, v15}, Lcom/cerience/reader/pdf/CharCodeToUnicode;-><init>(Ljava/lang/String;[ILjava/util/Vector;)V

    .end local v3    # "buf":Ljava/lang/String;
    .end local v6    # "f":Ljava/io/RandomAccessFile;
    .end local v8    # "len":I
    .end local v9    # "line":I
    .end local v10    # "map1":[I
    .end local v15    # "sMapA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;>;"
    :goto_1
    return-object v19

    .line 134
    :catch_0
    move-exception v5

    .line 135
    .local v5, "exc":Ljava/io/FileNotFoundException;
    const/16 v19, -0x1

    new-instance v20, Ljava/lang/StringBuilder;

    const-string v21, "Couldn\'t open unicodeToUnicode file \'"

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 136
    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const-string v21, "\'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 135
    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 137
    const/16 v19, 0x0

    goto :goto_1

    .line 148
    .end local v5    # "exc":Ljava/io/FileNotFoundException;
    .restart local v3    # "buf":Ljava/lang/String;
    .restart local v6    # "f":Ljava/io/RandomAccessFile;
    .restart local v8    # "len":I
    .restart local v9    # "line":I
    .restart local v10    # "map1":[I
    .restart local v15    # "sMapA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;>;"
    :cond_1
    add-int/lit8 v9, v9, 0x1

    .line 149
    :try_start_2
    new-instance v16, Ljava/util/StringTokenizer;

    const-string v19, " \t\r\n"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-direct {v0, v3, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    .local v16, "tokBuf":Ljava/util/StringTokenizer;
    invoke-virtual/range {v16 .. v16}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v19

    if-nez v19, :cond_2

    .line 151
    const/16 v19, -0x1

    new-instance v20, Ljava/lang/StringBuilder;

    const-string v21, "Bad line ("

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v20

    .line 152
    const-string v21, ") in unicodeToUnicode file \'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const-string v21, "\'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 151
    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 204
    .end local v3    # "buf":Ljava/lang/String;
    .end local v16    # "tokBuf":Ljava/util/StringTokenizer;
    :catch_1
    move-exception v5

    .line 205
    .local v5, "exc":Ljava/io/IOException;
    const/16 v19, -0x1

    invoke-virtual {v5}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 206
    const/16 v19, 0x0

    goto :goto_1

    .line 156
    .end local v5    # "exc":Ljava/io/IOException;
    .restart local v3    # "buf":Ljava/lang/String;
    .restart local v16    # "tokBuf":Ljava/util/StringTokenizer;
    :cond_2
    :try_start_3
    invoke-virtual/range {v16 .. v16}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v14

    .line 157
    .local v14, "nextTok":Ljava/lang/String;
    invoke-virtual {v14}, Ljava/lang/String;->toCharArray()[C

    move-result-object v19

    const/16 v20, 0x0

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v21

    invoke-static/range {v19 .. v21}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    move-result v17

    .line 158
    .local v17, "u0":I
    const/4 v12, 0x0

    .line 159
    .local v12, "n":I
    :goto_2
    const/16 v19, 0x8

    move/from16 v0, v19

    if-lt v12, v0, :cond_4

    .line 172
    :cond_3
    const/16 v19, 0x1

    move/from16 v0, v19

    if-ge v12, v0, :cond_5

    .line 173
    const/16 v19, -0x1

    :try_start_4
    new-instance v20, Ljava/lang/StringBuilder;

    const-string v21, "Bad line ("

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v20

    .line 174
    const-string v21, ") in unicodeToUnicode file \'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const-string v21, "\'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 173
    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_0

    .line 160
    :cond_4
    :try_start_5
    invoke-virtual/range {v16 .. v16}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v19

    if-eqz v19, :cond_3

    .line 163
    invoke-virtual/range {v16 .. v16}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v14

    .line 164
    invoke-virtual {v14}, Ljava/lang/String;->toCharArray()[C

    move-result-object v19

    const/16 v20, 0x0

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v21

    invoke-static/range {v19 .. v21}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I

    move-result v19

    aput v19, v18, v12
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 165
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 167
    .end local v12    # "n":I
    .end local v14    # "nextTok":Ljava/lang/String;
    .end local v17    # "u0":I
    :catch_2
    move-exception v5

    .line 168
    .local v5, "exc":Ljava/lang/NumberFormatException;
    const/16 v19, -0x1

    :try_start_6
    new-instance v20, Ljava/lang/StringBuilder;

    const-string v21, "Bad line ("

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v20

    .line 169
    const-string v21, ") in unicodeToUnicode file \'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const-string v21, "\'"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 168
    invoke-static/range {v19 .. v20}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 177
    .end local v5    # "exc":Ljava/lang/NumberFormatException;
    .restart local v12    # "n":I
    .restart local v14    # "nextTok":Ljava/lang/String;
    .restart local v17    # "u0":I
    :cond_5
    array-length v0, v10

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-lt v0, v1, :cond_6

    .line 178
    array-length v13, v10

    .line 179
    .local v13, "newSize":I
    :goto_3
    move/from16 v0, v17

    if-ge v0, v13, :cond_7

    .line 182
    new-array v11, v13, [I

    .line 183
    .local v11, "map2":[I
    const/16 v19, 0x0

    const/16 v20, 0x0

    array-length v0, v10

    move/from16 v21, v0

    move/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v10, v0, v11, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 184
    array-length v0, v10

    move/from16 v19, v0

    array-length v0, v11

    move/from16 v20, v0

    const/16 v21, 0x0

    move/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v11, v0, v1, v2}, Ljava/util/Arrays;->fill([IIII)V

    .line 185
    move-object v10, v11

    .line 187
    .end local v11    # "map2":[I
    .end local v13    # "newSize":I
    :cond_6
    const/16 v19, 0x1

    move/from16 v0, v19

    if-ne v12, v0, :cond_8

    .line 188
    const/16 v19, 0x0

    aget v19, v18, v19

    aput v19, v10, v17

    .line 199
    :goto_4
    move/from16 v0, v17

    if-lt v0, v8, :cond_0

    .line 200
    add-int/lit8 v8, v17, 0x1

    goto/16 :goto_0

    .line 180
    .restart local v13    # "newSize":I
    :cond_7
    mul-int/lit8 v13, v13, 0x2

    goto :goto_3

    .line 190
    .end local v13    # "newSize":I
    :cond_8
    const/16 v19, 0x0

    aput v19, v10, v17

    .line 191
    new-instance v4, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;-><init>()V

    .line 192
    .local v4, "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    move/from16 v0, v17

    iput v0, v4, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->c:I

    .line 193
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_5
    if-lt v7, v12, :cond_9

    .line 196
    iput v12, v4, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    .line 197
    invoke-virtual {v15, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 194
    :cond_9
    iget-object v0, v4, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    move-object/from16 v19, v0

    aget v20, v18, v7

    aput v20, v19, v7
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    .line 193
    add-int/lit8 v7, v7, 0x1

    goto :goto_5
.end method


# virtual methods
.method addContMapping(II[CII)V
    .locals 9
    .param p1, "startCode"    # I
    .param p2, "endCode"    # I
    .param p3, "uStr"    # [C
    .param p4, "start"    # I
    .param p5, "end"    # I

    .prologue
    const/4 v8, 0x0

    .line 530
    const/4 v0, 0x0

    .line 532
    .local v0, "code":I
    :try_start_0
    invoke-static {p3, p4, p5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 536
    :goto_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    if-le p2, v6, :cond_0

    .line 537
    sub-int v6, p2, p1

    const/16 v7, 0x100

    if-le v6, v7, :cond_1

    .line 538
    add-int/lit8 v4, p2, 0x1

    .line 546
    .local v4, "newLength":I
    :goto_1
    new-array v5, v4, [I

    .line 547
    .local v5, "newMap":[I
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    iget-object v7, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v7, v7

    invoke-static {v6, v8, v5, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 548
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v2, v6

    .local v2, "i":I
    :goto_2
    array-length v6, v5

    if-lt v2, v6, :cond_3

    .line 551
    iput-object v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    .line 553
    .end local v2    # "i":I
    .end local v4    # "newLength":I
    .end local v5    # "newMap":[I
    :cond_0
    const/4 v3, 0x0

    .line 554
    .local v3, "j":I
    move v2, p1

    .restart local v2    # "i":I
    :goto_3
    if-le v2, p2, :cond_4

    .line 557
    return-void

    .line 533
    .end local v2    # "i":I
    .end local v3    # "j":I
    :catch_0
    move-exception v1

    .line 534
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v6, -0x1

    const-string v7, "Illegal entry in ToUnicode CMap"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 540
    .end local v1    # "exc":Ljava/lang/NumberFormatException;
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v6, v6

    mul-int/lit8 v4, v6, 0x2

    .line 541
    .restart local v4    # "newLength":I
    :goto_4
    add-int/lit8 v6, p2, 0x1

    if-lt v4, v6, :cond_2

    .line 544
    const/high16 v6, 0x10000

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_1

    .line 542
    :cond_2
    mul-int/lit8 v4, v4, 0x2

    goto :goto_4

    .line 549
    .restart local v2    # "i":I
    .restart local v5    # "newMap":[I
    :cond_3
    aput v8, v5, v2

    .line 548
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 555
    .end local v4    # "newLength":I
    .end local v5    # "newMap":[I
    .restart local v3    # "j":I
    :cond_4
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    add-int v7, v0, v3

    aput v7, v6, v2

    .line 554
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_3
.end method

.method addMapping(II)V
    .locals 6
    .param p1, "code1"    # I
    .param p2, "code2"    # I

    .prologue
    const/4 v5, 0x0

    .line 509
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v3, v3

    if-lt p1, v3, :cond_0

    .line 510
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v3, v3

    mul-int/lit8 v1, v3, 0x2

    .line 511
    .local v1, "newLength":I
    :goto_0
    if-le v1, p1, :cond_1

    .line 514
    new-array v2, v1, [I

    .line 515
    .local v2, "newMap":[I
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    iget-object v4, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v4, v4

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 516
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v0, v3

    .local v0, "i":I
    :goto_1
    array-length v3, v2

    if-lt v0, v3, :cond_2

    .line 519
    iput-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    .line 521
    .end local v0    # "i":I
    .end local v1    # "newLength":I
    .end local v2    # "newMap":[I
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aput p2, v3, p1

    .line 522
    return-void

    .line 512
    .restart local v1    # "newLength":I
    :cond_1
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 517
    .restart local v0    # "i":I
    .restart local v2    # "newMap":[I
    :cond_2
    aput v5, v2, v0

    .line 516
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method addMapping(I[CIII)V
    .locals 10
    .param p1, "code"    # I
    .param p2, "uStr"    # [C
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "offset"    # I

    .prologue
    .line 464
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v6, v6

    if-lt p1, v6, :cond_0

    .line 466
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v6, v6

    mul-int/lit8 v4, v6, 0x2

    .line 467
    .local v4, "newLength":I
    :goto_0
    if-le v4, p1, :cond_1

    .line 470
    new-array v5, v4, [I

    .line 471
    .local v5, "newMap":[I
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v9, v9

    invoke-static {v6, v7, v5, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 472
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v2, v6

    .local v2, "i":I
    :goto_1
    array-length v6, v5

    if-lt v2, v6, :cond_2

    .line 475
    iput-object v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    .line 477
    .end local v2    # "i":I
    .end local v4    # "newLength":I
    .end local v5    # "newMap":[I
    :cond_0
    sub-int v6, p4, p3

    const/4 v7, 0x4

    if-gt v6, v7, :cond_3

    .line 479
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    invoke-static {p2, p3, p4}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I

    move-result v7

    add-int/2addr v7, p5

    aput v7, v6, p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 502
    :goto_2
    return-void

    .line 468
    .restart local v4    # "newLength":I
    :cond_1
    mul-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 473
    .restart local v2    # "i":I
    .restart local v5    # "newMap":[I
    :cond_2
    const/4 v6, 0x0

    aput v6, v5, v2

    .line 472
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 480
    .end local v2    # "i":I
    .end local v4    # "newLength":I
    .end local v5    # "newMap":[I
    :catch_0
    move-exception v1

    .line 481
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v6, -0x1

    const-string v7, "Illegal entry in ToUnicode CMap"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2

    .line 485
    .end local v1    # "exc":Ljava/lang/NumberFormatException;
    :cond_3
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    const/4 v7, 0x0

    aput v7, v6, p1

    .line 486
    new-instance v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;-><init>()V

    .line 487
    .local v0, "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    iput p1, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->c:I

    .line 488
    sub-int v6, p4, p3

    div-int/lit8 v6, v6, 0x4

    const/16 v7, 0x8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    .line 489
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_3
    iget v6, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    if-ge v3, v6, :cond_4

    const/16 v6, 0x8

    if-lt v3, v6, :cond_6

    .line 496
    :cond_4
    iget-object v6, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    iget v7, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    add-int/lit8 v7, v7, -0x1

    aget v8, v6, v7

    add-int/2addr v8, p5

    aput v8, v6, v7

    .line 497
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    if-nez v6, :cond_5

    .line 498
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    iput-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    .line 500
    :cond_5
    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v6, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 491
    :cond_6
    :try_start_1
    iget-object v6, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    mul-int/lit8 v7, v3, 0x4

    add-int/2addr v7, p3

    mul-int/lit8 v8, v3, 0x4

    add-int/2addr v8, p3

    add-int/lit8 v8, v8, 0x4

    invoke-static {p2, v7, v8}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseInt16([CII)I

    move-result v7

    aput v7, v6, v3
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 489
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 492
    :catch_1
    move-exception v1

    .line 493
    .restart local v1    # "exc":Ljava/lang/NumberFormatException;
    const/4 v6, -0x1

    const-string v7, "Illegal entry in ToUnicode CMap"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_4
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 661
    iget-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v0, v0

    return v0
.end method

.method getToken([C)I
    .locals 9
    .param p1, "token"    # [C

    .prologue
    const/4 v7, 0x1

    const/16 v8, 0x400

    .line 701
    const/4 v3, 0x0

    .line 704
    .local v3, "tokenIndex":I
    const/4 v2, 0x0

    .line 706
    .local v2, "comment":Z
    :cond_0
    :goto_0
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    if-lt v5, v6, :cond_1

    .line 707
    const/4 v5, 0x0

    .line 768
    :goto_1
    return v5

    .line 709
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 710
    .local v1, "c":I
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 711
    if-eqz v2, :cond_3

    .line 712
    const/16 v5, 0xd

    if-eq v1, v5, :cond_2

    const/16 v5, 0xa

    if-ne v1, v5, :cond_0

    .line 713
    :cond_2
    const/4 v2, 0x0

    .line 715
    goto :goto_0

    :cond_3
    const/16 v5, 0x25

    if-ne v1, v5, :cond_4

    .line 716
    const/4 v2, 0x1

    .line 717
    goto :goto_0

    :cond_4
    sget-object v5, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    aget v5, v5, v1

    if-eq v5, v7, :cond_0

    .line 724
    if-ge v3, v8, :cond_5

    .line 725
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .local v4, "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 727
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_5
    const/16 v5, 0x28

    if-ne v1, v5, :cond_b

    .line 728
    const/4 v0, 0x0

    .line 729
    .local v0, "backslash":Z
    :goto_2
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    if-lt v5, v6, :cond_7

    .end local v0    # "backslash":Z
    :cond_6
    :goto_3
    move v5, v3

    .line 768
    goto :goto_1

    .line 730
    .restart local v0    # "backslash":Z
    :cond_7
    iget-object v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 731
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 733
    if-ge v3, v8, :cond_8

    .line 734
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 736
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_8
    const/16 v5, 0x5c

    if-ne v1, v5, :cond_9

    .line 737
    const/4 v0, 0x1

    .line 738
    goto :goto_2

    :cond_9
    if-nez v0, :cond_a

    const/16 v5, 0x29

    if-eq v1, v5, :cond_6

    .line 741
    :cond_a
    const/4 v0, 0x0

    goto :goto_2

    .line 744
    .end local v0    # "backslash":Z
    :cond_b
    const/16 v5, 0x3c

    if-ne v1, v5, :cond_e

    .line 745
    :cond_c
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    if-ge v5, v6, :cond_6

    .line 746
    iget-object v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 747
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 748
    sget-object v5, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    aget v5, v5, v1

    if-eq v5, v7, :cond_d

    .line 750
    if-ge v3, v8, :cond_d

    .line 751
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 754
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_d
    const/16 v5, 0x3e

    if-ne v1, v5, :cond_c

    goto :goto_3

    .line 758
    :cond_e
    const/16 v5, 0x5b

    if-eq v1, v5, :cond_6

    const/16 v5, 0x5d

    if-eq v1, v5, :cond_6

    .line 759
    :cond_f
    :goto_4
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufMaxIndex:I

    if-ge v5, v6, :cond_6

    sget-object v5, Lcom/cerience/reader/pdf/CharCodeToUnicode;->specialChars:[I

    iget-object v6, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->buf:[B

    iget v7, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    aget-byte v6, v6, v7

    and-int/lit16 v1, v6, 0xff

    aget v5, v5, v1

    if-nez v5, :cond_6

    .line 760
    iget v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->bufIndex:I

    .line 762
    if-ge v3, v8, :cond_f

    .line 763
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    goto :goto_4
.end method

.method public mapToCharCode(I)I
    .locals 2
    .param p1, "c"    # I

    .prologue
    .line 774
    const/16 v1, 0xff

    if-ge p1, v1, :cond_0

    .line 781
    .end local p1    # "c":I
    :goto_0
    return p1

    .line 776
    .restart local p1    # "c":I
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 781
    const/4 p1, 0x0

    goto :goto_0

    .line 777
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_2

    move p1, v0

    .line 778
    goto :goto_0

    .line 776
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method mapToUnicode(I[I)I
    .locals 4
    .param p1, "c"    # I
    .param p2, "u"    # [I

    .prologue
    const/4 v2, 0x0

    .line 635
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    array-length v3, v3

    if-lt p1, v3, :cond_1

    .line 653
    :cond_0
    :goto_0
    return v2

    .line 638
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aget v3, v3, p1

    if-eqz v3, :cond_2

    .line 639
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aget v3, v3, p1

    aput v3, p2, v2

    .line 640
    const/4 v2, 0x1

    goto :goto_0

    .line 642
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    if-eqz v3, :cond_0

    .line 643
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 644
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;

    .line 645
    .local v0, "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    iget v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->c:I

    if-ne v3, p1, :cond_3

    .line 646
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_2
    iget v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    if-ge v2, v3, :cond_0

    array-length v3, p2

    if-ge v2, v3, :cond_0

    .line 647
    iget-object v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    aget v3, v3, v2

    aput v3, p2, v2

    .line 646
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 643
    .end local v2    # "j":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method match(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Z
    .locals 4
    .param p1, "tagA"    # Ljava/lang/String;
    .param p2, "refA"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 579
    iget-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->tag:Ljava/lang/String;

    if-eqz v2, :cond_1

    move v3, v0

    :goto_0
    if-eqz p1, :cond_2

    move v2, v0

    :goto_1
    and-int/2addr v2, v3

    if-eqz v2, :cond_3

    .line 580
    iget-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->tag:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 589
    :cond_0
    :goto_2
    return v0

    :cond_1
    move v3, v1

    .line 579
    goto :goto_0

    :cond_2
    move v2, v1

    goto :goto_1

    .line 584
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->ref:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_4

    if-eqz p2, :cond_4

    .line 585
    iget-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2, p2}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v2

    if-nez v2, :cond_0

    :cond_4
    move v0, v1

    .line 589
    goto :goto_2
.end method

.method mergeCMap([BI)V
    .locals 0
    .param p1, "buf"    # [B
    .param p2, "nBits"    # I

    .prologue
    .line 236
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseCMap1([BI)V

    .line 237
    return-void
.end method

.method setMapping(I[II)V
    .locals 6
    .param p1, "c"    # I
    .param p2, "u"    # [I
    .param p3, "len"    # I

    .prologue
    const/16 v5, 0x8

    const/4 v4, 0x0

    .line 599
    const/4 v3, 0x1

    if-ne p3, v3, :cond_1

    .line 600
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aget v4, p2, v4

    aput v4, v3, p1

    .line 626
    :cond_0
    :goto_0
    return-void

    .line 602
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->map:[I

    aput v4, v3, p1

    .line 603
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    if-eqz v3, :cond_2

    .line 604
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-lt v1, v3, :cond_5

    .line 615
    .end local v1    # "i":I
    :cond_2
    new-instance v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;-><init>()V

    .line 616
    .local v0, "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    iput p1, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->c:I

    .line 617
    iput p3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    .line 618
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, p3, :cond_3

    if-lt v1, v5, :cond_7

    .line 621
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    if-nez v3, :cond_4

    .line 622
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    iput-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    .line 624
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 605
    .end local v0    # "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode;->sMap:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;

    .line 606
    .restart local v0    # "ctus":Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
    iget v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->c:I

    if-ne v3, p1, :cond_6

    .line 607
    iput p3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->len:I

    .line 608
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_3
    if-ge v2, p3, :cond_0

    if-ge v2, v5, :cond_0

    .line 609
    iget-object v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    aget v4, p2, v2

    aput v4, v3, v2

    .line 608
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 604
    .end local v2    # "j":I
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 619
    :cond_7
    iget-object v3, v0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    aget v4, p2, v1

    aput v4, v3, v1

    .line 618
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method
