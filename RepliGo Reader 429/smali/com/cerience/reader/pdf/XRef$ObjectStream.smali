.class Lcom/cerience/reader/pdf/XRef$ObjectStream;
.super Ljava/lang/Object;
.source "XRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/XRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ObjectStream"
.end annotation


# instance fields
.field private nObjects:I

.field private objNums:[I

.field private objStrNum:I

.field private objs:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;I)V
    .locals 20
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "objStrNumA"    # I

    .prologue
    .line 114
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 121
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objStrNum:I

    .line 122
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    .line 123
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objs:[Ljava/lang/Object;

    .line 124
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objNums:[I

    .line 126
    new-instance v3, Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objStrNum:I

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v17

    .local v17, "objStr":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFStream;

    .line 127
    if-nez v3, :cond_1

    .line 200
    .end local v17    # "objStr":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-void

    .restart local v17    # "objStr":Ljava/lang/Object;
    :cond_1
    move-object/from16 v3, v17

    .line 131
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    const-string v4, "/N"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .local v15, "obj1":Ljava/lang/Object;
    instance-of v3, v15, Ljava/lang/Integer;

    .line 132
    if-eqz v3, :cond_0

    .line 135
    check-cast v15, Ljava/lang/Integer;

    .end local v15    # "obj1":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    .line 136
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    if-lez v3, :cond_0

    move-object/from16 v3, v17

    .line 140
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    const-string v4, "/First"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .restart local v15    # "obj1":Ljava/lang/Object;
    instance-of v3, v15, Ljava/lang/Integer;

    .line 141
    if-eqz v3, :cond_0

    move-object v3, v15

    .line 144
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 145
    .local v7, "first":I
    if-ltz v7, :cond_0

    .line 149
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    new-array v3, v3, [Ljava/lang/Object;

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objs:[Ljava/lang/Object;

    .line 150
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    new-array v3, v3, [I

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objNums:[I

    .line 151
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    new-array v0, v3, [I

    move-object/from16 v18, v0

    .local v18, "offsets":[I
    move-object/from16 v3, v17

    .line 154
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 156
    new-instance v2, Lcom/cerience/reader/pdf/EmbedStream;

    move-object/from16 v3, v17

    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/EmbedStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/Lexer;Lcom/cerience/reader/pdf/PDFDict;ZI)V

    .line 157
    .local v2, "str":Lcom/cerience/reader/pdf/PDFStream;
    new-instance v19, Lcom/cerience/reader/pdf/Parser;

    new-instance v3, Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p1

    invoke-direct {v3, v0, v2}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    const/4 v4, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v3, v4}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 158
    .local v19, "parser":Lcom/cerience/reader/pdf/Parser;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    if-lt v14, v3, :cond_3

    .line 175
    :cond_2
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 176
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 181
    move v14, v7

    :goto_2
    const/4 v3, 0x0

    aget v3, v18, v3

    if-lt v14, v3, :cond_8

    .line 186
    const/4 v14, 0x0

    :goto_3
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    if-lt v14, v3, :cond_9

    .line 199
    check-cast v17, Lcom/cerience/reader/pdf/PDFStream;

    .end local v17    # "objStr":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_0

    .line 159
    .restart local v17    # "objStr":Ljava/lang/Object;
    :cond_3
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v15

    .line 160
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v16

    .line 161
    .local v16, "obj2":Ljava/lang/Object;
    instance-of v3, v15, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    move-object/from16 v0, v16

    instance-of v3, v0, Ljava/lang/Integer;

    if-nez v3, :cond_5

    .line 162
    :cond_4
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 163
    check-cast v17, Lcom/cerience/reader/pdf/PDFStream;

    .end local v17    # "objStr":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_0

    .line 166
    .restart local v17    # "objStr":Ljava/lang/Object;
    :cond_5
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objNums:[I

    move-object v3, v15

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v4, v14

    .line 167
    check-cast v16, Ljava/lang/Integer;

    .end local v16    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v18, v14

    .line 168
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objNums:[I

    aget v3, v3, v14

    if-ltz v3, :cond_6

    aget v3, v18, v14

    if-ltz v3, :cond_6

    .line 169
    if-lez v14, :cond_7

    aget v3, v18, v14

    add-int/lit8 v4, v14, -0x1

    aget v4, v18, v4

    if-ge v3, v4, :cond_7

    .line 170
    :cond_6
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 171
    check-cast v17, Lcom/cerience/reader/pdf/PDFStream;

    .end local v17    # "objStr":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_0

    .line 158
    .restart local v17    # "objStr":Ljava/lang/Object;
    :cond_7
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_8
    move-object/from16 v3, v17

    .line 182
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 181
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 187
    :cond_9
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    add-int/lit8 v3, v3, -0x1

    if-ne v14, v3, :cond_b

    .line 188
    new-instance v2, Lcom/cerience/reader/pdf/EmbedStream;

    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 v9, v17

    check-cast v9, Lcom/cerience/reader/pdf/PDFStream;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v8, v2

    invoke-direct/range {v8 .. v13}, Lcom/cerience/reader/pdf/EmbedStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/Lexer;Lcom/cerience/reader/pdf/PDFDict;ZI)V

    .line 193
    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :goto_4
    new-instance v19, Lcom/cerience/reader/pdf/Parser;

    .end local v19    # "parser":Lcom/cerience/reader/pdf/Parser;
    new-instance v3, Lcom/cerience/reader/pdf/Lexer;

    move-object/from16 v0, p1

    invoke-direct {v3, v0, v2}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    const/4 v4, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v3, v4}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 194
    .restart local v19    # "parser":Lcom/cerience/reader/pdf/Parser;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objs:[Ljava/lang/Object;

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v3, v14

    .line 195
    :cond_a
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_a

    .line 196
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 186
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_3

    .line 190
    :cond_b
    new-instance v2, Lcom/cerience/reader/pdf/EmbedStream;

    .end local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 v9, v17

    check-cast v9, Lcom/cerience/reader/pdf/PDFStream;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    .line 191
    add-int/lit8 v3, v14, 0x1

    aget v3, v18, v3

    aget v4, v18, v14

    sub-int v13, v3, v4

    move-object v8, v2

    .line 190
    invoke-direct/range {v8 .. v13}, Lcom/cerience/reader/pdf/EmbedStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/Lexer;Lcom/cerience/reader/pdf/PDFDict;ZI)V

    .restart local v2    # "str":Lcom/cerience/reader/pdf/PDFStream;
    goto :goto_4
.end method


# virtual methods
.method getObject(II)Ljava/lang/Object;
    .locals 1
    .param p1, "objIdx"    # I
    .param p2, "objNum"    # I

    .prologue
    .line 205
    if-ltz p1, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->nObjects:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objNums:[I

    aget v0, v0, p1

    if-eq p2, v0, :cond_1

    .line 206
    :cond_0
    const/4 v0, 0x0

    .line 208
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef$ObjectStream;->objs:[Ljava/lang/Object;

    aget-object v0, v0, p1

    goto :goto_0
.end method
