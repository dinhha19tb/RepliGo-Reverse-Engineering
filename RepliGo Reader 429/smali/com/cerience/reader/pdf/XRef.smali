.class public Lcom/cerience/reader/pdf/XRef;
.super Ljava/lang/Object;
.source "XRef.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/XRef$ObjectStream;,
        Lcom/cerience/reader/pdf/XRef$XRefEntry;,
        Lcom/cerience/reader/pdf/XRef$XRefEntryTable;
    }
.end annotation


# static fields
.field private static final MAX_STARTXREF_SCAN:I = 0x19000

.field static final XREFENTRYSIZE:I = 0x7

.field private static final XREF_TYPE_HYBRID:I = 0x2

.field private static final XREF_TYPE_STANDARD:I = 0x0

.field private static final XREF_TYPE_STREAM:I = 0x1

.field private static final defPermFlags:I = 0xfffc

.field private static final permChange:I = 0x8

.field private static final permCopy:I = 0x10

.field private static final permForms:I = 0x120

.field private static final permNotes:I = 0x20

.field private static final permPrint:I = 0x4

.field private static final xrefSearchSize:I = 0x400


# instance fields
.field private colorMapCache:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/cerience/reader/pdf/GfxImageColorMap;",
            ">;>;"
        }
    .end annotation
.end field

.field private encAlgorithm:I

.field private encVersion:I

.field private encrypted:Z

