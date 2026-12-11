.class public Lcom/cerience/reader/pdf/Annot;
.super Ljava/lang/Object;
.source "Annot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/Annot$NextLineParams;
    }
.end annotation


# static fields
.field private static final annotFlagHidden:I = 0x2

.field private static final annotFlagNoRotate:I = 0x10

.field private static final annotFlagNoView:I = 0x20

.field private static final annotFlagPrint:I = 0x4

.field private static final bezierCircle:D = 0.55228475

.field private static final fieldFlagComb:I = 0x1000000

.field private static final fieldFlagCombo:I = 0x20000

.field private static final fieldFlagCommitOnSelChange:I = 0x4000000

.field private static final fieldFlagDoNotScroll:I = 0x800000

.field private static final fieldFlagDoNotSpellCheck:I = 0x400000

.field private static final fieldFlagEdit:I = 0x40000

.field private static final fieldFlagFileSelect:I = 0x100000

.field private static final fieldFlagMultiSelect:I = 0x200000

.field private static final fieldFlagMultiline:I = 0x1000

.field private static final fieldFlagNoExport:I = 0x4

.field private static final fieldFlagNoToggleToOff:I = 0x4000

.field private static final fieldFlagPassword:I = 0x2000

.field private static final fieldFlagPushbutton:I = 0x10000

.field private static final fieldFlagRadio:I = 0x8000

.field private static final fieldFlagRadiosInUnison:I = 0x2000000

.field private static final fieldFlagReadOnly:I = 0x1

.field private static final fieldFlagRequired:I = 0x2

.field private static final fieldFlagRichText:I = 0x2000000

.field private static final fieldFlagSort:I = 0x80000

.field private static final fieldQuadCenter:I = 0x1

.field private static final fieldQuadLeft:I = 0x0

.field private static final fieldQuadRight:I = 0x2


# instance fields
.field private annotDict:Lcom/cerience/reader/pdf/PDFDict;

.field private appearBuf:Ljava/lang/StringBuffer;

.field private appearance:Ljava/lang/Object;

.field private borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

.field private flags:I

.field private quadPoints:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/PDFRectangle;",
            ">;"
        }
    .end annotation
.end field

.field private ref:Lcom/cerience/reader/pdf/PDFRef;

.field private type:Ljava/lang/String;

.field private xMax:F

.field private xMin:F

.field private xref:Lcom/cerience/reader/pdf/XRef;

.field private yMax:F

