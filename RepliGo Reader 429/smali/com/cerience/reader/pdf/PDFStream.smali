.class public abstract Lcom/cerience/reader/pdf/PDFStream;
.super Ljava/lang/Object;
.source "PDFStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/PDFStream$ImageParams;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private makeFilter(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFStream;Ljava/lang/Object;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 22
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p3, "params"    # Ljava/lang/Object;

    .prologue
    .line 268
    const-string v3, "/ASCIIHexDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_0

    const-string v3, "/AHx"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_1

    .line 269
    :cond_0
    new-instance v2, Lcom/cerience/reader/pdf/ASCIIHexStream;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/ASCIIHexStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .local v2, "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 382
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :goto_0
    return-object p2

    .line 270
    :cond_1
    const-string v3, "/ASCII85Decode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_2

    const-string v3, "/A85"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_3

    .line 271
    :cond_2
    new-instance v2, Lcom/cerience/reader/pdf/ASCII85Stream;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/ASCII85Stream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 272
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto :goto_0

    :cond_3
    const-string v3, "/LZWDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_4

    const-string v3, "/LZW"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_a

    .line 273
    :cond_4
    const/4 v4, 0x1

    .line 274
    .local v4, "pred":I
    const/4 v5, 0x1

    .line 275
    .local v5, "columns":I
    const/4 v6, 0x1

    .line 276
    .local v6, "colors":I
    const/16 v7, 0x8

    .line 277
    .local v7, "bits":I
    const/4 v8, 0x1

    .line 278
    .local v8, "early":I
    move-object/from16 v0, p3

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_9

    move-object/from16 v21, p3

    .line 279
    check-cast v21, Lcom/cerience/reader/pdf/PDFDict;

    .line 280
    .local v21, "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/Predictor"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .local v20, "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_5

    .line 281
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 283
    :cond_5
    const-string v3, "/Columns"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_6

    .line 284
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 286
    :cond_6
    const-string v3, "/Colors"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_7

    .line 287
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 289
    :cond_7
    const-string v3, "/BitsPerComponent"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_8

    .line 290
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 292
    :cond_8
    const-string v3, "/EarlyChange"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_9

    .line 293
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 296
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_9
    new-instance v2, Lcom/cerience/reader/pdf/LZWStream;

    move-object/from16 v3, p2

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/LZWStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;IIIII)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 297
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .end local v4    # "pred":I
    .end local v5    # "columns":I
    .end local v6    # "colors":I
    .end local v7    # "bits":I
    .end local v8    # "early":I
    :cond_a
    const-string v3, "/RunLengthDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_b

    const-string v3, "/RL"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_c

    .line 298
    :cond_b
    new-instance v2, Lcom/cerience/reader/pdf/RunLengthStream;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/RunLengthStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 299
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    :cond_c
    const-string v3, "/CCITTFaxDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_d

    const-string v3, "/CCF"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_15

    .line 300
    :cond_d
    const/4 v11, 0x0

    .line 301
    .local v11, "encoding":I
    const/4 v12, 0x0

    .line 302
    .local v12, "endOfLine":Z
    const/4 v13, 0x0

    .line 303
    .local v13, "byteAlign":Z
    const/16 v5, 0x6c0

    .line 304
    .restart local v5    # "columns":I
    const/4 v15, 0x0

    .line 305
    .local v15, "rows":I
    const/16 v16, 0x1

    .line 306
    .local v16, "endOfBlock":Z
    const/16 v17, 0x0

    .line 307
    .local v17, "black":Z
    move-object/from16 v0, p3

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_14

    move-object/from16 v21, p3

    .line 308
    check-cast v21, Lcom/cerience/reader/pdf/PDFDict;

    .line 309
    .restart local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/K"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_e

    .line 310
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 312
    :cond_e
    const-string v3, "/EndOfLine"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_f

    .line 313
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 315
    :cond_f
    const-string v3, "/EncodedByteAlign"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_10

    .line 316
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    .line 318
    :cond_10
    const-string v3, "/Columns"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_11

    .line 319
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 321
    :cond_11
    const-string v3, "/Rows"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_12

    .line 322
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 324
    :cond_12
    const-string v3, "/EndOfBlock"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_13

    .line 325
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 327
    :cond_13
    const-string v3, "/BlackIs1"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_14

    .line 328
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    .line 331
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_14
    new-instance v2, Lcom/cerience/reader/pdf/CCITTFaxStream;

    move-object v9, v2

    move-object/from16 v10, p2

    move v14, v5

    invoke-direct/range {v9 .. v17}, Lcom/cerience/reader/pdf/CCITTFaxStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;IZZIIZZ)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 333
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .end local v5    # "columns":I
    .end local v11    # "encoding":I
    .end local v12    # "endOfLine":Z
    .end local v13    # "byteAlign":Z
    .end local v15    # "rows":I
    .end local v16    # "endOfBlock":Z
    .end local v17    # "black":Z
    :cond_15
    const-string v3, "/DCTDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_16

    const-string v3, "/DCT"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_18

    .line 334
    :cond_16
    const/16 v18, -0x1

    .line 335
    .local v18, "colorXform":I
    move-object/from16 v0, p3

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_17

    move-object/from16 v21, p3

    .line 336
    check-cast v21, Lcom/cerience/reader/pdf/PDFDict;

    .line 337
    .restart local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/ColorTransform"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_17

    .line 338
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v18

    .line 341
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_17
    new-instance v2, Lcom/cerience/reader/pdf/DCTStream;

    move-object/from16 v0, p2

    move/from16 v1, v18

    invoke-direct {v2, v0, v1}, Lcom/cerience/reader/pdf/DCTStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;I)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 342
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .end local v18    # "colorXform":I
    :cond_18
    const-string v3, "/FlateDecode"

    move-object/from16 v0, p1

    if-eq v0, v3, :cond_19

    const-string v3, "/Fl"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_20

    .line 343
    :cond_19
    const/4 v4, 0x1

    .line 344
    .restart local v4    # "pred":I
    const/4 v5, 0x1

    .line 345
    .restart local v5    # "columns":I
    const/4 v6, 0x1

    .line 346
    .restart local v6    # "colors":I
    const/16 v7, 0x8

    .line 347
    .restart local v7    # "bits":I
    move-object/from16 v0, p3

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_1d

    move-object/from16 v21, p3

    .line 348
    check-cast v21, Lcom/cerience/reader/pdf/PDFDict;

    .line 349
    .restart local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/Predictor"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1a

    .line 350
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 352
    :cond_1a
    const-string v3, "/Columns"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1b

    .line 353
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 355
    :cond_1b
    const-string v3, "/Colors"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1c

    .line 356
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 358
    :cond_1c
    const-string v3, "/BitsPerComponent"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1e

    .line 359
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 364
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1d
    :goto_1
    const/4 v3, 0x1

    if-eq v4, v3, :cond_1f

    const/4 v3, 0x2

    if-eq v4, v3, :cond_1f

    const/4 v3, 0x4

    if-eq v6, v3, :cond_1f

    .line 365
    new-instance v2, Lcom/cerience/reader/pdf/FlateStream;

    move-object/from16 v3, p2

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/FlateStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 366
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .line 360
    .restart local v20    # "obj":Ljava/lang/Object;
    .restart local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1e
    const-string v3, "/BPC"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v0, v20

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1d

    .line 361
    check-cast v20, Ljava/lang/Integer;

    .end local v20    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_1

    .line 367
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1f
    new-instance v2, Lcom/cerience/reader/pdf/FastFlateStream;

    move-object/from16 v3, p2

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/FastFlateStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 369
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .end local v4    # "pred":I
    .end local v5    # "columns":I
    .end local v6    # "colors":I
    .end local v7    # "bits":I
    :cond_20
    const-string v3, "/JBIG2Decode"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_22

    .line 370
    const/16 v19, 0x0

    .line 371
    .local v19, "globals":Ljava/lang/Object;
    move-object/from16 v0, p3

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_21

    move-object/from16 v21, p3

    .line 372
    check-cast v21, Lcom/cerience/reader/pdf/PDFDict;

    .line 373
    .restart local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/JBIG2Globals"

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .line 375
    .end local v19    # "globals":Ljava/lang/Object;
    .end local v21    # "paramDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_21
    new-instance v2, Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object/from16 v0, p2

    move-object/from16 v1, v19

    invoke-direct {v2, v0, v1}, Lcom/cerience/reader/pdf/JBIG2Stream;-><init>(Lcom/cerience/reader/pdf/PDFStream;Ljava/lang/Object;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 376
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    :cond_22
    const-string v3, "/JPXDecode"

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_23

    .line 377
    new-instance v2, Lcom/cerience/reader/pdf/JPXStream;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/JPXStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .line 378
    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .line 379
    :cond_23
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v3

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Unknown filter \'"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p1

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\'"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 380
    new-instance v2, Lcom/cerience/reader/pdf/EOFStream;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/EOFStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 p2, v2

    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0
.end method


# virtual methods
.method addFilters(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 10
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 229
    move-object v6, p0

    .line 230
    .local v6, "str":Lcom/cerience/reader/pdf/PDFStream;
    const-string v8, "/Filter"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    if-nez v2, :cond_0

    .line 231
    const-string v8, "/F"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 233
    :cond_0
    const-string v8, "/DecodeParms"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "params":Ljava/lang/Object;
    if-nez v4, :cond_1

    .line 234
    const-string v8, "/DP"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 236
    :cond_1
    instance-of v8, v2, Ljava/lang/String;

    if-eqz v8, :cond_3

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 237
    check-cast v2, Ljava/lang/String;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-direct {p0, v2, v6, v4}, Lcom/cerience/reader/pdf/PDFStream;->makeFilter(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFStream;Ljava/lang/Object;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v6

    .line 257
    :cond_2
    :goto_0
    return-object v6

    .line 238
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_3
    instance-of v8, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v8, :cond_6

    move-object v0, v2

    .line 239
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 240
    .local v0, "filters":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v8

    if-ge v1, v8, :cond_2

    .line 241
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 242
    .local v3, "obj2":Ljava/lang/Object;
    instance-of v8, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v8, :cond_4

    move-object v8, v4

    .line 243
    check-cast v8, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v8, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 247
    :goto_2
    instance-of v8, v3, Ljava/lang/String;

    if-eqz v8, :cond_5

    move-object v8, v3

    check-cast v8, Ljava/lang/String;

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 248
    check-cast v3, Ljava/lang/String;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-direct {p0, v3, v6, v5}, Lcom/cerience/reader/pdf/PDFStream;->makeFilter(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFStream;Ljava/lang/Object;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v6

    .line 240
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 245
    .restart local v3    # "obj2":Ljava/lang/Object;
    :cond_4
    const/4 v5, 0x0

    .local v5, "params2":Ljava/lang/Object;
    goto :goto_2

    .line 250
    .end local v5    # "params2":Ljava/lang/Object;
    :cond_5
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v8

    const-string v9, "Bad filter name"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 251
    new-instance v7, Lcom/cerience/reader/pdf/EOFStream;

    invoke-direct {v7, v6}, Lcom/cerience/reader/pdf/EOFStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .end local v6    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .local v7, "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object v6, v7

    .end local v7    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v6    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto :goto_3

    .line 254
    .end local v0    # "filters":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    .end local v3    # "obj2":Ljava/lang/Object;
    :cond_6
    if-eqz v2, :cond_2

    .line 255
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v8

    const-string v9, "Bad \'Filter\' attribute in stream"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method public close()V
    .locals 0

    .prologue
    .line 53
    return-void
.end method

.method abstract getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
.end method

.method abstract getChar()I
.end method

.method public abstract getDict()Lcom/cerience/reader/pdf/PDFDict;
.end method

.method getImageParams()Lcom/cerience/reader/pdf/PDFStream$ImageParams;
    .locals 1

    .prologue
    .line 208
    new-instance v0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PDFStream$ImageParams;-><init>()V

    return-object v0
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 159
    const/4 v0, 0x0

    return v0
.end method

.method getLine([C)I
    .locals 6
    .param p1, "buf"    # [C

    .prologue
    const/16 v5, 0xa

    const/4 v3, -0x1

    .line 107
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v4

    if-ne v4, v3, :cond_1

    move v1, v3

    .line 131
    :cond_0
    :goto_0
    return v1

    .line 110
    :cond_1
    const/4 v1, 0x0

    .line 111
    .local v1, "count":I
    array-length v2, p1

    .line 113
    .local v2, "size":I
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 114
    .local v0, "c":I
    if-eq v0, v3, :cond_2

    if-ne v0, v5, :cond_3

    .line 128
    :cond_2
    :goto_2
    if-lt v1, v2, :cond_0

    move v1, v2

    .line 131
    goto :goto_0

    .line 117
    :cond_3
    const/16 v4, 0xd

    if-ne v0, v4, :cond_4

    .line 118
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v0

    if-ne v0, v5, :cond_2

    .line 119
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    goto :goto_2

    .line 123
    :cond_4
    if-ge v1, v2, :cond_5

    .line 124
    int-to-char v4, v0

    aput-char v4, p1, v1

    .line 126
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 112
    goto :goto_1
.end method

.method public getNextStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 215
    const/4 v0, 0x0

    return-object v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    .line 166
    const-string v0, ""

    return-object v0
.end method

.method abstract getPos()I
.end method

.method getRawChar()I
    .locals 2

    .prologue
    .line 95
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called getRawChar() on non-predictor stream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method abstract getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
.end method

.method isBinary()Z
    .locals 1

    .prologue
    .line 173
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method abstract isBinary(Z)Z
.end method

.method isEncoder()Z
    .locals 1

    .prologue
    .line 201
    const/4 v0, 0x0

    return v0
.end method

.method abstract lookChar()I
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

    .line 73
    const/4 v3, 0x0

    .line 74
    .local v3, "size":I
    move v1, p2

    .local v1, "offset":I
    move v2, v1

    .line 75
    .end local v1    # "offset":I
    .local v2, "offset":I
    :goto_0
    if-lt v3, p3, :cond_1

    .line 86
    .end local v3    # "size":I
    :cond_0
    :goto_1
    return v3

    .line 76
    .restart local v3    # "size":I
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 77
    .local v0, "c":I
    if-ne v0, v4, :cond_2

    .line 78
    if-nez v3, :cond_0

    move v3, v4

    .line 79
    goto :goto_1

    .line 83
    :cond_2
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "offset":I
    .restart local v1    # "offset":I
    int-to-byte v5, v0

    aput-byte v5, p1, v2

    .line 84
    add-int/lit8 v3, v3, 0x1

    move v2, v1

    .end local v1    # "offset":I
    .restart local v2    # "offset":I
    goto :goto_0
.end method

.method public abstract reset()V
.end method

.method public setPos(I)V
    .locals 1
    .param p1, "pos"    # I

    .prologue
    .line 152
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/PDFStream;->setPos(II)V

    .line 153
    return-void
.end method

.method abstract setPos(II)V
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 389
    const-string v0, "<stream>"

    return-object v0
.end method