.field private fileKey:[B

.field private keyLength:I

.field private lastXRefPos:I

.field private objCache:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private ownerPasswordOk:Z

.field private permFlags:I

.field private root:Lcom/cerience/reader/pdf/PDFRef;

.field private start:I

.field private str:Lcom/cerience/reader/pdf/BaseStream;

.field private streamEnds:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private trailerDict:Lcom/cerience/reader/pdf/PDFDict;

.field private xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

.field private xrefOk:Z

.field private xrefType:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/BaseStream;Lcom/cerience/reader/render/PDFObserver;)V
    .locals 5
    .param p1, "strA"    # Lcom/cerience/reader/pdf/BaseStream;
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/DamagedException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    const/16 v2, 0x10

    new-array v2, v2, [B

    iput-object v2, p0, Lcom/cerience/reader/pdf/XRef;->fileKey:[B

    .line 295
    new-instance v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    .line 297
    iput-object v4, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 298
    iput-object v4, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    .line 300
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/XRef;->encrypted:Z

    .line 301
    const v2, 0xfffc

    iput v2, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    .line 302
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    .line 303
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    .line 304
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/XRef;->colorMapCache:Ljava/util/Hashtable;

    .line 307
    iput-object p1, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    .line 308
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/BaseStream;->getStart()I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/XRef;->start:I

    .line 309
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/XRef;->getStartXref()I

    move-result v1

    .line 313
    .local v1, "pos":I
    if-nez v1, :cond_2

    .line 314
    invoke-direct {p0}, Lcom/cerience/reader/pdf/XRef;->constructXRef()V

    .line 333
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/Root"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 334
    .local v0, "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_4

    .line 335
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/XRef;->root:Lcom/cerience/reader/pdf/PDFRef;

    .line 342
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p0}, Lcom/cerience/reader/pdf/PDFDict;->setXRef(Lcom/cerience/reader/pdf/XRef;)V

    .line 344
    :cond_1
    return-void

    .line 319
    :cond_2
    invoke-direct {p0, v1, p2}, Lcom/cerience/reader/pdf/XRef;->readXRef(ILcom/cerience/reader/render/PDFObserver;)I

    move-result v1

    .line 320
    if-eqz p2, :cond_3

    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 323
    :cond_3
    if-nez v1, :cond_2

    .line 327
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    if-nez v2, :cond_0

    .line 328
    invoke-direct {p0}, Lcom/cerience/reader/pdf/XRef;->constructXRef()V

    goto :goto_0

    .line 337
    .restart local v0    # "obj":Ljava/lang/Object;
    :cond_4
    invoke-direct {p0}, Lcom/cerience/reader/pdf/XRef;->constructXRef()V

    goto :goto_1
.end method

.method private constructXRef()V
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/DamagedException;
        }
    .end annotation

    .prologue
    .line 1035
    const/16 v17, -0x1

    .line 1036
    const-string v18, "PDF file is damaged - attempting to reconstruct xref table..."

    .line 1035
    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1037
    const/4 v7, 0x0

    .line 1038
    .local v7, "gotRoot":Z
    new-instance v17, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;-><init>()V

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    .line 1039
    new-instance v17, Ljava/util/Vector;

    invoke-direct/range {v17 .. v17}, Ljava/util/Vector;-><init>()V

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    .line 1041
    const/16 v17, 0x400

    move/from16 v0, v17

    new-array v4, v0, [C

    .line 1044
    .local v4, "charBuf":[C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/BaseStream;->reset()V

    .line 1046
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/BaseStream;->getPos()I

    move-result v16

    .line 1047
    .local v16, "pos":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/BaseStream;->getLine([C)I

    move-result v10

    .line 1048
    .local v10, "len":I
    if-gez v10, :cond_1

    .line 1139
    if-nez v7, :cond_13

    .line 1140
    const/16 v17, -0x1

    const-string v18, "Couldn\'t find trailer dictionary"

    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1141
    new-instance v17, Lcom/cerience/reader/pdf/DamagedException;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/DamagedException;-><init>()V

    throw v17

    .line 1051
    :cond_1
    new-instance v3, Ljava/lang/String;

    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-direct {v3, v4, v0, v10}, Ljava/lang/String;-><init>([CII)V

    .line 1054
    .local v3, "buf":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_2

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    move/from16 v0, v17

    and-int/lit16 v0, v0, 0xff

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v17

    if-nez v17, :cond_5

    .line 1056
    :cond_2
    if-lez v8, :cond_3

    .line 1057
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    invoke-virtual {v3, v8, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1061
    :cond_3
    const-string v17, "trailer"

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_6

    .line 1062
    new-instance v15, Lcom/cerience/reader/pdf/Parser;

    const/16 v17, 0x0

    new-instance v18, Lcom/cerience/reader/pdf/Lexer;

    const/16 v19, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    move-object/from16 v20, v0

    .line 1063
    add-int/lit8 v21, v16, 0x7

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    .line 1062
    invoke-virtual/range {v20 .. v24}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v20

    invoke-direct/range {v18 .. v20}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    .line 1063
    const/16 v19, 0x0

    .line 1062
    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v15, v0, v1, v2}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 1064
    .local v15, "parser":Lcom/cerience/reader/pdf/Parser;
    invoke-virtual {v15}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v14

    .local v14, "obj":Ljava/lang/Object;
    instance-of v0, v14, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v17, v0

    if-eqz v17, :cond_4

    move-object v12, v14

    .line 1065
    check-cast v12, Lcom/cerience/reader/pdf/PDFDict;

    .line 1066
    .local v12, "newTrailerDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v17, "/Root"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    instance-of v0, v14, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v17, v0

    if-eqz v17, :cond_4

    move-object/from16 v17, v14

    .line 1067
    check-cast v17, Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/XRef;->root:Lcom/cerience/reader/pdf/PDFRef;

    .line 1068
    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 1069
    const/4 v7, 0x1

    .line 1072
    .end local v12    # "newTrailerDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_4
    invoke-virtual {v15}, Lcom/cerience/reader/pdf/Parser;->close()V

    goto/16 :goto_0

    .line 1054
    .end local v14    # "obj":Ljava/lang/Object;
    .end local v15    # "parser":Lcom/cerience/reader/pdf/Parser;
    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 1075
    :cond_6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    if-lez v17, :cond_12

    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x30

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_12

    .line 1076
    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x39

    move/from16 v0, v17

    move/from16 v1, v18

    if-gt v0, v1, :cond_12

    .line 1077
    const/4 v8, 0x0

    .line 1078
    move v9, v8

    .line 1080
    .local v9, "j":I
    :cond_7
    add-int/lit8 v9, v9, 0x1

    .line 1081
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v9, v0, :cond_8

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x30

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_8

    .line 1082
    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x39

    .line 1079
    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_7

    .line 1084
    :cond_8
    :try_start_0
    invoke-virtual {v3, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v13

    .line 1088
    .local v13, "num":I
    move v8, v9

    .line 1089
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_0

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v17

    if-eqz v17, :cond_0

    .line 1091
    :cond_9
    add-int/lit8 v8, v8, 0x1

    .line 1092
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_a

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v17

    if-nez v17, :cond_9

    .line 1093
    :cond_a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_0

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x30

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_0

    .line 1094
    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x39

    move/from16 v0, v17

    move/from16 v1, v18

    if-gt v0, v1, :cond_0

    .line 1095
    move v9, v8

    .line 1097
    :cond_b
    add-int/lit8 v9, v9, 0x1

    .line 1098
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v9, v0, :cond_c

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x30

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_c

    .line 1099
    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v17

    const/16 v18, 0x39

    .line 1096
    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_b

    .line 1101
    :cond_c
    :try_start_1
    invoke-virtual {v3, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v6

    .line 1105
    .local v6, "gen":I
    move v8, v9

    .line 1106
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_0

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v17

    if-eqz v17, :cond_0

    .line 1108
    :cond_d
    add-int/lit8 v8, v8, 0x1

    .line 1109
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17

    move/from16 v0, v17

    if-ge v8, v0, :cond_e

    .line 1110
    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v17

    if-nez v17, :cond_d

    .line 1111
    :cond_e
    const-string v17, "obj"

    move-object/from16 v0, v17

    invoke-virtual {v3, v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v17

    if-eqz v17, :cond_0

    .line 1112
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-lt v13, v0, :cond_10

    .line 1113
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v8, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    .line 1114
    add-int/lit8 v17, v13, 0x1

    move/from16 v0, v17

    add-int/lit16 v0, v0, 0xff

    move/from16 v17, v0

    move/from16 v0, v17

    and-int/lit16 v11, v0, -0x100

    .line 1115
    .local v11, "newSize":I
    if-gez v11, :cond_f

    .line 1116
    const/16 v17, -0x1

    const-string v18, "Bad object number"

    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1117
    new-instance v17, Lcom/cerience/reader/pdf/DamagedException;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/DamagedException;-><init>()V

    throw v17

    .line 1085
    .end local v6    # "gen":I
    .end local v11    # "newSize":I
    .end local v13    # "num":I
    :catch_0
    move-exception v5

    .line 1086
    .local v5, "exc":Ljava/lang/NumberFormatException;
    goto/16 :goto_0

    .line 1102
    .end local v5    # "exc":Ljava/lang/NumberFormatException;
    .restart local v13    # "num":I
    :catch_1
    move-exception v5

    .line 1103
    .restart local v5    # "exc":Ljava/lang/NumberFormatException;
    goto/16 :goto_0

    .line 1119
    .end local v5    # "exc":Ljava/lang/NumberFormatException;
    .restart local v6    # "gen":I
    .restart local v11    # "newSize":I
    :cond_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 1121
    .end local v11    # "newSize":I
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v17, v0

    aget-byte v17, v17, v13

    if-eqz v17, :cond_11

    .line 1122
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v17, v0

    aget-short v17, v17, v13

    move/from16 v0, v17

    if-lt v6, v0, :cond_0

    .line 1123
    :cond_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v17, v0

    .line 1124
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/XRef;->start:I

    move/from16 v18, v0

    sub-int v18, v16, v18

    .line 1123
    aput v18, v17, v13

    .line 1125
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v17, v0

    int-to-short v0, v6

    move/from16 v18, v0

    aput-short v18, v17, v13

    .line 1126
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v17, v0

    const/16 v18, 0x1

    aput-byte v18, v17, v13

    goto/16 :goto_0

    .line 1134
    .end local v6    # "gen":I
    .end local v9    # "j":I
    .end local v13    # "num":I
    :cond_12
    const-string v17, "endstream"

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_0

    .line 1135
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    move-object/from16 v17, v0

    new-instance v18, Ljava/lang/Integer;

    move-object/from16 v0, v18

    move/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual/range {v17 .. v18}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1143
    .end local v3    # "buf":Ljava/lang/String;
    .end local v8    # "i":I
    :cond_13
    return-void
.end method

.method private escapeEncryptedData([B)[B
    .locals 9
    .param p1, "data"    # [B

    .prologue
    const/4 v8, 0x0

    const/16 v7, 0x5c

    .line 1380
    array-length v6, p1

    mul-int/lit8 v6, v6, 0x3

    add-int/lit8 v6, v6, 0x2

    new-array v0, v6, [B

    .line 1381
    .local v0, "buf":[B
    const/4 v3, 0x0

    .line 1382
    .local v3, "len":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v6, p1

    if-lt v2, v6, :cond_0

    .line 1406
    new-array v5, v3, [B

    .line 1407
    .local v5, "result":[B
    invoke-static {v0, v8, v5, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1408
    return-object v5

    .line 1383
    .end local v5    # "result":[B
    :cond_0
    aget-byte v1, p1, v2

    .line 1384
    .local v1, "c":B
    const/16 v6, 0x28

    if-eq v1, v6, :cond_1

    const/16 v6, 0x29

    if-eq v1, v6, :cond_1

    if-ne v1, v7, :cond_2

    .line 1385
    :cond_1
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .local v4, "len":I
    aput-byte v7, v0, v3

    .line 1386
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    aput-byte v1, v0, v4

    .line 1382
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1387
    :cond_2
    const/16 v6, 0xa

    if-ne v1, v6, :cond_3

    .line 1388
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v7, v0, v3

    .line 1389
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v6, 0x6e

    aput-byte v6, v0, v4

    goto :goto_1

    .line 1390
    :cond_3
    const/16 v6, 0xd

    if-ne v1, v6, :cond_4

    .line 1391
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v7, v0, v3

    .line 1392
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v6, 0x72

    aput-byte v6, v0, v4

    goto :goto_1

    .line 1393
    :cond_4
    const/16 v6, 0x9

    if-ne v1, v6, :cond_5

    .line 1394
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v7, v0, v3

    .line 1395
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v6, 0x74

    aput-byte v6, v0, v4

    goto :goto_1

    .line 1396
    :cond_5
    const/16 v6, 0x8

    if-ne v1, v6, :cond_6

    .line 1397
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v7, v0, v3

    .line 1398
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v6, 0x62

    aput-byte v6, v0, v4

    goto :goto_1

    .line 1399
    :cond_6
    const/16 v6, 0xff

    if-ne v1, v6, :cond_7

    .line 1400
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v7, v0, v3

    .line 1401
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v6, 0x66

    aput-byte v6, v0, v4

    goto :goto_1

    .line 1403
    :cond_7
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    aput-byte v1, v0, v3

    move v3, v4

    .end local v4    # "len":I
    .restart local v3    # "len":I
    goto :goto_1
.end method

.method private static formatContentString(Ljava/lang/String;)[B
    .locals 13
    .param p0, "content"    # Ljava/lang/String;

    .prologue
    const/16 v12, 0x29

    const/16 v11, 0x28

    const/16 v10, 0x5c

    .line 1414
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->hasNonASCIIChars(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 1415
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    mul-int/lit8 v9, v9, 0x3

    add-int/lit8 v9, v9, 0x2

    new-array v0, v9, [B

    .line 1416
    .local v0, "data":[B
    const/4 v3, 0x0

    .line 1418
    .local v3, "len":I
    :try_start_0
    const-string v9, "UTF-16BE"

    invoke-virtual {p0, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 1420
    .local v7, "src":[B
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .local v4, "len":I
    const/4 v9, -0x2

    :try_start_1
    aput-byte v9, v0, v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1421
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/4 v9, -0x1

    :try_start_2
    aput-byte v9, v0, v4

    .line 1423
    array-length v8, v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1424
    .local v8, "srcLength":I
    const/4 v2, 0x0

    .local v2, "i":I
    move v4, v3

    .end local v3    # "len":I
    .restart local v4    # "len":I
    :goto_0
    if-lt v2, v8, :cond_0

    .line 1436
    :try_start_3
    new-array v6, v4, [B

    .line 1437
    .local v6, "out":[B
    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v0, v9, v6, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1449
    .end local v0    # "data":[B
    .end local v2    # "i":I
    .end local v4    # "len":I
    .end local v6    # "out":[B
    .end local v7    # "src":[B
    .end local v8    # "srcLength":I
    :goto_1
    return-object v6

    .line 1425
    .restart local v0    # "data":[B
    .restart local v2    # "i":I
    .restart local v4    # "len":I
    .restart local v7    # "src":[B
    .restart local v8    # "srcLength":I
    :cond_0
    aget-byte v1, v7, v2

    .line 1426
    .local v1, "hiByte":B
    add-int/lit8 v9, v2, 0x1

    aget-byte v5, v7, v9
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1427
    .local v5, "lowByte":B
    if-eq v1, v11, :cond_1

    if-eq v1, v12, :cond_1

    if-ne v1, v10, :cond_2

    .line 1428
    :cond_1
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    const/16 v9, 0x5c

    :try_start_4
    aput-byte v9, v0, v4

    move v4, v3

    .line 1430
    .end local v3    # "len":I
    .restart local v4    # "len":I
    :cond_2
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    aput-byte v1, v0, v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1431
    if-eq v5, v11, :cond_3

    if-eq v5, v12, :cond_3

    if-ne v5, v10, :cond_5

    .line 1432
    :cond_3
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "len":I
    .restart local v4    # "len":I
    const/16 v9, 0x5c

    :try_start_5
    aput-byte v9, v0, v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 1434
    :goto_2
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "len":I
    .restart local v3    # "len":I
    :try_start_6
    aput-byte v5, v0, v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 1424
    add-int/lit8 v2, v2, 0x2

    move v4, v3

    .end local v3    # "len":I
    .restart local v4    # "len":I
    goto :goto_0

    .line 1439
    .end local v1    # "hiByte":B
    .end local v2    # "i":I
    .end local v4    # "len":I
    .end local v5    # "lowByte":B
    .end local v7    # "src":[B
    .end local v8    # "srcLength":I
    .restart local v3    # "len":I
    :catch_0
    move-exception v9

    .line 1444
    .end local v0    # "data":[B
    .end local v3    # "len":I
    :cond_4
    :goto_3
    const-string v9, "\\"

    const-string v10, "\\\\"

    invoke-static {p0, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1445
    .local v6, "out":Ljava/lang/String;
    const-string v9, "("

    const-string v10, "\\("

    invoke-static {v6, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1446
    const-string v9, ")"

    const-string v10, "\\)"

    invoke-static {v6, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1448
    const-string v9, "\n"

    const-string v10, "\\r"

    invoke-static {v6, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1449
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    goto :goto_1

    .line 1439
    .end local v6    # "out":Ljava/lang/String;
    .restart local v0    # "data":[B
    .restart local v4    # "len":I
    .restart local v7    # "src":[B
    :catch_1
    move-exception v9

    move v3, v4

    .end local v4    # "len":I
    .restart local v3    # "len":I
    goto :goto_3

    .restart local v1    # "hiByte":B
    .restart local v2    # "i":I
    .restart local v5    # "lowByte":B
    .restart local v8    # "srcLength":I
    :cond_5
    move v4, v3

    .end local v3    # "len":I
    .restart local v4    # "len":I
    goto :goto_2
.end method

.method private readXRef(ILcom/cerience/reader/render/PDFObserver;)I
    .locals 10
    .param p1, "pos"    # I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    const/4 v5, 0x0

    .line 413
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 416
    new-instance v3, Lcom/cerience/reader/pdf/Parser;

    new-instance v4, Lcom/cerience/reader/pdf/Lexer;

    iget-object v6, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    iget v7, p0, Lcom/cerience/reader/pdf/XRef;->start:I

    add-int/2addr v7, p1

    invoke-virtual {v6, v7, v5, v5, v9}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v6

    invoke-direct {v4, v9, v6}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    invoke-direct {v3, v9, v4, v8}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 417
    .local v3, "parser":Lcom/cerience/reader/pdf/Parser;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v2

    .line 421
    .local v2, "obj":Ljava/lang/Object;
    :try_start_0
    const-string v4, "xref"

    if-ne v2, v4, :cond_1

    .line 422
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 423
    invoke-direct {p0, v3, p1, p2}, Lcom/cerience/reader/pdf/XRef;->readXRefTable(Lcom/cerience/reader/pdf/Parser;ILcom/cerience/reader/render/PDFObserver;)I

    move-result v1

    .line 424
    .local v1, "more":I
    if-eqz p2, :cond_5

    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v4

    if-eqz v4, :cond_5

    .line 449
    :cond_0
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    move v1, v5

    .line 452
    .end local v1    # "more":I
    :goto_0
    return v1

    .line 429
    :cond_1
    :try_start_1
    instance-of v4, v2, Ljava/lang/Integer;

    if-eqz v4, :cond_6

    .line 430
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_2

    .line 449
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    move v1, v5

    .line 431
    goto :goto_0

    .line 433
    :cond_2
    :try_start_2
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v4

    const-string v6, "obj"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq v4, v6, :cond_3

    .line 449
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    move v1, v5

    .line 434
    goto :goto_0

    .line 436
    :cond_3
    :try_start_3
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_4

    .line 449
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    move v1, v5

    .line 437
    goto :goto_0

    .line 439
    :cond_4
    const/4 v4, 0x1

    :try_start_4
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 440
    move-object v0, v2

    check-cast v0, Lcom/cerience/reader/pdf/PDFStream;

    move-object v4, v0

    invoke-direct {p0, v4, p1, p2}, Lcom/cerience/reader/pdf/XRef;->readXRefStream(Lcom/cerience/reader/pdf/PDFStream;ILcom/cerience/reader/render/PDFObserver;)I

    move-result v1

    .line 441
    .restart local v1    # "more":I
    if-eqz p2, :cond_5

    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-result v4

    if-nez v4, :cond_0

    .line 449
    :cond_5
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    goto :goto_0

    .end local v1    # "more":I
    :cond_6
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    move v1, v5

    .line 445
    goto :goto_0

    .line 448
    :catchall_0
    move-exception v4

    .line 449
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 450
    throw v4
.end method

.method private readXRefStream(Lcom/cerience/reader/pdf/PDFStream;ILcom/cerience/reader/render/PDFObserver;)I
    .locals 18
    .param p1, "xrefStr"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "pos"    # I
    .param p3, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 606
    const/4 v1, 0x3

    new-array v3, v1, [I

    .line 611
    .local v3, "w":[I
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 613
    const/4 v1, 0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/XRef;->xrefType:I

    .line 615
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v12

    .line 617
    .local v12, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v1, "/Size"

    invoke-virtual {v12, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .local v16, "obj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v1, v0, Ljava/lang/Integer;

    if-nez v1, :cond_0

    .line 618
    const/4 v15, 0x0

    .line 679
    :goto_0
    return v15

    :cond_0
    move-object/from16 v1, v16

    .line 620
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 621
    .local v10, "newSize":I
    if-gez v10, :cond_1

    .line 622
    const/4 v15, 0x0

    goto :goto_0

    .line 624
    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-le v10, v1, :cond_2

    .line 625
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    invoke-virtual {v1, v10}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 628
    :cond_2
    const-string v1, "/W"

    invoke-virtual {v12, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v1, :cond_3

    move-object/from16 v1, v16

    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_4

    .line 629
    :cond_3
    const/4 v15, 0x0

    goto :goto_0

    .line 631
    :cond_4
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_1
    const/4 v1, 0x3

    if-lt v13, v1, :cond_7

    .line 641
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 642
    const-string v1, "/Index"

    invoke-virtual {v12, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 643
    .local v14, "idx":Ljava/lang/Object;
    instance-of v1, v14, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v1, :cond_10

    .line 644
    const/4 v13, 0x0

    :goto_2
    add-int/lit8 v2, v13, 0x1

    move-object v1, v14

    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v1

    if-lt v2, v1, :cond_b

    .line 667
    :cond_5
    const-string v1, "/Prev"

    invoke-virtual {v12, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 668
    move-object/from16 v0, v16

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_12

    move-object/from16 v1, v16

    .line 669
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 673
    .local v15, "nextPos":I
    :goto_3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    if-nez v1, :cond_6

    .line 674
    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 677
    :cond_6
    const/4 v1, 0x1

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 678
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto :goto_0

    .end local v14    # "idx":Ljava/lang/Object;
    .end local v15    # "nextPos":I
    :cond_7
    move-object/from16 v1, v16

    .line 632
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1, v13}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .local v17, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v1, v0, Ljava/lang/Integer;

    if-nez v1, :cond_8

    .line 633
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 635
    :cond_8
    check-cast v17, Ljava/lang/Integer;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, v3, v13

    .line 636
    aget v1, v3, v13

    if-ltz v1, :cond_9

    aget v1, v3, v13

    const/4 v2, 0x4

    if-le v1, v2, :cond_a

    .line 637
    :cond_9
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 631
    :cond_a
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .restart local v14    # "idx":Ljava/lang/Object;
    :cond_b
    move-object v1, v14

    .line 645
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1, v13}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v1, v0, Ljava/lang/Integer;

    if-nez v1, :cond_c

    .line 646
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 647
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 649
    :cond_c
    check-cast v16, Ljava/lang/Integer;

    .end local v16    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .local v4, "first":I
    move-object v1, v14

    .line 650
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    add-int/lit8 v2, v13, 0x1

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v16

    .restart local v16    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v1, v0, Ljava/lang/Integer;

    if-nez v1, :cond_d

    .line 651
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 652
    const/4 v15, 0x0

    goto/16 :goto_0

    :cond_d
    move-object/from16 v1, v16

    .line 654
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 655
    .local v5, "n":I
    if-ltz v4, :cond_e

    if-ltz v5, :cond_e

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/cerience/reader/pdf/XRef;->readXRefStreamSection(Lcom/cerience/reader/pdf/PDFStream;[IIILcom/cerience/reader/render/PDFObserver;)Z

    move-result v1

    if-eqz v1, :cond_e

    if-eqz p3, :cond_f

    invoke-interface/range {p3 .. p3}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 656
    :cond_e
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 657
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 644
    :cond_f
    add-int/lit8 v13, v13, 0x2

    goto/16 :goto_2

    .line 661
    .end local v4    # "first":I
    .end local v5    # "n":I
    :cond_10
    const/4 v9, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object v8, v3

    move-object/from16 v11, p3

    invoke-direct/range {v6 .. v11}, Lcom/cerience/reader/pdf/XRef;->readXRefStreamSection(Lcom/cerience/reader/pdf/PDFStream;[IIILcom/cerience/reader/render/PDFObserver;)Z

    move-result v1

    if-eqz v1, :cond_11

    if-eqz p3, :cond_5

    invoke-interface/range {p3 .. p3}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 662
    :cond_11
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 663
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 671
    :cond_12
    const/4 v15, 0x0

    .restart local v15    # "nextPos":I
    goto/16 :goto_3
.end method

.method private readXRefStreamSection(Lcom/cerience/reader/pdf/PDFStream;[IIILcom/cerience/reader/render/PDFObserver;)Z
    .locals 40
    .param p1, "xrefStr"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "w"    # [I
    .param p3, "first"    # I
    .param p4, "n"    # I
    .param p5, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 686
    const/4 v8, 0x0

    .line 688
    .local v8, "flateStream":Lcom/cerience/reader/pdf/FlateStream;
    add-int v37, p3, p4

    if-gez v37, :cond_0

    .line 689
    const/16 v37, 0x0

    .line 1017
    :goto_0
    return v37

    .line 691
    :cond_0
    add-int v37, p3, p4

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v38, v0

    move-object/from16 v0, v38

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v38, v0

    move/from16 v0, v37

    move/from16 v1, v38

    if-le v0, v1, :cond_6

    .line 692
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v37, v0

    if-lez v37, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v37, v0

    mul-int/lit8 v16, v37, 0x2

    .local v16, "newSize":I
    :goto_1
    add-int v37, p3, p4

    move/from16 v0, v37

    move/from16 v1, v16

    if-le v0, v1, :cond_1

    if-gtz v16, :cond_3

    .line 693
    :cond_1
    if-gez v16, :cond_4

    .line 694
    const/16 v37, 0x0

    goto :goto_0

    .line 692
    .end local v16    # "newSize":I
    :cond_2
    const/16 v16, 0x400

    goto :goto_1

    .restart local v16    # "newSize":I
    :cond_3
    shl-int/lit8 v16, v16, 0x1

    goto :goto_1

    .line 696
    :cond_4
    add-int v37, p3, p4

    move/from16 v0, v37

    add-int/lit16 v0, v0, 0x1388

    move/from16 v37, v0

    move/from16 v0, v16

    move/from16 v1, v37

    if-le v0, v1, :cond_5

    add-int v37, p3, p4

    move/from16 v0, v37

    add-int/lit16 v0, v0, 0x1388

    move/from16 v16, v0

    .line 697
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 700
    .end local v16    # "newSize":I
    :cond_6
    const/4 v4, 0x1

    .line 701
    .local v4, "bHighPred":Z
    const/4 v5, 0x1

    .line 702
    .local v5, "bNoPred":Z
    const/16 v37, 0x0

    aget v37, p2, v37

    const/16 v38, 0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-ne v0, v1, :cond_7

    const/16 v37, 0x1

    aget v37, p2, v37

    const/16 v38, 0x2

    move/from16 v0, v37

    move/from16 v1, v38

    if-lt v0, v1, :cond_7

    const/16 v37, 0x1

    aget v37, p2, v37

    const/16 v38, 0x4

    move/from16 v0, v37

    move/from16 v1, v38

    if-gt v0, v1, :cond_7

    const/16 v37, 0x2

    aget v37, p2, v37

    const/16 v38, 0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-eq v0, v1, :cond_8

    .line 703
    :cond_7
    const/4 v4, 0x0

    .line 705
    :cond_8
    move-object/from16 v0, p1

    instance-of v0, v0, Lcom/cerience/reader/pdf/FlateStream;

    move/from16 v37, v0

    if-nez v37, :cond_b

    .line 706
    const/4 v4, 0x0

    .line 724
    :cond_9
    :goto_2
    if-nez v4, :cond_23

    .line 725
    if-eqz v5, :cond_18

    .line 726
    const/16 v37, 0x0

    :try_start_0
    aget v20, p2, v37

    .line 727
    .local v20, "numTypeBytes":I
    const/16 v37, 0x1

    aget v19, p2, v37

    .line 728
    .local v19, "numOffsetBytes":I
    const/16 v37, 0x2

    aget v18, p2, v37

    .line 729
    .local v18, "numGenBytes":I
    add-int v37, v20, v19

    add-int v30, v37, v18

    .line 730
    .local v30, "rowBytes":I
    mul-int v32, p4, v30

    .line 731
    .local v32, "sectionBufSize":I
    move/from16 v0, v32

    new-array v0, v0, [B

    move-object/from16 v31, v0

    .line 732
    .local v31, "sectionBuf":[B
    const/16 v37, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    move/from16 v2, v37

    move/from16 v3, v32

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 733
    const/16 v29, 0x0

    .line 734
    .local v29, "progressCount":I
    const/4 v11, 0x0

    .line 735
    .local v11, "index":I
    move/from16 v10, p3

    .local v10, "i":I
    move v12, v11

    .end local v11    # "index":I
    .local v12, "index":I
    :goto_3
    add-int v37, p3, p4

    move/from16 v0, v37

    if-lt v10, v0, :cond_f

    .line 1017
    .end local v10    # "i":I
    .end local v12    # "index":I
    .end local v18    # "numGenBytes":I
    .end local v19    # "numOffsetBytes":I
    .end local v20    # "numTypeBytes":I
    .end local v29    # "progressCount":I
    .end local v30    # "rowBytes":I
    .end local v31    # "sectionBuf":[B
    .end local v32    # "sectionBufSize":I
    :cond_a
    :goto_4
    const/16 v37, 0x1

    goto/16 :goto_0

    :cond_b
    move-object/from16 v8, p1

    .line 708
    check-cast v8, Lcom/cerience/reader/pdf/FlateStream;

    .line 709
    iget-object v0, v8, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    move-object/from16 v37, v0

    if-nez v37, :cond_d

    .line 710
    const/4 v4, 0x0

    .line 719
    :cond_c
    :goto_5
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/FlateStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v37

    move-object/from16 v0, v37

    instance-of v0, v0, Lcom/cerience/reader/pdf/FileStream;

    move/from16 v37, v0

    if-nez v37, :cond_9

    .line 720
    const/4 v4, 0x0

    goto :goto_2

    .line 712
    :cond_d
    iget-object v0, v8, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    move-object/from16 v37, v0

    invoke-virtual/range {v37 .. v37}, Lcom/cerience/reader/pdf/StreamPredictor;->getPredictorValue()I

    move-result v37

    const/16 v38, 0xa

    move/from16 v0, v37

    move/from16 v1, v38

    if-ge v0, v1, :cond_e

    .line 713
    const/4 v4, 0x0

    .line 715
    :cond_e
    iget-object v0, v8, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    move-object/from16 v37, v0

    invoke-virtual/range {v37 .. v37}, Lcom/cerience/reader/pdf/StreamPredictor;->getPredictorValue()I

    move-result v37

    const/16 v38, 0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-eq v0, v1, :cond_c

    .line 716
    const/4 v5, 0x0

    goto :goto_5

    .line 736
    .restart local v10    # "i":I
    .restart local v12    # "index":I
    .restart local v18    # "numGenBytes":I
    .restart local v19    # "numOffsetBytes":I
    .restart local v20    # "numTypeBytes":I
    .restart local v29    # "progressCount":I
    .restart local v30    # "rowBytes":I
    .restart local v31    # "sectionBuf":[B
    .restart local v32    # "sectionBufSize":I
    :cond_f
    add-int/lit8 v29, v29, 0x1

    .line 737
    const/16 v37, 0x1e

    move/from16 v0, v29

    move/from16 v1, v37

    if-le v0, v1, :cond_11

    .line 738
    if-eqz p5, :cond_10

    :try_start_1
    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v37

    if-eqz v37, :cond_10

    .line 739
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 741
    :cond_10
    const/16 v29, 0x0

    .line 743
    :cond_11
    const/16 v37, 0x1

    move/from16 v0, v20

    move/from16 v1, v37

    if-ne v0, v1, :cond_12

    .line 744
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v37, v31, v12

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v33, v0

    .line 752
    .local v33, "type":I
    :goto_6
    const/16 v21, 0x0

    .local v21, "offset":I
    const/4 v13, 0x0

    .local v13, "j":I
    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_7
    move/from16 v0, v19

    if-lt v13, v0, :cond_15

    .line 755
    const/4 v9, 0x0

    .local v9, "gen":I
    const/4 v13, 0x0

    :goto_8
    move/from16 v0, v18

    if-lt v13, v0, :cond_16

    .line 758
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aget v37, v37, v10

    const/16 v38, -0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-ne v0, v1, :cond_17

    .line 759
    packed-switch v33, :pswitch_data_0

    .line 776
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 745
    .end local v9    # "gen":I
    .end local v13    # "j":I
    .end local v21    # "offset":I
    .end local v33    # "type":I
    :cond_12
    if-nez v20, :cond_13

    .line 746
    const/16 v33, 0x1

    .restart local v33    # "type":I
    move v11, v12

    .line 747
    .end local v12    # "index":I
    .restart local v11    # "index":I
    goto :goto_6

    .line 748
    .end local v11    # "index":I
    .end local v33    # "type":I
    .restart local v12    # "index":I
    :cond_13
    const/16 v33, 0x0

    .restart local v33    # "type":I
    const/4 v13, 0x0

    .restart local v13    # "j":I
    :goto_9
    move/from16 v0, v20

    if-lt v13, v0, :cond_14

    move v11, v12

    .end local v12    # "index":I
    .restart local v11    # "index":I
    goto :goto_6

    .line 749
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :cond_14
    shl-int/lit8 v37, v33, 0x8

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v33, v37, v38

    .line 748
    add-int/lit8 v13, v13, 0x1

    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    goto :goto_9

    .line 753
    .restart local v21    # "offset":I
    :cond_15
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v21, v37, v38

    .line 752
    add-int/lit8 v13, v13, 0x1

    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    goto :goto_7

    .line 756
    .restart local v9    # "gen":I
    :cond_16
    shl-int/lit8 v37, v9, 0x8

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v9, v37, v38

    .line 755
    add-int/lit8 v13, v13, 0x1

    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    goto :goto_8

    .line 761
    :pswitch_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 762
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 763
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x0

    aput-byte v38, v37, v10

    .line 735
    :cond_17
    :goto_a
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    .line 766
    :pswitch_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 767
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 768
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x1

    aput-byte v38, v37, v10

    goto :goto_a

    .line 1014
    .end local v9    # "gen":I
    .end local v10    # "i":I
    .end local v12    # "index":I
    .end local v13    # "j":I
    .end local v18    # "numGenBytes":I
    .end local v19    # "numOffsetBytes":I
    .end local v20    # "numTypeBytes":I
    .end local v21    # "offset":I
    .end local v29    # "progressCount":I
    .end local v30    # "rowBytes":I
    .end local v31    # "sectionBuf":[B
    .end local v32    # "sectionBufSize":I
    .end local v33    # "type":I
    :catch_0
    move-exception v37

    goto/16 :goto_4

    .line 771
    .restart local v9    # "gen":I
    .restart local v10    # "i":I
    .restart local v12    # "index":I
    .restart local v13    # "j":I
    .restart local v18    # "numGenBytes":I
    .restart local v19    # "numOffsetBytes":I
    .restart local v20    # "numTypeBytes":I
    .restart local v21    # "offset":I
    .restart local v29    # "progressCount":I
    .restart local v30    # "rowBytes":I
    .restart local v31    # "sectionBuf":[B
    .restart local v32    # "sectionBufSize":I
    .restart local v33    # "type":I
    :pswitch_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 772
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 773
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x2

    aput-byte v38, v37, v10

    goto :goto_a

    .line 782
    .end local v9    # "gen":I
    .end local v10    # "i":I
    .end local v12    # "index":I
    .end local v13    # "j":I
    .end local v18    # "numGenBytes":I
    .end local v19    # "numOffsetBytes":I
    .end local v20    # "numTypeBytes":I
    .end local v21    # "offset":I
    .end local v29    # "progressCount":I
    .end local v30    # "rowBytes":I
    .end local v31    # "sectionBuf":[B
    .end local v32    # "sectionBufSize":I
    .end local v33    # "type":I
    :cond_18
    const/16 v29, 0x0

    .line 783
    .restart local v29    # "progressCount":I
    move/from16 v10, p3

    .restart local v10    # "i":I
    :goto_b
    add-int v37, p3, p4

    move/from16 v0, v37

    if-ge v10, v0, :cond_a

    .line 784
    add-int/lit8 v29, v29, 0x1

    .line 785
    const/16 v37, 0x1e

    move/from16 v0, v29

    move/from16 v1, v37

    if-le v0, v1, :cond_1a

    .line 786
    if-eqz p5, :cond_19

    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v37

    if-eqz v37, :cond_19

    .line 787
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 789
    :cond_19
    const/16 v29, 0x0

    .line 791
    :cond_1a
    const/16 v37, 0x0

    aget v37, p2, v37

    if-nez v37, :cond_1c

    .line 792
    const/16 v33, 0x1

    .line 801
    .restart local v33    # "type":I
    :cond_1b
    const/16 v21, 0x0

    .restart local v21    # "offset":I
    const/4 v13, 0x0

    .restart local v13    # "j":I
    :goto_c
    const/16 v37, 0x1

    aget v37, p2, v37

    move/from16 v0, v37

    if-lt v13, v0, :cond_1e

    .line 807
    const/4 v9, 0x0

    .restart local v9    # "gen":I
    const/4 v13, 0x0

    :goto_d
    const/16 v37, 0x2

    aget v37, p2, v37

    move/from16 v0, v37

    if-lt v13, v0, :cond_20

    .line 813
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aget v37, v37, v10

    const/16 v38, -0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-ne v0, v1, :cond_22

    .line 814
    packed-switch v33, :pswitch_data_1

    .line 831
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 794
    .end local v9    # "gen":I
    .end local v13    # "j":I
    .end local v21    # "offset":I
    .end local v33    # "type":I
    :cond_1c
    const/16 v33, 0x0

    .restart local v33    # "type":I
    const/4 v13, 0x0

    .restart local v13    # "j":I
    :goto_e
    const/16 v37, 0x0

    aget v37, p2, v37

    move/from16 v0, v37

    if-ge v13, v0, :cond_1b

    .line 795
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    .local v6, "c":I
    const/16 v37, -0x1

    move/from16 v0, v37

    if-ne v6, v0, :cond_1d

    .line 796
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 798
    :cond_1d
    shl-int/lit8 v37, v33, 0x8

    add-int v33, v37, v6

    .line 794
    add-int/lit8 v13, v13, 0x1

    goto :goto_e

    .line 802
    .end local v6    # "c":I
    .restart local v21    # "offset":I
    :cond_1e
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    .restart local v6    # "c":I
    const/16 v37, -0x1

    move/from16 v0, v37

    if-ne v6, v0, :cond_1f

    .line 803
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 805
    :cond_1f
    shl-int/lit8 v37, v21, 0x8

    add-int v21, v37, v6

    .line 801
    add-int/lit8 v13, v13, 0x1

    goto :goto_c

    .line 808
    .end local v6    # "c":I
    .restart local v9    # "gen":I
    :cond_20
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    .restart local v6    # "c":I
    const/16 v37, -0x1

    move/from16 v0, v37

    if-ne v6, v0, :cond_21

    .line 809
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 811
    :cond_21
    shl-int/lit8 v37, v9, 0x8

    add-int v9, v37, v6

    .line 807
    add-int/lit8 v13, v13, 0x1

    goto :goto_d

    .line 816
    .end local v6    # "c":I
    :pswitch_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 817
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 818
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x0

    aput-byte v38, v37, v10

    .line 783
    :cond_22
    :goto_f
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_b

    .line 821
    :pswitch_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 822
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 823
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x1

    aput-byte v38, v37, v10

    goto :goto_f

    .line 826
    :pswitch_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 827
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 828
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x2

    aput-byte v38, v37, v10

    goto :goto_f

    .line 840
    .end local v9    # "gen":I
    .end local v10    # "i":I
    .end local v13    # "j":I
    .end local v21    # "offset":I
    .end local v29    # "progressCount":I
    .end local v33    # "type":I
    :cond_23
    const/16 v37, 0x1

    aget v19, p2, v37

    .line 841
    .restart local v19    # "numOffsetBytes":I
    add-int/lit8 v30, v19, 0x2

    .line 842
    .restart local v30    # "rowBytes":I
    add-int/lit8 v37, v30, 0x1

    mul-int v32, p4, v37

    .line 843
    .restart local v32    # "sectionBufSize":I
    move/from16 v0, v32

    new-array v0, v0, [B

    move-object/from16 v31, v0

    .line 844
    .restart local v31    # "sectionBuf":[B
    const/16 v37, 0x0

    move-object/from16 v0, v31

    move/from16 v1, v37

    move/from16 v2, v32

    invoke-virtual {v8, v0, v1, v2}, Lcom/cerience/reader/pdf/FlateStream;->read([BII)I

    .line 847
    iget-object v0, v8, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    move-object/from16 v37, v0

    invoke-virtual/range {v37 .. v37}, Lcom/cerience/reader/pdf/StreamPredictor;->getPredLine()[I

    move-result-object v28

    .line 848
    .local v28, "predLine":[I
    const/4 v11, 0x0

    .line 849
    .restart local v11    # "index":I
    const/16 v29, 0x0

    .line 850
    .restart local v29    # "progressCount":I
    move/from16 v10, p3

    .restart local v10    # "i":I
    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_10
    add-int v37, p3, p4

    move/from16 v0, v37

    if-ge v10, v0, :cond_a

    .line 851
    add-int/lit8 v29, v29, 0x1

    .line 852
    const/16 v37, 0x1e

    move/from16 v0, v29

    move/from16 v1, v37

    if-le v0, v1, :cond_25

    .line 853
    if-eqz p5, :cond_24

    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v37

    if-eqz v37, :cond_24

    .line 854
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 856
    :cond_24
    const/16 v29, 0x0

    .line 858
    :cond_25
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v7, v31, v12

    .line 859
    .local v7, "filter":I
    const/16 v37, 0x1

    move/from16 v0, v37

    if-ne v7, v0, :cond_26

    .line 861
    const/16 v37, 0x0

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v38, v31, v11

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 862
    const/16 v37, 0x0

    aget v33, v28, v37

    .line 864
    .restart local v33    # "type":I
    const/16 v37, 0x1

    const/16 v38, 0x0

    aget v38, v28, v38

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v39, v31, v12

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 865
    const/16 v37, 0x1

    aget v37, v28, v37

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    .line 866
    .restart local v21    # "offset":I
    const/16 v37, 0x2

    const/16 v38, 0x1

    aget v38, v28, v38

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v39, v31, v11

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 867
    shl-int/lit8 v37, v21, 0x8

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int v21, v37, v38

    .line 868
    const/16 v26, 0x3

    .line 869
    .local v26, "predIndex":I
    const/16 v37, 0x3

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_3a

    .line 870
    const/16 v37, 0x2

    aget v37, v28, v37

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 871
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v27, v26, 0x1

    .end local v26    # "predIndex":I
    .local v27, "predIndex":I
    aget v38, v28, v26

    add-int v21, v37, v38

    move v12, v11

    .line 873
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_11
    const/16 v37, 0x4

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_39

    .line 874
    add-int/lit8 v37, v27, -0x1

    aget v37, v28, v37

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v27

    .line 875
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v26, v27, 0x1

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    aget v38, v28, v27

    add-int v21, v37, v38

    move v12, v11

    .line 878
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_12
    add-int/lit8 v37, v26, -0x1

    aget v37, v28, v37

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 879
    aget v9, v28, v26

    .line 991
    .restart local v9    # "gen":I
    :goto_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aget v37, v37, v10

    const/16 v38, -0x1

    move/from16 v0, v37

    move/from16 v1, v38

    if-ne v0, v1, :cond_30

    .line 992
    packed-switch v33, :pswitch_data_2

    .line 1009
    const/16 v37, 0x0

    goto/16 :goto_0

    .line 880
    .end local v9    # "gen":I
    .end local v21    # "offset":I
    .end local v26    # "predIndex":I
    .end local v33    # "type":I
    :cond_26
    const/16 v37, 0x2

    move/from16 v0, v37

    if-ne v7, v0, :cond_27

    .line 882
    const/16 v37, 0x0

    const/16 v38, 0x0

    aget v38, v28, v38

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v39, v31, v11

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 883
    const/16 v37, 0x0

    aget v33, v28, v37

    .line 885
    .restart local v33    # "type":I
    const/16 v37, 0x1

    const/16 v38, 0x1

    aget v38, v28, v38

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v39, v31, v12

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 886
    const/16 v37, 0x1

    aget v37, v28, v37

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    .line 887
    .restart local v21    # "offset":I
    const/16 v37, 0x2

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v39, v31, v11

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 888
    shl-int/lit8 v37, v21, 0x8

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int v21, v37, v38

    .line 889
    const/16 v26, 0x3

    .line 890
    .restart local v26    # "predIndex":I
    const/16 v37, 0x3

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_38

    .line 891
    aget v37, v28, v26

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 892
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v27, v26, 0x1

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    aget v38, v28, v26

    add-int v21, v37, v38

    move v12, v11

    .line 894
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_14
    const/16 v37, 0x4

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_37

    .line 895
    aget v37, v28, v27

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v27

    .line 896
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v26, v27, 0x1

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    aget v38, v28, v27

    add-int v21, v37, v38

    move v12, v11

    .line 899
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_15
    aget v37, v28, v26

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 900
    aget v9, v28, v26

    .line 901
    .restart local v9    # "gen":I
    goto/16 :goto_13

    .end local v9    # "gen":I
    .end local v21    # "offset":I
    .end local v26    # "predIndex":I
    .end local v33    # "type":I
    :cond_27
    const/16 v37, 0x3

    move/from16 v0, v37

    if-ne v7, v0, :cond_28

    .line 903
    const/16 v37, 0x0

    const/16 v38, 0x0

    aget v38, v28, v38

    ushr-int/lit8 v38, v38, 0x1

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v39, v31, v11

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 904
    const/16 v37, 0x0

    aget v33, v28, v37

    .line 906
    .restart local v33    # "type":I
    const/16 v37, 0x1

    const/16 v38, 0x0

    aget v38, v28, v38

    const/16 v39, 0x1

    aget v39, v28, v39

    add-int v38, v38, v39

    ushr-int/lit8 v38, v38, 0x1

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v39, v31, v12

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 907
    const/16 v37, 0x1

    aget v37, v28, v37

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v21, v0

    .line 908
    .restart local v21    # "offset":I
    const/16 v37, 0x2

    const/16 v38, 0x1

    aget v38, v28, v38

    const/16 v39, 0x2

    aget v39, v28, v39

    add-int v38, v38, v39

    ushr-int/lit8 v38, v38, 0x1

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v39, v31, v11

    move/from16 v0, v39

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v0

    add-int v38, v38, v39

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 909
    shl-int/lit8 v37, v21, 0x8

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int v21, v37, v38

    .line 910
    const/16 v26, 0x3

    .line 911
    .restart local v26    # "predIndex":I
    const/16 v37, 0x3

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_36

    .line 912
    const/16 v37, 0x2

    aget v37, v28, v37

    aget v38, v28, v26

    add-int v37, v37, v38

    ushr-int/lit8 v37, v37, 0x1

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 913
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v27, v26, 0x1

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    aget v38, v28, v26

    add-int v21, v37, v38

    move v12, v11

    .line 915
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_16
    const/16 v37, 0x4

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_35

    .line 916
    add-int/lit8 v37, v27, -0x1

    aget v37, v28, v37

    aget v38, v28, v27

    add-int v37, v37, v38

    ushr-int/lit8 v37, v37, 0x1

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v27

    .line 917
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v26, v27, 0x1

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    aget v38, v28, v27

    add-int v21, v37, v38

    move v12, v11

    .line 920
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_17
    add-int/lit8 v37, v26, -0x1

    aget v37, v28, v37

    aget v38, v28, v26

    add-int v37, v37, v38

    ushr-int/lit8 v37, v37, 0x1

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    add-int v37, v37, v38

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 921
    aget v9, v28, v26

    .line 922
    .restart local v9    # "gen":I
    goto/16 :goto_13

    .end local v9    # "gen":I
    .end local v21    # "offset":I
    .end local v26    # "predIndex":I
    .end local v33    # "type":I
    :cond_28
    const/16 v37, 0x4

    move/from16 v0, v37

    if-ne v7, v0, :cond_2f

    .line 923
    const/16 v37, 0x0

    aget v37, p2, v37

    const/16 v38, 0x1

    aget v38, p2, v38

    add-int v37, v37, v38

    const/16 v38, 0x2

    aget v38, p2, v38

    add-int v17, v37, v38

    .line 924
    .local v17, "numBytes":I
    const/16 v35, 0x0

    .line 925
    .local v35, "upLeft":I
    const/4 v15, 0x0

    .line 926
    .local v15, "left":I
    const/4 v14, 0x0

    .local v14, "k":I
    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_18
    move/from16 v0, v17

    if-lt v14, v0, :cond_29

    .line 954
    const/16 v37, 0x0

    aget v33, v28, v37

    .line 956
    .restart local v33    # "type":I
    const/16 v37, 0x1

    aget v21, v28, v37

    .line 957
    .restart local v21    # "offset":I
    shl-int/lit8 v37, v21, 0x8

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int v21, v37, v38

    .line 958
    const/16 v26, 0x3

    .line 959
    .restart local v26    # "predIndex":I
    const/16 v37, 0x3

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_34

    .line 960
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v27, v26, 0x1

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    aget v38, v28, v26

    add-int v21, v37, v38

    .line 962
    :goto_19
    const/16 v37, 0x4

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_33

    .line 963
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v26, v27, 0x1

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    aget v38, v28, v27

    add-int v21, v37, v38

    .line 966
    :goto_1a
    aget v9, v28, v26

    .restart local v9    # "gen":I
    move v11, v12

    .line 967
    .end local v12    # "index":I
    .restart local v11    # "index":I
    goto/16 :goto_13

    .line 927
    .end local v9    # "gen":I
    .end local v11    # "index":I
    .end local v21    # "offset":I
    .end local v26    # "predIndex":I
    .end local v33    # "type":I
    .restart local v12    # "index":I
    :cond_29
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v37, v31, v12

    move/from16 v0, v37

    and-int/lit16 v6, v0, 0xff

    .line 928
    .restart local v6    # "c":I
    aget v34, v28, v14

    .line 929
    .local v34, "up":I
    move/from16 v36, v34

    .line 930
    .local v36, "upLeftSave":I
    add-int v37, v15, v34

    sub-int v22, v37, v35

    .line 931
    .local v22, "p":I
    sub-int v23, v22, v15

    .line 932
    .local v23, "pa":I
    if-gez v23, :cond_2a

    .line 933
    move/from16 v0, v23

    neg-int v0, v0

    move/from16 v23, v0

    .line 935
    :cond_2a
    sub-int v24, v22, v34

    .line 936
    .local v24, "pb":I
    if-gez v24, :cond_2b

    .line 937
    move/from16 v0, v24

    neg-int v0, v0

    move/from16 v24, v0

    .line 939
    :cond_2b
    sub-int v25, v22, v35

    .line 940
    .local v25, "pc":I
    if-gez v25, :cond_2c

    .line 941
    move/from16 v0, v25

    neg-int v0, v0

    move/from16 v25, v0

    .line 943
    :cond_2c
    move/from16 v0, v23

    move/from16 v1, v24

    if-gt v0, v1, :cond_2d

    move/from16 v0, v23

    move/from16 v1, v25

    if-gt v0, v1, :cond_2d

    .line 944
    add-int v37, v15, v6

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v14

    .line 950
    :goto_1b
    move/from16 v35, v36

    .line 951
    aget v15, v28, v14

    .line 926
    add-int/lit8 v14, v14, 0x1

    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    goto/16 :goto_18

    .line 945
    .end local v12    # "index":I
    .restart local v11    # "index":I
    :cond_2d
    move/from16 v0, v24

    move/from16 v1, v25

    if-gt v0, v1, :cond_2e

    .line 946
    add-int v37, v34, v6

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v14

    goto :goto_1b

    .line 948
    :cond_2e
    add-int v37, v35, v6

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v14

    goto :goto_1b

    .line 970
    .end local v6    # "c":I
    .end local v14    # "k":I
    .end local v15    # "left":I
    .end local v17    # "numBytes":I
    .end local v22    # "p":I
    .end local v23    # "pa":I
    .end local v24    # "pb":I
    .end local v25    # "pc":I
    .end local v34    # "up":I
    .end local v35    # "upLeft":I
    .end local v36    # "upLeftSave":I
    :cond_2f
    const/16 v37, 0x0

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v38, v31, v11

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 971
    const/16 v37, 0x0

    aget v33, v28, v37

    .line 973
    .restart local v33    # "type":I
    const/16 v37, 0x1

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v38, v31, v12

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 974
    const/16 v37, 0x1

    aget v21, v28, v37

    .line 975
    .restart local v21    # "offset":I
    const/16 v37, 0x2

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "index":I
    .restart local v12    # "index":I
    aget-byte v38, v31, v11

    move/from16 v0, v38

    and-int/lit16 v0, v0, 0xff

    move/from16 v38, v0

    aput v38, v28, v37

    .line 976
    shl-int/lit8 v37, v21, 0x8

    const/16 v38, 0x2

    aget v38, v28, v38

    add-int v21, v37, v38

    .line 977
    const/16 v26, 0x3

    .line 978
    .restart local v26    # "predIndex":I
    const/16 v37, 0x3

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_32

    .line 979
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v37, v31, v12

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 980
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v27, v26, 0x1

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    aget v38, v28, v26

    add-int v21, v37, v38

    move v12, v11

    .line 982
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_1c
    const/16 v37, 0x4

    move/from16 v0, v19

    move/from16 v1, v37

    if-lt v0, v1, :cond_31

    .line 983
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v37, v31, v12

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v27

    .line 984
    shl-int/lit8 v37, v21, 0x8

    add-int/lit8 v26, v27, 0x1

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    aget v38, v28, v27

    add-int v21, v37, v38

    move v12, v11

    .line 987
    .end local v11    # "index":I
    .restart local v12    # "index":I
    :goto_1d
    add-int/lit8 v11, v12, 0x1

    .end local v12    # "index":I
    .restart local v11    # "index":I
    aget-byte v37, v31, v12

    move/from16 v0, v37

    and-int/lit16 v0, v0, 0xff

    move/from16 v37, v0

    aput v37, v28, v26

    .line 988
    aget v9, v28, v26

    .restart local v9    # "gen":I
    goto/16 :goto_13

    .line 994
    :pswitch_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 995
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 996
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x0

    aput-byte v38, v37, v10

    .line 850
    :cond_30
    :goto_1e
    add-int/lit8 v10, v10, 0x1

    move v12, v11

    .end local v11    # "index":I
    .restart local v12    # "index":I
    goto/16 :goto_10

    .line 999
    .end local v12    # "index":I
    .restart local v11    # "index":I
    :pswitch_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 1000
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 1001
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x1

    aput-byte v38, v37, v10

    goto :goto_1e

    .line 1004
    :pswitch_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v37, v0

    aput v21, v37, v10

    .line 1005
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v37, v0

    int-to-short v0, v9

    move/from16 v38, v0

    aput-short v38, v37, v10

    .line 1006
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v37, v0

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v37, v0

    const/16 v38, 0x2

    aput-byte v38, v37, v10
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1e

    .end local v9    # "gen":I
    .end local v11    # "index":I
    .end local v26    # "predIndex":I
    .restart local v12    # "index":I
    .restart local v27    # "predIndex":I
    :cond_31
    move/from16 v26, v27

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    goto/16 :goto_1d

    :cond_32
    move/from16 v27, v26

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    goto/16 :goto_1c

    .restart local v14    # "k":I
    .restart local v15    # "left":I
    .restart local v17    # "numBytes":I
    .restart local v35    # "upLeft":I
    :cond_33
    move/from16 v26, v27

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    goto/16 :goto_1a

    :cond_34
    move/from16 v27, v26

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    goto/16 :goto_19

    .end local v14    # "k":I
    .end local v15    # "left":I
    .end local v17    # "numBytes":I
    .end local v35    # "upLeft":I
    :cond_35
    move/from16 v26, v27

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    goto/16 :goto_17

    :cond_36
    move/from16 v27, v26

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    goto/16 :goto_16

    :cond_37
    move/from16 v26, v27

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    goto/16 :goto_15

    :cond_38
    move/from16 v27, v26

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    goto/16 :goto_14

    :cond_39
    move/from16 v26, v27

    .end local v27    # "predIndex":I
    .restart local v26    # "predIndex":I
    goto/16 :goto_12

    :cond_3a
    move/from16 v27, v26

    .end local v26    # "predIndex":I
    .restart local v27    # "predIndex":I
    goto/16 :goto_11

    .line 759
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 814
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch

    .line 992
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method private readXRefTable(Lcom/cerience/reader/pdf/Parser;ILcom/cerience/reader/render/PDFObserver;)I
    .locals 27
    .param p1, "parser"    # Lcom/cerience/reader/pdf/Parser;
    .param p2, "pos"    # I
    .param p3, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 464
    const/16 v24, 0x0

    move/from16 v0, v24

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    .line 466
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/Parser;->lookObj()Ljava/lang/Object;

    move-result-object v16

    .line 467
    .local v16, "obj":Ljava/lang/Object;
    const-string v24, "trailer"

    move-object/from16 v0, v16

    move-object/from16 v1, v24

    if-ne v0, v1, :cond_2

    .line 563
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v16

    .line 565
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v24, v0

    if-nez v24, :cond_19

    .line 566
    const/4 v15, 0x0

    .line 598
    :cond_1
    :goto_0
    return v15

    .line 470
    :cond_2
    move-object/from16 v0, v16

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v24, v0

    if-nez v24, :cond_3

    .line 471
    const/4 v15, 0x0

    goto :goto_0

    .line 473
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/Parser;->getXrefTableObject()Ljava/lang/Object;

    move-result-object v16

    .line 474
    check-cast v16, Ljava/lang/Integer;

    .end local v16    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 475
    .local v7, "first":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/Parser;->getXrefTableObject()Ljava/lang/Object;

    move-result-object v16

    .line 476
    .restart local v16    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v24, v0

    if-nez v24, :cond_4

    .line 477
    const/4 v15, 0x0

    goto :goto_0

    :cond_4
    move-object/from16 v24, v16

    .line 479
    check-cast v24, Ljava/lang/Integer;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 480
    .local v13, "n":I
    if-ltz v7, :cond_5

    if-ltz v13, :cond_5

    add-int v24, v7, v13

    if-gez v24, :cond_6

    .line 481
    :cond_5
    const/4 v15, 0x0

    goto :goto_0

    .line 483
    :cond_6
    add-int v24, v7, v13

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v25, v0

    move/from16 v0, v24

    move/from16 v1, v25

    if-le v0, v1, :cond_c

    .line 484
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v24, v0

    if-lez v24, :cond_8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    move/from16 v24, v0

    mul-int/lit8 v14, v24, 0x2

    .local v14, "newSize":I
    :goto_1
    add-int v24, v7, v13

    move/from16 v0, v24

    if-le v0, v14, :cond_7

    if-gtz v14, :cond_9

    .line 485
    :cond_7
    if-gez v14, :cond_a

    .line 486
    const/4 v15, 0x0

    goto :goto_0

    .line 484
    .end local v14    # "newSize":I
    :cond_8
    const/16 v14, 0x400

    goto :goto_1

    .restart local v14    # "newSize":I
    :cond_9
    shl-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 488
    :cond_a
    add-int v24, v7, v13

    move/from16 v0, v24

    add-int/lit16 v0, v0, 0x1388

    move/from16 v24, v0

    move/from16 v0, v24

    if-le v14, v0, :cond_b

    add-int v24, v7, v13

    move/from16 v0, v24

    add-int/lit16 v14, v0, 0x1388

    .line 489
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 492
    .end local v14    # "newSize":I
    :cond_c
    mul-int/lit8 v24, v13, 0x14

    move/from16 v0, v24

    new-array v0, v0, [B

    move-object/from16 v22, v0

    .line 493
    .local v22, "xrefBuf":[B
    mul-int/lit8 v24, v13, 0x14

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Parser;->makeXrefTableStream(I)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v23

    .line 494
    .local v23, "xrefTableStream":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 496
    const/16 v24, 0x0

    mul-int/lit8 v25, v13, 0x14

    :try_start_0
    move-object/from16 v0, v23

    move-object/from16 v1, v22

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 500
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 502
    const/4 v10, 0x0

    .line 503
    .local v10, "index":I
    const/16 v20, 0x0

    .line 504
    .local v20, "progressCount":I
    move v9, v7

    .local v9, "i":I
    :goto_2
    add-int v24, v7, v13

    move/from16 v0, v24

    if-ge v9, v0, :cond_0

    .line 505
    const/4 v4, 0x0

    .line 506
    .local v4, "bError":Z
    add-int/lit8 v20, v20, 0x1

    .line 507
    const/16 v24, 0x1e

    move/from16 v0, v20

    move/from16 v1, v24

    if-le v0, v1, :cond_e

    .line 508
    if-eqz p3, :cond_d

    invoke-interface/range {p3 .. p3}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v24

    if-eqz v24, :cond_d

    .line 509
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 497
    .end local v4    # "bError":Z
    .end local v9    # "i":I
    .end local v10    # "index":I
    .end local v20    # "progressCount":I
    :catch_0
    move-exception v6

    .line 498
    .local v6, "e":Ljava/io/IOException;
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 511
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v4    # "bError":Z
    .restart local v9    # "i":I
    .restart local v10    # "index":I
    .restart local v20    # "progressCount":I
    :cond_d
    const/16 v20, 0x0

    .line 514
    :cond_e
    const/16 v18, 0x0

    .line 515
    .local v18, "offset":I
    const/4 v12, 0x0

    .local v12, "j":I
    move v11, v10

    .end local v10    # "index":I
    .local v11, "index":I
    :goto_3
    const/16 v24, 0xa

    move/from16 v0, v24

    if-lt v12, v0, :cond_f

    .line 521
    add-int/lit8 v10, v11, 0x1

    .line 524
    .end local v11    # "index":I
    .restart local v10    # "index":I
    const/4 v8, 0x0

    .line 525
    .local v8, "gen":I
    const/4 v12, 0x0

    move v11, v10

    .end local v10    # "index":I
    .restart local v11    # "index":I
    :goto_4
    const/16 v24, 0x5

    move/from16 v0, v24

    if-lt v12, v0, :cond_12

    .line 531
    add-int/lit8 v10, v11, 0x1

    .line 534
    .end local v11    # "index":I
    .restart local v10    # "index":I
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .restart local v11    # "index":I
    aget-byte v24, v22, v10

    move/from16 v0, v24

    and-int/lit16 v5, v0, 0xff

    .line 535
    .local v5, "c":I
    const/16 v24, 0x6e

    move/from16 v0, v24

    if-ne v5, v0, :cond_17

    .line 536
    if-eqz v4, :cond_15

    .line 537
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 516
    .end local v5    # "c":I
    .end local v8    # "gen":I
    :cond_f
    add-int/lit8 v10, v11, 0x1

    .end local v11    # "index":I
    .restart local v10    # "index":I
    aget-byte v24, v22, v11

    move/from16 v0, v24

    and-int/lit16 v5, v0, 0xff

    .line 517
    .restart local v5    # "c":I
    const/16 v24, 0x30

    move/from16 v0, v24

    if-lt v5, v0, :cond_10

    const/16 v24, 0x39

    move/from16 v0, v24

    if-le v5, v0, :cond_11

    .line 518
    :cond_10
    const/4 v4, 0x1

    .line 519
    :cond_11
    mul-int/lit8 v24, v18, 0xa

    add-int/lit8 v25, v5, -0x30

    add-int v18, v24, v25

    .line 515
    add-int/lit8 v12, v12, 0x1

    move v11, v10

    .end local v10    # "index":I
    .restart local v11    # "index":I
    goto :goto_3

    .line 526
    .end local v5    # "c":I
    .restart local v8    # "gen":I
    :cond_12
    add-int/lit8 v10, v11, 0x1

    .end local v11    # "index":I
    .restart local v10    # "index":I
    aget-byte v24, v22, v11

    move/from16 v0, v24

    and-int/lit16 v5, v0, 0xff

    .line 527
    .restart local v5    # "c":I
    const/16 v24, 0x30

    move/from16 v0, v24

    if-lt v5, v0, :cond_13

    const/16 v24, 0x39

    move/from16 v0, v24

    if-le v5, v0, :cond_14

    .line 528
    :cond_13
    const/4 v4, 0x1

    .line 529
    :cond_14
    mul-int/lit8 v24, v8, 0xa

    add-int/lit8 v25, v5, -0x30

    add-int v8, v24, v25

    .line 525
    add-int/lit8 v12, v12, 0x1

    move v11, v10

    .end local v10    # "index":I
    .restart local v11    # "index":I
    goto :goto_4

    .line 538
    :cond_15
    const/16 v21, 0x1

    .line 544
    .local v21, "type":I
    :goto_5
    add-int/lit8 v10, v11, 0x2

    .line 545
    .end local v11    # "index":I
    .restart local v10    # "index":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v24, v0

    aget v24, v24, v9

    const/16 v25, -0x1

    move/from16 v0, v24

    move/from16 v1, v25

    if-ne v0, v1, :cond_16

    .line 546
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v24, v0

    aput v18, v24, v9

    .line 547
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v24, v0

    int-to-short v0, v8

    move/from16 v25, v0

    aput-short v25, v24, v9

    .line 548
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v24, v0

    move/from16 v0, v21

    int-to-byte v0, v0

    move/from16 v25, v0

    aput-byte v25, v24, v9

    .line 552
    const/16 v24, 0x1

    move/from16 v0, v24

    if-ne v9, v0, :cond_16

    const/16 v24, 0x1

    move/from16 v0, v24

    if-ne v7, v0, :cond_16

    if-nez v18, :cond_16

    const v24, 0xffff

    move/from16 v0, v24

    if-ne v8, v0, :cond_16

    if-nez v21, :cond_16

    .line 553
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v24, v0

    const/16 v25, -0x1

    aput v25, v24, v9

    .line 554
    const/4 v7, 0x0

    move v9, v7

    .line 555
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    move-object/from16 v24, v0

    const/16 v25, 0x0

    aput v18, v24, v25

    .line 556
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    move-object/from16 v24, v0

    const/16 v25, 0x0

    int-to-short v0, v8

    move/from16 v26, v0

    aput-short v26, v24, v25

    .line 557
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    move-object/from16 v24, v0

    const/16 v25, 0x0

    move/from16 v0, v21

    int-to-byte v0, v0

    move/from16 v26, v0

    aput-byte v26, v24, v25

    .line 504
    :cond_16
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 539
    .end local v10    # "index":I
    .end local v21    # "type":I
    .restart local v11    # "index":I
    :cond_17
    const/16 v24, 0x66

    move/from16 v0, v24

    if-ne v5, v0, :cond_18

    .line 540
    const/16 v21, 0x0

    .line 541
    .restart local v21    # "type":I
    goto/16 :goto_5

    .line 542
    .end local v21    # "type":I
    :cond_18
    const/4 v15, 0x0

    goto/16 :goto_0

    .end local v4    # "bError":Z
    .end local v5    # "c":I
    .end local v7    # "first":I
    .end local v8    # "gen":I
    .end local v9    # "i":I
    .end local v11    # "index":I
    .end local v12    # "j":I
    .end local v13    # "n":I
    .end local v18    # "offset":I
    .end local v20    # "progressCount":I
    .end local v22    # "xrefBuf":[B
    .end local v23    # "xrefTableStream":Lcom/cerience/reader/pdf/PDFStream;
    :cond_19
    move-object/from16 v24, v16

    .line 570
    check-cast v24, Lcom/cerience/reader/pdf/PDFDict;

    const-string v25, "/Prev"

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .line 571
    .local v17, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v24, v0

    if-eqz v24, :cond_1c

    .line 572
    check-cast v17, Ljava/lang/Integer;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 582
    .local v15, "nextPos":I
    :goto_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v24, v0

    if-nez v24, :cond_1a

    move-object/from16 v24, v16

    .line 583
    check-cast v24, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 586
    :cond_1a
    const/16 v24, 0x1

    move/from16 v0, v24

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    move-object/from16 v24, v16

    .line 589
    check-cast v24, Lcom/cerience/reader/pdf/PDFDict;

    const-string v25, "/XRefStm"

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v24, v0

    if-eqz v24, :cond_1

    .line 590
    check-cast v17, Ljava/lang/Integer;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v19

    .line 591
    .local v19, "pos2":I
    move-object/from16 v0, p0

    move/from16 v1, v19

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/XRef;->readXRef(ILcom/cerience/reader/render/PDFObserver;)I

    .line 592
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/XRef;->xrefOk:Z

    move/from16 v24, v0

    if-eqz v24, :cond_1b

    if-eqz p3, :cond_1e

    invoke-interface/range {p3 .. p3}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v24

    if-eqz v24, :cond_1e

    .line 593
    :cond_1b
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 573
    .end local v15    # "nextPos":I
    .end local v19    # "pos2":I
    .restart local v17    # "obj2":Ljava/lang/Object;
    :cond_1c
    move-object/from16 v0, v17

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v24, v0

    if-eqz v24, :cond_1d

    .line 576
    check-cast v17, Lcom/cerience/reader/pdf/PDFRef;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v15

    .line 577
    .restart local v15    # "nextPos":I
    goto :goto_6

    .line 578
    .end local v15    # "nextPos":I
    .restart local v17    # "obj2":Ljava/lang/Object;
    :cond_1d
    const/4 v15, 0x0

    .restart local v15    # "nextPos":I
    goto :goto_6

    .line 595
    .end local v17    # "obj2":Ljava/lang/Object;
    .restart local v19    # "pos2":I
    :cond_1e
    const/16 v24, 0x2

    move/from16 v0, v24

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/XRef;->xrefType:I

    goto/16 :goto_0
.end method


# virtual methods
.method colorMapCacheClear()V
    .locals 1

    .prologue
    .line 1544
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->colorMapCache:Ljava/util/Hashtable;

    if-eqz v0, :cond_0

    .line 1545
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->colorMapCache:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 1547
    :cond_0
    return-void
.end method

.method colorMapCacheGet(I)Lcom/cerience/reader/pdf/GfxImageColorMap;
    .locals 4
    .param p1, "key"    # I

    .prologue
    .line 1530
    const/4 v0, 0x0

    .line 1531
    .local v0, "obj":Lcom/cerience/reader/pdf/GfxImageColorMap;
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->colorMapCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 1532
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/pdf/GfxImageColorMap;>;"
    if-eqz v1, :cond_0

    .line 1533
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "obj":Lcom/cerience/reader/pdf/GfxImageColorMap;
    check-cast v0, Lcom/cerience/reader/pdf/GfxImageColorMap;

    .line 1535
    .restart local v0    # "obj":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :cond_0
    return-object v0
.end method

.method colorMapCachePut(ILcom/cerience/reader/pdf/GfxImageColorMap;)V
    .locals 3
    .param p1, "key"    # I
    .param p2, "colorMap"    # Lcom/cerience/reader/pdf/GfxImageColorMap;

    .prologue
    .line 1539
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 1540
    .local v0, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/pdf/GfxImageColorMap;>;"
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->colorMapCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1541
    return-void
.end method

.method public encodeText(Ljava/lang/String;II)[B
    .locals 2
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "num"    # I
    .param p3, "gen"    # I

    .prologue
    .line 1362
    invoke-static {p1}, Lcom/cerience/reader/pdf/XRef;->formatContentString(Ljava/lang/String;)[B

    move-result-object v0

    .line 1363
    .local v0, "buf":[B
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/XRef;->encrypted:Z

    if-eqz v1, :cond_0

    .line 1364
    invoke-virtual {p0, v0, p2, p3}, Lcom/cerience/reader/pdf/XRef;->encryptData([BII)[B

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/cerience/reader/pdf/XRef;->escapeEncryptedData([B)[B

    move-result-object v0

    .line 1365
    :cond_0
    return-object v0
.end method

.method public encryptData([BII)[B
    .locals 8
    .param p1, "data"    # [B
    .param p2, "num"    # I
    .param p3, "gen"    # I

    .prologue
    .line 1369
    const/4 v7, 0x0

    .line 1370
    .local v7, "result":[B
    new-instance v0, Lcom/cerience/reader/pdf/DecryptStream;

    new-instance v1, Lcom/cerience/reader/pdf/MemStream;

    const/4 v2, 0x0

    array-length v3, p1

    const/4 v4, 0x0

    invoke-direct {v1, p1, v2, v3, v4}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 1371
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->fileKey:[B

    iget v3, p0, Lcom/cerience/reader/pdf/XRef;->encAlgorithm:I

    iget v4, p0, Lcom/cerience/reader/pdf/XRef;->keyLength:I

    move v5, p2

    move v6, p3

    .line 1370
    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/DecryptStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;[BIIII)V

    .line 1372
    .local v0, "encrypt":Lcom/cerience/reader/pdf/DecryptStream;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/DecryptStream;->setEncrypting(Z)V

    .line 1373
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    .line 1374
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->readFully()[B

    move-result-object v7

    .line 1375
    return-object v7
.end method

.method public fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;
    .locals 12
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v11, 0x0

    const/4 v1, 0x0

    .line 1231
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    if-ltz v2, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v3, v3, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-lt v2, v3, :cond_1

    .line 1278
    :cond_0
    :goto_0
    return-object v1

    .line 1235
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->get(I)Lcom/cerience/reader/pdf/XRef$XRefEntry;

    move-result-object v6

    .line 1236
    .local v6, "e":Lcom/cerience/reader/pdf/XRef$XRefEntry;
    iget-byte v2, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->type:B

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 1239
    :pswitch_0
    iget-short v2, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->gen:S

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    if-ne v2, v3, :cond_0

    .line 1242
    new-instance v0, Lcom/cerience/reader/pdf/Parser;

    .line 1243
    new-instance v2, Lcom/cerience/reader/pdf/Lexer;

    .line 1244
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    iget v4, p0, Lcom/cerience/reader/pdf/XRef;->start:I

    iget v5, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    add-int/2addr v4, v5

    invoke-virtual {v3, v4, v11, v11, v1}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v3

    .line 1243
    invoke-direct {v2, p0, v3}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    .line 1245
    const/4 v3, 0x1

    .line 1242
    invoke-direct {v0, p0, v2, v3}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 1247
    .local v0, "parser":Lcom/cerience/reader/pdf/Parser;
    :try_start_0
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v7

    .line 1248
    .local v7, "obj1":Ljava/lang/Object;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v8

    .line 1249
    .local v8, "obj2":Ljava/lang/Object;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->getObj()Ljava/lang/Object;

    move-result-object v9

    .line 1250
    .local v9, "obj3":Ljava/lang/Object;
    instance-of v2, v7, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    .line 1251
    check-cast v7, Ljava/lang/Integer;

    .end local v7    # "obj1":Ljava/lang/Object;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    if-ne v2, v3, :cond_3

    .line 1252
    instance-of v2, v8, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    .line 1253
    check-cast v8, Ljava/lang/Integer;

    .end local v8    # "obj2":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    if-ne v2, v3, :cond_3

    .line 1254
    const-string v2, "obj"

    if-ne v9, v2, :cond_3

    .line 1255
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/XRef;->encrypted:Z

    if-eqz v2, :cond_2

    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->fileKey:[B

    .line 1256
    :cond_2
    iget v2, p0, Lcom/cerience/reader/pdf/XRef;->encAlgorithm:I

    iget v3, p0, Lcom/cerience/reader/pdf/XRef;->keyLength:I

    .line 1257
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v5

    .line 1255
    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/Parser;->getObj([BIIII)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 1260
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->close()V

    goto :goto_0

    .line 1259
    .end local v9    # "obj3":Ljava/lang/Object;
    :catchall_0
    move-exception v1

    .line 1260
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 1261
    throw v1

    .line 1260
    .restart local v9    # "obj3":Ljava/lang/Object;
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->close()V

    goto/16 :goto_0

    .line 1265
    .end local v0    # "parser":Lcom/cerience/reader/pdf/Parser;
    .end local v9    # "obj3":Ljava/lang/Object;
    :pswitch_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    if-nez v2, :cond_0

    .line 1271
    iget v1, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/pdf/XRef$ObjectStream;

    .local v10, "objStr":Lcom/cerience/reader/pdf/XRef$ObjectStream;
    if-nez v10, :cond_4

    .line 1272
    new-instance v10, Lcom/cerience/reader/pdf/XRef$ObjectStream;

    .end local v10    # "objStr":Lcom/cerience/reader/pdf/XRef$ObjectStream;
    iget v1, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    invoke-direct {v10, p0, v1}, Lcom/cerience/reader/pdf/XRef$ObjectStream;-><init>(Lcom/cerience/reader/pdf/XRef;I)V

    .line 1273
    .restart local v10    # "objStr":Lcom/cerience/reader/pdf/XRef$ObjectStream;
    iget v1, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1, v10}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    .line 1275
    :cond_4
    iget-short v1, v6, Lcom/cerience/reader/pdf/XRef$XRefEntry;->gen:S

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    invoke-virtual {v10, v1, v2}, Lcom/cerience/reader/pdf/XRef$ObjectStream;->getObject(II)Ljava/lang/Object;

    move-result-object v1

    goto/16 :goto_0

    .line 1236
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method getCatalog()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1219
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->root:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getDocInfo()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 1285
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    const-string v1, "/Info"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getDocInfoNF()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 1293
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    const-string v1, "/Info"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getLastXRefPos()I
    .locals 1

    .prologue
    .line 1307
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->lastXRefPos:I

    return v0
.end method

.method getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 3

    .prologue
    .line 1466
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    add-int/lit8 v0, v1, -0x1

    .line 1468
    .local v0, "num":I
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    aget-byte v1, v1, v0

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    aget-short v1, v1, v0

    if-eqz v1, :cond_2

    .line 1470
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 1473
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-ne v0, v1, :cond_1

    .line 1474
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    add-int/lit8 v2, v2, 0x64

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 1476
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/PDFRef;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    return-object v1

    .line 1469
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method getNumObjects()I
    .locals 1

    .prologue
    .line 1300
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    return v0
.end method

.method getObjCache()Ljava/util/Hashtable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 1502
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    return-object v0
.end method

.method getRef(I)Lcom/cerience/reader/pdf/PDFRef;
    .locals 2
    .param p1, "num"    # I

    .prologue
    .line 1458
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-lt p1, v0, :cond_0

    .line 1459
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    add-int/lit8 v1, p1, 0x64

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 1461
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/PDFRef;

    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v1, v1, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    aget-short v1, v1, p1

    invoke-direct {v0, p1, v1}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    return-object v0
.end method

.method getRoot()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1319
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->root:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getStartXref()I
    .locals 12

    .prologue
    const/16 v11, 0x400

    const/4 v10, -0x1

    .line 356
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v11}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 357
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/16 v7, 0x400

    .line 358
    .local v7, "readIndex":I
    const/4 v3, 0x0

    .line 361
    .local v3, "found":Z
    :cond_0
    iget-object v8, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v8, v7, v10}, Lcom/cerience/reader/pdf/BaseStream;->setPos(II)V

    .line 362
    const/4 v6, 0x0

    .local v6, "n":I
    :goto_0
    if-lt v6, v11, :cond_4

    .line 369
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 371
    .local v1, "bufStr":Ljava/lang/String;
    const-string v8, "startxref"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 372
    .local v4, "i":I
    :goto_1
    if-gez v4, :cond_5

    .line 379
    :cond_2
    if-ltz v4, :cond_6

    .line 380
    const/4 v3, 0x1

    .line 387
    :goto_2
    if-eqz v3, :cond_0

    .line 389
    :cond_3
    if-gez v4, :cond_7

    .line 390
    const/4 v8, 0x0

    .line 398
    :goto_3
    return v8

    .line 363
    .end local v1    # "bufStr":Ljava/lang/String;
    .end local v4    # "i":I
    :cond_4
    iget-object v8, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/BaseStream;->getChar()I

    move-result v2

    .local v2, "c":I
    if-eq v2, v10, :cond_1

    .line 366
    int-to-char v8, v2

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 362
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 373
    .end local v2    # "c":I
    .restart local v1    # "bufStr":Ljava/lang/String;
    .restart local v4    # "i":I
    :cond_5
    const-string v8, "startxref"

    add-int/lit8 v9, v4, 0x9

    invoke-virtual {v1, v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 374
    .local v5, "j":I
    if-ltz v5, :cond_2

    .line 377
    move v4, v5

    goto :goto_1

    .line 381
    .end local v5    # "j":I
    :cond_6
    iget-object v8, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v8

    if-gt v7, v8, :cond_3

    const v8, 0x19000

    if-gt v7, v8, :cond_3

    .line 385
    add-int/lit16 v7, v7, 0x3f8

    goto :goto_2

    .line 392
    :cond_7
    add-int/lit8 v4, v4, 0x9

    :goto_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_8

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v8

    if-nez v8, :cond_a

    .line 393
    :cond_8
    add-int/lit8 v5, v4, 0x1

    .line 394
    .restart local v5    # "j":I
    :goto_5
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v5, v8, :cond_9

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 396
    :cond_9
    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/cerience/reader/pdf/XRef;->lastXRefPos:I

    .line 398
    iget v8, p0, Lcom/cerience/reader/pdf/XRef;->lastXRefPos:I

    goto :goto_3

    .line 392
    .end local v5    # "j":I
    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 395
    .restart local v5    # "j":I
    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_5
.end method

.method getStreamEnd(I)I
    .locals 5
    .param p1, "streamStart"    # I

    .prologue
    .line 1329
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    if-eqz v3, :cond_0

    .line 1330
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 1331
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-le p1, v3, :cond_1

    .line 1332
    :cond_0
    const/4 v3, 0x0

    .line 1346
    :goto_0
    return v3

    .line 1335
    :cond_1
    const/4 v0, -0x1

    .line 1336
    .local v0, "a":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v1, v3, -0x1

    .line 1338
    .local v1, "b":I
    :goto_1
    sub-int v3, v1, v0

    const/4 v4, 0x1

    if-gt v3, v4, :cond_2

    .line 1346
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_0

    .line 1339
    :cond_2
    add-int v3, v0, v1

    div-int/lit8 v2, v3, 0x2

    .line 1340
    .local v2, "m":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef;->streamEnds:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gt p1, v3, :cond_3

    .line 1341
    move v1, v2

    .line 1342
    goto :goto_1

    .line 1343
    :cond_3
    move v0, v2

    goto :goto_1
.end method

.method getTrailerDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1350
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->trailerDict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getXRefSize()I
    .locals 3

    .prologue
    .line 1491
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    add-int/lit8 v1, v2, -0x1

    .line 1492
    .local v1, "lastNum":I
    const/4 v0, 0x0

    .line 1494
    .local v0, "freeFlag":B
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    aget-byte v2, v2, v1

    if-ne v2, v0, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v2, v2, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    aget-short v2, v2, v1

    if-eqz v2, :cond_1

    .line 1497
    :cond_0
    add-int/lit8 v2, v1, 0x1

    return v2

    .line 1495
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public isEncrypted()Z
    .locals 1

    .prologue
    .line 1172
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->encrypted:Z

    return v0
.end method

.method isXRefHybird()Z
    .locals 2

    .prologue
    .line 1358
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isXRefStream()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1354
    iget v1, p0, Lcom/cerience/reader/pdf/XRef;->xrefType:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method objCacheClear()V
    .locals 1

    .prologue
    .line 1522
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    if-eqz v0, :cond_0

    .line 1523
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 1525
    :cond_0
    return-void
.end method

.method objCacheGet(I)Ljava/lang/Object;
    .locals 4
    .param p1, "key"    # I

    .prologue
    .line 1507
    const/4 v0, 0x0

    .line 1508
    .local v0, "obj":Ljava/lang/Object;
    iget-object v2, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 1509
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    if-eqz v1, :cond_0

    .line 1510
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 1512
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_0
    return-object v0
.end method

.method objCachePut(ILjava/lang/Object;)V
    .locals 3
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 1517
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 1518
    .local v0, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->objCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1519
    return-void
.end method

.method okToAddNotes(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 1203
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    if-nez v0, :cond_1

    .line 1204
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    and-int/lit8 v0, v0, 0x20

    if-nez v0, :cond_1

    .line 1203
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method okToChange(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 1187
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    if-nez v0, :cond_1

    .line 1188
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_1

    .line 1187
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method okToCopy(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 1195
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    if-nez v0, :cond_1

    .line 1196
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_1

    .line 1195
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method okToFillForms(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 1211
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    if-nez v0, :cond_1

    .line 1212
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    and-int/lit16 v0, v0, 0x120

    if-nez v0, :cond_1

    .line 1211
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method okToPrint(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 1179
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    if-nez v0, :cond_1

    .line 1180
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_1

    .line 1179
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method setBaseStream(Lcom/cerience/reader/pdf/BaseStream;)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/BaseStream;

    .prologue
    .line 1454
    iput-object p1, p0, Lcom/cerience/reader/pdf/XRef;->str:Lcom/cerience/reader/pdf/BaseStream;

    .line 1455
    return-void
.end method

.method setEncryption(IZ[BIII)V
    .locals 3
    .param p1, "permFlagsA"    # I
    .param p2, "ownerPasswordOkA"    # Z
    .param p3, "fileKeyA"    # [B
    .param p4, "keyLengthA"    # I
    .param p5, "encVersionA"    # I
    .param p6, "encAlgorithmA"    # I

    .prologue
    const/16 v2, 0x10

    .line 1153
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/cerience/reader/pdf/XRef;->encrypted:Z

    .line 1154
    iput p1, p0, Lcom/cerience/reader/pdf/XRef;->permFlags:I

    .line 1155
    iput-boolean p2, p0, Lcom/cerience/reader/pdf/XRef;->ownerPasswordOk:Z

    .line 1156
    if-gt p4, v2, :cond_0

    .line 1157
    iput p4, p0, Lcom/cerience/reader/pdf/XRef;->keyLength:I

    .line 1161
    :goto_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/cerience/reader/pdf/XRef;->keyLength:I

    if-lt v0, v1, :cond_1

    .line 1164
    iput p5, p0, Lcom/cerience/reader/pdf/XRef;->encVersion:I

    .line 1165
    iput p6, p0, Lcom/cerience/reader/pdf/XRef;->encAlgorithm:I

    .line 1166
    return-void

    .line 1159
    .end local v0    # "i":I
    :cond_0
    iput v2, p0, Lcom/cerience/reader/pdf/XRef;->keyLength:I

    goto :goto_0

    .line 1162
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef;->fileKey:[B

    aget-byte v2, p3, v0

    aput-byte v2, v1, v0

    .line 1161
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method setLastXRefPos(I)V
    .locals 0
    .param p1, "pos"    # I

    .prologue
    .line 1312
    iput p1, p0, Lcom/cerience/reader/pdf/XRef;->lastXRefPos:I

    .line 1313
    return-void
.end method

.method setRefEntry(III)V
    .locals 2
    .param p1, "num"    # I
    .param p2, "gen"    # I
    .param p3, "offset"    # I

    .prologue
    .line 1481
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-lt p1, v0, :cond_0

    .line 1482
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    add-int/lit8 v1, p1, 0x64

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->setSize(I)V

    .line 1485
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    const/4 v1, 0x1

    aput-byte v1, v0, p1

    .line 1486
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    int-to-short v1, p2

    aput-short v1, v0, p1

    .line 1487
    iget-object v0, p0, Lcom/cerience/reader/pdf/XRef;->xrefEntryTable:Lcom/cerience/reader/pdf/XRef$XRefEntryTable;

    iget-object v0, v0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    aput p3, v0, p1

    .line 1488
    return-void
.end method
