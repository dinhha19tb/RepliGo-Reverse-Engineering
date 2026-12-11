.class Lcom/cerience/reader/pdf/Parser;
.super Ljava/lang/Object;
.source "Parser.java"


# instance fields
.field private allowStreams:Z

.field private buf1:Lcom/cerience/reader/pdf/PDFObject;

.field private buf2:Lcom/cerience/reader/pdf/PDFObject;

.field private inlineImg:I

.field private lexer:Lcom/cerience/reader/pdf/Lexer;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V
    .locals 2
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "lexerA"    # Lcom/cerience/reader/pdf/Lexer;
    .param p3, "allowStreamsA"    # Z

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 45
    iput-object p2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    .line 46
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 47
    iput-boolean p3, p0, Lcom/cerience/reader/pdf/Parser;->allowStreams:Z

    .line 48
    new-instance v0, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 49
    new-instance v0, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 50
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 51
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 52
    return-void
.end method

.method private makeStream(Lcom/cerience/reader/pdf/PDFDict;[BIIII)Lcom/cerience/reader/pdf/PDFStream;
    .locals 12
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "fileKey"    # [B
    .param p3, "encAlgorithm"    # I
    .param p4, "keyLength"    # I
    .param p5, "objNum"    # I
    .param p6, "objGen"    # I

    .prologue
    .line 328
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Lexer;->skipToNextLine()V

    .line 329
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v11

    .line 332
    .local v11, "pos":I
    const-string v2, "/Length"

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 333
    .local v10, "obj":Ljava/lang/Object;
    instance-of v2, v10, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    .line 334
    check-cast v10, Ljava/lang/Integer;

    .end local v10    # "obj":Ljava/lang/Object;
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 341
    .local v9, "length":I
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v2, v11}, Lcom/cerience/reader/pdf/XRef;->getStreamEnd(I)I

    move-result v8

    .local v8, "endPos":I
    if-eqz v8, :cond_0

    .line 342
    sub-int v9, v8, v11

    .line 347
    .end local v8    # "endPos":I
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Lexer;->getStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v2

    if-nez v2, :cond_2

    .line 348
    const/4 v0, 0x0

    .line 379
    .end local v9    # "length":I
    :goto_0
    return-object v0

    .line 336
    .restart local v10    # "obj":Ljava/lang/Object;
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v3, "Bad \'Length\' attribute in stream"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 337
    const/4 v0, 0x0

    goto :goto_0

    .line 350
    .end local v10    # "obj":Ljava/lang/Object;
    .restart local v9    # "length":I
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Lexer;->getStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v7

    .line 353
    .local v7, "baseStr":Lcom/cerience/reader/pdf/BaseStream;
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    add-int v3, v11, v9

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/Lexer;->setPos(I)V

    .line 356
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 357
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 358
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v3, "endstream"

    if-ne v2, v3, :cond_3

    .line 360
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 369
    :goto_1
    const/4 v2, 0x1

    invoke-virtual {v7, v11, v2, v9, p1}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v1

    .line 372
    .local v1, "str":Lcom/cerience/reader/pdf/PDFStream;
    if-eqz p2, :cond_4

    .line 373
    new-instance v0, Lcom/cerience/reader/pdf/DecryptStream;

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/DecryptStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;[BIIII)V

    .line 377
    .end local v1    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .local v0, "str":Lcom/cerience/reader/pdf/PDFStream;
    :goto_2
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFStream;->addFilters(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    .line 379
    goto :goto_0

    .line 362
    .end local v0    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v3, "Missing \'endstream\'"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 365
    add-int/lit16 v9, v9, 0x1388

    goto :goto_1

    .restart local v1    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_4
    move-object v0, v1

    .end local v1    # "str":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v0    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto :goto_2
.end method

.method private shift()V
    .locals 4

    .prologue
    const/16 v3, 0xe

    .line 386
    iget v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    if-lez v1, :cond_1

    .line 387
    iget v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    .line 388
    iget v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 389
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 390
    .local v0, "temp":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 391
    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 392
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput v3, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 416
    :goto_0
    return-void

    .line 396
    .end local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 397
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 398
    .restart local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 399
    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 400
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    goto :goto_0

    .line 402
    .end local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v1, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v2, "ID"

    if-ne v1, v2, :cond_2

    .line 404
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Lexer;->skipChar()V

    .line 405
    const/4 v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 406
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 407
    .restart local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 408
    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 409
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput v3, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto :goto_0

    .line 411
    .end local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 412
    .restart local v0    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 413
    iput-object v0, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 414
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    goto :goto_0
.end method


# virtual methods
.method close()V
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->close()V

    .line 59
    return-void
.end method

.method getLexer()Lcom/cerience/reader/pdf/Lexer;
    .locals 1

    .prologue
    .line 457
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    return-object v0
.end method

.method getObj()Ljava/lang/Object;
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 196
    const/4 v1, 0x0

    move-object v0, p0

    move v3, v2

    move v4, v2

    move v5, v2

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/Parser;->getObj([BIIII)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getObj([BIIII)Ljava/lang/Object;
    .locals 21
    .param p1, "fileKey"    # [B
    .param p2, "encAlgorithm"    # I
    .param p3, "keyLength"    # I
    .param p4, "objNum"    # I
    .param p5, "objGen"    # I

    .prologue
    .line 215
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 216
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 217
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 218
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 221
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_1

    .line 222
    new-instance v17, Ljava/lang/Float;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    move-object/from16 v0, v17

    invoke-direct {v0, v2}, Ljava/lang/Float;-><init>(F)V

    .line 225
    .local v17, "obj":Ljava/lang/Float;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 317
    .end local v17    # "obj":Ljava/lang/Float;
    :goto_0
    return-object v17

    .line 226
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_d

    .line 229
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "["

    if-ne v2, v5, :cond_5

    .line 230
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 231
    new-instance v11, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v11, v2}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 232
    .local v11, "a":Lcom/cerience/reader/pdf/PDFArray;
    :goto_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "]"

    if-ne v2, v5, :cond_4

    .line 235
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-ne v2, v5, :cond_3

    .line 236
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "End of file inside arrray"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 238
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 239
    move-object/from16 v17, v11

    .line 242
    .local v17, "obj":Lcom/cerience/reader/pdf/PDFArray;
    goto :goto_0

    .line 233
    .end local v17    # "obj":Lcom/cerience/reader/pdf/PDFArray;
    :cond_4
    invoke-virtual/range {p0 .. p5}, Lcom/cerience/reader/pdf/Parser;->getObj([BIIII)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    goto :goto_1

    .line 242
    .end local v11    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "<<"

    if-ne v2, v5, :cond_c

    .line 243
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 244
    new-instance v3, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v3, v2}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 245
    .local v3, "dict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_8

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, ">>"

    if-ne v2, v5, :cond_8

    .line 260
    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-ne v2, v5, :cond_7

    .line 262
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "End of file inside dictionary"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 266
    :cond_7
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/pdf/Parser;->allowStreams:Z

    if-eqz v2, :cond_b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "stream"

    if-ne v2, v5, :cond_b

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    .line 268
    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/Parser;->makeStream(Lcom/cerience/reader/pdf/PDFDict;[BIIII)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v19

    .local v19, "str":Lcom/cerience/reader/pdf/PDFStream;
    if-eqz v19, :cond_a

    .line 269
    move-object/from16 v17, v19

    .line 270
    .local v17, "obj":Lcom/cerience/reader/pdf/PDFStream;
    goto/16 :goto_0

    .line 247
    .end local v17    # "obj":Lcom/cerience/reader/pdf/PDFStream;
    .end local v19    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x4

    if-eq v2, v5, :cond_9

    .line 249
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "Dictionary key must be a name object"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 250
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto :goto_2

    .line 252
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v15, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    .line 253
    .local v15, "key":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 254
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xd

    if-eq v2, v5, :cond_6

    .line 257
    invoke-virtual/range {p0 .. p5}, Lcom/cerience/reader/pdf/Parser;->getObj([BIIII)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v15, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 271
    .end local v15    # "key":Ljava/lang/String;
    .restart local v19    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_a
    sget-object v17, Lcom/cerience/reader/pdf/ErrorObj;->error:Lcom/cerience/reader/pdf/ErrorObj;

    .line 273
    .local v17, "obj":Lcom/cerience/reader/pdf/ErrorObj;
    goto/16 :goto_0

    .line 274
    .end local v17    # "obj":Lcom/cerience/reader/pdf/ErrorObj;
    .end local v19    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 275
    move-object/from16 v17, v3

    .line 277
    .local v17, "obj":Lcom/cerience/reader/pdf/PDFDict;
    goto/16 :goto_0

    .line 278
    .end local v3    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v17    # "obj":Lcom/cerience/reader/pdf/PDFDict;
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v0, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move-object/from16 v17, v0

    .line 279
    .local v17, "obj":Ljava/lang/Object;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 282
    .end local v17    # "obj":Ljava/lang/Object;
    :cond_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x1

    if-ne v2, v5, :cond_f

    .line 283
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v0, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    move/from16 v16, v0

    .line 284
    .local v16, "num":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 285
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x1

    if-ne v2, v5, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "R"

    if-ne v2, v5, :cond_e

    .line 286
    new-instance v17, Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    move-object/from16 v0, v17

    move/from16 v1, v16

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .line 287
    .local v17, "obj":Lcom/cerience/reader/pdf/PDFRef;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 288
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 290
    .end local v17    # "obj":Lcom/cerience/reader/pdf/PDFRef;
    :cond_e
    new-instance v17, Ljava/lang/Integer;

    move-object/from16 v0, v17

    move/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 294
    .local v17, "obj":Ljava/lang/Integer;
    goto/16 :goto_0

    .end local v16    # "num":I
    .end local v17    # "obj":Ljava/lang/Integer;
    :cond_f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x6

    if-ne v2, v5, :cond_12

    if-eqz p1, :cond_12

    .line 296
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v18

    .line 297
    .local v18, "s":Ljava/lang/String;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v2

    new-array v14, v2, [B

    .line 298
    .local v14, "inBuf":[B
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_3
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v13, v2, :cond_10

    .line 301
    new-instance v4, Lcom/cerience/reader/pdf/DecryptStream;

    new-instance v5, Lcom/cerience/reader/pdf/MemStream;

    const/4 v2, 0x0

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    invoke-direct {v5, v14, v2, v6, v7}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    move-object/from16 v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    invoke-direct/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;[BIIII)V

    .line 303
    .local v4, "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    .line 304
    new-instance v20, Ljava/lang/StringBuffer;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    .line 305
    .local v20, "strBuf":Ljava/lang/StringBuffer;
    :goto_4
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/DecryptStream;->getChar()I

    move-result v12

    .local v12, "c":I
    const/4 v2, -0x1

    if-ne v12, v2, :cond_11

    .line 308
    new-instance v17, Lcom/cerience/reader/pdf/PDFString;

    move-object/from16 v0, v17

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/PDFString;-><init>(Ljava/lang/StringBuffer;)V

    .line 309
    .local v17, "obj":Lcom/cerience/reader/pdf/PDFString;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 299
    .end local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .end local v12    # "c":I
    .end local v17    # "obj":Lcom/cerience/reader/pdf/PDFString;
    .end local v20    # "strBuf":Ljava/lang/StringBuffer;
    :cond_10
    move-object/from16 v0, v18

    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v14, v13

    .line 298
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 306
    .restart local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .restart local v12    # "c":I
    .restart local v20    # "strBuf":Ljava/lang/StringBuffer;
    :cond_11
    int-to-char v2, v12

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_4

    .line 313
    .end local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .end local v12    # "c":I
    .end local v13    # "i":I
    .end local v14    # "inBuf":[B
    .end local v18    # "s":Ljava/lang/String;
    .end local v20    # "strBuf":Ljava/lang/StringBuffer;
    :cond_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v0, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move-object/from16 v17, v0

    .line 314
    .local v17, "obj":Ljava/lang/Object;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0
.end method

.method getObj(Lcom/cerience/reader/pdf/PDFObject;)V
    .locals 7
    .param p1, "pdfObj"    # Lcom/cerience/reader/pdf/PDFObject;

    .prologue
    const/4 v3, 0x0

    .line 65
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;[BIIII)V

    .line 66
    return-void
.end method

.method getObj(Lcom/cerience/reader/pdf/PDFObject;[BIIII)V
    .locals 20
    .param p1, "pdfObj"    # Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "fileKey"    # [B
    .param p3, "encAlgorithm"    # I
    .param p4, "keyLength"    # I
    .param p5, "objNum"    # I
    .param p6, "objGen"    # I

    .prologue
    .line 84
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 85
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 86
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/Lexer;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 87
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/Parser;->inlineImg:I

    .line 90
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_1

    .line 91
    const/4 v2, 0x2

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 92
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 93
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 189
    :goto_0
    return-void

    .line 94
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_d

    .line 96
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "["

    if-ne v2, v5, :cond_5

    .line 97
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 98
    new-instance v11, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v11, v2}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 99
    .local v11, "a":Lcom/cerience/reader/pdf/PDFArray;
    :goto_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "]"

    if-ne v2, v5, :cond_4

    .line 102
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-ne v2, v5, :cond_3

    .line 103
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "End of file inside arrray"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 105
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 106
    const/4 v2, 0x7

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 107
    move-object/from16 v0, p1

    iput-object v11, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto :goto_0

    :cond_4
    move-object/from16 v2, p0

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    .line 100
    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/pdf/Parser;->getObj([BIIII)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    goto :goto_1

    .line 110
    .end local v11    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "<<"

    if-ne v2, v5, :cond_c

    .line 111
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 112
    new-instance v3, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v3, v2}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 113
    .local v3, "dict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_8

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, ">>"

    if-ne v2, v5, :cond_8

    .line 127
    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-ne v2, v5, :cond_7

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "End of file inside dictionary"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 132
    :cond_7
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/pdf/Parser;->allowStreams:Z

    if-eqz v2, :cond_b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "stream"

    if-ne v2, v5, :cond_b

    move-object/from16 v2, p0

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    .line 133
    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/Parser;->makeStream(Lcom/cerience/reader/pdf/PDFDict;[BIIII)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v18

    .local v18, "str":Lcom/cerience/reader/pdf/PDFStream;
    if-eqz v18, :cond_a

    .line 134
    const/16 v2, 0x9

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 135
    move-object/from16 v0, v18

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_0

    .line 114
    .end local v18    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x4

    if-eq v2, v5, :cond_9

    .line 115
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v2

    const-string v5, "Dictionary key must be a name object"

    invoke-static {v2, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 116
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto :goto_2

    .line 118
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v15, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    .line 119
    .local v15, "key":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 120
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xc

    if-eq v2, v5, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v5, 0xd

    if-eq v2, v5, :cond_6

    .line 123
    invoke-virtual/range {p0 .. p6}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;[BIIII)V

    .line 124
    move-object/from16 v0, p1

    invoke-virtual {v3, v15, v0}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    goto/16 :goto_2

    .line 137
    .end local v15    # "key":Ljava/lang/String;
    .restart local v18    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_a
    const/16 v2, 0xd

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto/16 :goto_0

    .line 140
    .end local v18    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 141
    const/16 v2, 0x8

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 142
    move-object/from16 v0, p1

    iput-object v3, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_0

    .line 145
    .end local v3    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_c
    const/4 v2, 0x5

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 146
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 147
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 150
    :cond_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x1

    if-ne v2, v5, :cond_f

    .line 151
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v0, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    move/from16 v16, v0

    .line 152
    .local v16, "num":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 153
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x1

    if-ne v2, v5, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x5

    if-ne v2, v5, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v5, "R"

    if-ne v2, v5, :cond_e

    .line 154
    const/16 v2, 0xa

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 155
    new-instance v2, Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v5, v5, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    move/from16 v0, v16

    invoke-direct {v2, v0, v5}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 156
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 157
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 159
    :cond_e
    const/4 v2, 0x1

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 160
    move/from16 v0, v16

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 161
    move/from16 v0, v16

    int-to-float v2, v0

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    goto/16 :goto_0

    .line 165
    .end local v16    # "num":I
    :cond_f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v5, 0x6

    if-ne v2, v5, :cond_12

    if-eqz p2, :cond_12

    .line 166
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    .line 167
    .local v17, "s":Ljava/lang/String;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v2

    new-array v14, v2, [B

    .line 168
    .local v14, "inBuf":[B
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_3
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v13, v2, :cond_10

    .line 171
    new-instance v4, Lcom/cerience/reader/pdf/DecryptStream;

    new-instance v5, Lcom/cerience/reader/pdf/MemStream;

    const/4 v2, 0x0

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    invoke-direct {v5, v14, v2, v6, v7}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    move-object/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-direct/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;[BIIII)V

    .line 173
    .local v4, "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    .line 174
    new-instance v19, Ljava/lang/StringBuffer;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    .line 175
    .local v19, "strBuf":Ljava/lang/StringBuffer;
    :goto_4
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/DecryptStream;->getChar()I

    move-result v12

    .local v12, "c":I
    const/4 v2, -0x1

    if-ne v12, v2, :cond_11

    .line 178
    const/4 v2, 0x6

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 179
    new-instance v2, Lcom/cerience/reader/pdf/PDFString;

    move-object/from16 v0, v19

    invoke-direct {v2, v0}, Lcom/cerience/reader/pdf/PDFString;-><init>(Ljava/lang/StringBuffer;)V

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 180
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0

    .line 169
    .end local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .end local v12    # "c":I
    .end local v19    # "strBuf":Ljava/lang/StringBuffer;
    :cond_10
    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v14, v13

    .line 168
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 176
    .restart local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .restart local v12    # "c":I
    .restart local v19    # "strBuf":Ljava/lang/StringBuffer;
    :cond_11
    int-to-char v2, v12

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_4

    .line 184
    .end local v4    # "decrypt":Lcom/cerience/reader/pdf/DecryptStream;
    .end local v12    # "c":I
    .end local v13    # "i":I
    .end local v14    # "inBuf":[B
    .end local v17    # "s":Ljava/lang/String;
    .end local v19    # "strBuf":Ljava/lang/StringBuffer;
    :cond_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    move-object/from16 v0, p1

    iput v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 185
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 186
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto/16 :goto_0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 429
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v0

    return v0
.end method

.method getProgress()I
    .locals 1

    .prologue
    .line 516
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->getProgress()I

    move-result v0

    return v0
.end method

.method getStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 422
    iget-object v0, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Lexer;->getStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method getXrefTableObject()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 465
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    packed-switch v2, :pswitch_data_0

    .line 473
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v0, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 476
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 477
    .local v1, "temp":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    iput-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    .line 478
    iput-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    .line 479
    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf2:Lcom/cerience/reader/pdf/PDFObject;

    const/16 v3, 0xe

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 480
    return-object v0

    .line 467
    .end local v1    # "temp":Lcom/cerience/reader/pdf/PDFObject;
    :pswitch_0
    new-instance v0, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 468
    .local v0, "obj":Ljava/lang/Integer;
    goto :goto_0

    .line 470
    .end local v0    # "obj":Ljava/lang/Integer;
    :pswitch_1
    new-instance v0, Ljava/lang/Float;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    invoke-direct {v0, v2}, Ljava/lang/Float;-><init>(F)V

    .line 471
    .local v0, "obj":Ljava/lang/Float;
    goto :goto_0

    .line 465
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method lookObj()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 438
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    packed-switch v1, :pswitch_data_0

    .line 446
    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 449
    :goto_0
    return-object v0

    .line 440
    :pswitch_0
    new-instance v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 441
    .local v0, "obj":Ljava/lang/Integer;
    goto :goto_0

    .line 443
    .end local v0    # "obj":Ljava/lang/Integer;
    :pswitch_1
    new-instance v0, Ljava/lang/Float;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Parser;->buf1:Lcom/cerience/reader/pdf/PDFObject;

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    invoke-direct {v0, v1}, Ljava/lang/Float;-><init>(F)V

    .line 444
    .local v0, "obj":Ljava/lang/Float;
    goto :goto_0

    .line 438
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method makeXrefTableStream(I)Lcom/cerience/reader/pdf/PDFStream;
    .locals 5
    .param p1, "length"    # I

    .prologue
    const/4 v2, 0x0

    .line 492
    iget-object v3, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Lexer;->skipToNextLine()V

    .line 493
    iget-object v3, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v1

    .line 495
    .local v1, "pos":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Lexer;->getStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v3

    if-nez v3, :cond_0

    .line 510
    :goto_0
    return-object v2

    .line 498
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Lexer;->getStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v0

    .line 501
    .local v0, "baseStr":Lcom/cerience/reader/pdf/BaseStream;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Parser;->lexer:Lcom/cerience/reader/pdf/Lexer;

    add-int v4, v1, p1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/Lexer;->setPos(I)V

    .line 504
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, p1, v2}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v2

    .line 507
    .local v2, "str":Lcom/cerience/reader/pdf/PDFStream;
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    .line 508
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Parser;->shift()V

    goto :goto_0
.end method
