.class Lcom/cerience/reader/cpdf/DefaultAppearance;
.super Ljava/lang/Object;
.source "DefaultAppearance.java"


# instance fields
.field private fontName:Ljava/lang/String;

.field private fontSize:Ljava/lang/Float;

.field private leading:Ljava/lang/Integer;

.field private parsedString:Ljava/lang/String;

.field private textColor:Lcom/cerience/reader/cpdf/PdfColor;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method private setDefaults()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 98
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v0, :cond_0

    .line 99
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, v2}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontSize:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 101
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontSize:Ljava/lang/Float;

    .line 102
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontName:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 103
    const-string v0, "Helvetica"

    iput-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontName:Ljava/lang/String;

    .line 104
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->leading:Ljava/lang/Integer;

    if-nez v0, :cond_3

    .line 105
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->leading:Ljava/lang/Integer;

    .line 106
    :cond_3
    return-void
.end method


# virtual methods
.method getFontName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontName:Ljava/lang/String;

    return-object v0
.end method

.method getFontSize()Ljava/lang/Float;
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontSize:Ljava/lang/Float;

    return-object v0
.end method

.method getLeading()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->leading:Ljava/lang/Integer;

    return-object v0
.end method

.method getParsedString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->parsedString:Ljava/lang/String;

    return-object v0
.end method

.method getTextColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
.end method

