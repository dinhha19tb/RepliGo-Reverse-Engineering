.class Lcom/cerience/reader/pdf/GfxCIDFont;
.super Lcom/cerience/reader/pdf/GfxFont;
.source "GfxCIDFont.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;,
        Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;,
        Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcepV;,
        Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;,
        Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
    }
.end annotation


# instance fields
.field private cMap:Lcom/cerience/reader/pdf/CMap;

.field private cidToGID:[I

.field private cidToGIDLen:I

.field private widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 641
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxFont;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 41
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "idA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "nameA"    # Ljava/lang/String;
    .param p4, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 127
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxFont;-><init>(Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;)V

    .line 136
    const/16 v3, 0x8

    new-array v0, v3, [I

    move-object/from16 v35, v0

    .line 141
    .local v35, "uBuf":[I
    const/16 v3, 0x3b6

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ascent:I

    .line 142
    const/16 v3, -0x15e

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->descent:I

    .line 145
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->fontBBox:[F

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->fontBBox:[F

    const/4 v7, 0x1

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->fontBBox:[F

    const/16 v37, 0x2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->fontBBox:[F

    move-object/from16 v38, v0

    const/16 v39, 0x3

    const/16 v40, 0x0

    aput v40, v38, v39

    aput v40, v8, v37

    aput v40, v6, v7

    aput v40, v3, v5

    .line 146
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    .line 147
    new-instance v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;-><init>()V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    .line 148
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    .line 149
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    .line 152
    const-string v3, "/DescendantFonts"

    move-object/from16 v0, p4

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .local v25, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v3, :cond_0

    .line 153
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Missing DescendantFonts entry in Type 0 font"

    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 156
    :cond_0
    check-cast v25, Lcom/cerience/reader/pdf/PDFArray;

    .end local v25    # "obj1":Ljava/lang/Object;
    const/4 v3, 0x0

    move-object/from16 v0, v25

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v26

    .local v26, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v26

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v3, :cond_1

    .line 157
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Bad descendant font in Type 0 font"

    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_1
    move-object/from16 v17, v26

    .line 159
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    .line 162
    .local v17, "desFontDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/Subtype"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj1":Ljava/lang/Object;
    if-nez v25, :cond_2

    .line 163
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Missing Subtype entry in Type 0 descendant font"

    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 166
    :cond_2
    const-string v3, "/CIDFontType0"

    move-object/from16 v0, v25

    if-ne v0, v3, :cond_3

    .line 167
    const/16 v3, 0x8

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->type:I

    .line 178
    :goto_0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxCIDFont;->readFontDescriptor(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 181
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/GfxCIDFont;->findExtFontFile()V

    .line 186
    const-string v3, "/CIDSystemInfo"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v3, :cond_6

    .line 187
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Missing CIDSystemInfo dictionary in Type 0 descendant font"

    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 168
    :cond_3
    const-string v3, "/CIDFontType2"

    move-object/from16 v0, v25

    if-ne v0, v3, :cond_4

    .line 169
    const/16 v3, 0xb

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->type:I

    goto :goto_0

    .line 171
    :cond_4
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown Type 0 descendant font type \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 172
    move-object/from16 v0, v25

    instance-of v6, v0, Ljava/lang/String;

    if-eqz v6, :cond_5

    check-cast v25, Ljava/lang/String;

    .end local v25    # "obj1":Ljava/lang/Object;
    :goto_1
    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 174
    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 171
    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 173
    .restart local v25    # "obj1":Ljava/lang/Object;
    :cond_5
    const-string v25, "???"

    goto :goto_1

    :cond_6
    move-object/from16 v3, v25

    .line 190
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    const-string v5, "/Registry"

    invoke-virtual {v3, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v26

    .line 191
    check-cast v25, Lcom/cerience/reader/pdf/PDFDict;

    .end local v25    # "obj1":Ljava/lang/Object;
    const-string v3, "/Ordering"

    move-object/from16 v0, v25

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v27

    .line 192
    .local v27, "obj3":Ljava/lang/Object;
    move-object/from16 v0, v26

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_7

    move-object/from16 v0, v27

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-nez v3, :cond_8

    .line 193
    :cond_7
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Invalid CIDSystemInfo dictionary in Type 0 descendant font"

    invoke-direct {v3, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 196
    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v3, v26

    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "-"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v3, v27

    .line 197
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 196
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 197
    invoke-virtual {v3}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v16

    .line 200
    .local v16, "collection":Ljava/lang/String;
    const/16 v3, 0x10

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-virtual {v0, v1, v3, v5}, Lcom/cerience/reader/pdf/GfxCIDFont;->readToUnicodeCMap(Lcom/cerience/reader/pdf/PDFDict;ILcom/cerience/reader/pdf/CharCodeToUnicode;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    if-nez v3, :cond_9

    .line 204
    const-string v3, "Adobe-Identity"

    move-object/from16 v0, v16

    if-eq v0, v3, :cond_9

    const-string v3, "Adobe-UCS"

    move-object/from16 v0, v16

    if-eq v0, v3, :cond_9

    .line 207
    sget-object v3, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    const/4 v5, 0x0

    move-object/from16 v0, v16

    invoke-virtual {v3, v0, v5}, Lcom/cerience/reader/pdf/GlobalParams;->getCIDToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 214
    :cond_9
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->name:Ljava/lang/String;

    if-eqz v3, :cond_a

    .line 215
    sget-object v3, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/cerience/reader/pdf/GlobalParams;->getUnicodeToUnicode(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v36

    .local v36, "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    if-eqz v36, :cond_a

    .line 216
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    if-eqz v3, :cond_15

    .line 217
    const/4 v13, 0x0

    .local v13, "c":I
    :goto_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->getLength()I

    move-result v3

    if-lt v13, v3, :cond_13

    .line 232
    .end local v13    # "c":I
    .end local v36    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_a
    :goto_3
    const-string v3, "/Encoding"

    move-object/from16 v0, p4

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_16

    move-object/from16 v3, v25

    check-cast v3, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    move-object/from16 v3, v25

    .line 233
    check-cast v3, Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    .line 234
    .local v14, "cMapName":Ljava/lang/String;
    sget-object v3, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    move-object/from16 v0, v16

    invoke-virtual {v3, v0, v14}, Lcom/cerience/reader/pdf/GlobalParams;->getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    if-nez v3, :cond_b

    .line 236
    sget-object v3, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    const-string v5, "Identity-H"

    move-object/from16 v0, v16

    invoke-virtual {v3, v0, v5}, Lcom/cerience/reader/pdf/GlobalParams;->getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    .line 273
    .end local v14    # "cMapName":Ljava/lang/String;
    :cond_b
    :goto_4
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->type:I

    const/16 v5, 0xb

    if-ne v3, v5, :cond_d

    .line 274
    const-string v3, "/CIDToGIDMap"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .line 275
    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_1b

    move-object/from16 v32, v25

    .line 276
    check-cast v32, Lcom/cerience/reader/pdf/PDFStream;

    .line 277
    .local v32, "stream":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v32 .. v32}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 279
    const/4 v11, 0x0

    .line 280
    .local v11, "buf":[B
    const/16 v34, 0x0

    .line 282
    .local v34, "totalSizeRead":I
    const/16 v12, 0x400

    .line 283
    .local v12, "bufSize":I
    :try_start_0
    new-array v11, v12, [B

    .line 284
    move/from16 v31, v12

    .line 286
    .local v31, "sizeToRead":I
    :goto_5
    move-object/from16 v0, v32

    move/from16 v1, v34

    move/from16 v2, v31

    invoke-virtual {v0, v11, v1, v2}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v33

    .line 287
    .local v33, "temp":I
    if-lez v33, :cond_c

    add-int v34, v34, v33

    .line 288
    :cond_c
    move/from16 v0, v33

    move/from16 v1, v31

    if-ge v0, v1, :cond_19

    .line 301
    .end local v31    # "sizeToRead":I
    .end local v33    # "temp":I
    :goto_6
    div-int/lit8 v3, v34, 0x2

    new-array v3, v3, [I

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    .line 302
    const/16 v19, 0x0

    .local v19, "i":I
    :goto_7
    move/from16 v0, v19

    move/from16 v1, v34

    if-lt v0, v1, :cond_1a

    .line 305
    invoke-virtual/range {v32 .. v32}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 314
    .end local v11    # "buf":[B
    .end local v12    # "bufSize":I
    .end local v19    # "i":I
    .end local v32    # "stream":Lcom/cerience/reader/pdf/PDFStream;
    .end local v34    # "totalSizeRead":I
    :cond_d
    :goto_8
    const-string v3, "/DW"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_e

    .line 315
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    check-cast v25, Ljava/lang/Integer;

    .end local v25    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    .line 320
    :cond_e
    const-string v3, "/W"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_f

    move-object/from16 v9, v25

    .line 321
    check-cast v9, Lcom/cerience/reader/pdf/PDFArray;

    .line 322
    .local v9, "arr":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v18, 0x0

    .line 323
    .local v18, "excepsSize":I
    const/16 v19, 0x0

    .line 324
    .restart local v19    # "i":I
    :goto_9
    add-int/lit8 v3, v19, 0x1

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-lt v3, v5, :cond_1c

    .line 375
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    if-lez v3, :cond_f

    .line 376
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    new-instance v7, Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;-><init>(Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;)V

    invoke-static {v3, v5, v6, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 381
    .end local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    .end local v18    # "excepsSize":I
    .end local v19    # "i":I
    :cond_f
    const-string v3, "/DW2"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_11

    move-object/from16 v3, v25

    .line 382
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_11

    move-object/from16 v9, v25

    .line 383
    check-cast v9, Lcom/cerience/reader/pdf/PDFArray;

    .line 384
    .restart local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v3, 0x0

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_10

    .line 385
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    check-cast v26, Ljava/lang/Number;

    .end local v26    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v26 .. v26}, Ljava/lang/Number;->intValue()I

    move-result v5

    iput v5, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defVY:I

    .line 388
    :cond_10
    const/4 v3, 0x1

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v26

    .restart local v26    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_11

    .line 389
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    move-object/from16 v3, v26

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iput v3, v5, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defHeight:I

    .line 395
    .end local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    :cond_11
    const-string v3, "/W2"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_12

    move-object/from16 v9, v25

    .line 396
    check-cast v9, Lcom/cerience/reader/pdf/PDFArray;

    .line 397
    .restart local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v18, 0x0

    .line 398
    .restart local v18    # "excepsSize":I
    const/16 v19, 0x0

    .line 399
    .restart local v19    # "i":I
    :goto_a
    add-int/lit8 v3, v19, 0x1

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-lt v3, v5, :cond_26

    .line 464
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    new-instance v7, Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcepV;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcepV;-><init>(Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcepV;)V

    invoke-static {v3, v5, v6, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 466
    .end local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    .end local v18    # "excepsSize":I
    .end local v19    # "i":I
    :cond_12
    return-void

    .line 218
    .end local v25    # "obj1":Ljava/lang/Object;
    .restart local v13    # "c":I
    .restart local v36    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_13
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-object/from16 v0, v35

    invoke-virtual {v3, v13, v0}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v21

    .line 219
    .local v21, "n":I
    const/4 v3, 0x1

    move/from16 v0, v21

    if-lt v0, v3, :cond_14

    .line 220
    const/4 v3, 0x0

    aget v3, v35, v3

    move-object/from16 v0, v36

    move-object/from16 v1, v35

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v21

    .line 221
    const/4 v3, 0x1

    move/from16 v0, v21

    if-lt v0, v3, :cond_14

    .line 222
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-object/from16 v0, v35

    move/from16 v1, v21

    invoke-virtual {v3, v13, v0, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->setMapping(I[II)V

    .line 217
    :cond_14
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_2

    .line 227
    .end local v13    # "c":I
    .end local v21    # "n":I
    :cond_15
    move-object/from16 v0, v36

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    goto/16 :goto_3

    .line 238
    .end local v36    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .restart local v25    # "obj1":Ljava/lang/Object;
    :cond_16
    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_b

    move-object/from16 v32, v25

    .line 239
    check-cast v32, Lcom/cerience/reader/pdf/PDFStream;

    .line 240
    .restart local v32    # "stream":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v32 .. v32}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 243
    const/4 v11, 0x0

    .line 244
    .restart local v11    # "buf":[B
    const/16 v34, 0x0

    .line 246
    .restart local v34    # "totalSizeRead":I
    const/16 v12, 0x800

    .line 247
    .restart local v12    # "bufSize":I
    :try_start_1
    new-array v11, v12, [B

    .line 248
    move/from16 v31, v12

    .line 250
    .restart local v31    # "sizeToRead":I
    :goto_b
    move-object/from16 v0, v32

    move/from16 v1, v34

    move/from16 v2, v31

    invoke-virtual {v0, v11, v1, v2}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v33

    .line 251
    .restart local v33    # "temp":I
    if-lez v33, :cond_17

    add-int v34, v34, v33

    .line 252
    :cond_17
    move/from16 v0, v33

    move/from16 v1, v31

    if-ge v0, v1, :cond_18

    .line 265
    .end local v31    # "sizeToRead":I
    .end local v33    # "temp":I
    :goto_c
    move/from16 v0, v34

    new-array v15, v0, [B

    .line 266
    .local v15, "cmapBuf":[B
    const/4 v3, 0x0

    const/4 v5, 0x0

    move/from16 v0, v34

    invoke-static {v11, v3, v15, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 267
    invoke-virtual/range {v32 .. v32}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 269
    move-object/from16 v0, v16

    invoke-static {v0, v15}, Lcom/cerience/reader/pdf/CMap;->parse(Ljava/lang/String;[B)Lcom/cerience/reader/pdf/CMap;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    goto/16 :goto_4

    .line 256
    .end local v15    # "cmapBuf":[B
    .restart local v31    # "sizeToRead":I
    .restart local v33    # "temp":I
    :cond_18
    move/from16 v31, v12

    .line 257
    add-int v12, v12, v31

    .line 258
    :try_start_2
    new-array v0, v12, [B

    move-object/from16 v22, v0

    .line 259
    .local v22, "newBuf":[B
    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v22

    move/from16 v1, v34

    invoke-static {v11, v3, v0, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 260
    move-object/from16 v11, v22

    .line 249
    goto :goto_b

    .line 292
    .end local v22    # "newBuf":[B
    :cond_19
    move/from16 v31, v12

    .line 293
    add-int v12, v12, v31

    .line 294
    :try_start_3
    new-array v0, v12, [B

    move-object/from16 v22, v0

    .line 295
    .restart local v22    # "newBuf":[B
    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v22

    move/from16 v1, v34

    invoke-static {v11, v3, v0, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 296
    move-object/from16 v11, v22

    .line 285
    goto/16 :goto_5

    .line 303
    .end local v22    # "newBuf":[B
    .end local v31    # "sizeToRead":I
    .end local v33    # "temp":I
    .restart local v19    # "i":I
    :cond_1a
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    add-int/lit8 v6, v5, 0x1

    move-object/from16 v0, p0

    iput v6, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    aget-byte v6, v11, v19

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v19, 0x1

    aget-byte v7, v11, v7

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    aput v6, v3, v5

    .line 302
    add-int/lit8 v19, v19, 0x2

    goto/16 :goto_7

    .line 306
    .end local v11    # "buf":[B
    .end local v12    # "bufSize":I
    .end local v19    # "i":I
    .end local v32    # "stream":Lcom/cerience/reader/pdf/PDFStream;
    .end local v34    # "totalSizeRead":I
    :cond_1b
    const-string v3, "/Identity"

    move-object/from16 v0, v25

    if-eq v0, v3, :cond_d

    if-eqz v25, :cond_d

    .line 307
    const/4 v3, -0x1

    const-string v5, "Invalid CIDToGIDMap entry in CID font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_8

    .line 325
    .restart local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v18    # "excepsSize":I
    .restart local v19    # "i":I
    :cond_1c
    move/from16 v0, v19

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v26

    .line 326
    add-int/lit8 v3, v19, 0x1

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v27

    .line 327
    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_20

    move-object/from16 v0, v27

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_20

    .line 328
    add-int/lit8 v3, v19, 0x2

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-ge v3, v5, :cond_20

    .line 329
    add-int/lit8 v3, v19, 0x2

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v28

    .local v28, "obj4":Ljava/lang/Object;
    move-object/from16 v0, v28

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_1f

    .line 330
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    move/from16 v0, v18

    if-ne v3, v0, :cond_1e

    .line 331
    add-int/lit8 v18, v18, 0x10

    .line 332
    move/from16 v0, v18

    new-array v0, v0, [Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    move-object/from16 v23, v0

    .line 333
    .local v23, "newExceps":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    if-lez v3, :cond_1d

    .line 334
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    const/4 v5, 0x0

    .line 335
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 334
    move-object/from16 v0, v23

    invoke-static {v3, v5, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 337
    :cond_1d
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    move-object/from16 v0, v23

    iput-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    .line 339
    .end local v23    # "newExceps":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    :cond_1e
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v5, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v6, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    add-int/lit8 v7, v6, 0x1

    iput v7, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 340
    new-instance v7, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    move-object/from16 v3, v26

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v3, v27

    .line 341
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 342
    check-cast v28, Ljava/lang/Number;

    .end local v28    # "obj4":Ljava/lang/Object;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->intValue()I

    move-result v37

    .line 340
    move/from16 v0, v37

    invoke-direct {v7, v8, v3, v0}, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;-><init>(III)V

    .line 339
    aput-object v7, v5, v6

    .line 347
    :goto_d
    add-int/lit8 v19, v19, 0x3

    .line 348
    goto/16 :goto_9

    .line 345
    .restart local v28    # "obj4":Ljava/lang/Object;
    :cond_1f
    const/4 v3, -0x1

    const-string v5, "Bad widths array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_d

    .line 348
    .end local v28    # "obj4":Ljava/lang/Object;
    :cond_20
    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_25

    move-object/from16 v0, v27

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_25

    move-object/from16 v10, v27

    .line 349
    check-cast v10, Lcom/cerience/reader/pdf/PDFArray;

    .line 350
    .local v10, "arr2":Lcom/cerience/reader/pdf/PDFArray;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    add-int/2addr v3, v5

    move/from16 v0, v18

    if-le v3, v0, :cond_22

    .line 351
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    add-int/2addr v3, v5

    add-int/lit8 v3, v3, 0xf

    and-int/lit8 v18, v3, -0x10

    .line 352
    move/from16 v0, v18

    new-array v0, v0, [Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    move-object/from16 v23, v0

    .line 353
    .restart local v23    # "newExceps":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    if-lez v3, :cond_21

    .line 354
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    move-object/from16 v0, v23

    invoke-static {v3, v5, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 356
    :cond_21
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    move-object/from16 v0, v23

    iput-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    .end local v23    # "newExceps":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    :cond_22
    move-object/from16 v3, v26

    .line 358
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 359
    .local v4, "j":I
    const/16 v20, 0x0

    .local v20, "k":I
    :goto_e
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    move/from16 v0, v20

    if-lt v0, v3, :cond_23

    .line 369
    add-int/lit8 v19, v19, 0x2

    .line 370
    goto/16 :goto_9

    .line 360
    :cond_23
    move/from16 v0, v20

    invoke-virtual {v10, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v28

    .restart local v28    # "obj4":Ljava/lang/Object;
    move-object/from16 v0, v28

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_24

    .line 361
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v6, v5, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    add-int/lit8 v7, v6, 0x1

    iput v7, v5, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 362
    new-instance v5, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    check-cast v28, Ljava/lang/Number;

    .end local v28    # "obj4":Ljava/lang/Object;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-direct {v5, v4, v4, v7}, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;-><init>(III)V

    .line 361
    aput-object v5, v3, v6

    .line 364
    add-int/lit8 v4, v4, 0x1

    .line 359
    :goto_f
    add-int/lit8 v20, v20, 0x1

    goto :goto_e

    .line 366
    .restart local v28    # "obj4":Ljava/lang/Object;
    :cond_24
    const/4 v3, -0x1

    const-string v5, "Bad widths array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_f

    .line 371
    .end local v4    # "j":I
    .end local v10    # "arr2":Lcom/cerience/reader/pdf/PDFArray;
    .end local v20    # "k":I
    .end local v28    # "obj4":Ljava/lang/Object;
    :cond_25
    const/4 v3, -0x1

    const-string v5, "Bad widths array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 372
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_9

    .line 400
    :cond_26
    move/from16 v0, v19

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v26

    .line 401
    add-int/lit8 v3, v19, 0x1

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v27

    .line 402
    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2a

    move-object/from16 v0, v27

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2a

    .line 403
    add-int/lit8 v3, v19, 0x4

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-ge v3, v5, :cond_2a

    .line 404
    add-int/lit8 v3, v19, 0x2

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v28

    .restart local v28    # "obj4":Ljava/lang/Object;
    move-object/from16 v0, v28

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_29

    .line 405
    add-int/lit8 v3, v19, 0x3

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v29

    .local v29, "obj5":Ljava/lang/Object;
    move-object/from16 v0, v29

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_29

    .line 406
    add-int/lit8 v3, v19, 0x4

    invoke-virtual {v9, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v30

    .local v30, "obj6":Ljava/lang/Object;
    move-object/from16 v0, v30

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_29

    .line 407
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    move/from16 v0, v18

    if-ne v3, v0, :cond_28

    .line 408
    add-int/lit8 v18, v18, 0x10

    .line 409
    move/from16 v0, v18

    new-array v0, v0, [Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    move-object/from16 v24, v0

    .line 410
    .local v24, "newExcepsV":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    if-lez v3, :cond_27

    .line 411
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    const/4 v5, 0x0

    .line 412
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 411
    move-object/from16 v0, v24

    invoke-static {v3, v5, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 414
    :cond_27
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    move-object/from16 v0, v24

    iput-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    .line 416
    .end local v24    # "newExcepsV":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
    :cond_28
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    move-object/from16 v37, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    move/from16 v38, v0

    add-int/lit8 v5, v38, 0x1

    iput v5, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 417
    new-instance v3, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    move-object/from16 v5, v26

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v5, v27

    .line 418
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 419
    check-cast v28, Ljava/lang/Number;

    .end local v28    # "obj4":Ljava/lang/Object;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 420
    check-cast v29, Ljava/lang/Number;

    .end local v29    # "obj5":Ljava/lang/Object;
    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 421
    check-cast v30, Ljava/lang/Number;

    .end local v30    # "obj6":Ljava/lang/Object;
    invoke-virtual/range {v30 .. v30}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 417
    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;-><init>(IIIII)V

    .line 416
    aput-object v3, v37, v38

    .line 428
    :goto_10
    add-int/lit8 v19, v19, 0x5

    .line 429
    goto/16 :goto_a

    .line 426
    .restart local v28    # "obj4":Ljava/lang/Object;
    :cond_29
    const/4 v3, -0x1

    const-string v5, "Bad widths (W2) array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_10

    .line 429
    .end local v28    # "obj4":Ljava/lang/Object;
    :cond_2a
    move-object/from16 v0, v26

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2f

    move-object/from16 v0, v27

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_2f

    move-object/from16 v10, v27

    .line 430
    check-cast v10, Lcom/cerience/reader/pdf/PDFArray;

    .line 431
    .restart local v10    # "arr2":Lcom/cerience/reader/pdf/PDFArray;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    div-int/lit8 v5, v5, 0x3

    add-int/2addr v3, v5

    move/from16 v0, v18

    if-le v3, v0, :cond_2c

    .line 432
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    div-int/lit8 v5, v5, 0x3

    add-int/2addr v3, v5

    add-int/lit8 v3, v3, 0xf

    and-int/lit8 v18, v3, -0x10

    .line 433
    move/from16 v0, v18

    new-array v0, v0, [Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    move-object/from16 v24, v0

    .line 434
    .restart local v24    # "newExcepsV":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    if-lez v3, :cond_2b

    .line 435
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    const/4 v5, 0x0

    .line 436
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 435
    move-object/from16 v0, v24

    invoke-static {v3, v5, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 438
    :cond_2b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    move-object/from16 v0, v24

    iput-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    .end local v24    # "newExcepsV":[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
    :cond_2c
    move-object/from16 v3, v26

    .line 440
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 441
    .restart local v4    # "j":I
    const/16 v20, 0x0

    .restart local v20    # "k":I
    :goto_11
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    move/from16 v0, v20

    if-lt v0, v3, :cond_2d

    .line 458
    add-int/lit8 v19, v19, 0x2

    .line 459
    goto/16 :goto_a

    .line 442
    :cond_2d
    move/from16 v0, v20

    invoke-virtual {v10, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v28

    .restart local v28    # "obj4":Ljava/lang/Object;
    move-object/from16 v0, v28

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_2e

    .line 443
    add-int/lit8 v3, v20, 0x1

    invoke-virtual {v10, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v29

    .restart local v29    # "obj5":Ljava/lang/Object;
    move-object/from16 v0, v29

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_2e

    .line 444
    add-int/lit8 v3, v20, 0x2

    invoke-virtual {v10, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v30

    .restart local v30    # "obj6":Ljava/lang/Object;
    move-object/from16 v0, v30

    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_2e

    .line 445
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    move-object/from16 v37, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v0, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    move/from16 v38, v0

    add-int/lit8 v5, v38, 0x1

    iput v5, v3, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 446
    new-instance v3, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    .line 447
    check-cast v28, Ljava/lang/Number;

    .end local v28    # "obj4":Ljava/lang/Object;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 448
    check-cast v29, Ljava/lang/Number;

    .end local v29    # "obj5":Ljava/lang/Object;
    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 449
    check-cast v30, Ljava/lang/Number;

    .end local v30    # "obj6":Ljava/lang/Object;
    invoke-virtual/range {v30 .. v30}, Ljava/lang/Number;->intValue()I

    move-result v8

    move v5, v4

    .line 446
    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;-><init>(IIIII)V

    .line 445
    aput-object v3, v37, v38

    .line 453
    add-int/lit8 v4, v4, 0x1

    .line 441
    :goto_12
    add-int/lit8 v20, v20, 0x3

    goto :goto_11

    .line 455
    .restart local v28    # "obj4":Ljava/lang/Object;
    :cond_2e
    const/4 v3, -0x1

    const-string v5, "Bad widths (W2) array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_12

    .line 460
    .end local v4    # "j":I
    .end local v10    # "arr2":Lcom/cerience/reader/pdf/PDFArray;
    .end local v20    # "k":I
    .end local v28    # "obj4":Ljava/lang/Object;
    :cond_2f
    const/4 v3, -0x1

    const-string v5, "Bad widths (W2) array in Type 0 font"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 461
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_a

    .line 298
    .end local v9    # "arr":Lcom/cerience/reader/pdf/PDFArray;
    .end local v18    # "excepsSize":I
    .end local v19    # "i":I
    .restart local v11    # "buf":[B
    .restart local v12    # "bufSize":I
    .restart local v32    # "stream":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v34    # "totalSizeRead":I
    :catch_0
    move-exception v3

    goto/16 :goto_6

    .line 262
    :catch_1
    move-exception v3

    goto/16 :goto_c
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 647
    new-instance v0, Lcom/cerience/reader/pdf/GfxCIDFont;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxCIDFont;-><init>()V

    .line 648
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxCIDFont;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/GfxFont;->clone(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 650
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    .line 651
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 652
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    .line 653
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    .line 654
    iget v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    .line 656
    return-object v0
.end method

.method getCIDToGID()[I
    .locals 1

    .prologue
    .line 627
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGID:[I

    return-object v0
.end method

.method getCIDToGIDLen()I
    .locals 1

    .prologue
    .line 635
    iget v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cidToGIDLen:I

    return v0
.end method

.method getCollection()Ljava/lang/String;
    .locals 1

    .prologue
    .line 619
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CMap;->getCollection()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getGlyphWidths([CIII[F)V
    .locals 9
    .param p1, "glyphs"    # [C
    .param p2, "start"    # I
    .param p3, "len"    # I
    .param p4, "fontHeight"    # I
    .param p5, "glyphWidths"    # [F

    .prologue
    .line 571
    move v2, p2

    .local v2, "i":I
    :goto_0
    add-int v7, p2, p3

    if-lt v2, v7, :cond_0

    .line 606
    return-void

    .line 572
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    if-nez v7, :cond_2

    .line 574
    aget-char v7, p1, v2

    add-int/lit8 v6, v7, -0x1f

    .line 575
    .local v6, "widthIndex":I
    const/4 v4, 0x0

    .line 582
    .local v4, "mode":I
    :goto_1
    if-nez v4, :cond_5

    .line 583
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v5, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    .line 584
    .local v5, "w":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    if-lez v7, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    const/4 v8, 0x0

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    if-lt v6, v7, :cond_1

    .line 585
    const/4 v0, 0x0

    .line 586
    .local v0, "a":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v1, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 588
    .local v1, "b":I
    :goto_2
    sub-int v7, v1, v0

    const/4 v8, 0x1

    if-gt v7, v8, :cond_3

    .line 596
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v7, v7, v0

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->last:I

    if-gt v6, v7, :cond_1

    .line 597
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v7, v7, v0

    iget v5, v7, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->width:I

    .line 604
    .end local v0    # "a":I
    .end local v1    # "b":I
    :cond_1
    :goto_3
    int-to-float v7, v5

    int-to-float v8, p4

    mul-float/2addr v7, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v7, v8

    aput v7, p5, v2

    .line 571
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 577
    .end local v4    # "mode":I
    .end local v5    # "w":I
    .end local v6    # "widthIndex":I
    :cond_2
    aget-char v6, p1, v2

    .line 578
    .restart local v6    # "widthIndex":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/CMap;->getWMode()I

    move-result v4

    .restart local v4    # "mode":I
    goto :goto_1

    .line 589
    .restart local v0    # "a":I
    .restart local v1    # "b":I
    .restart local v5    # "w":I
    :cond_3
    add-int v7, v0, v1

    div-int/lit8 v3, v7, 0x2

    .line 590
    .local v3, "m":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v7, v7, v3

    iget v7, v7, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    if-gt v7, v6, :cond_4

    .line 591
    move v0, v3

    .line 592
    goto :goto_2

    .line 593
    :cond_4
    move v1, v3

    goto :goto_2

    .line 602
    .end local v0    # "a":I
    .end local v1    # "b":I
    .end local v3    # "m":I
    .end local v5    # "w":I
    :cond_5
    const/16 v5, 0x3e8

    .restart local v5    # "w":I
    goto :goto_3
.end method

.method getNextChar(Lcom/cerience/reader/pdf/GfxFontChar;Ljava/lang/String;II)V
    .locals 15
    .param p1, "ch"    # Lcom/cerience/reader/pdf/GfxFontChar;
    .param p2, "s"    # Ljava/lang/String;
    .param p3, "start"    # I
    .param p4, "len"    # I

    .prologue
    .line 479
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    if-nez v12, :cond_2

    .line 481
    const/4 v12, 0x2

    move/from16 v0, p4

    if-lt v0, v12, :cond_1

    .line 482
    const/4 v12, 0x2

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    .line 483
    invoke-virtual/range {p2 .. p3}, Ljava/lang/String;->charAt(I)C

    move-result v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    add-int/lit8 v13, p3, 0x1

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v12, v13

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    .line 488
    :goto_0
    move-object/from16 v0, p1

    iget-object v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    const/4 v13, 0x0

    move-object/from16 v0, p1

    iget v14, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    aput v14, v12, v13

    .line 489
    const/4 v12, 0x1

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    .line 490
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    .line 491
    const/4 v12, 0x0

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->originY:I

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->originX:I

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    .line 492
    const/4 v7, 0x0

    .line 493
    .local v7, "mode":I
    move-object/from16 v0, p1

    iget v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    add-int/lit8 v11, v12, -0x1f

    .line 509
    .local v11, "widthIndex":I
    :goto_1
    if-nez v7, :cond_6

    .line 510
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v10, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    .line 511
    .local v10, "w":I
    const/4 v9, 0x0

    .local v9, "vy":I
    move v8, v9

    .local v8, "vx":I
    move v5, v9

    .line 512
    .local v5, "h":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    if-lez v12, :cond_0

    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    const/4 v13, 0x0

    aget-object v12, v12, v13

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    if-lt v11, v12, :cond_0

    .line 513
    const/4 v2, 0x0

    .line 514
    .local v2, "a":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 516
    .local v3, "b":I
    :goto_2
    sub-int v12, v3, v2

    const/4 v13, 0x1

    if-gt v12, v13, :cond_4

    .line 524
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v12, v12, v2

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->last:I

    if-gt v11, v12, :cond_0

    .line 525
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v12, v12, v2

    iget v10, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->width:I

    .line 555
    .end local v2    # "a":I
    .end local v3    # "b":I
    :cond_0
    :goto_3
    move-object/from16 v0, p1

    iput v10, v0, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    .line 556
    move-object/from16 v0, p1

    iput v5, v0, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    .line 557
    move-object/from16 v0, p1

    iput v8, v0, Lcom/cerience/reader/pdf/GfxFontChar;->originX:I

    .line 558
    move-object/from16 v0, p1

    iput v9, v0, Lcom/cerience/reader/pdf/GfxFontChar;->originY:I

    .line 560
    return-void

    .line 485
    .end local v5    # "h":I
    .end local v7    # "mode":I
    .end local v8    # "vx":I
    .end local v9    # "vy":I
    .end local v10    # "w":I
    .end local v11    # "widthIndex":I
    :cond_1
    move/from16 v0, p4

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    .line 486
    const/4 v12, 0x0

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    goto :goto_0

    .line 496
    :cond_2
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    move-object/from16 v0, p2

    move/from16 v1, p3

    invoke-virtual {v12, v0, v1}, Lcom/cerience/reader/pdf/CMap;->getCID(Ljava/lang/String;I)Lcom/cerience/reader/pdf/CMap$CIDMapping;

    move-result-object v4

    .line 497
    .local v4, "cm":Lcom/cerience/reader/pdf/CMap$CIDMapping;
    iget v12, v4, Lcom/cerience/reader/pdf/CMap$CIDMapping;->cid:I

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    .line 498
    iget v12, v4, Lcom/cerience/reader/pdf/CMap$CIDMapping;->codeLength:I

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    .line 499
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    if-eqz v12, :cond_3

    .line 500
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iget v13, v4, Lcom/cerience/reader/pdf/CMap$CIDMapping;->cid:I

    move-object/from16 v0, p1

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v12

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    .line 504
    :goto_4
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    invoke-virtual {v12}, Lcom/cerience/reader/pdf/CMap;->getWMode()I

    move-result v7

    .line 505
    .restart local v7    # "mode":I
    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    .restart local v11    # "widthIndex":I
    goto/16 :goto_1

    .line 502
    .end local v7    # "mode":I
    .end local v11    # "widthIndex":I
    :cond_3
    const/4 v12, 0x0

    move-object/from16 v0, p1

    iput v12, v0, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    goto :goto_4

    .line 517
    .end local v4    # "cm":Lcom/cerience/reader/pdf/CMap$CIDMapping;
    .restart local v2    # "a":I
    .restart local v3    # "b":I
    .restart local v5    # "h":I
    .restart local v7    # "mode":I
    .restart local v8    # "vx":I
    .restart local v9    # "vy":I
    .restart local v10    # "w":I
    .restart local v11    # "widthIndex":I
    :cond_4
    add-int v12, v2, v3

    div-int/lit8 v6, v12, 0x2

    .line 518
    .local v6, "m":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    aget-object v12, v12, v6

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    if-gt v12, v11, :cond_5

    .line 519
    move v2, v6

    .line 520
    goto :goto_2

    .line 521
    :cond_5
    move v3, v6

    goto/16 :goto_2

    .line 531
    .end local v2    # "a":I
    .end local v3    # "b":I
    .end local v5    # "h":I
    .end local v6    # "m":I
    .end local v8    # "vx":I
    .end local v9    # "vy":I
    .end local v10    # "w":I
    :cond_6
    const/4 v10, 0x0

    .line 532
    .restart local v10    # "w":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v5, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defHeight:I

    .line 533
    .restart local v5    # "h":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    div-int/lit8 v8, v12, 0x2

    .line 534
    .restart local v8    # "vx":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v9, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defVY:I

    .line 535
    .restart local v9    # "vy":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    if-lez v12, :cond_0

    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    const/4 v13, 0x0

    aget-object v12, v12, v13

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->first:I

    if-lt v11, v12, :cond_0

    .line 536
    const/4 v2, 0x0

    .line 537
    .restart local v2    # "a":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget v3, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 539
    .restart local v3    # "b":I
    :goto_5
    sub-int v12, v3, v2

    const/4 v13, 0x1

    if-gt v12, v13, :cond_7

    .line 547
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    aget-object v12, v12, v2

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->last:I

    if-gt v11, v12, :cond_0

    .line 548
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    aget-object v12, v12, v2

    iget v5, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->height:I

    .line 549
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    aget-object v12, v12, v2

    iget v8, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->vx:I

    .line 550
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    aget-object v12, v12, v2

    iget v9, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->vy:I

    goto/16 :goto_3

    .line 540
    :cond_7
    add-int v12, v2, v3

    div-int/lit8 v6, v12, 0x2

    .line 541
    .restart local v6    # "m":I
    iget-object v12, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->widths:Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;

    iget-object v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    aget-object v12, v12, v6

    iget v12, v12, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->last:I

    if-gt v12, v11, :cond_8

    .line 542
    move v2, v6

    .line 543
    goto :goto_5

    .line 544
    :cond_8
    move v3, v6

    goto :goto_5
.end method

.method public getWMode()I
    .locals 1

    .prologue
    .line 612
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont;->cMap:Lcom/cerience/reader/pdf/CMap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CMap;->getWMode()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCIDFont()Z
    .locals 1

    .prologue
    .line 469
    const/4 v0, 0x1

    return v0
.end method