.field private yMin:F


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 39
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "acroForm"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p4, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 99
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 112
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 113
    move-object/from16 v0, p4

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 114
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->type:Ljava/lang/String;

    .line 115
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    .line 116
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    .line 120
    const-string v5, "/Subtype"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .local v24, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_0

    move-object/from16 v5, v24

    .line 121
    check-cast v5, Ljava/lang/String;

    const-string v35, "/"

    move-object/from16 v0, v35

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 122
    check-cast v24, Ljava/lang/String;

    .end local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->type:Ljava/lang/String;

    .line 127
    :cond_0
    const-string v5, "/Rect"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_f

    move-object/from16 v5, v24

    .line 128
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/16 v35, 0x4

    move/from16 v0, v35

    if-ne v5, v0, :cond_f

    .line 129
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move-object/from16 v5, v24

    .line 130
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v35, 0x0

    move/from16 v0, v35

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    .local v25, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_1

    .line 131
    check-cast v25, Ljava/lang/Number;

    .end local v25    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->floatValue()F

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    :cond_1
    move-object/from16 v5, v24

    .line 133
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v35, 0x1

    move/from16 v0, v35

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_2

    .line 134
    check-cast v25, Ljava/lang/Number;

    .end local v25    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->floatValue()F

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    :cond_2
    move-object/from16 v5, v24

    .line 136
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    const/16 v35, 0x2

    move/from16 v0, v35

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_3

    .line 137
    check-cast v25, Ljava/lang/Number;

    .end local v25    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->floatValue()F

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    .line 139
    :cond_3
    check-cast v24, Lcom/cerience/reader/pdf/PDFArray;

    .end local v24    # "obj1":Ljava/lang/Object;
    const/4 v5, 0x3

    move-object/from16 v0, v24

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_4

    move-object/from16 v5, v25

    .line 140
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    .line 142
    :cond_4
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move/from16 v35, v0

    cmpl-float v5, v5, v35

    if-lez v5, :cond_5

    .line 143
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v28, v0

    .local v28, "t":F
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v0, v28

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Annot;->xMax:F

    .line 145
    .end local v28    # "t":F
    :cond_5
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move/from16 v35, v0

    cmpl-float v5, v5, v35

    if-lez v5, :cond_6

    .line 146
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v28, v0

    .restart local v28    # "t":F
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v0, v28

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Annot;->yMax:F

    .line 154
    .end local v28    # "t":F
    :cond_6
    const-string v5, "/F"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Integer;

    if-eqz v5, :cond_10

    .line 155
    check-cast v24, Ljava/lang/Integer;

    .end local v24    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v24 .. v24}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->flags:I

    .line 162
    :goto_0
    const/4 v6, 0x1

    .line 163
    .local v6, "borderType":I
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    .line 164
    .local v7, "borderWidth":D
    const/4 v9, 0x0

    .line 165
    .local v9, "borderDash":[D
    const-wide/16 v10, 0x0

    .line 166
    .local v10, "borderR":D
    const-wide/16 v12, 0x0

    .line 167
    .local v12, "borderG":D
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 168
    .local v14, "borderB":D
    const-string v5, "/BS"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_17

    move-object/from16 v20, v24

    .line 169
    check-cast v20, Lcom/cerience/reader/pdf/PDFDict;

    .line 170
    .local v20, "d":Lcom/cerience/reader/pdf/PDFDict;
    const-string v5, "/S"

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_7

    .line 171
    const-string v5, "/S"

    move-object/from16 v0, v24

    if-ne v0, v5, :cond_11

    .line 172
    const/4 v6, 0x1

    .line 183
    :cond_7
    :goto_1
    const-string v5, "/W"

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_8

    .line 184
    check-cast v24, Ljava/lang/Number;

    .end local v24    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v24 .. v24}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    .line 186
    :cond_8
    const-string v5, "/D"

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_9

    move-object/from16 v16, v24

    .line 187
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .line 188
    .local v16, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    new-array v9, v5, [D

    .line 189
    const/16 v21, 0x0

    .local v21, "i":I
    :goto_2
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    move/from16 v0, v21

    if-lt v0, v5, :cond_15

    .line 225
    .end local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v20    # "d":Lcom/cerience/reader/pdf/PDFDict;
    .end local v21    # "i":I
    :cond_9
    :goto_3
    const-string v5, "/C"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_c

    move-object/from16 v5, v24

    .line 226
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/16 v35, 0x3

    move/from16 v0, v35

    if-ne v5, v0, :cond_c

    move-object/from16 v16, v24

    .line 227
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .line 228
    .restart local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v5, 0x0

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_a

    .line 229
    check-cast v24, Ljava/lang/Number;

    .end local v24    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v24 .. v24}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    .line 231
    :cond_a
    const/4 v5, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_b

    .line 232
    check-cast v24, Ljava/lang/Number;

    .end local v24    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v24 .. v24}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    .line 234
    :cond_b
    const/4 v5, 0x2

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    .restart local v24    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_c

    move-object/from16 v5, v24

    .line 235
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v14

    .line 238
    .end local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_c
    new-instance v5, Lcom/cerience/reader/pdf/AnnotBorderStyle;

    .line 239
    invoke-direct/range {v5 .. v15}, Lcom/cerience/reader/pdf/AnnotBorderStyle;-><init>(ID[DDDD)V

    .line 238
    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    .line 243
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    .line 244
    const-string v5, "/AP"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v18

    .local v18, "apObj":Ljava/lang/Object;
    move-object/from16 v0, v18

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_d

    .line 245
    const-string v5, "/AS"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .local v19, "asObj":Ljava/lang/Object;
    move-object/from16 v0, v19

    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_1b

    move-object/from16 v5, v19

    .line 246
    check-cast v5, Ljava/lang/String;

    const-string v35, "/"

    move-object/from16 v0, v35

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 247
    check-cast v18, Lcom/cerience/reader/pdf/PDFDict;

    .end local v18    # "apObj":Ljava/lang/Object;
    const-string v5, "/N"

    move-object/from16 v0, v18

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_d

    move-object/from16 v5, v24

    .line 248
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    check-cast v19, Ljava/lang/String;

    .end local v19    # "asObj":Ljava/lang/Object;
    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFRef;

    .line 249
    if-eqz v5, :cond_d

    .line 250
    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    .line 260
    :cond_d
    :goto_4
    const-string v5, "/QuadPoints"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_e

    move-object/from16 v5, v24

    .line 261
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    rem-int/lit8 v5, v5, 0x8

    if-nez v5, :cond_e

    .line 262
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/cerience/reader/pdf/Annot;->quadPoints:Ljava/util/Vector;

    move-object/from16 v16, v24

    .line 263
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .line 264
    .restart local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v23

    .line 265
    .local v23, "length":I
    const/16 v21, 0x0

    .line 266
    .restart local v21    # "i":I
    :goto_5
    move/from16 v0, v21

    move/from16 v1, v23

    if-lt v0, v1, :cond_1c

    .line 287
    .end local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v21    # "i":I
    .end local v23    # "length":I
    :cond_e
    move-object/from16 v0, p3

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->annotDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 288
    return-void

    .line 149
    .end local v6    # "borderType":I
    .end local v7    # "borderWidth":D
    .end local v9    # "borderDash":[D
    .end local v10    # "borderR":D
    .end local v12    # "borderG":D
    .end local v14    # "borderB":D
    .end local v25    # "obj2":Ljava/lang/Object;
    :cond_f
    new-instance v5, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v35, "Bad bounding box for annotation"

    move-object/from16 v0, v35

    invoke-direct {v5, v0}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 157
    .restart local v25    # "obj2":Ljava/lang/Object;
    :cond_10
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/pdf/Annot;->flags:I

    goto/16 :goto_0

    .line 173
    .restart local v6    # "borderType":I
    .restart local v7    # "borderWidth":D
    .restart local v9    # "borderDash":[D
    .restart local v10    # "borderR":D
    .restart local v12    # "borderG":D
    .restart local v14    # "borderB":D
    .restart local v20    # "d":Lcom/cerience/reader/pdf/PDFDict;
    :cond_11
    const-string v5, "/D"

    move-object/from16 v0, v24

    if-ne v0, v5, :cond_12

    .line 174
    const/4 v6, 0x2

    .line 175
    goto/16 :goto_1

    :cond_12
    const-string v5, "/B"

    move-object/from16 v0, v24

    if-ne v0, v5, :cond_13

    .line 176
    const/4 v6, 0x3

    .line 177
    goto/16 :goto_1

    :cond_13
    const-string v5, "/I"

    move-object/from16 v0, v24

    if-ne v0, v5, :cond_14

    .line 178
    const/4 v6, 0x4

    .line 179
    goto/16 :goto_1

    :cond_14
    const-string v5, "/U"

    move-object/from16 v0, v24

    if-ne v0, v5, :cond_7

    .line 180
    const/4 v6, 0x5

    goto/16 :goto_1

    .line 190
    .restart local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v21    # "i":I
    :cond_15
    move-object/from16 v0, v16

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_16

    move-object/from16 v5, v24

    .line 191
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v35

    aput-wide v35, v9, v21

    .line 189
    :goto_6
    add-int/lit8 v21, v21, 0x1

    goto/16 :goto_2

    .line 193
    :cond_16
    const-wide/high16 v35, 0x3ff0000000000000L    # 1.0

    aput-wide v35, v9, v21

    goto :goto_6

    .line 198
    .end local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v20    # "d":Lcom/cerience/reader/pdf/PDFDict;
    .end local v21    # "i":I
    :cond_17
    const-string v5, "/Border"

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_9

    move-object/from16 v16, v24

    .line 199
    check-cast v16, Lcom/cerience/reader/pdf/PDFArray;

    .line 200
    .restart local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/16 v35, 0x3

    move/from16 v0, v35

    if-lt v5, v0, :cond_9

    .line 201
    const/4 v5, 0x2

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_18

    move-object/from16 v5, v24

    .line 202
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    .line 204
    :cond_18
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/16 v35, 0x4

    move/from16 v0, v35

    if-lt v5, v0, :cond_9

    .line 205
    const/4 v5, 0x3

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_1a

    .line 206
    move-object/from16 v17, v16

    .line 207
    .local v17, "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v6, 0x2

    .line 208
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    new-array v9, v5, [D

    .line 209
    const/16 v21, 0x0

    .restart local v21    # "i":I
    :goto_7
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    move/from16 v0, v21

    if-ge v0, v5, :cond_9

    .line 210
    move-object/from16 v0, v17

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_19

    move-object/from16 v5, v24

    .line 211
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v35

    aput-wide v35, v9, v21

    .line 209
    :goto_8
    add-int/lit8 v21, v21, 0x1

    goto :goto_7

    .line 213
    :cond_19
    const-wide/high16 v35, 0x3ff0000000000000L    # 1.0

    aput-wide v35, v9, v21

    goto :goto_8

    .line 219
    .end local v17    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    .end local v21    # "i":I
    :cond_1a
    const-wide/16 v7, 0x0

    goto/16 :goto_3

    .line 254
    .end local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v18    # "apObj":Ljava/lang/Object;
    .restart local v19    # "asObj":Ljava/lang/Object;
    :cond_1b
    check-cast v18, Lcom/cerience/reader/pdf/PDFDict;

    .end local v18    # "apObj":Ljava/lang/Object;
    const-string v5, "/N"

    move-object/from16 v0, v18

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v0, v24

    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_d

    .line 255
    move-object/from16 v0, v24

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    goto/16 :goto_4

    .line 269
    .end local v19    # "asObj":Ljava/lang/Object;
    .restart local v16    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v21    # "i":I
    .restart local v23    # "length":I
    :cond_1c
    const v34, 0x7fffffff

    .local v34, "yMin":I
    move/from16 v31, v34

    .line 270
    .local v31, "xMin":I
    const/high16 v33, -0x80000000

    .local v33, "yMax":I
    move/from16 v30, v33

    .line 271
    .local v30, "xMax":I
    const/16 v32, 0x0

    .local v32, "y":I
    move/from16 v29, v32

    .line 272
    .local v29, "x":I
    const/16 v26, 0x0

    .local v26, "pt":I
    move/from16 v22, v21

    .end local v21    # "i":I
    .local v22, "i":I
    :goto_9
    const/4 v5, 0x4

    move/from16 v0, v26

    if-lt v0, v5, :cond_1d

    .line 282
    new-instance v27, Lcom/cerience/reader/pdf/PDFRectangle;

    move-object/from16 v0, v27

    move/from16 v1, v31

    move/from16 v2, v34

    move/from16 v3, v30

    move/from16 v4, v33

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>(IIII)V

    .line 283
    .local v27, "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Annot;->quadPoints:Ljava/util/Vector;

    move-object/from16 v0, v27

    invoke-virtual {v5, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    move/from16 v21, v22

    .end local v22    # "i":I
    .restart local v21    # "i":I
    goto/16 :goto_5

    .line 273
    .end local v21    # "i":I
    .end local v27    # "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    .restart local v22    # "i":I
    :cond_1d
    add-int/lit8 v21, v22, 0x1

    .end local v22    # "i":I
    .restart local v21    # "i":I
    move-object/from16 v0, v16

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_1e

    .line 274
    check-cast v25, Ljava/lang/Number;

    .end local v25    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v35

    const-wide/high16 v37, 0x4059000000000000L    # 100.0

    mul-double v35, v35, v37

    move-wide/from16 v0, v35

    double-to-int v0, v0

    move/from16 v29, v0

    .line 275
    :cond_1e
    add-int/lit8 v22, v21, 0x1

    .end local v21    # "i":I
    .restart local v22    # "i":I
    move-object/from16 v0, v16

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v25

    .restart local v25    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_1f

    move-object/from16 v5, v25

    .line 276
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v35

    const-wide/high16 v37, 0x4059000000000000L    # 100.0

    mul-double v35, v35, v37

    move-wide/from16 v0, v35

    double-to-int v0, v0

    move/from16 v32, v0

    .line 277
    :cond_1f
    move/from16 v0, v29

    move/from16 v1, v31

    if-ge v0, v1, :cond_20

    move/from16 v31, v29

    .line 278
    :cond_20
    move/from16 v0, v29

    move/from16 v1, v30

    if-le v0, v1, :cond_21

    move/from16 v30, v29

    .line 279
    :cond_21
    move/from16 v0, v32

    move/from16 v1, v34

    if-ge v0, v1, :cond_22

    move/from16 v34, v32

    .line 280
    :cond_22
    move/from16 v0, v32

    move/from16 v1, v33

    if-le v0, v1, :cond_23

    move/from16 v33, v32

    .line 272
    :cond_23
    add-int/lit8 v26, v26, 0x1

    goto/16 :goto_9
.end method


# virtual methods
.method draw(Lcom/cerience/reader/pdf/Gfx;Z)V
    .locals 10
    .param p1, "gfx"    # Lcom/cerience/reader/pdf/Gfx;
    .param p2, "printing"    # Z

    .prologue
    .line 1362
    iget v0, p0, Lcom/cerience/reader/pdf/Annot;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    if-eqz p2, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/Annot;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    :cond_0
    if-nez p2, :cond_2

    iget v0, p0, Lcom/cerience/reader/pdf/Annot;->flags:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_2

    .line 1379
    :cond_1
    :goto_0
    return-void

    .line 1367
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->type:Ljava/lang/String;

    const-string v2, "/Link"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 1369
    .local v9, "isLink":Z
    if-nez v9, :cond_1

    .line 1370
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_4

    .line 1371
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v1

    .line 1375
    .local v1, "obj":Ljava/lang/Object;
    :goto_1
    if-nez v1, :cond_3

    .line 1376
    iget-object v1, p0, Lcom/cerience/reader/pdf/Annot;->quadPoints:Ljava/util/Vector;

    .line 1377
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->type:Ljava/lang/String;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    iget v4, p0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    iget v5, p0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    iget v6, p0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    iget v7, p0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v8

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/Gfx;->drawAnnot(Ljava/lang/Object;Ljava/lang/String;Lcom/cerience/reader/pdf/AnnotBorderStyle;FFFFI)V

    goto :goto_0

    .line 1373
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    .restart local v1    # "obj":Ljava/lang/Object;
    goto :goto_1
.end method

.method drawCircle(DDDZ)V
    .locals 6
    .param p1, "cx"    # D
    .param p3, "cy"    # D
    .param p5, "r"    # D
    .param p7, "fill"    # Z

    .prologue
    const-wide v4, 0x3fe1ac51116a8b8fL    # 0.55228475

    .line 1284
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    add-double v2, p1, p5

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " m\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1285
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    add-double v2, p1, p5

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-double v2, v4, p5

    add-double/2addr v2, p3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1286
    mul-double v2, v4, p5

    add-double/2addr v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1287
    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " c\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1285
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1288
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    mul-double v2, v4, p5

    sub-double v2, p1, v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1289
    sub-double v2, p1, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-double v2, v4, p5

    add-double/2addr v2, p3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1290
    sub-double v2, p1, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " c\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1288
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1291
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    sub-double v2, p1, p5

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-double v2, v4, p5

    sub-double v2, p3, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1292
    mul-double v2, v4, p5

    sub-double v2, p1, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1293
    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " c\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1291
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1294
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    mul-double v2, v4, p5

    add-double/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-double v2, p3, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1295
    add-double v2, p1, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-double v2, v4, p5

    sub-double v2, p3, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1296
    add-double v2, p1, p5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " c\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1297
    iget-object v1, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    if-eqz p7, :cond_0

    const-string v0, "f\n"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1298
    return-void

    .line 1297
    :cond_0
    const-string v0, "s\n"

    goto :goto_0
.end method

.method drawCircleBottomRight(DDD)V
    .locals 6
    .param p1, "cx"    # D
    .param p3, "cy"    # D
    .param p5, "r"    # D

    .prologue
    .line 1325
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    div-double v0, p5, v2

    .line 1326
    .local v0, "r2":D
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    sub-double v4, p1, v0

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " m\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1327
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    sub-double v4, p1, v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1328
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    sub-double v4, p3, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1329
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    add-double/2addr v4, p1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1330
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    sub-double v4, p3, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1331
    add-double v4, p1, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " c\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1327
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1332
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    add-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1333
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    sub-double v4, p3, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1334
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    add-double/2addr v4, p1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1335
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    add-double/2addr v4, p3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1336
    add-double v4, p1, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " c\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1332
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1337
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "S\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1338
    return-void
.end method

.method drawCircleTopLeft(DDD)V
    .locals 6
    .param p1, "cx"    # D
    .param p3, "cy"    # D
    .param p5, "r"    # D

    .prologue
    .line 1305
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    div-double v0, p5, v2

    .line 1306
    .local v0, "r2":D
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    add-double v4, p1, v0

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " m\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1307
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    add-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1308
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    add-double/2addr v4, p3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1309
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    sub-double v4, p1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1310
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    add-double/2addr v4, p3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1311
    sub-double v4, p1, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " c\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1307
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1312
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    sub-double v4, p1, v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1313
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    add-double/2addr v4, p3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1314
    const-wide v4, 0x3ff8d62888b545c8L    # 1.55228475

    mul-double/2addr v4, v0

    sub-double v4, p1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1315
    const-wide v4, 0x3fdca75ddd2ae8e2L    # 0.44771525

    mul-double/2addr v4, v0

    sub-double v4, p3, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1316
    sub-double v4, p1, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-double v4, p3, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " c\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1312
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1317
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "S\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1318
    return-void
.end method

.method drawListBox([Ljava/lang/String;[ZIILjava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;I)V
    .locals 32
    .param p1, "text"    # [Ljava/lang/String;
    .param p2, "selection"    # [Z
    .param p3, "nOptions"    # I
    .param p4, "topIdx"    # I
    .param p5, "da"    # Ljava/lang/String;
    .param p6, "fontDict"    # Lcom/cerience/reader/pdf/GfxFontDict;
    .param p7, "quadding"    # I

    .prologue
    .line 1041
    const/16 v16, -0x1

    .local v16, "tmPos":I
    move/from16 v15, v16

    .line 1042
    .local v15, "tfPos":I
    if-eqz p5, :cond_d

    .line 1043
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 1044
    .local v7, "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v13, 0x0

    .line 1045
    .local v13, "i":I
    :cond_0
    :goto_0
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-lt v13, v0, :cond_6

    .line 1057
    const/4 v13, 0x2

    :goto_1
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v26

    move/from16 v0, v26

    if-lt v13, v0, :cond_a

    .line 1069
    .end local v13    # "i":I
    :goto_2
    const/4 v8, 0x0

    .line 1070
    .local v8, "font":Lcom/cerience/reader/pdf/GfxFont;
    const-wide/16 v9, 0x0

    .line 1071
    .local v9, "fontSize":D
    if-ltz v15, :cond_f

    .line 1072
    invoke-virtual {v7, v15}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    .line 1073
    .local v17, "tok":Ljava/lang/String;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v26

    const/16 v27, 0x1

    move/from16 v0, v26

    move/from16 v1, v27

    if-lt v0, v1, :cond_e

    const/16 v26, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v26

    const/16 v27, 0x2f

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_e

    .line 1074
    if-eqz p6, :cond_1

    move-object/from16 v0, p6

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxFontDict;->lookup(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v8

    if-nez v8, :cond_2

    .line 1075
    :cond_1
    const/16 v26, -0x1

    const-string v27, "Unknown font in field\'s DA string"

    invoke-static/range {v26 .. v27}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1080
    :cond_2
    :goto_3
    add-int/lit8 v26, v15, 0x1

    move/from16 v0, v26

    invoke-virtual {v7, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v17

    .end local v17    # "tok":Ljava/lang/String;
    check-cast v17, Ljava/lang/String;

    .line 1081
    .restart local v17    # "tok":Ljava/lang/String;
    invoke-static/range {v17 .. v17}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 1087
    .end local v17    # "tok":Ljava/lang/String;
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v3

    .line 1090
    .local v3, "border":D
    const-wide/16 v26, 0x0

    cmpl-double v26, v9, v26

    if-nez v26, :cond_4

    .line 1091
    const-wide/16 v20, 0x0

    .line 1092
    .local v20, "wMax":D
    const/4 v13, 0x0

    .restart local v13    # "i":I
    :goto_5
    move/from16 v0, p3

    if-lt v13, v0, :cond_10

    .line 1107
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move/from16 v26, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v27, v0

    sub-float v26, v26, v27

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    mul-double v28, v28, v3

    sub-double v9, v26, v28

    .line 1108
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move/from16 v26, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v27, v0

    sub-float v26, v26, v27

    const/high16 v27, 0x40800000    # 4.0f

    sub-float v26, v26, v27

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    mul-double v28, v28, v3

    sub-double v26, v26, v28

    div-double v11, v26, v20

    .line 1109
    .local v11, "fontSize2":D
    cmpg-double v26, v11, v9

    if-gez v26, :cond_3

    .line 1110
    move-wide v9, v11

    .line 1112
    :cond_3
    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    .line 1113
    if-ltz v15, :cond_4

    .line 1114
    add-int/lit8 v26, v15, 0x1

    invoke-static {v9, v10}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v27

    move/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v7, v0, v1}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1119
    .end local v11    # "fontSize2":D
    .end local v13    # "i":I
    .end local v20    # "wMax":D
    :cond_4
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move/from16 v26, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v27, v0

    sub-float v26, v26, v27

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide v28, 0x3ff199999999999aL    # 1.1

    mul-double v28, v28, v9

    sub-double v24, v26, v28

    .line 1120
    .local v24, "y":D
    move/from16 v13, p4

    .restart local v13    # "i":I
    :goto_6
    move/from16 v0, p3

    if-lt v13, v0, :cond_14

    .line 1211
    return-void

    .line 1047
    .end local v3    # "border":D
    .end local v8    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .end local v9    # "fontSize":D
    .end local v24    # "y":D
    :cond_5
    add-int/lit8 v13, v13, 0x1

    .line 1046
    :cond_6
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-ge v13, v0, :cond_7

    move-object/from16 v0, p5

    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v26

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v26

    if-nez v26, :cond_5

    .line 1049
    :cond_7
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-ge v13, v0, :cond_0

    .line 1050
    add-int/lit8 v14, v13, 0x1

    .line 1051
    .local v14, "j":I
    :goto_7
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-ge v14, v0, :cond_8

    move-object/from16 v0, p5

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v26

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v26

    if-eqz v26, :cond_9

    .line 1053
    :cond_8
    move-object/from16 v0, p5

    invoke-virtual {v0, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v7, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1054
    move v13, v14

    goto/16 :goto_0

    .line 1052
    :cond_9
    add-int/lit8 v14, v14, 0x1

    goto :goto_7

    .line 1058
    .end local v14    # "j":I
    :cond_a
    const/16 v26, 0x2

    move/from16 v0, v26

    if-lt v13, v0, :cond_c

    invoke-virtual {v7, v13}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Ljava/lang/String;

    const-string v27, "Tf"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_c

    .line 1059
    add-int/lit8 v15, v13, -0x2

    .line 1057
    :cond_b
    :goto_8
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_1

    .line 1060
    :cond_c
    const/16 v26, 0x6

    move/from16 v0, v26

    if-lt v13, v0, :cond_b

    invoke-virtual {v7, v13}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Ljava/lang/String;

    const-string v27, "Tm"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_b

    .line 1061
    add-int/lit8 v16, v13, -0x6

    goto :goto_8

    .line 1065
    .end local v7    # "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    .end local v13    # "i":I
    :cond_d
    const/4 v7, 0x0

    .restart local v7    # "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    goto/16 :goto_2

    .line 1078
    .restart local v8    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v9    # "fontSize":D
    .restart local v17    # "tok":Ljava/lang/String;
    :cond_e
    const/16 v26, -0x1

    const-string v27, "Invalid font name in \'Tf\' operator in field\'s DA string"

    invoke-static/range {v26 .. v27}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 1083
    .end local v17    # "tok":Ljava/lang/String;
    :cond_f
    const/16 v26, -0x1

    const-string v27, "Missing \'Tf\' operator in field\'s DA string"

    invoke-static/range {v26 .. v27}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_4

    .line 1093
    .restart local v3    # "border":D
    .restart local v13    # "i":I
    .restart local v20    # "wMax":D
    :cond_10
    if-eqz v8, :cond_13

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v26

    if-nez v26, :cond_13

    .line 1094
    const-wide/16 v18, 0x0

    .line 1095
    .local v18, "w":D
    const/4 v14, 0x0

    .restart local v14    # "j":I
    :goto_9
    aget-object v26, p1, v13

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-lt v14, v0, :cond_12

    .line 1103
    .end local v14    # "j":I
    :goto_a
    cmpl-double v26, v18, v20

    if-lez v26, :cond_11

    .line 1104
    move-wide/from16 v20, v18

    .line 1092
    :cond_11
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_5

    .restart local v14    # "j":I
    :cond_12
    move-object/from16 v26, v8

    .line 1096
    check-cast v26, Lcom/cerience/reader/pdf/Gfx8BitFont;

    aget-object v27, p1, v13

    move-object/from16 v0, v27

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v27

    invoke-virtual/range {v26 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v26

    move/from16 v0, v26

    int-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide v28, 0x408f400000000000L    # 1000.0

    div-double v26, v26, v28

    add-double v18, v18, v26

    .line 1095
    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 1101
    .end local v14    # "j":I
    .end local v18    # "w":D
    :cond_13
    aget-object v26, p1, v13

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    int-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide/high16 v28, 0x3fe0000000000000L    # 0.5

    mul-double v18, v26, v28

    .restart local v18    # "w":D
    goto :goto_a

    .line 1123
    .end local v18    # "w":D
    .end local v20    # "wMax":D
    .restart local v24    # "y":D
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "q\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1126
    aget-boolean v26, p2, v13

    if-eqz v26, :cond_15

    .line 1127
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "0 g f\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1128
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v28

    invoke-direct/range {v27 .. v28}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v28, " "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    const-wide v28, 0x3fc999999999999aL    # 0.2

    mul-double v28, v28, v9

    sub-double v28, v24, v28

    invoke-virtual/range {v27 .. v29}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, " "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    .line 1129
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move/from16 v28, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v29, v0

    sub-float v28, v28, v29

    move/from16 v0, v28

    float-to-double v0, v0

    move-wide/from16 v28, v0

    const-wide/high16 v30, 0x4000000000000000L    # 2.0

    mul-double v30, v30, v3

    sub-double v28, v28, v30

    invoke-virtual/range {v27 .. v29}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, " "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    .line 1130
    const-wide v28, 0x3ff199999999999aL    # 1.1

    mul-double v28, v28, v9

    invoke-virtual/range {v27 .. v29}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, " re f\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    .line 1128
    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1134
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "BT\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1137
    if-eqz v8, :cond_1b

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v26

    if-nez v26, :cond_1b

    .line 1138
    const-wide/16 v18, 0x0

    .line 1139
    .restart local v18    # "w":D
    const/4 v14, 0x0

    .restart local v14    # "j":I
    :goto_b
    aget-object v26, p1, v13

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-lt v14, v0, :cond_1a

    .line 1149
    .end local v14    # "j":I
    :goto_c
    mul-double v18, v18, v9

    .line 1150
    packed-switch p7, :pswitch_data_0

    .line 1153
    const-wide/high16 v26, 0x4000000000000000L    # 2.0

    add-double v22, v3, v26

    .line 1164
    .local v22, "x":D
    :goto_d
    if-ltz v16, :cond_16

    .line 1165
    add-int/lit8 v26, v16, 0x4

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v27

    move/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v7, v0, v1}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1166
    add-int/lit8 v26, v16, 0x5

    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v27

    move/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v7, v0, v1}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1170
    :cond_16
    if-eqz v7, :cond_17

    .line 1171
    const/4 v14, 0x0

    .restart local v14    # "j":I
    :goto_e
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v26

    move/from16 v0, v26

    if-lt v14, v0, :cond_1c

    .line 1178
    .end local v14    # "j":I
    :cond_17
    if-gez v16, :cond_18

    .line 1179
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    new-instance v27, Ljava/lang/StringBuilder;

    const-string v28, "1 0 0 1 "

    invoke-direct/range {v27 .. v28}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v27

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, " "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    move-wide/from16 v1, v24

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, " Tm\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1183
    :cond_18
    aget-boolean v26, p2, v13

    if-eqz v26, :cond_19

    .line 1184
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "1 g\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1188
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const/16 v27, 0x28

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1189
    const/4 v14, 0x0

    .restart local v14    # "j":I
    :goto_f
    aget-object v26, p1, v13

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    if-lt v14, v0, :cond_1d

    .line 1202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, ") Tj\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1205
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "ET\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const-string v27, "Q\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1209
    const-wide v26, 0x3ff199999999999aL    # 1.1

    mul-double v26, v26, v9

    sub-double v24, v24, v26

    .line 1120
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_6

    .end local v22    # "x":D
    :cond_1a
    move-object/from16 v26, v8

    .line 1140
    check-cast v26, Lcom/cerience/reader/pdf/Gfx8BitFont;

    aget-object v27, p1, v13

    move-object/from16 v0, v27

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v27

    invoke-virtual/range {v26 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v26

    move/from16 v0, v26

    int-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide v28, 0x408f400000000000L    # 1000.0

    div-double v26, v26, v28

    add-double v18, v18, v26

    .line 1139
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_b

    .line 1145
    .end local v14    # "j":I
    .end local v18    # "w":D
    :cond_1b
    aget-object v26, p1, v13

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->length()I

    move-result v26

    move/from16 v0, v26

    int-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide/high16 v28, 0x3fe0000000000000L    # 0.5

    mul-double v18, v26, v28

    .restart local v18    # "w":D
    goto/16 :goto_c

    .line 1156
    :pswitch_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move/from16 v26, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v27, v0

    sub-float v26, v26, v27

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    sub-double v26, v26, v18

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    div-double v22, v26, v28

    .line 1157
    .restart local v22    # "x":D
    goto/16 :goto_d

    .line 1159
    .end local v22    # "x":D
    :pswitch_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move/from16 v26, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    move/from16 v27, v0

    sub-float v26, v26, v27

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    sub-double v26, v26, v3

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    sub-double v26, v26, v28

    sub-double v22, v26, v18

    .restart local v22    # "x":D
    goto/16 :goto_d

    .line 1172
    .restart local v14    # "j":I
    :cond_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v27, v0

    invoke-virtual {v7, v14}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Ljava/lang/String;

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1173
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const/16 v27, 0x20

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1171
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_e

    .line 1190
    :cond_1d
    aget-object v26, p1, v13

    move-object/from16 v0, v26

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 1191
    .local v6, "c":C
    const/16 v26, 0x28

    move/from16 v0, v26

    if-eq v6, v0, :cond_1e

    const/16 v26, 0x29

    move/from16 v0, v26

    if-eq v6, v0, :cond_1e

    const/16 v26, 0x5c

    move/from16 v0, v26

    if-ne v6, v0, :cond_1f

    .line 1192
    :cond_1e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    const/16 v27, 0x5c

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1193
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1189
    :goto_10
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_f

    .line 1194
    :cond_1f
    const/16 v26, 0x20

    move/from16 v0, v26

    if-lt v6, v0, :cond_20

    const/16 v26, 0x80

    move/from16 v0, v26

    if-lt v6, v0, :cond_21

    .line 1195
    :cond_20
    and-int/lit16 v0, v6, 0xff

    move/from16 v26, v0

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v5

    .line 1196
    .local v5, "buf":Ljava/lang/String;
    new-instance v26, Ljava/lang/StringBuilder;

    const-string v27, "000"

    const/16 v28, 0x0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v29

    rsub-int/lit8 v29, v29, 0x3

    invoke-virtual/range {v27 .. v29}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v27

    invoke-static/range {v27 .. v27}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1197
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_10

    .line 1199
    .end local v5    # "buf":Ljava/lang/String;
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_10

    .line 1150
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V
    .locals 37
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "da"    # Ljava/lang/String;
    .param p3, "fontDict"    # Lcom/cerience/reader/pdf/GfxFontDict;
    .param p4, "multiline"    # Z
    .param p5, "comb"    # I
    .param p6, "quadding"    # I
    .param p7, "txField"    # Z
    .param p8, "forceZapfDingbats"    # Z

    .prologue
    .line 687
    const/16 v21, -0x1

    .local v21, "tmPos":I
    move/from16 v20, v21

    .line 688
    .local v20, "tfPos":I
    if-eqz p2, :cond_14

    .line 689
    new-instance v14, Ljava/util/Vector;

    invoke-direct {v14}, Ljava/util/Vector;-><init>()V

    .line 690
    .local v14, "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 691
    .local v4, "i":I
    :cond_0
    :goto_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v4, v2, :cond_d

    .line 703
    const/4 v4, 0x2

    :goto_1
    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v4, v2, :cond_11

    .line 716
    .end local v4    # "i":I
    :goto_2
    if-eqz p8, :cond_1

    .line 717
    if-ltz v20, :cond_1

    .line 718
    move/from16 v0, v20

    invoke-virtual {v14, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/String;

    .line 719
    .local v22, "tok":Ljava/lang/String;
    const-string v2, "/ZaDb"

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 720
    const-string v2, "/ZaDb"

    move/from16 v0, v20

    invoke-virtual {v14, v0, v2}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 726
    .end local v22    # "tok":Ljava/lang/String;
    :cond_1
    const/4 v5, 0x0

    .line 727
    .local v5, "font":Lcom/cerience/reader/pdf/GfxFont;
    const-wide/16 v6, 0x0

    .line 728
    .local v6, "fontSize":D
    if-ltz v20, :cond_16

    .line 729
    move/from16 v0, v20

    invoke-virtual {v14, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/String;

    .line 730
    .restart local v22    # "tok":Ljava/lang/String;
    const-string v2, "/"

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 731
    if-eqz p3, :cond_2

    move-object/from16 v0, p3

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxFontDict;->lookup(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v5

    if-nez v5, :cond_3

    .line 732
    :cond_2
    const/4 v2, -0x1

    const-string v3, "Unknown font in field\'s DA string"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 737
    :cond_3
    :goto_3
    add-int/lit8 v2, v20, 0x1

    invoke-virtual {v14, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v22

    .end local v22    # "tok":Ljava/lang/String;
    check-cast v22, Ljava/lang/String;

    .line 739
    .restart local v22    # "tok":Ljava/lang/String;
    :try_start_0
    invoke-static/range {v22 .. v22}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v6

    .line 748
    .end local v22    # "tok":Ljava/lang/String;
    :goto_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v10

    .line 751
    .local v10, "border":D
    if-eqz p7, :cond_4

    .line 752
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "/Tx BMC\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 754
    :cond_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "q\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 755
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "BT\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 758
    if-eqz p4, :cond_21

    .line 761
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    mul-double v33, v33, v10

    sub-double v2, v2, v33

    const-wide/high16 v33, 0x4010000000000000L    # 4.0

    sub-double v8, v2, v33

    .line 764
    .local v8, "wMax":D
    const-wide/16 v2, 0x0

    cmpl-double v2, v6, v2

    if-nez v2, :cond_6

    .line 765
    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    :goto_5
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v6, v2

    if-gtz v2, :cond_17

    .line 782
    :cond_5
    if-ltz v20, :cond_6

    .line 783
    add-int/lit8 v2, v20, 0x1

    invoke-static {v6, v7}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 790
    :cond_6
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v2, v3

    float-to-double v0, v2

    move-wide/from16 v31, v0

    .line 793
    .local v31, "y":D
    if-ltz v21, :cond_7

    .line 794
    add-int/lit8 v2, v21, 0x4

    const-string v3, "0"

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 795
    add-int/lit8 v2, v21, 0x5

    invoke-static/range {v31 .. v32}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 799
    :cond_7
    if-eqz v14, :cond_8

    .line 800
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_6
    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v4, v2, :cond_1a

    .line 807
    .end local v4    # "i":I
    :cond_8
    if-gez v21, :cond_9

    .line 808
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v33, "1 0 0 1 0 "

    move-object/from16 v0, v33

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v0, v31

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " Tm\n"

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 812
    :cond_9
    const/4 v4, 0x0

    .line 813
    .restart local v4    # "i":I
    const-wide/16 v29, 0x0

    .line 814
    .local v29, "xPrev":D
    :goto_7
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v4, v2, :cond_1b

    .line 1017
    .end local v8    # "wMax":D
    .end local v29    # "xPrev":D
    :cond_a
    :goto_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "ET\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1018
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "Q\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1019
    if-eqz p7, :cond_b

    .line 1020
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, "EMC\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1022
    :cond_b
    return-void

    .line 693
    .end local v5    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .end local v6    # "fontSize":D
    .end local v10    # "border":D
    .end local v31    # "y":D
    :cond_c
    add-int/lit8 v4, v4, 0x1

    .line 692
    :cond_d
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_e

    move-object/from16 v0, p2

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v2

    if-nez v2, :cond_c

    .line 695
    :cond_e
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_0

    .line 696
    add-int/lit8 v18, v4, 0x1

    .line 697
    .local v18, "j":I
    :goto_9
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    move/from16 v0, v18

    if-ge v0, v2, :cond_f

    move-object/from16 v0, p2

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 699
    :cond_f
    move-object/from16 v0, p2

    move/from16 v1, v18

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 700
    move/from16 v4, v18

    goto/16 :goto_0

    .line 698
    :cond_10
    add-int/lit8 v18, v18, 0x1

    goto :goto_9

    .line 704
    .end local v18    # "j":I
    :cond_11
    const/4 v2, 0x2

    if-lt v4, v2, :cond_13

    invoke-virtual {v14, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "Tf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 705
    add-int/lit8 v20, v4, -0x2

    .line 703
    :cond_12
    :goto_a
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 706
    :cond_13
    const/4 v2, 0x6

    if-lt v4, v2, :cond_12

    invoke-virtual {v14, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "Tm"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 707
    add-int/lit8 v21, v4, -0x6

    goto :goto_a

    .line 711
    .end local v4    # "i":I
    .end local v14    # "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    :cond_14
    const/4 v14, 0x0

    .restart local v14    # "daToks":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    goto/16 :goto_2

    .line 735
    .restart local v5    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v6    # "fontSize":D
    .restart local v22    # "tok":Ljava/lang/String;
    :cond_15
    const/4 v2, -0x1

    const-string v3, "Invalid font name in \'Tf\' operator in field\'s DA string"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 740
    :catch_0
    move-exception v15

    .line 741
    .local v15, "exc":Ljava/lang/NumberFormatException;
    const-wide/16 v6, 0x0

    .line 743
    goto/16 :goto_4

    .line 744
    .end local v15    # "exc":Ljava/lang/NumberFormatException;
    .end local v22    # "tok":Ljava/lang/String;
    :cond_16
    const/4 v2, -0x1

    const-string v3, "Missing \'Tf\' operator in field\'s DA string"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_4

    .line 766
    .restart local v8    # "wMax":D
    .restart local v10    # "border":D
    :cond_17
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v2, v3

    float-to-double v0, v2

    move-wide/from16 v31, v0

    .line 767
    .restart local v31    # "y":D
    const-wide/16 v25, 0x0

    .line 768
    .local v25, "w2":D
    const/4 v4, 0x0

    .line 769
    .restart local v4    # "i":I
    :goto_b
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v4, v2, :cond_18

    .line 778
    const-wide v2, 0x3fd51eb851eb851fL    # 0.33

    mul-double/2addr v2, v6

    cmpl-double v2, v31, v2

    if-gez v2, :cond_5

    .line 765
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v2

    goto/16 :goto_5

    :cond_18
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    .line 770
    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/Annot;->getNextLine(Ljava/lang/String;ILcom/cerience/reader/pdf/GfxFont;DD)Lcom/cerience/reader/pdf/Annot$NextLineParams;

    move-result-object v19

    .line 771
    .local v19, "nextLine":Lcom/cerience/reader/pdf/Annot$NextLineParams;
    move-object/from16 v0, v19

    iget-wide v2, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->width:D

    cmpl-double v2, v2, v25

    if-lez v2, :cond_19

    .line 772
    move-object/from16 v0, v19

    iget-wide v0, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->width:D

    move-wide/from16 v25, v0

    .line 774
    :cond_19
    move-object/from16 v0, v19

    iget v4, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->next:I

    .line 775
    sub-double v31, v31, v6

    goto :goto_b

    .line 801
    .end local v19    # "nextLine":Lcom/cerience/reader/pdf/Annot$NextLineParams;
    .end local v25    # "w2":D
    :cond_1a
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v14, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 802
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 800
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_6

    .restart local v29    # "xPrev":D
    :cond_1b
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    .line 816
    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/Annot;->getNextLine(Ljava/lang/String;ILcom/cerience/reader/pdf/GfxFont;DD)Lcom/cerience/reader/pdf/Annot$NextLineParams;

    move-result-object v19

    .line 819
    .restart local v19    # "nextLine":Lcom/cerience/reader/pdf/Annot$NextLineParams;
    packed-switch p6, :pswitch_data_0

    .line 822
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double v27, v10, v2

    .line 833
    .local v27, "x":D
    :goto_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    sub-double v33, v27, v29

    invoke-static/range {v33 .. v34}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v0, v33

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v33, " "

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    neg-double v0, v6

    move-wide/from16 v33, v0

    move-wide/from16 v0, v33

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " Td\n"

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 834
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 835
    :goto_d
    move-object/from16 v0, v19

    iget v2, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->end:I

    if-lt v4, v2, :cond_1c

    .line 848
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, ") Tj\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 851
    move-object/from16 v0, v19

    iget v4, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->next:I

    .line 852
    move-wide/from16 v29, v27

    goto/16 :goto_7

    .line 825
    .end local v27    # "x":D
    :pswitch_0
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    move-object/from16 v0, v19

    iget-wide v0, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->width:D

    move-wide/from16 v33, v0

    sub-double v2, v2, v33

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    div-double v27, v2, v33

    .line 826
    .restart local v27    # "x":D
    goto :goto_c

    .line 828
    .end local v27    # "x":D
    :pswitch_1
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    sub-double/2addr v2, v10

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    sub-double v2, v2, v33

    move-object/from16 v0, v19

    iget-wide v0, v0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->width:D

    move-wide/from16 v33, v0

    sub-double v27, v2, v33

    .restart local v27    # "x":D
    goto :goto_c

    .line 836
    :cond_1c
    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 837
    .local v13, "c":C
    const/16 v2, 0x28

    if-eq v13, v2, :cond_1d

    const/16 v2, 0x29

    if-eq v13, v2, :cond_1d

    const/16 v2, 0x5c

    if-ne v13, v2, :cond_1e

    .line 838
    :cond_1d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x5c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 839
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 835
    :goto_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 840
    :cond_1e
    const/16 v2, 0x20

    if-lt v13, v2, :cond_1f

    const/16 v2, 0x80

    if-lt v13, v2, :cond_20

    .line 841
    :cond_1f
    and-int/lit16 v2, v13, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v12

    .line 842
    .local v12, "buf":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "000"

    const/16 v33, 0x0

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v34

    rsub-int/lit8 v34, v34, 0x3

    move/from16 v0, v33

    move/from16 v1, v34

    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 843
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_e

    .line 845
    .end local v12    # "buf":Ljava/lang/String;
    :cond_20
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_e

    .line 860
    .end local v4    # "i":I
    .end local v8    # "wMax":D
    .end local v13    # "c":C
    .end local v19    # "nextLine":Lcom/cerience/reader/pdf/Annot$NextLineParams;
    .end local v27    # "x":D
    .end local v29    # "xPrev":D
    .end local v31    # "y":D
    :cond_21
    if-lez p5, :cond_2d

    .line 863
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    mul-double v33, v33, v10

    sub-double v2, v2, v33

    move/from16 v0, p5

    int-to-double v0, v0

    move-wide/from16 v33, v0

    div-double v23, v2, v33

    .line 866
    .local v23, "w":D
    const-wide/16 v2, 0x0

    cmpl-double v2, v6, v2

    if-nez v2, :cond_23

    .line 867
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    mul-double v33, v33, v10

    sub-double v6, v2, v33

    .line 868
    cmpg-double v2, v23, v6

    if-gez v2, :cond_22

    .line 869
    move-wide/from16 v6, v23

    .line 871
    :cond_22
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    .line 872
    if-ltz v20, :cond_23

    .line 873
    add-int/lit8 v2, v20, 0x1

    invoke-static {v6, v7}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 878
    :cond_23
    packed-switch p6, :pswitch_data_1

    .line 881
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double v27, v10, v2

    .line 890
    .restart local v27    # "x":D
    :goto_f
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move/from16 v33, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v34, v0

    sub-float v33, v33, v34

    move/from16 v0, v33

    float-to-double v0, v0

    move-wide/from16 v33, v0

    mul-double v2, v2, v33

    const-wide v33, 0x3fd999999999999aL    # 0.4

    mul-double v33, v33, v6

    sub-double v31, v2, v33

    .line 893
    .restart local v31    # "y":D
    if-ltz v21, :cond_24

    .line 894
    add-int/lit8 v2, v21, 0x4

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 895
    add-int/lit8 v2, v21, 0x5

    invoke-static/range {v31 .. v32}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 899
    :cond_24
    if-eqz v14, :cond_25

    .line 900
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_10
    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v4, v2, :cond_29

    .line 907
    .end local v4    # "i":I
    :cond_25
    if-gez v21, :cond_26

    .line 908
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v33, "1 0 0 1 "

    move-object/from16 v0, v33

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v0, v27

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " "

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v0, v31

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " Tm\n"

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 914
    :cond_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v23 .. v24}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " 0 Td\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 915
    .restart local v12    # "buf":Ljava/lang/String;
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_11
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_a

    .line 916
    if-lez v4, :cond_27

    .line 917
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 919
    :cond_27
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 920
    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 921
    .restart local v13    # "c":C
    const/16 v2, 0x28

    if-eq v13, v2, :cond_28

    const/16 v2, 0x29

    if-eq v13, v2, :cond_28

    const/16 v2, 0x5c

    if-ne v13, v2, :cond_2a

    .line 922
    :cond_28
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x5c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 923
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 931
    :goto_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, ") Tj\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 915
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 884
    .end local v4    # "i":I
    .end local v12    # "buf":Ljava/lang/String;
    .end local v13    # "c":C
    .end local v27    # "x":D
    .end local v31    # "y":D
    :pswitch_2
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double/2addr v2, v10

    const-wide/high16 v33, 0x3fe0000000000000L    # 0.5

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v35

    sub-int v35, p5, v35

    move/from16 v0, v35

    int-to-double v0, v0

    move-wide/from16 v35, v0

    mul-double v33, v33, v35

    mul-double v33, v33, v23

    add-double v27, v2, v33

    .line 885
    .restart local v27    # "x":D
    goto/16 :goto_f

    .line 887
    .end local v27    # "x":D
    :pswitch_3
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double/2addr v2, v10

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v33

    sub-int v33, p5, v33

    move/from16 v0, v33

    int-to-double v0, v0

    move-wide/from16 v33, v0

    mul-double v33, v33, v23

    add-double v27, v2, v33

    .restart local v27    # "x":D
    goto/16 :goto_f

    .line 901
    .restart local v4    # "i":I
    .restart local v31    # "y":D
    :cond_29
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v14, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 902
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 900
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_10

    .line 924
    .restart local v12    # "buf":Ljava/lang/String;
    .restart local v13    # "c":C
    :cond_2a
    const/16 v2, 0x20

    if-lt v13, v2, :cond_2b

    const/16 v2, 0x80

    if-lt v13, v2, :cond_2c

    .line 925
    :cond_2b
    and-int/lit16 v2, v13, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v12

    .line 926
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "000"

    const/16 v33, 0x0

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v34

    rsub-int/lit8 v34, v34, 0x3

    move/from16 v0, v33

    move/from16 v1, v34

    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 927
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_12

    .line 929
    :cond_2c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto/16 :goto_12

    .line 938
    .end local v4    # "i":I
    .end local v12    # "buf":Ljava/lang/String;
    .end local v13    # "c":C
    .end local v23    # "w":D
    .end local v27    # "x":D
    .end local v31    # "y":D
    :cond_2d
    if-eqz v5, :cond_34

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v2

    if-nez v2, :cond_34

    .line 939
    const-wide/16 v23, 0x0

    .line 940
    .restart local v23    # "w":D
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_13
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v4, v2, :cond_33

    .line 950
    .end local v4    # "i":I
    :goto_14
    const-wide/16 v2, 0x0

    cmpl-double v2, v6, v2

    if-nez v2, :cond_2f

    .line 951
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    mul-double v33, v33, v10

    sub-double v6, v2, v33

    .line 952
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    const/high16 v3, 0x40800000    # 4.0f

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    mul-double v33, v33, v10

    sub-double v2, v2, v33

    div-double v16, v2, v23

    .line 953
    .local v16, "fontSize2":D
    cmpg-double v2, v16, v6

    if-gez v2, :cond_2e

    .line 954
    move-wide/from16 v6, v16

    .line 956
    :cond_2e
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    .line 957
    if-ltz v20, :cond_2f

    .line 958
    add-int/lit8 v2, v20, 0x1

    invoke-static {v6, v7}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 963
    .end local v16    # "fontSize2":D
    :cond_2f
    mul-double v23, v23, v6

    .line 964
    packed-switch p6, :pswitch_data_2

    .line 967
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double v27, v10, v2

    .line 976
    .restart local v27    # "x":D
    :goto_15
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move/from16 v33, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    move/from16 v34, v0

    sub-float v33, v33, v34

    move/from16 v0, v33

    float-to-double v0, v0

    move-wide/from16 v33, v0

    mul-double v2, v2, v33

    const-wide v33, 0x3fd999999999999aL    # 0.4

    mul-double v33, v33, v6

    sub-double v31, v2, v33

    .line 979
    .restart local v31    # "y":D
    if-ltz v21, :cond_30

    .line 980
    add-int/lit8 v2, v21, 0x4

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 981
    add-int/lit8 v2, v21, 0x5

    invoke-static/range {v31 .. v32}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Ljava/util/Vector;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 985
    :cond_30
    if-eqz v14, :cond_31

    .line 986
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_16
    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v4, v2, :cond_35

    .line 993
    .end local v4    # "i":I
    :cond_31
    if-gez v21, :cond_32

    .line 994
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v33, "1 0 0 1 "

    move-object/from16 v0, v33

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v0, v27

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " "

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v0, v31

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v33, " Tm\n"

    move-object/from16 v0, v33

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 998
    :cond_32
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 999
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_17
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v4, v2, :cond_36

    .line 1012
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v3, ") Tj\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_8

    .end local v27    # "x":D
    .end local v31    # "y":D
    :cond_33
    move-object v2, v5

    .line 941
    check-cast v2, Lcom/cerience/reader/pdf/Gfx8BitFont;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v33, 0x408f400000000000L    # 1000.0

    div-double v2, v2, v33

    add-double v23, v23, v2

    .line 940
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_13

    .line 946
    .end local v4    # "i":I
    .end local v23    # "w":D
    :cond_34
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v2, v2

    const-wide/high16 v33, 0x3fe0000000000000L    # 0.5

    mul-double v23, v2, v33

    .restart local v23    # "w":D
    goto/16 :goto_14

    .line 970
    :pswitch_4
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    sub-double v2, v2, v23

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    div-double v27, v2, v33

    .line 971
    .restart local v27    # "x":D
    goto/16 :goto_15

    .line 973
    .end local v27    # "x":D
    :pswitch_5
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    sub-double/2addr v2, v10

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    sub-double v2, v2, v33

    sub-double v27, v2, v23

    .restart local v27    # "x":D
    goto/16 :goto_15

    .line 987
    .restart local v4    # "i":I
    .restart local v31    # "y":D
    :cond_35
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v14, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 988
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 986
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_16

    .line 1000
    :cond_36
    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 1001
    .restart local v13    # "c":C
    const/16 v2, 0x28

    if-eq v13, v2, :cond_37

    const/16 v2, 0x29

    if-eq v13, v2, :cond_37

    const/16 v2, 0x5c

    if-ne v13, v2, :cond_38

    .line 1002
    :cond_37
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const/16 v3, 0x5c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1003
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 999
    :goto_18
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_17

    .line 1004
    :cond_38
    const/16 v2, 0x20

    if-lt v13, v2, :cond_39

    const/16 v2, 0x80

    if-lt v13, v2, :cond_3a

    .line 1005
    :cond_39
    and-int/lit16 v2, v13, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v12

    .line 1006
    .restart local v12    # "buf":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "000"

    const/16 v33, 0x0

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v34

    rsub-int/lit8 v34, v34, 0x3

    move/from16 v0, v33

    move/from16 v1, v34

    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1007
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_18

    .line 1009
    .end local v12    # "buf":Ljava/lang/String;
    :cond_3a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_18

    .line 819
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 878
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
    .end packed-switch

    .line 964
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .param p1, "field"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 1345
    move-object v0, p1

    .line 1346
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj":Ljava/lang/Object;
    if-eqz v1, :cond_0

    .line 1354
    .end local v1    # "obj":Ljava/lang/Object;
    :goto_0
    return-object v1

    .line 1349
    .restart local v1    # "obj":Ljava/lang/Object;
    :cond_0
    const-string v3, "/Parent"

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "parent":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_1

    .line 1350
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "parent":Ljava/lang/Object;
    invoke-virtual {p0, v2, p2}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1351
    goto :goto_0

    .line 1352
    .restart local v2    # "parent":Ljava/lang/Object;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method generateFieldAppearance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 45
    .param p1, "field"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "annot"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "acroForm"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 306
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->type:Ljava/lang/String;

    const-string v6, "/Widget"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 622
    :goto_0
    return-void

    .line 310
    :cond_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    .line 313
    const-string v3, "/MK"

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v37

    .local v37, "mkObj":Ljava/lang/Object;
    move-object/from16 v0, v37

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_9

    move-object/from16 v36, v37

    .line 314
    check-cast v36, Lcom/cerience/reader/pdf/PDFDict;

    .line 320
    .local v36, "mkDict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_1
    if-eqz v36, :cond_1

    .line 321
    const-string v3, "/BG"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .local v38, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_1

    move-object/from16 v3, v38

    .line 322
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lez v3, :cond_1

    .line 323
    check-cast v38, Lcom/cerience/reader/pdf/PDFArray;

    .end local v38    # "obj1":Ljava/lang/Object;
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v38

    invoke-virtual {v0, v1, v3, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 324
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "0 0 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 325
    const-string v7, " re f\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 324
    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 330
    :cond_1
    const-string v3, "/FT"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v32

    .line 333
    .local v32, "ftObj":Ljava/lang/Object;
    const-string v3, "/Ff"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .restart local v38    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v38

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_a

    move-object/from16 v3, v38

    .line 334
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v31

    .line 340
    .local v31, "ff":I
    :goto_2
    if-eqz v36, :cond_4

    .line 341
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v43

    .line 342
    .local v43, "w":D
    const-wide/16 v6, 0x0

    cmpl-double v3, v43, v6

    if-lez v3, :cond_4

    .line 343
    const-string v3, "/BC"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .line 344
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_2

    move-object/from16 v3, v38

    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-gtz v3, :cond_3

    .line 345
    :cond_2
    const-string v3, "/BG"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .line 347
    :cond_3
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_4

    move-object/from16 v3, v38

    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lez v3, :cond_4

    .line 348
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v3, v6

    float-to-double v0, v3

    move-wide/from16 v27, v0

    .line 349
    .local v27, "dx":D
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v3, v6

    float-to-double v0, v3

    move-wide/from16 v29, v0

    .line 352
    .local v29, "dy":D
    const-string v3, "/CA"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v0, v3, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v33, v0

    .line 353
    .local v33, "hasCaption":Z
    const-string v3, "/Btn"

    move-object/from16 v0, v32

    if-ne v0, v3, :cond_f

    const v3, 0x8000

    and-int v3, v3, v31

    if-eqz v3, :cond_f

    if-nez v33, :cond_f

    .line 354
    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    cmpg-double v3, v27, v29

    if-gez v3, :cond_b

    move-wide/from16 v6, v27

    :goto_3
    mul-double v41, v8, v6

    .line 355
    .local v41, "r":D
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 441
    .end local v27    # "dx":D
    .end local v29    # "dy":D
    .end local v33    # "hasCaption":Z
    .end local v41    # "r":D
    .end local v43    # "w":D
    :cond_4
    :goto_4
    const-string v3, "/DR"

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v26

    .line 444
    .local v26, "drObj":Ljava/lang/Object;
    move-object/from16 v0, v26

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_13

    move-object/from16 v3, v26

    .line 445
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    const-string v6, "/Font"

    invoke-virtual {v3, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_13

    .line 446
    new-instance v2, Lcom/cerience/reader/pdf/GfxFontDict;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    const/4 v4, 0x0

    move-object/from16 v5, v38

    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/GfxFontDict;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/OutputDev;II)V

    .line 452
    .local v2, "fontDict":Lcom/cerience/reader/pdf/GfxFontDict;
    :goto_5
    const-string v3, "/DA"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    if-nez v38, :cond_5

    .line 453
    const-string v3, "/DA"

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .line 455
    :cond_5
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_14

    move-object/from16 v3, v38

    .line 456
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v5

    .line 462
    .local v5, "da":Ljava/lang/String;
    :goto_6
    const-string v3, "/Btn"

    move-object/from16 v0, v32

    if-ne v0, v3, :cond_1a

    .line 463
    const/4 v4, 0x0

    .line 464
    .local v4, "caption":Ljava/lang/String;
    if-eqz v36, :cond_6

    .line 465
    const-string v3, "/CA"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_6

    move-object/from16 v3, v38

    .line 466
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    .line 470
    :cond_6
    const v3, 0x8000

    and-int v3, v3, v31

    if-eqz v3, :cond_17

    .line 472
    const-string v3, "/V"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v0, v38

    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_7

    move-object/from16 v3, v38

    .line 473
    check-cast v3, Ljava/lang/String;

    const-string v6, "/"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 474
    const-string v3, "/AS"

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v39

    .local v39, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v39

    move-object/from16 v1, v38

    if-ne v0, v1, :cond_7

    .line 475
    if-eqz v4, :cond_15

    .line 476
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 477
    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object/from16 v3, p0

    move-object v6, v2

    .line 476
    invoke-virtual/range {v3 .. v11}, Lcom/cerience/reader/pdf/Annot;->drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V

    .line 600
    .end local v4    # "caption":Ljava/lang/String;
    .end local v39    # "obj2":Ljava/lang/Object;
    :cond_7
    :goto_7
    new-instance v24, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object/from16 v0, v24

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 601
    .local v24, "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/Length"

    new-instance v6, Ljava/lang/Integer;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v24

    invoke-virtual {v0, v3, v6}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 602
    const-string v3, "/Subtype"

    const-string v6, "/Form"

    move-object/from16 v0, v24

    invoke-virtual {v0, v3, v6}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 603
    new-instance v22, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object/from16 v0, v22

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 604
    .local v22, "a":Lcom/cerience/reader/pdf/PDFArray;
    new-instance v3, Ljava/lang/Double;

    const-wide/16 v6, 0x0

    invoke-direct {v3, v6, v7}, Ljava/lang/Double;-><init>(D)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 605
    new-instance v3, Ljava/lang/Double;

    const-wide/16 v6, 0x0

    invoke-direct {v3, v6, v7}, Ljava/lang/Double;-><init>(D)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 606
    new-instance v3, Ljava/lang/Double;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    invoke-direct {v3, v6, v7}, Ljava/lang/Double;-><init>(D)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 607
    new-instance v3, Ljava/lang/Double;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    invoke-direct {v3, v6, v7}, Ljava/lang/Double;-><init>(D)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 608
    const-string v3, "/BBox"

    move-object/from16 v0, v24

    move-object/from16 v1, v22

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 611
    move-object/from16 v0, v26

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_8

    .line 612
    const-string v3, "/Resources"

    move-object/from16 v0, v24

    move-object/from16 v1, v26

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 616
    :cond_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    new-array v0, v3, [B

    move-object/from16 v23, v0

    .line 617
    .local v23, "appearBuf2":[B
    const/16 v34, 0x0

    .local v34, "i":I
    :goto_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    move/from16 v0, v34

    if-lt v0, v3, :cond_2b

    .line 620
    new-instance v3, Lcom/cerience/reader/pdf/MemStream;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    .line 621
    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-direct {v3, v0, v6, v7, v1}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 620
    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    goto/16 :goto_0

    .line 316
    .end local v2    # "fontDict":Lcom/cerience/reader/pdf/GfxFontDict;
    .end local v5    # "da":Ljava/lang/String;
    .end local v22    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v23    # "appearBuf2":[B
    .end local v24    # "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v26    # "drObj":Ljava/lang/Object;
    .end local v31    # "ff":I
    .end local v32    # "ftObj":Ljava/lang/Object;
    .end local v34    # "i":I
    .end local v36    # "mkDict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v38    # "obj1":Ljava/lang/Object;
    :cond_9
    const/16 v36, 0x0

    .restart local v36    # "mkDict":Lcom/cerience/reader/pdf/PDFDict;
    goto/16 :goto_1

    .line 336
    .restart local v32    # "ftObj":Ljava/lang/Object;
    .restart local v38    # "obj1":Ljava/lang/Object;
    :cond_a
    const/16 v31, 0x0

    .restart local v31    # "ff":I
    goto/16 :goto_2

    .restart local v27    # "dx":D
    .restart local v29    # "dy":D
    .restart local v33    # "hasCaption":Z
    .restart local v43    # "w":D
    :cond_b
    move-wide/from16 v6, v29

    .line 354
    goto/16 :goto_3

    .line 357
    .restart local v41    # "r":D
    :pswitch_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "["

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 358
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getDash()[D

    move-result-object v25

    .line 359
    .local v25, "dash":[D
    const/16 v34, 0x0

    .restart local v34    # "i":I
    :goto_9
    move-object/from16 v0, v25

    array-length v3, v0

    move/from16 v0, v34

    if-lt v0, v3, :cond_c

    .line 362
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "] 0 d\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 366
    .end local v25    # "dash":[D
    .end local v34    # "i":I
    :pswitch_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " w\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v38

    .line 367
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v6, v7}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 368
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v3, v6, v27

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v5, v6, v29

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v7, v7, v43

    sub-double v7, v41, v7

    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/Annot;->drawCircle(DDDZ)V

    goto/16 :goto_4

    .line 360
    .restart local v25    # "dash":[D
    .restart local v34    # "i":I
    :cond_c
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-wide v7, v25, v34

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 359
    add-int/lit8 v34, v34, 0x1

    goto :goto_9

    .line 372
    .end local v25    # "dash":[D
    .end local v34    # "i":I
    :pswitch_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v7, v7, v43

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " w\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v38

    .line 373
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v6, v7}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 374
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v3, v6, v27

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v5, v6, v29

    const-wide/high16 v7, 0x3fd0000000000000L    # 0.25

    mul-double v7, v7, v43

    sub-double v7, v41, v7

    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/Annot;->drawCircle(DDDZ)V

    move-object/from16 v3, v38

    .line 375
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x0

    .line 376
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v6

    .line 377
    const/4 v8, 0x3

    .line 376
    if-ne v6, v8, :cond_d

    .line 377
    const/4 v6, 0x1

    .line 375
    :goto_a
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v7, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 378
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v3, v6, v27

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v5, v6, v29

    const-wide/high16 v7, 0x3fe8000000000000L    # 0.75

    mul-double v7, v7, v43

    sub-double v7, v41, v7

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/pdf/Annot;->drawCircleTopLeft(DDD)V

    move-object/from16 v3, v38

    .line 379
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x0

    .line 380
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v6

    .line 381
    const/4 v8, 0x3

    .line 380
    if-ne v6, v8, :cond_e

    .line 381
    const/4 v6, -0x1

    .line 379
    :goto_b
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v7, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 382
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v3, v6, v27

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v5, v6, v29

    const-wide/high16 v7, 0x3fe8000000000000L    # 0.75

    mul-double v7, v7, v43

    sub-double v7, v41, v7

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/pdf/Annot;->drawCircleBottomRight(DDD)V

    goto/16 :goto_4

    .line 377
    :cond_d
    const/4 v6, -0x1

    goto :goto_a

    .line 381
    :cond_e
    const/4 v6, 0x1

    goto :goto_b

    .line 387
    .end local v41    # "r":D
    :cond_f
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v3

    packed-switch v3, :pswitch_data_1

    .line 433
    :goto_c
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v43

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 434
    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double v7, v7, v43

    sub-double v7, v27, v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double v7, v7, v43

    sub-double v7, v29, v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " re W n\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 433
    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_4

    .line 389
    :pswitch_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "["

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 390
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getDash()[D

    move-result-object v25

    .line 391
    .restart local v25    # "dash":[D
    const/16 v34, 0x0

    .restart local v34    # "i":I
    :goto_d
    move-object/from16 v0, v25

    array-length v3, v0

    move/from16 v0, v34

    if-lt v0, v3, :cond_10

    .line 394
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "] 0 d\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 397
    .end local v25    # "dash":[D
    .end local v34    # "i":I
    :pswitch_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " w\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v38

    .line 398
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v6, v7}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 399
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v7, v7, v43

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v7, v7, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 400
    sub-double v7, v27, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-double v7, v29, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " re s\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 399
    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_c

    .line 392
    .restart local v25    # "dash":[D
    .restart local v34    # "i":I
    :cond_10
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-wide v7, v25, v34

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 391
    add-int/lit8 v34, v34, 0x1

    goto/16 :goto_d

    .end local v25    # "dash":[D
    .end local v34    # "i":I
    :pswitch_5
    move-object/from16 v3, v38

    .line 404
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x1

    .line 405
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v6

    .line 406
    const/4 v8, 0x3

    .line 405
    if-ne v6, v8, :cond_11

    .line 406
    const/4 v6, 0x1

    .line 404
    :goto_e
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v7, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 407
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "0 0 m\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 408
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "0 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v0, v29

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 409
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v27 .. v28}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v29

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 410
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    sub-double v7, v27, v43

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-double v7, v29, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 411
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-double v7, v29, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 412
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v43

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 413
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "f\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v38

    .line 414
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x1

    .line 415
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v6

    .line 416
    const/4 v8, 0x3

    .line 415
    if-ne v6, v8, :cond_12

    .line 416
    const/4 v6, -0x1

    .line 414
    :goto_f
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v7, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 417
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "0 0 m\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 418
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v27 .. v28}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " 0 l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 419
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v27 .. v28}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v29

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 420
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    sub-double v7, v27, v43

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-double v7, v29, v43

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 421
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    sub-double v7, v27, v43

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v43

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 422
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v43

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " l\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 423
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    const-string v6, "f\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_c

    .line 406
    :cond_11
    const/4 v6, -0x1

    goto/16 :goto_e

    .line 416
    :cond_12
    const/4 v6, 0x1

    goto/16 :goto_f

    .line 426
    :pswitch_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static/range {v43 .. v44}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " w\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v38

    .line 427
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v6, v7}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 428
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "0 0 m "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v0, v27

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " 0 l s\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_c

    .line 448
    .end local v27    # "dx":D
    .end local v29    # "dy":D
    .end local v33    # "hasCaption":Z
    .end local v43    # "w":D
    .restart local v26    # "drObj":Ljava/lang/Object;
    :cond_13
    const/4 v2, 0x0

    .restart local v2    # "fontDict":Lcom/cerience/reader/pdf/GfxFontDict;
    goto/16 :goto_5

    .line 458
    :cond_14
    const/4 v5, 0x0

    .restart local v5    # "da":Ljava/lang/String;
    goto/16 :goto_6

    .line 479
    .restart local v4    # "caption":Ljava/lang/String;
    .restart local v39    # "obj2":Ljava/lang/Object;
    :cond_15
    if-eqz v36, :cond_7

    .line 480
    const-string v3, "/BC"

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v40

    .local v40, "obj3":Ljava/lang/Object;
    move-object/from16 v0, v40

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_7

    move-object/from16 v3, v40

    .line 481
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lez v3, :cond_7

    .line 482
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->xMax:F

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->xMin:F

    sub-float/2addr v3, v6

    float-to-double v0, v3

    move-wide/from16 v27, v0

    .line 483
    .restart local v27    # "dx":D
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/Annot;->yMax:F

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Annot;->yMin:F

    sub-float/2addr v3, v6

    float-to-double v0, v3

    move-wide/from16 v29, v0

    .line 484
    .restart local v29    # "dy":D
    check-cast v40, Lcom/cerience/reader/pdf/PDFArray;

    .end local v40    # "obj3":Ljava/lang/Object;
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v40

    invoke-virtual {v0, v1, v3, v6}, Lcom/cerience/reader/pdf/Annot;->setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V

    .line 485
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v7, v6, v27

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double v9, v9, v29

    const-wide v18, 0x3fc999999999999aL    # 0.2

    cmpg-double v3, v27, v29

    if-gez v3, :cond_16

    .end local v27    # "dx":D
    :goto_10
    mul-double v11, v18, v27

    .line 486
    const/4 v13, 0x1

    move-object/from16 v6, p0

    .line 485
    invoke-virtual/range {v6 .. v13}, Lcom/cerience/reader/pdf/Annot;->drawCircle(DDDZ)V

    goto/16 :goto_7

    .restart local v27    # "dx":D
    :cond_16
    move-wide/from16 v27, v29

    goto :goto_10

    .line 493
    .end local v27    # "dx":D
    .end local v29    # "dy":D
    .end local v39    # "obj2":Ljava/lang/Object;
    :cond_17
    const/high16 v3, 0x10000

    and-int v3, v3, v31

    if-eqz v3, :cond_18

    .line 494
    if-eqz v4, :cond_7

    .line 495
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 496
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object v6, v2

    .line 495
    invoke-virtual/range {v3 .. v11}, Lcom/cerience/reader/pdf/Annot;->drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V

    goto/16 :goto_7

    .line 503
    :cond_18
    const-string v3, "/V"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v6, "/Yes"

    if-ne v3, v6, :cond_7

    .line 504
    if-nez v4, :cond_19

    .line 505
    const-string v4, "3"

    .line 507
    :cond_19
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 508
    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object/from16 v3, p0

    move-object v6, v2

    .line 507
    invoke-virtual/range {v3 .. v11}, Lcom/cerience/reader/pdf/Annot;->drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V

    goto/16 :goto_7

    .line 511
    .end local v4    # "caption":Ljava/lang/String;
    :cond_1a
    const-string v3, "/Tx"

    move-object/from16 v0, v32

    if-ne v0, v3, :cond_1e

    .line 513
    const-string v3, "/V"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_7

    .line 514
    const-string v3, "/Q"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v39

    .restart local v39    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v39

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1c

    move-object/from16 v3, v39

    .line 515
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 519
    .local v12, "quadding":I
    :goto_11
    const/4 v11, 0x0

    .line 520
    .local v11, "comb":I
    const/high16 v3, 0x1000000

    and-int v3, v3, v31

    if-eqz v3, :cond_1b

    .line 521
    const-string v3, "/MaxLen"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v0, v39

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1b

    move-object/from16 v3, v39

    .line 522
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :cond_1b
    move-object/from16 v3, v38

    .line 525
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v7

    .line 526
    move/from16 v0, v31

    and-int/lit16 v3, v0, 0x1000

    if-eqz v3, :cond_1d

    const/4 v10, 0x1

    :goto_12
    const/4 v13, 0x1

    const/4 v14, 0x0

    move-object/from16 v6, p0

    move-object v8, v5

    move-object v9, v2

    .line 525
    invoke-virtual/range {v6 .. v14}, Lcom/cerience/reader/pdf/Annot;->drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V

    goto/16 :goto_7

    .line 517
    .end local v11    # "comb":I
    .end local v12    # "quadding":I
    :cond_1c
    const/4 v12, 0x0

    .restart local v12    # "quadding":I
    goto :goto_11

    .line 526
    .restart local v11    # "comb":I
    :cond_1d
    const/4 v10, 0x0

    goto :goto_12

    .line 528
    .end local v11    # "comb":I
    .end local v12    # "quadding":I
    .end local v39    # "obj2":Ljava/lang/Object;
    :cond_1e
    const-string v3, "/Ch"

    move-object/from16 v0, v32

    if-ne v0, v3, :cond_2a

    .line 530
    const-string v3, "/Q"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v0, v38

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1f

    .line 531
    check-cast v38, Ljava/lang/Integer;

    .end local v38    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v38 .. v38}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 536
    .restart local v12    # "quadding":I
    :goto_13
    const/high16 v3, 0x20000

    and-int v3, v3, v31

    if-eqz v3, :cond_20

    .line 537
    const-string v3, "/V"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .restart local v38    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_7

    move-object/from16 v3, v38

    .line 538
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v14

    .line 539
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    move-object/from16 v13, p0

    move-object v15, v5

    move-object/from16 v16, v2

    move/from16 v19, v12

    .line 538
    invoke-virtual/range {v13 .. v21}, Lcom/cerience/reader/pdf/Annot;->drawText(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;ZIIZZ)V

    goto/16 :goto_7

    .line 533
    .end local v12    # "quadding":I
    :cond_1f
    const/4 v12, 0x0

    .restart local v12    # "quadding":I
    goto :goto_13

    .line 544
    .end local v38    # "obj1":Ljava/lang/Object;
    :cond_20
    const-string v3, "/Opt"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v38

    .restart local v38    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v38

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_7

    move-object/from16 v3, v38

    .line 545
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v16

    .line 547
    .local v16, "nOptions":I
    move/from16 v0, v16

    new-array v14, v0, [Ljava/lang/String;

    .line 548
    .local v14, "text":[Ljava/lang/String;
    const/16 v34, 0x0

    .restart local v34    # "i":I
    :goto_14
    move/from16 v0, v34

    move/from16 v1, v16

    if-lt v0, v1, :cond_21

    .line 564
    move/from16 v0, v16

    new-array v15, v0, [Z

    .line 566
    .local v15, "selection":[Z
    const-string v3, "/V"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/pdf/Annot;->fieldLookup(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v39

    .line 567
    .restart local v39    # "obj2":Ljava/lang/Object;
    const/16 v34, 0x0

    :goto_15
    move/from16 v0, v34

    move/from16 v1, v16

    if-lt v0, v1, :cond_25

    .line 583
    const-string v3, "/TI"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v0, v39

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_29

    .line 584
    check-cast v39, Ljava/lang/Integer;

    .end local v39    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v39 .. v39}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .local v17, "topIdx":I
    :goto_16
    move-object/from16 v13, p0

    move-object/from16 v18, v5

    move-object/from16 v19, v2

    move/from16 v20, v12

    .line 589
    invoke-virtual/range {v13 .. v20}, Lcom/cerience/reader/pdf/Annot;->drawListBox([Ljava/lang/String;[ZIILjava/lang/String;Lcom/cerience/reader/pdf/GfxFontDict;I)V

    goto/16 :goto_7

    .line 549
    .end local v15    # "selection":[Z
    .end local v17    # "topIdx":I
    :cond_21
    const/4 v3, 0x0

    aput-object v3, v14, v34

    move-object/from16 v3, v38

    .line 550
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v0, v34

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v39

    .line 551
    .restart local v39    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v39

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_24

    .line 552
    check-cast v39, Lcom/cerience/reader/pdf/PDFString;

    .end local v39    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v39 .. v39}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v14, v34

    .line 559
    :cond_22
    :goto_17
    aget-object v3, v14, v34

    if-nez v3, :cond_23

    .line 560
    const-string v3, ""

    aput-object v3, v14, v34

    .line 548
    :cond_23
    add-int/lit8 v34, v34, 0x1

    goto :goto_14

    .line 553
    .restart local v39    # "obj2":Ljava/lang/Object;
    :cond_24
    move-object/from16 v0, v39

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_22

    move-object/from16 v3, v39

    .line 554
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    const/4 v6, 0x2

    if-ne v3, v6, :cond_22

    .line 555
    check-cast v39, Lcom/cerience/reader/pdf/PDFArray;

    .end local v39    # "obj2":Ljava/lang/Object;
    const/4 v3, 0x1

    move-object/from16 v0, v39

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v40

    .restart local v40    # "obj3":Ljava/lang/Object;
    move-object/from16 v0, v40

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_22

    .line 556
    check-cast v40, Lcom/cerience/reader/pdf/PDFString;

    .end local v40    # "obj3":Ljava/lang/Object;
    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v14, v34

    goto :goto_17

    .line 568
    .restart local v15    # "selection":[Z
    .restart local v39    # "obj2":Ljava/lang/Object;
    :cond_25
    const/4 v3, 0x0

    aput-boolean v3, v15, v34

    .line 569
    move-object/from16 v0, v39

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_27

    move-object/from16 v3, v39

    .line 570
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aget-object v6, v14, v34

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 571
    const/4 v3, 0x1

    aput-boolean v3, v15, v34

    .line 567
    :cond_26
    add-int/lit8 v34, v34, 0x1

    goto/16 :goto_15

    .line 573
    :cond_27
    move-object/from16 v0, v39

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_26

    .line 574
    const/16 v35, 0x0

    .local v35, "j":I
    :goto_18
    move-object/from16 v3, v39

    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    move/from16 v0, v35

    if-ge v0, v3, :cond_26

    move-object/from16 v3, v39

    .line 575
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v0, v35

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v40

    .restart local v40    # "obj3":Ljava/lang/Object;
    move-object/from16 v0, v40

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_28

    .line 576
    check-cast v40, Lcom/cerience/reader/pdf/PDFString;

    .end local v40    # "obj3":Ljava/lang/Object;
    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aget-object v6, v14, v34

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 577
    const/4 v3, 0x1

    aput-boolean v3, v15, v34

    .line 574
    :cond_28
    add-int/lit8 v35, v35, 0x1

    goto :goto_18

    .line 586
    .end local v35    # "j":I
    :cond_29
    const/16 v17, 0x0

    .restart local v17    # "topIdx":I
    goto/16 :goto_16

    .line 593
    .end local v12    # "quadding":I
    .end local v14    # "text":[Ljava/lang/String;
    .end local v15    # "selection":[Z
    .end local v16    # "nOptions":I
    .end local v17    # "topIdx":I
    .end local v34    # "i":I
    .end local v39    # "obj2":Ljava/lang/Object;
    :cond_2a
    const-string v3, "/Sig"

    move-object/from16 v0, v32

    if-eq v0, v3, :cond_7

    .line 596
    const/4 v3, -0x1

    const-string v6, "Unknown field type"

    invoke-static {v3, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_7

    .line 618
    .restart local v22    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v23    # "appearBuf2":[B
    .restart local v24    # "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v34    # "i":I
    :cond_2b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    move/from16 v0, v34

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v23, v34

    .line 617
    add-int/lit8 v34, v34, 0x1

    goto/16 :goto_8

    .line 355
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    .line 387
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_5
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method getAppearance()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 1382
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    .line 1383
    iget-object v1, p0, Lcom/cerience/reader/pdf/Annot;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    .line 1385
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->appearance:Ljava/lang/Object;

    goto :goto_0
.end method

.method getBorderStyle()Lcom/cerience/reader/pdf/AnnotBorderStyle;
    .locals 1

    .prologue
    .line 1389
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->borderStyle:Lcom/cerience/reader/pdf/AnnotBorderStyle;

    return-object v0
.end method

.method public getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1397
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->annotDict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getNextLine(Ljava/lang/String;ILcom/cerience/reader/pdf/GfxFont;DD)Lcom/cerience/reader/pdf/Annot$NextLineParams;
    .locals 12
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "font"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p4, "fontSize"    # D
    .param p6, "wMax"    # D

    .prologue
    .line 1225
    const-wide/16 v6, 0x0

    .line 1226
    .local v6, "w":D
    move v4, p2

    .local v4, "j":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_0

    cmpg-double v8, v6, p6

    if-lez v8, :cond_8

    .line 1240
    :cond_0
    cmpl-double v8, v6, p6

    if-lez v8, :cond_4

    .line 1241
    move v5, v4

    .local v5, "k":I
    :goto_1
    if-le v5, p2, :cond_1

    add-int/lit8 v8, v5, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_a

    .line 1242
    :cond_1
    :goto_2
    if-le v5, p2, :cond_2

    add-int/lit8 v8, v5, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-eq v8, v9, :cond_b

    .line 1243
    :cond_2
    if-le v5, p2, :cond_3

    .line 1244
    move v4, v5

    .line 1246
    :cond_3
    if-ne v4, p2, :cond_4

    .line 1249
    add-int/lit8 v4, p2, 0x1

    .line 1252
    .end local v5    # "k":I
    :cond_4
    move v3, v4

    .line 1255
    .local v3, "end":I
    const-wide/16 v6, 0x0

    .line 1256
    move v5, p2

    .restart local v5    # "k":I
    :goto_3
    if-lt v5, v4, :cond_c

    .line 1268
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_5

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-eq v8, v9, :cond_e

    .line 1271
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_6

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0xd

    if-ne v8, v9, :cond_6

    .line 1272
    add-int/lit8 v4, v4, 0x1

    .line 1274
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_7

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0xa

    if-ne v8, v9, :cond_7

    .line 1275
    add-int/lit8 v4, v4, 0x1

    .line 1278
    :cond_7
    new-instance v8, Lcom/cerience/reader/pdf/Annot$NextLineParams;

    invoke-direct {v8, v3, v6, v7, v4}, Lcom/cerience/reader/pdf/Annot$NextLineParams;-><init>(IDI)V

    return-object v8

    .line 1227
    .end local v3    # "end":I
    .end local v5    # "k":I
    :cond_8
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1228
    .local v0, "c":C
    const/16 v8, 0xa

    if-eq v0, v8, :cond_0

    const/16 v8, 0xd

    if-eq v0, v8, :cond_0

    .line 1231
    if-eqz p3, :cond_9

    invoke-virtual {p3}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v8

    if-nez v8, :cond_9

    move-object v8, p3

    .line 1232
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v8, v0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v8

    int-to-double v8, v8

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v10

    mul-double v1, v8, p4

    .line 1238
    .local v1, "dw":D
    :goto_5
    add-double/2addr v6, v1

    .line 1226
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 1236
    .end local v1    # "dw":D
    :cond_9
    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double v1, v8, p4

    .restart local v1    # "dw":D
    goto :goto_5

    .line 1241
    .end local v0    # "c":C
    .end local v1    # "dw":D
    .restart local v5    # "k":I
    :cond_a
    add-int/lit8 v5, v5, -0x1

    goto/16 :goto_1

    .line 1242
    :cond_b
    add-int/lit8 v5, v5, -0x1

    goto/16 :goto_2

    .line 1257
    .restart local v3    # "end":I
    :cond_c
    if-eqz p3, :cond_d

    invoke-virtual {p3}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v8

    if-nez v8, :cond_d

    move-object v8, p3

    .line 1258
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v8

    int-to-double v8, v8

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v10

    mul-double v1, v8, p4

    .line 1264
    .restart local v1    # "dw":D
    :goto_6
    add-double/2addr v6, v1

    .line 1256
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3

    .line 1262
    .end local v1    # "dw":D
    :cond_d
    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double v1, v8, p4

    .restart local v1    # "dw":D
    goto :goto_6

    .line 1269
    .end local v1    # "dw":D
    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4
.end method

.method public getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1401
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method match(Lcom/cerience/reader/pdf/PDFRef;)Z
    .locals 1
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 1393
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v0

    return v0
.end method

.method setColor(Lcom/cerience/reader/pdf/PDFArray;ZI)V
    .locals 9
    .param p1, "a"    # Lcom/cerience/reader/pdf/PDFArray;
    .param p2, "fill"    # Z
    .param p3, "adjust"    # I

    .prologue
    .line 630
    const/4 v5, 0x4

    new-array v1, v5, [D

    .line 634
    .local v1, "color":[D
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    .line 635
    .local v3, "nComps":I
    const/4 v5, 0x4

    if-le v3, v5, :cond_0

    .line 636
    const/4 v3, 0x4

    .line 638
    :cond_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v3, :cond_1

    const/4 v5, 0x4

    if-lt v2, v5, :cond_4

    .line 645
    :cond_1
    const/4 v5, 0x4

    if-ne v3, v5, :cond_2

    .line 646
    neg-int p3, p3

    .line 648
    :cond_2
    if-lez p3, :cond_7

    .line 649
    const/4 v2, 0x0

    :goto_1
    if-lt v2, v3, :cond_6

    .line 657
    :cond_3
    const/4 v5, 0x4

    if-ne v3, v5, :cond_9

    .line 658
    new-instance v5, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-wide v6, v1, v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x1

    aget-wide v6, v1, v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x2

    aget-wide v6, v1, v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x3

    aget-wide v6, v1, v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 659
    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p2, :cond_8

    const-string v5, "k"

    :goto_2
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 658
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 666
    .local v0, "buf":Ljava/lang/String;
    :goto_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/Annot;->appearBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 667
    return-void

    .line 639
    .end local v0    # "buf":Ljava/lang/String;
    :cond_4
    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj1":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_5

    .line 640
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj1":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    aput-wide v5, v1, v2

    .line 638
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 642
    .restart local v4    # "obj1":Ljava/lang/Object;
    :cond_5
    const-wide/16 v5, 0x0

    aput-wide v5, v1, v2

    goto :goto_4

    .line 650
    .end local v4    # "obj1":Ljava/lang/Object;
    :cond_6
    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    aget-wide v7, v1, v2

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    add-double/2addr v5, v7

    aput-wide v5, v1, v2

    .line 649
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 652
    :cond_7
    if-gez p3, :cond_3

    .line 653
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v3, :cond_3

    .line 654
    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    aget-wide v7, v1, v2

    mul-double/2addr v5, v7

    aput-wide v5, v1, v2

    .line 653
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 659
    :cond_8
    const-string v5, "K"

    goto :goto_2

    .line 660
    :cond_9
    const/4 v5, 0x3

    if-ne v3, v5, :cond_b

    .line 661
    new-instance v5, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-wide v6, v1, v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x1

    aget-wide v6, v1, v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x2

    aget-wide v6, v1, v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 662
    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p2, :cond_a

    const-string v5, "rg"

    :goto_6
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 661
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 663
    .restart local v0    # "buf":Ljava/lang/String;
    goto :goto_3

    .line 662
    .end local v0    # "buf":Ljava/lang/String;
    :cond_a
    const-string v5, "RG"

    goto :goto_6

    .line 664
    :cond_b
    new-instance v5, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-wide v6, v1, v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p2, :cond_c

    const-string v5, "g"

    :goto_7
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "buf":Ljava/lang/String;
    goto/16 :goto_3

    .end local v0    # "buf":Ljava/lang/String;
    :cond_c
    const-string v5, "G"

    goto :goto_7
.end method
