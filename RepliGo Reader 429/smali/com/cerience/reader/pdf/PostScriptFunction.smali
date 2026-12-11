.class Lcom/cerience/reader/pdf/PostScriptFunction;
.super Lcom/cerience/reader/pdf/Function;
.source "PostScriptFunction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;
    }
.end annotation


# static fields
.field private static final opNames:[Ljava/lang/String;


# instance fields
.field private code:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private codeString:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 30
    const/16 v0, 0x28

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 31
    const-string v2, "abs"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 32
    const-string v2, "add"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 33
    const-string v2, "and"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 34
    const-string v2, "atan"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 35
    const-string v2, "bitshift"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 36
    const-string v2, "ceiling"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 37
    const-string v2, "copy"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 38
    const-string v2, "cos"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 39
    const-string v2, "cvi"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 40
    const-string v2, "cvr"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 41
    const-string v2, "div"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 42
    const-string v2, "dup"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 43
    const-string v2, "eq"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 44
    const-string v2, "exch"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 45
    const-string v2, "exp"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 46
    const-string v2, "false"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 47
    const-string v2, "floor"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 48
    const-string v2, "ge"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 49
    const-string v2, "gt"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 50
    const-string v2, "idiv"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 51
    const-string v2, "index"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 52
    const-string v2, "le"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 53
    const-string v2, "ln"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 54
    const-string v2, "log"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 55
    const-string v2, "lt"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 56
    const-string v2, "mod"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 57
    const-string v2, "mul"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 58
    const-string v2, "ne"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 59
    const-string v2, "neg"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 60
    const-string v2, "not"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 61
    const-string v2, "or"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 62
    const-string v2, "pop"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 63
    const-string v2, "roll"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 64
    const-string v2, "round"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 65
    const-string v2, "sin"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    .line 66
    const-string v2, "sqrt"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 67
    const-string v2, "sub"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 68
    const-string v2, "true"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 69
    const-string v2, "truncate"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 70
    const-string v2, "xor"

    aput-object v2, v0, v1

    .line 30
    sput-object v0, Lcom/cerience/reader/pdf/PostScriptFunction;->opNames:[Ljava/lang/String;

    .line 71
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 258
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Function;-><init>()V

    .line 259
    return-void
.end method

.method static parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PostScriptFunction;
    .locals 6
    .param p0, "funcObj"    # Ljava/lang/Object;
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v5, -0x1

    const/4 v3, 0x0

    .line 222
    new-instance v0, Lcom/cerience/reader/pdf/PostScriptFunction;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PostScriptFunction;-><init>()V

    .line 225
    .local v0, "func":Lcom/cerience/reader/pdf/PostScriptFunction;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v4

    if-nez v4, :cond_0

    move-object v0, v3

    .line 255
    .end local v0    # "func":Lcom/cerience/reader/pdf/PostScriptFunction;
    :goto_0
    return-object v0

    .line 228
    .restart local v0    # "func":Lcom/cerience/reader/pdf/PostScriptFunction;
    :cond_0
    iget-boolean v4, v0, Lcom/cerience/reader/pdf/PostScriptFunction;->hasRange:Z

    if-nez v4, :cond_1

    .line 229
    const-string v4, "Type 4 function is missing range"

    invoke-static {v5, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v0, v3

    .line 230
    goto :goto_0

    .line 234
    :cond_1
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v4, :cond_2

    .line 235
    const-string v4, "Type 4 function isn\'t a stream"

    invoke-static {v5, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v0, v3

    .line 236
    goto :goto_0

    :cond_2
    move-object v1, p0

    .line 238
    check-cast v1, Lcom/cerience/reader/pdf/PDFStream;

    .line 241
    .local v1, "str":Lcom/cerience/reader/pdf/PDFStream;
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v4, v0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    .line 242
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 243
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PostScriptFunction;->getToken(Lcom/cerience/reader/pdf/PDFStream;)Ljava/lang/String;

    move-result-object v2

    .local v2, "tok":Ljava/lang/String;
    if-eqz v2, :cond_3

    const-string v4, "{"

    if-eq v2, v4, :cond_4

    .line 244
    :cond_3
    const-string v4, "Expected \'{\' at start of PostScript function"

    invoke-static {v5, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 245
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    move-object v0, v3

    .line 246
    goto :goto_0

    .line 248
    :cond_4
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, v0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    .line 249
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PostScriptFunction;->parseCode(Lcom/cerience/reader/pdf/PDFStream;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 250
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    move-object v0, v3

    .line 251
    goto :goto_0

    .line 253
    :cond_5
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 705
    new-instance v0, Lcom/cerience/reader/pdf/PostScriptFunction;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PostScriptFunction;-><init>()V

    .line 706
    .local v0, "newObj":Lcom/cerience/reader/pdf/PostScriptFunction;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/Function;->clone(Lcom/cerience/reader/pdf/Function;)V

    .line 709
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    iput-object v1, v0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    .line 710
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    iput-object v1, v0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    .line 712
    return-object v0
.end method

.method exec(Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;I)V
    .locals 15
    .param p1, "stack"    # Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;
    .param p2, "codePtr"    # I

    .prologue
    .line 438
    :goto_0
    iget-object v11, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v4, p2, 0x1

    .end local p2    # "codePtr":I
    .local v4, "codePtr":I
    move/from16 v0, p2

    invoke-virtual {v11, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 439
    .local v3, "codeObj":Ljava/lang/Object;
    instance-of v11, v3, Ljava/lang/Integer;

    if-eqz v11, :cond_0

    .line 440
    check-cast v3, Ljava/lang/Integer;

    .end local v3    # "codeObj":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 441
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto :goto_0

    .end local p2    # "codePtr":I
    .restart local v3    # "codeObj":Ljava/lang/Object;
    .restart local v4    # "codePtr":I
    :cond_0
    instance-of v11, v3, Ljava/lang/Double;

    if-eqz v11, :cond_1

    .line 442
    check-cast v3, Ljava/lang/Double;

    .end local v3    # "codeObj":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 443
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto :goto_0

    .end local p2    # "codePtr":I
    .restart local v3    # "codeObj":Ljava/lang/Object;
    .restart local v4    # "codePtr":I
    :cond_1
    const-string v11, "abs"

    if-ne v3, v11, :cond_3

    .line 444
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 445
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 446
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto :goto_0

    .line 447
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 449
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3
    const-string v11, "add"

    if-ne v3, v11, :cond_5

    .line 450
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_4

    .line 451
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 452
    .local v6, "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 453
    .local v5, "i1":I
    add-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 454
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto :goto_0

    .line 455
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 456
    .local v9, "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 457
    .local v7, "r1":D
    add-double v11, v7, v9

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 459
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_5
    const-string v11, "and"

    if-ne v3, v11, :cond_8

    .line 460
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_6

    .line 461
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 462
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 463
    .restart local v5    # "i1":I
    and-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 464
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 465
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v2

    .line 466
    .local v2, "b2":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 467
    .local v1, "b1":Z
    if-eqz v1, :cond_7

    if-eqz v2, :cond_7

    const/4 v11, 0x1

    :goto_1
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 469
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 467
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_7
    const/4 v11, 0x0

    goto :goto_1

    .line 469
    .end local v1    # "b1":Z
    .end local v2    # "b2":Z
    :cond_8
    const-string v11, "atan"

    if-ne v3, v11, :cond_9

    .line 470
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 471
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 472
    .restart local v7    # "r1":D
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 473
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_9
    const-string v11, "bitshift"

    if-ne v3, v11, :cond_c

    .line 474
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 475
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 476
    .restart local v5    # "i1":I
    if-lez v6, :cond_a

    .line 477
    shl-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 478
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_a
    if-gez v6, :cond_b

    .line 479
    ushr-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 480
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 481
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_b
    move-object/from16 v0, p1

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 483
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_c
    const-string v11, "ceiling"

    if-ne v3, v11, :cond_d

    .line 484
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-nez v11, :cond_54

    .line 485
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 487
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_d
    const-string v11, "copy"

    if-ne v3, v11, :cond_e

    .line 488
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->copy(I)V

    move/from16 p2, v4

    .line 489
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_e
    const-string v11, "cos"

    if-ne v3, v11, :cond_f

    .line 490
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 491
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_f
    const-string v11, "cvi"

    if-ne v3, v11, :cond_10

    .line 492
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-nez v11, :cond_54

    .line 493
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    double-to-int v11, v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 495
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_10
    const-string v11, "cvr"

    if-ne v3, v11, :cond_11

    .line 496
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsReal()Z

    move-result v11

    if-nez v11, :cond_54

    .line 497
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 499
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_11
    const-string v11, "div"

    if-ne v3, v11, :cond_12

    .line 500
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 501
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 502
    .restart local v7    # "r1":D
    div-double v11, v7, v9

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 503
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_12
    const-string v11, "dup"

    if-ne v3, v11, :cond_13

    .line 504
    const/4 v11, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->copy(I)V

    move/from16 p2, v4

    .line 505
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_13
    const-string v11, "eq"

    if-ne v3, v11, :cond_19

    .line 506
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_15

    .line 507
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 508
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 509
    .restart local v5    # "i1":I
    if-ne v5, v6, :cond_14

    const/4 v11, 0x1

    :goto_2
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 510
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 509
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_14
    const/4 v11, 0x0

    goto :goto_2

    .line 510
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_15
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreNums()Z

    move-result v11

    if-eqz v11, :cond_17

    .line 511
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 512
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 513
    .restart local v7    # "r1":D
    cmpl-double v11, v7, v9

    if-nez v11, :cond_16

    const/4 v11, 0x1

    :goto_3
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 514
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 513
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_16
    const/4 v11, 0x0

    goto :goto_3

    .line 515
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_17
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v2

    .line 516
    .restart local v2    # "b2":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 517
    .restart local v1    # "b1":Z
    if-ne v1, v2, :cond_18

    const/4 v11, 0x1

    :goto_4
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 519
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 517
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_18
    const/4 v11, 0x0

    goto :goto_4

    .line 519
    .end local v1    # "b1":Z
    .end local v2    # "b2":Z
    :cond_19
    const-string v11, "exch"

    if-ne v3, v11, :cond_1a

    .line 520
    const/4 v11, 0x2

    const/4 v12, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->roll(II)V

    move/from16 p2, v4

    .line 521
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_1a
    const-string v11, "exp"

    if-ne v3, v11, :cond_1b

    .line 522
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 523
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 524
    .restart local v7    # "r1":D
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 525
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_1b
    const-string v11, "false"

    if-ne v3, v11, :cond_1c

    .line 526
    const/4 v11, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 527
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_1c
    const-string v11, "floor"

    if-ne v3, v11, :cond_1d

    .line 528
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-nez v11, :cond_54

    .line 529
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 531
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_1d
    const-string v11, "ge"

    if-ne v3, v11, :cond_21

    .line 532
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_1f

    .line 533
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 534
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 535
    .restart local v5    # "i1":I
    if-lt v5, v6, :cond_1e

    const/4 v11, 0x1

    :goto_5
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 536
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 535
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_1e
    const/4 v11, 0x0

    goto :goto_5

    .line 537
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_1f
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 538
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 539
    .restart local v7    # "r1":D
    cmpl-double v11, v7, v9

    if-ltz v11, :cond_20

    const/4 v11, 0x1

    :goto_6
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 541
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 539
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_20
    const/4 v11, 0x0

    goto :goto_6

    .line 541
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_21
    const-string v11, "gt"

    if-ne v3, v11, :cond_25

    .line 542
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_23

    .line 543
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 544
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 545
    .restart local v5    # "i1":I
    if-le v5, v6, :cond_22

    const/4 v11, 0x1

    :goto_7
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 546
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 545
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_22
    const/4 v11, 0x0

    goto :goto_7

    .line 547
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_23
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 548
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 549
    .restart local v7    # "r1":D
    cmpl-double v11, v7, v9

    if-lez v11, :cond_24

    const/4 v11, 0x1

    :goto_8
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 551
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 549
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_24
    const/4 v11, 0x0

    goto :goto_8

    .line 551
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_25
    const-string v11, "idiv"

    if-ne v3, v11, :cond_26

    .line 552
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 553
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 554
    .restart local v5    # "i1":I
    div-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 555
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_26
    const-string v11, "index"

    if-ne v3, v11, :cond_27

    .line 556
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->index(I)V

    move/from16 p2, v4

    .line 557
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_27
    const-string v11, "le"

    if-ne v3, v11, :cond_2b

    .line 558
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_29

    .line 559
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 560
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 561
    .restart local v5    # "i1":I
    if-gt v5, v6, :cond_28

    const/4 v11, 0x1

    :goto_9
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 562
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 561
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_28
    const/4 v11, 0x0

    goto :goto_9

    .line 563
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_29
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 564
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 565
    .restart local v7    # "r1":D
    cmpg-double v11, v7, v9

    if-gtz v11, :cond_2a

    const/4 v11, 0x1

    :goto_a
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 567
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 565
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_2a
    const/4 v11, 0x0

    goto :goto_a

    .line 567
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_2b
    const-string v11, "ln"

    if-ne v3, v11, :cond_2c

    .line 568
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 569
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_2c
    const-string v11, "log"

    if-ne v3, v11, :cond_2d

    .line 570
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    move-result-wide v11

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    invoke-static {v13, v14}, Ljava/lang/Math;->log(D)D

    move-result-wide v13

    div-double/2addr v11, v13

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 571
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_2d
    const-string v11, "lt"

    if-ne v3, v11, :cond_31

    .line 572
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_2f

    .line 573
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 574
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 575
    .restart local v5    # "i1":I
    if-ge v5, v6, :cond_2e

    const/4 v11, 0x1

    :goto_b
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 576
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 575
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_2e
    const/4 v11, 0x0

    goto :goto_b

    .line 577
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_2f
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 578
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 579
    .restart local v7    # "r1":D
    cmpg-double v11, v7, v9

    if-gez v11, :cond_30

    const/4 v11, 0x1

    :goto_c
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 581
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 579
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_30
    const/4 v11, 0x0

    goto :goto_c

    .line 581
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_31
    const-string v11, "mod"

    if-ne v3, v11, :cond_32

    .line 582
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 583
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 584
    .restart local v5    # "i1":I
    rem-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 585
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_32
    const-string v11, "mul"

    if-ne v3, v11, :cond_34

    .line 586
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_33

    .line 587
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 588
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 590
    .restart local v5    # "i1":I
    mul-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 591
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 592
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_33
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 593
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 594
    .restart local v7    # "r1":D
    mul-double v11, v7, v9

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 596
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_34
    const-string v11, "ne"

    if-ne v3, v11, :cond_39

    .line 597
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_36

    .line 598
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 599
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 600
    .restart local v5    # "i1":I
    if-eq v5, v6, :cond_35

    const/4 v11, 0x1

    :goto_d
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 601
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 600
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_35
    const/4 v11, 0x0

    goto :goto_d

    .line 601
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    :cond_36
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreNums()Z

    move-result v11

    if-eqz v11, :cond_38

    .line 602
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 603
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 604
    .restart local v7    # "r1":D
    cmpl-double v11, v7, v9

    if-eqz v11, :cond_37

    const/4 v11, 0x1

    :goto_e
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 605
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 604
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_37
    const/4 v11, 0x0

    goto :goto_e

    .line 606
    .end local v7    # "r1":D
    .end local v9    # "r2":D
    :cond_38
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v2

    .line 607
    .restart local v2    # "b2":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 608
    .restart local v1    # "b1":Z
    xor-int v11, v1, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 610
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v1    # "b1":Z
    .end local v2    # "b2":Z
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_39
    const-string v11, "neg"

    if-ne v3, v11, :cond_3b

    .line 611
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-eqz v11, :cond_3a

    .line 612
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v11

    neg-int v11, v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 613
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 614
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3a
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    neg-double v11, v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 616
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3b
    const-string v11, "not"

    if-ne v3, v11, :cond_3e

    .line 617
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-eqz v11, :cond_3c

    .line 618
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v11

    xor-int/lit8 v11, v11, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 619
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 620
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3c
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v11

    if-eqz v11, :cond_3d

    const/4 v11, 0x0

    :goto_f
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 622
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 620
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3d
    const/4 v11, 0x1

    goto :goto_f

    .line 622
    :cond_3e
    const-string v11, "or"

    if-ne v3, v11, :cond_41

    .line 623
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_3f

    .line 624
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 625
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 626
    .restart local v5    # "i1":I
    or-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 627
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 628
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_3f
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v2

    .line 629
    .restart local v2    # "b2":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 630
    .restart local v1    # "b1":Z
    if-nez v1, :cond_40

    if-nez v2, :cond_40

    const/4 v11, 0x0

    :goto_10
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 632
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 630
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_40
    const/4 v11, 0x1

    goto :goto_10

    .line 632
    .end local v1    # "b1":Z
    .end local v2    # "b2":Z
    :cond_41
    const-string v11, "pop"

    if-ne v3, v11, :cond_42

    .line 633
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pop()V

    move/from16 p2, v4

    .line 634
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_42
    const-string v11, "roll"

    if-ne v3, v11, :cond_43

    .line 635
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 636
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 637
    .restart local v5    # "i1":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->roll(II)V

    move/from16 p2, v4

    .line 638
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_43
    const-string v11, "round"

    if-ne v3, v11, :cond_45

    .line 639
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-nez v11, :cond_54

    .line 640
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 641
    .restart local v7    # "r1":D
    const-wide/16 v11, 0x0

    cmpl-double v11, v7, v11

    if-ltz v11, :cond_44

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    add-double/2addr v11, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    :goto_11
    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 644
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 642
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_44
    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    sub-double v11, v7, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    goto :goto_11

    .line 644
    .end local v7    # "r1":D
    :cond_45
    const-string v11, "sin"

    if-ne v3, v11, :cond_46

    .line 645
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 646
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_46
    const-string v11, "sqrt"

    if-ne v3, v11, :cond_47

    .line 647
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 648
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_47
    const-string v11, "sub"

    if-ne v3, v11, :cond_49

    .line 649
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_48

    .line 650
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 651
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 652
    .restart local v5    # "i1":I
    sub-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 653
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 654
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_48
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v9

    .line 655
    .restart local v9    # "r2":D
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 656
    .restart local v7    # "r1":D
    sub-double v11, v7, v9

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 658
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v7    # "r1":D
    .end local v9    # "r2":D
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_49
    const-string v11, "true"

    if-ne v3, v11, :cond_4a

    .line 659
    const/4 v11, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 660
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_4a
    const-string v11, "truncate"

    if-ne v3, v11, :cond_4c

    .line 661
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topIsInt()Z

    move-result v11

    if-nez v11, :cond_54

    .line 662
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v7

    .line 663
    .restart local v7    # "r1":D
    const-wide/16 v11, 0x0

    cmpl-double v11, v7, v11

    if-ltz v11, :cond_4b

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    :goto_12
    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    move/from16 p2, v4

    .line 665
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 663
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_4b
    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    goto :goto_12

    .line 665
    .end local v7    # "r1":D
    :cond_4c
    const-string v11, "xor"

    if-ne v3, v11, :cond_4e

    .line 666
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->topTwoAreInts()Z

    move-result v11

    if-eqz v11, :cond_4d

    .line 667
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v6

    .line 668
    .restart local v6    # "i2":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popInt()I

    move-result v5

    .line 669
    .restart local v5    # "i1":I
    xor-int v11, v5, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushInt(I)V

    move/from16 p2, v4

    .line 670
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 671
    .end local v5    # "i1":I
    .end local v6    # "i2":I
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_4d
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v2

    .line 672
    .restart local v2    # "b2":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 673
    .restart local v1    # "b1":Z
    xor-int v11, v1, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushBool(Z)V

    move/from16 p2, v4

    .line 675
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v1    # "b1":Z
    .end local v2    # "b2":Z
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_4e
    const-string v11, "if"

    if-ne v3, v11, :cond_50

    .line 676
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 677
    .restart local v1    # "b1":Z
    if-eqz v1, :cond_4f

    .line 678
    add-int/lit8 v11, v4, 0x2

    move-object/from16 v0, p1

    invoke-virtual {p0, v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction;->exec(Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;I)V

    .line 680
    :cond_4f
    iget-object v11, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v12, v4, 0x1

    invoke-virtual {v11, v12}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 681
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .end local v1    # "b1":Z
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_50
    const-string v11, "ifelse"

    if-ne v3, v11, :cond_52

    .line 682
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popBool()Z

    move-result v1

    .line 683
    .restart local v1    # "b1":Z
    if-eqz v1, :cond_51

    .line 684
    add-int/lit8 v11, v4, 0x2

    move-object/from16 v0, p1

    invoke-virtual {p0, v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction;->exec(Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;I)V

    .line 688
    :goto_13
    iget-object v11, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v12, v4, 0x1

    invoke-virtual {v11, v12}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 689
    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0

    .line 686
    .end local p2    # "codePtr":I
    .restart local v4    # "codePtr":I
    :cond_51
    iget-object v11, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v11, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    move-object/from16 v0, p1

    invoke-virtual {p0, v0, v11}, Lcom/cerience/reader/pdf/PostScriptFunction;->exec(Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;I)V

    goto :goto_13

    .line 689
    .end local v1    # "b1":Z
    :cond_52
    const-string v11, "}"

    if-ne v3, v11, :cond_53

    .line 690
    return-void

    .line 692
    :cond_53
    new-instance v11, Lcom/cerience/reader/pdf/InternalException;

    const-string v12, "Bad object in PostScript function code"

    invoke-direct {v11, v12}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v11

    :cond_54
    move/from16 p2, v4

    .end local v4    # "codePtr":I
    .restart local p2    # "codePtr":I
    goto/16 :goto_0
.end method

.method getCodeString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 698
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getToken(Lcom/cerience/reader/pdf/PDFStream;)Ljava/lang/String;
    .locals 10
    .param p1, "str"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/16 v9, 0x2e

    const/16 v8, 0x2d

    const/16 v7, 0x39

    const/16 v6, 0x30

    const/4 v5, -0x1

    .line 386
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 387
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/4 v2, 0x0

    .line 389
    .local v2, "comment":Z
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .local v1, "c":I
    if-ne v1, v5, :cond_3

    .line 403
    :goto_1
    const/16 v3, 0x7b

    if-eq v1, v3, :cond_1

    const/16 v3, 0x7d

    if-ne v1, v3, :cond_7

    .line 404
    :cond_1
    int-to-char v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 428
    :cond_2
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 392
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    int-to-char v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 393
    if-eqz v2, :cond_5

    .line 394
    const/16 v3, 0xd

    if-eq v1, v3, :cond_4

    const/16 v3, 0xa

    if-ne v1, v3, :cond_0

    .line 395
    :cond_4
    const/4 v2, 0x0

    .line 397
    goto :goto_0

    :cond_5
    const/16 v3, 0x25

    if-ne v1, v3, :cond_6

    .line 398
    const/4 v2, 0x1

    .line 399
    goto :goto_0

    :cond_6
    invoke-static {v1}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 405
    :cond_7
    if-lt v1, v6, :cond_8

    if-le v1, v7, :cond_9

    :cond_8
    if-eq v1, v9, :cond_9

    if-ne v1, v8, :cond_d

    .line 407
    :cond_9
    :goto_3
    int-to-char v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 408
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v1

    .line 409
    if-eq v1, v5, :cond_2

    if-lt v1, v6, :cond_a

    if-le v1, v7, :cond_b

    :cond_a
    if-eq v1, v9, :cond_b

    if-ne v1, v8, :cond_2

    .line 412
    :cond_b
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 413
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    int-to-char v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 424
    :cond_c
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 425
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->codeString:Ljava/lang/StringBuffer;

    int-to-char v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 417
    :cond_d
    int-to-char v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 418
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v1

    .line 419
    if-eq v1, v5, :cond_2

    if-lt v1, v6, :cond_e

    if-le v1, v7, :cond_c

    .line 420
    :cond_e
    const/16 v3, 0x41

    if-lt v1, v3, :cond_f

    const/16 v3, 0x5a

    if-le v1, v3, :cond_c

    .line 421
    :cond_f
    const/16 v3, 0x61

    if-lt v1, v3, :cond_2

    const/16 v3, 0x7a

    if-le v1, v3, :cond_c

    goto :goto_2
.end method

.method getType()I
    .locals 1

    .prologue
    .line 262
    const/4 v0, 0x4

    return v0
.end method

.method parseCode(Lcom/cerience/reader/pdf/PDFStream;)Z
    .locals 11
    .param p1, "str"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 296
    :goto_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->getToken(Lcom/cerience/reader/pdf/PDFStream;)Ljava/lang/String;

    move-result-object v6

    .local v6, "tok":Ljava/lang/String;
    if-nez v6, :cond_0

    .line 297
    const/4 v7, -0x1

    const-string v8, "Unexpected end of PostScript function stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 298
    const/4 v7, 0x0

    .line 378
    :goto_1
    return v7

    .line 300
    :cond_0
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 301
    .local v0, "c":C
    const/16 v7, 0x30

    if-lt v0, v7, :cond_1

    const/16 v7, 0x39

    if-le v0, v7, :cond_2

    :cond_1
    const/16 v7, 0x2e

    if-eq v0, v7, :cond_2

    const/16 v7, 0x2d

    if-ne v0, v7, :cond_6

    .line 302
    :cond_2
    const/4 v4, 0x0

    .line 303
    .local v4, "isReal":Z
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_2
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v3, v7, :cond_3

    .line 310
    :goto_3
    if-eqz v4, :cond_5

    .line 311
    :try_start_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-static {v6}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 317
    :catch_0
    move-exception v2

    .line 318
    .local v2, "exc":Ljava/lang/NumberFormatException;
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    new-instance v8, Ljava/lang/Integer;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 304
    .end local v2    # "exc":Ljava/lang/NumberFormatException;
    :cond_3
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x2e

    if-ne v7, v8, :cond_4

    .line 305
    const/4 v4, 0x1

    .line 306
    goto :goto_3

    .line 303
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 314
    :cond_5
    :try_start_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 320
    .end local v3    # "i":I
    .end local v4    # "isReal":Z
    :cond_6
    const-string v7, "{"

    if-ne v6, v7, :cond_10

    .line 321
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v5

    .line 322
    .local v5, "opPtr":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 323
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 324
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 325
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->parseCode(Lcom/cerience/reader/pdf/PDFStream;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 326
    const/4 v7, 0x0

    goto :goto_1

    .line 328
    :cond_7
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->getToken(Lcom/cerience/reader/pdf/PDFStream;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_8

    .line 329
    const/4 v7, -0x1

    const-string v8, "Unexpected end of PostScript function stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 330
    const/4 v7, 0x0

    goto :goto_1

    .line 332
    :cond_8
    const-string v7, "{"

    if-ne v6, v7, :cond_a

    .line 333
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v1

    .line 334
    .local v1, "elsePtr":I
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->parseCode(Lcom/cerience/reader/pdf/PDFStream;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 335
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 337
    :cond_9
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PostScriptFunction;->getToken(Lcom/cerience/reader/pdf/PDFStream;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_b

    .line 338
    const/4 v7, -0x1

    const-string v8, "Unexpected end of PostScript function stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 339
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 342
    .end local v1    # "elsePtr":I
    :cond_a
    const/4 v1, -0x1

    .line 344
    .restart local v1    # "elsePtr":I
    :cond_b
    const-string v7, "if"

    if-ne v6, v7, :cond_d

    .line 345
    if-ltz v1, :cond_c

    .line 346
    const/4 v7, -0x1

    const-string v8, "Got \'if\' operator with two blocks in PostScript function"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 348
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 350
    :cond_c
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const-string v8, "if"

    invoke-virtual {v7, v5, v8}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 351
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v8, v5, 0x2

    new-instance v9, Ljava/lang/Integer;

    iget-object v10, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    invoke-direct {v9, v10}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8, v9}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 352
    :cond_d
    const-string v7, "ifelse"

    if-ne v6, v7, :cond_f

    .line 353
    if-gez v1, :cond_e

    .line 354
    const/4 v7, -0x1

    const-string v8, "Got \'ifelse\' operator with one blocks in PostScript function"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 356
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 358
    :cond_e
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const-string v8, "ifelse"

    invoke-virtual {v7, v5, v8}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 359
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v8, v5, 0x1

    new-instance v9, Ljava/lang/Integer;

    invoke-direct {v9, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8, v9}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 360
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    add-int/lit8 v8, v5, 0x2

    new-instance v9, Ljava/lang/Integer;

    iget-object v10, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    invoke-direct {v9, v10}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8, v9}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 362
    :cond_f
    const/4 v7, -0x1

    const-string v8, "Expected if/ifelse operator in PostScript function"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 364
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 366
    .end local v1    # "elsePtr":I
    .end local v5    # "opPtr":I
    :cond_10
    const-string v7, "}"

    if-ne v6, v7, :cond_11

    .line 367
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    const-string v8, "}"

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 378
    const/4 v7, 0x1

    goto/16 :goto_1

    .line 370
    :cond_11
    sget-object v7, Lcom/cerience/reader/pdf/PostScriptFunction;->opNames:[Ljava/lang/String;

    invoke-static {v7, v6}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v7

    if-gez v7, :cond_12

    .line 371
    const/4 v7, -0x1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Unknown operator \'"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 372
    const-string v9, "\' in PostScript function"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 371
    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 373
    const/4 v7, 0x0

    goto/16 :goto_1

    .line 375
    :cond_12
    iget-object v7, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->code:Ljava/util/Vector;

    invoke-virtual {v7, v6}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method transform([D[D)V
    .locals 8
    .param p1, "in"    # [D
    .param p2, "out"    # [D

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 272
    new-instance v1, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;-><init>()V

    .line 273
    .local v1, "stack":Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->m:I

    if-lt v0, v2, :cond_0

    .line 277
    invoke-virtual {p0, v1, v6}, Lcom/cerience/reader/pdf/PostScriptFunction;->exec(Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;I)V

    .line 278
    iget v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->n:I

    add-int/lit8 v0, v2, -0x1

    :goto_1
    if-gez v0, :cond_1

    .line 286
    return-void

    .line 275
    :cond_0
    aget-wide v2, p1, v0

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->pushReal(D)V

    .line 273
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 279
    :cond_1
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->popNum()D

    move-result-wide v2

    aput-wide v2, p2, v0

    .line 280
    aget-wide v2, p2, v0

    iget-object v4, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->range:[[D

    aget-object v4, v4, v0

    aget-wide v4, v4, v6

    cmpg-double v2, v2, v4

    if-gez v2, :cond_3

    .line 281
    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->range:[[D

    aget-object v2, v2, v0

    aget-wide v2, v2, v6

    aput-wide v2, p2, v0

    .line 278
    :cond_2
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 282
    :cond_3
    aget-wide v2, p2, v0

    iget-object v4, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->range:[[D

    aget-object v4, v4, v0

    aget-wide v4, v4, v7

    cmpl-double v2, v2, v4

    if-lez v2, :cond_2

    .line 283
    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction;->range:[[D

    aget-object v2, v2, v0

    aget-wide v2, v2, v7

    aput-wide v2, p2, v0

    goto :goto_2
.end method