.method parse(Ljava/lang/String;)V
    .locals 20
    .param p1, "appearances"    # Ljava/lang/String;

    .prologue
    .line 47
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/cpdf/DefaultAppearance;->parsedString:Ljava/lang/String;

    .line 49
    :try_start_0
    new-instance v17, Lcom/cerience/reader/cpdf/GraphicsParser;

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/GraphicsParser;-><init>(Ljava/lang/String;)V

    .line 50
    .local v17, "parser":Lcom/cerience/reader/cpdf/GraphicsParser;
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/cpdf/GraphicsParser;->getNextCommand()Lcom/cerience/reader/cpdf/GraphicsCommand;

    move-result-object v10

    .line 51
    .local v10, "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    :goto_0
    if-nez v10, :cond_1

    .line 87
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v2, :cond_0

    .line 89
    new-instance v2, Lcom/cerience/reader/cpdf/PdfColor;

    const/high16 v3, -0x1000000

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 95
    .end local v10    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    .end local v17    # "parser":Lcom/cerience/reader/cpdf/GraphicsParser;
    :cond_0
    :goto_1
    return-void

    .line 52
    .restart local v10    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    .restart local v17    # "parser":Lcom/cerience/reader/cpdf/GraphicsParser;
    :cond_1
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getOperation()Ljava/lang/String;

    move-result-object v16

    .line 53
    .local v16, "op":Ljava/lang/String;
    const-string v2, "rg"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 55
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v9

    .line 56
    .local v9, "blue":Ljava/lang/Object;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v13

    .line 57
    .local v13, "green":Ljava/lang/Object;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v18

    .line 58
    .local v18, "red":Ljava/lang/Object;
    new-instance v2, Lcom/cerience/reader/cpdf/PdfColor;

    move-object/from16 v0, v18

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    check-cast v18, Ljava/lang/Integer;

    .end local v18    # "red":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    .line 59
    :goto_2
    float-to-double v3, v3

    instance-of v5, v13, Ljava/lang/Integer;

    if-eqz v5, :cond_4

    check-cast v13, Ljava/lang/Integer;

    .end local v13    # "green":Ljava/lang/Object;
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-float v5, v5

    .line 60
    :goto_3
    float-to-double v5, v5

    instance-of v7, v9, Ljava/lang/Integer;

    if-eqz v7, :cond_5

    check-cast v9, Ljava/lang/Integer;

    .end local v9    # "blue":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-float v7, v7

    .line 61
    :goto_4
    float-to-double v7, v7

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(DDD)V

    .line 58
    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 85
    :cond_2
    :goto_5
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/cpdf/GraphicsParser;->getNextCommand()Lcom/cerience/reader/cpdf/GraphicsCommand;

    move-result-object v10

    goto :goto_0

    .line 58
    .restart local v9    # "blue":Ljava/lang/Object;
    .restart local v13    # "green":Ljava/lang/Object;
    .restart local v18    # "red":Ljava/lang/Object;
    :cond_3
    check-cast v18, Ljava/lang/Float;

    .line 59
    .end local v18    # "red":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Float;->floatValue()F

    move-result v3

    goto :goto_2

    :cond_4
    check-cast v13, Ljava/lang/Float;

    .line 60
    .end local v13    # "green":Ljava/lang/Object;
    invoke-virtual {v13}, Ljava/lang/Float;->floatValue()F

    move-result v5

    goto :goto_3

    :cond_5
    check-cast v9, Ljava/lang/Float;

    .line 61
    .end local v9    # "blue":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v7

    goto :goto_4

    .line 65
    :cond_6
    const-string v2, "g"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 66
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v15

    .line 67
    .local v15, "obj":Ljava/lang/Object;
    instance-of v2, v15, Ljava/lang/Integer;

    if-eqz v2, :cond_7

    check-cast v15, Ljava/lang/Integer;

    .end local v15    # "obj":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    .line 68
    :goto_6
    const/high16 v3, 0x437f0000    # 255.0f

    .line 67
    mul-float/2addr v2, v3

    float-to-int v12, v2

    .line 69
    .local v12, "gray":I
    new-instance v2, Lcom/cerience/reader/cpdf/PdfColor;

    const/high16 v3, -0x1000000

    shl-int/lit8 v4, v12, 0x10

    or-int/2addr v3, v4

    shl-int/lit8 v4, v12, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v12

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->textColor:Lcom/cerience/reader/cpdf/PdfColor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    .line 91
    .end local v10    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    .end local v12    # "gray":I
    .end local v16    # "op":Ljava/lang/String;
    .end local v17    # "parser":Lcom/cerience/reader/cpdf/GraphicsParser;
    :catch_0
    move-exception v11

    .line 93
    .local v11, "e":Ljava/lang/Exception;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->setDefaults()V

    goto/16 :goto_1

    .line 67
    .end local v11    # "e":Ljava/lang/Exception;
    .restart local v10    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    .restart local v15    # "obj":Ljava/lang/Object;
    .restart local v16    # "op":Ljava/lang/String;
    .restart local v17    # "parser":Lcom/cerience/reader/cpdf/GraphicsParser;
    :cond_7
    :try_start_1
    check-cast v15, Ljava/lang/Float;

    .line 68
    .end local v15    # "obj":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v2

    goto :goto_6

    .line 73
    :cond_8
    const-string v2, "Tf"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 74
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v19

    .line 75
    .local v19, "size":Ljava/lang/Object;
    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_9

    check-cast v19, Ljava/lang/Integer;

    .end local v19    # "size":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    :goto_7
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontSize:Ljava/lang/Float;

    .line 76
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 77
    .local v14, "name":Ljava/lang/String;
    const-string v2, "/"

    invoke-virtual {v14, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 78
    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->fontName:Ljava/lang/String;

    goto/16 :goto_5

    .line 75
    .end local v14    # "name":Ljava/lang/String;
    .restart local v19    # "size":Ljava/lang/Object;
    :cond_9
    check-cast v19, Ljava/lang/Float;

    .end local v19    # "size":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Float;->floatValue()F

    move-result v2

    goto :goto_7

    .line 80
    :cond_a
    const-string v2, "TL"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 81
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getPrevOperand()Ljava/lang/Object;

    move-result-object v19

    .line 82
    .restart local v19    # "size":Ljava/lang/Object;
    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_b

    check-cast v19, Ljava/lang/Integer;

    .end local v19    # "size":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    .line 83
    :goto_8
    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 82
    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/DefaultAppearance;->leading:Ljava/lang/Integer;

    goto/16 :goto_5

    .restart local v19    # "size":Ljava/lang/Object;
    :cond_b
    check-cast v19, Ljava/lang/Float;

    .line 83
    .end local v19    # "size":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Float;->floatValue()F
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result v2

    goto :goto_8
.end method
