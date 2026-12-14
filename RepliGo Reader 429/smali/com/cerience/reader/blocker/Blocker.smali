.class public Lcom/cerience/reader/blocker/Blocker;
.super Ljava/lang/Object;
.source "Blocker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;,
        Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;,
        Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    }
.end annotation


# static fields
.field private static final BULLET_CHAR:C = '\u2022'

.field private static final CJK_MAX:C = '\ufa6a'

.field private static final CJK_MIN:C = '\u3040'

.field private static final EMDASH:C = '\u0097'

.field private static final ENDASH:C = '\u0096'

.field private static final HINDI_MAX:I = 0x97f

.field private static final HINDI_MIN:I = 0x900

.field private static final MEDSPACEPAD:I = 0x1e

.field public static final RESOLUTION:I = 0x12c

.field private static final SMALLSPACEPAD:I = 0x14

.field private static final TABLEPAD:I = 0xa

.field private static bLinksEnabled:Z


# instance fields
.field private bHasHiddenText:Z

.field private bLastCJKChar:Z

.field private bNoBackgrounds:Z

.field private bNoGraphics:Z

.field bPageHasHindiChars:Z

.field blocks:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/BlockObj;",
            ">;"
        }
    .end annotation
.end field

.field private charObjArray:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation
.end field

.field private charValArray:Ljava/lang/String;

.field curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field curWord:Lcom/cerience/reader/blocker/WordObj;

.field firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field imageColls:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ImageColl;",
            ">;"
        }
    .end annotation
.end field

.field lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

.field lastSpecialBlockNumber:I

.field lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

.field lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

.field lastTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field lastTextObj:Lcom/cerience/reader/render/TextObj;

.field private layerCount:I

.field lineArray:Lcom/cerience/reader/blocker/LineArray;

.field private pageHeight:I

.field private pageLinks:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation
.end field

.field private pageWidth:I

.field public pathColls:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PathColl;",
            ">;"
        }
    .end annotation
.end field

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field reflowAnnotBlocks:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation
.end field

.field reflowBlocks:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 60
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cerience/reader/blocker/Blocker;->bLinksEnabled:Z

    .line 62
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;II)V
    .locals 4
    .param p1, "pdfRenderA"    # Lcom/cerience/reader/pdf/CpdfRender;
    .param p2, "pageWidthA"    # I
    .param p3, "pageHeightA"    # I

    .prologue
    const/4 v2, 0x5

    const/16 v1, 0x32

    const/4 v3, 0x0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 138
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/Blocker;->bNoGraphics:Z

    .line 139
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/Blocker;->bNoBackgrounds:Z

    .line 140
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    .line 141
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/Blocker;->bHasHiddenText:Z

    .line 142
    iput p2, p0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    .line 143
    iput p3, p0, Lcom/cerience/reader/blocker/Blocker;->pageHeight:I

    .line 144
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    .line 145
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    .line 146
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    .line 147
    new-instance v0, Lcom/cerience/reader/blocker/LineArray;

    iget v1, p0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    iget v2, p0, Lcom/cerience/reader/blocker/Blocker;->pageHeight:I

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/blocker/LineArray;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->lineArray:Lcom/cerience/reader/blocker/LineArray;

    .line 148
    iput v3, p0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 149
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    .line 150
    return-void
.end method

.method private addBlock(Lcom/cerience/reader/blocker/BlockObj;)V
    .locals 1
    .param p1, "block"    # Lcom/cerience/reader/blocker/BlockObj;

    .prologue
    .line 1237
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1238
    return-void
.end method

.method private addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V
    .locals 20
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "dx"    # I
    .param p4, "dy"    # I
    .param p5, "c"    # C
    .param p6, "glyph"    # C
    .param p7, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p8, "bNewWord"    # Z

    .prologue
    .line 461
    invoke-virtual/range {p7 .. p7}, Lcom/cerience/reader/render/TextObj;->getFontSize()I

    move-result v8

    .line 462
    .local v8, "fontSize":I
    const/16 v1, 0x20

    move/from16 v0, p5

    if-eq v0, v1, :cond_e

    .line 464
    const/16 v18, 0x0

    .line 465
    .local v18, "bNewTextLine":Z
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-nez v1, :cond_4

    .line 466
    const/16 v18, 0x1

    .line 493
    :cond_0
    :goto_0
    if-eqz v18, :cond_1

    .line 494
    invoke-virtual/range {p7 .. p7}, Lcom/cerience/reader/render/TextObj;->getXYUserPts()[I

    move-result-object v1

    const/4 v2, 0x1

    aget v6, v1, v2

    .line 495
    .local v6, "baseline":I
    new-instance v1, Lcom/cerience/reader/blocker/TextLineObj;

    add-int v4, p1, p3

    add-int v5, p2, p4

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v2, v7, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, p7

    iget-char v9, v0, Lcom/cerience/reader/render/TextObj;->direction:C

    move-object/from16 v0, p7

    iget-char v10, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/blocker/TextLineObj;-><init>(IIIIIIIII)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 496
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/blocker/Blocker;->addTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V

    .line 497
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    .line 499
    .end local v6    # "baseline":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v1, :cond_2

    if-eqz p8, :cond_3

    .line 500
    :cond_2
    new-instance v9, Lcom/cerience/reader/blocker/WordObj;

    add-int v12, p1, p3

    add-int v13, p2, p4

    add-int v14, p2, p4

    move/from16 v10, p1

    move/from16 v11, p2

    move v15, v8

    invoke-direct/range {v9 .. v15}, Lcom/cerience/reader/blocker/WordObj;-><init>(IIIIII)V

    move-object/from16 v0, p0

    iput-object v9, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    .line 501
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/blocker/TextLineObj;->AddWord(Lcom/cerience/reader/blocker/WordObj;)V

    .line 503
    :cond_3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    new-instance v9, Lcom/cerience/reader/blocker/CharObj;

    add-int v12, p1, p3

    add-int v13, p2, p4

    add-int v14, p2, p4

    move/from16 v10, p1

    move/from16 v11, p2

    move/from16 v15, p5

    move/from16 v16, p6

    move-object/from16 v17, p7

    invoke-direct/range {v9 .. v17}, Lcom/cerience/reader/blocker/CharObj;-><init>(IIIIICCLcom/cerience/reader/render/TextObj;)V

    invoke-virtual {v1, v9}, Lcom/cerience/reader/blocker/WordObj;->AddChar(Lcom/cerience/reader/blocker/CharObj;)V

    .line 505
    move-object/from16 v0, p7

    iget-char v1, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    if-nez v1, :cond_d

    .line 506
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v2, v2, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 507
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v3, v3, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 508
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v3, v3, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 518
    .end local v18    # "bNewTextLine":Z
    :goto_1
    return-void

    .line 467
    .restart local v18    # "bNewTextLine":Z
    :cond_4
    move-object/from16 v0, p7

    iget-char v1, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    if-nez v1, :cond_9

    .line 468
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    add-int/lit8 v1, v1, -0x2

    move/from16 v0, p2

    if-gt v0, v1, :cond_5

    add-int v1, p2, p4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    add-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_6

    .line 469
    :cond_5
    const/16 v18, 0x1

    .line 470
    goto/16 :goto_0

    :cond_6
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    if-eqz v1, :cond_7

    .line 471
    const/16 v18, 0x1

    .line 472
    goto/16 :goto_0

    :cond_7
    add-int v1, p1, p3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    if-ge v1, v2, :cond_8

    .line 473
    add-int v1, p1, p3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget v2, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-ge v1, v2, :cond_0

    .line 474
    const/16 v18, 0x1

    .line 476
    goto/16 :goto_0

    :cond_8
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    add-int/lit16 v1, v1, 0x96

    move/from16 v0, p1

    if-le v0, v1, :cond_0

    .line 477
    invoke-virtual/range {p7 .. p7}, Lcom/cerience/reader/render/TextObj;->getXYUserPts()[I

    move-result-object v1

    const/4 v2, 0x1

    aget v19, v1, v2

    .line 478
    .local v19, "textObjBaseline":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    move/from16 v0, v19

    if-eq v0, v1, :cond_0

    .line 479
    const/16 v18, 0x1

    .line 482
    goto/16 :goto_0

    .line 483
    .end local v19    # "textObjBaseline":I
    :cond_9
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    add-int/lit8 v1, v1, -0x2

    move/from16 v0, p1

    if-gt v0, v1, :cond_a

    add-int v1, p1, p3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    add-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_b

    .line 484
    :cond_a
    const/16 v18, 0x1

    .line 485
    goto/16 :goto_0

    :cond_b
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v1, v1, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_c

    .line 486
    const/16 v18, 0x1

    .line 487
    goto/16 :goto_0

    :cond_c
    add-int v1, p2, p4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    if-ge v1, v2, :cond_0

    .line 488
    add-int v1, p2, p4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget v2, v2, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    if-ge v1, v2, :cond_0

    .line 489
    const/16 v18, 0x1

    goto/16 :goto_0

    .line 510
    :cond_d
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v2, v2, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 511
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v3, v3, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    .line 512
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v2, v2, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v3, v3, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    goto/16 :goto_1

    .line 516
    .end local v18    # "bNewTextLine":Z
    :cond_e
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    goto/16 :goto_1
.end method

.method private addPageLinksFromPDF(ILcom/cerience/reader/render/PDFObserver;)V
    .locals 26
    .param p1, "pageNum"    # I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 3403
    :try_start_0
    sget-boolean v6, Lcom/cerience/reader/blocker/Blocker;->bLinksEnabled:Z

    if-nez v6, :cond_1

    .line 3453
    :cond_0
    :goto_0
    return-void

    .line 3407
    :cond_1
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/CpdfRender;->getLinks()Lcom/cerience/reader/pdf/Links;

    move-result-object v21

    .line 3408
    .local v21, "links":Lcom/cerience/reader/pdf/Links;
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/Links;->getNumLinks()I

    move-result v16

    .line 3409
    .local v16, "count":I
    if-lez v16, :cond_0

    .line 3410
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    .line 3411
    const/16 v18, 0x0

    .local v18, "i":I
    :goto_1
    move/from16 v0, v18

    move/from16 v1, v16

    if-ge v0, v1, :cond_0

    .line 3412
    invoke-interface/range {p2 .. p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v6

    if-nez v6, :cond_0

    .line 3414
    move-object/from16 v0, v21

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Links;->getLink(I)Lcom/cerience/reader/pdf/Link;

    move-result-object v20

    .line 3415
    .local v20, "link":Lcom/cerience/reader/pdf/Link;
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Link;->getAction()Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v5

    .line 3416
    .local v5, "action":Lcom/cerience/reader/pdf/LinkAction;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/LinkAction;->getKind()I

    move-result v19

    .line 3417
    .local v19, "kind":I
    const/4 v6, 0x1

    move/from16 v0, v19

    if-eq v0, v6, :cond_2

    const/4 v6, 0x5

    move/from16 v0, v19

    if-eq v0, v6, :cond_2

    const/4 v6, 0x4

    move/from16 v0, v19

    if-ne v0, v6, :cond_6

    .line 3419
    :cond_2
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Link;->getX1()F

    move-result v9

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Link;->getY1()F

    move-result v10

    move/from16 v0, p1

    invoke-virtual {v6, v9, v10, v0}, Lcom/cerience/reader/pdf/CpdfRender;->cvtUserToDev(FFI)Lcom/cerience/reader/render/XYPoint;

    move-result-object v15

    .line 3420
    .local v15, "begin":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Link;->getX2()F

    move-result v9

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Link;->getY2()F

    move-result v10

    move/from16 v0, p1

    invoke-virtual {v6, v9, v10, v0}, Lcom/cerience/reader/pdf/CpdfRender;->cvtUserToDev(FFI)Lcom/cerience/reader/render/XYPoint;

    move-result-object v17

    .line 3424
    .local v17, "end":Lcom/cerience/reader/render/XYPoint;
    iget v6, v15, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, v17

    iget v9, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v25

    .line 3425
    .local v25, "yMin":I
    iget v6, v15, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, v17

    iget v9, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v24

    .line 3427
    .local v24, "yMax":I
    const/4 v7, 0x0

    .line 3428
    .local v7, "rangeStart":I
    const/4 v8, -0x1

    .line 3429
    .local v8, "rangeEnd":I
    new-instance v23, Lcom/cerience/reader/render/XYRect;

    iget v6, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, v17

    iget v9, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v10, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v9, v10

    sub-int v10, v24, v25

    move-object/from16 v0, v23

    move/from16 v1, v25

    invoke-direct {v0, v6, v1, v9, v10}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 3430
    .local v23, "xyRect":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 3431
    .local v4, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    move-object/from16 v0, v23

    invoke-virtual {v4, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 3432
    iget v6, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, v17

    iget v9, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, p0

    move/from16 v1, v25

    move/from16 v2, v24

    invoke-direct {v0, v6, v1, v9, v2}, Lcom/cerience/reader/blocker/Blocker;->findTextPos(IIII)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v22

    .line 3433
    .local v22, "range":Lcom/cerience/reader/blocker/ObjRange;
    if-eqz v22, :cond_3

    .line 3434
    move-object/from16 v0, v22

    iget v7, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    .line 3435
    move-object/from16 v0, v22

    iget v8, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    .line 3437
    :cond_3
    const/4 v3, 0x0

    .line 3438
    .local v3, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    const/4 v6, 0x1

    move/from16 v0, v19

    if-eq v0, v6, :cond_4

    const/4 v6, 0x5

    move/from16 v0, v19

    if-ne v0, v6, :cond_7

    .line 3439
    :cond_4
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    .end local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    const/4 v6, 0x3

    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Lcom/cerience/reader/pdf/LinkAction;III)V

    .line 3446
    .end local v5    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .restart local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_5
    :goto_2
    if-eqz v3, :cond_6

    .line 3447
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    invoke-virtual {v6, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 3411
    .end local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v4    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v7    # "rangeStart":I
    .end local v8    # "rangeEnd":I
    .end local v15    # "begin":Lcom/cerience/reader/render/XYPoint;
    .end local v17    # "end":Lcom/cerience/reader/render/XYPoint;
    .end local v22    # "range":Lcom/cerience/reader/blocker/ObjRange;
    .end local v23    # "xyRect":Lcom/cerience/reader/render/XYRect;
    .end local v24    # "yMax":I
    .end local v25    # "yMin":I
    :cond_6
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_1

    .line 3440
    .restart local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .restart local v4    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v5    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .restart local v7    # "rangeStart":I
    .restart local v8    # "rangeEnd":I
    .restart local v15    # "begin":Lcom/cerience/reader/render/XYPoint;
    .restart local v17    # "end":Lcom/cerience/reader/render/XYPoint;
    .restart local v22    # "range":Lcom/cerience/reader/blocker/ObjRange;
    .restart local v23    # "xyRect":Lcom/cerience/reader/render/XYRect;
    .restart local v24    # "yMax":I
    .restart local v25    # "yMin":I
    :cond_7
    const/4 v6, 0x4

    move/from16 v0, v19

    if-ne v0, v6, :cond_5

    .line 3441
    check-cast v5, Lcom/cerience/reader/pdf/LinkURI;

    .end local v5    # "action":Lcom/cerience/reader/pdf/LinkAction;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/LinkURI;->getURI()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/cerience/reader/app/Utils;->verifyURIScheme(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 3442
    .local v11, "uri":Ljava/lang/String;
    if-eqz v11, :cond_5

    .line 3443
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    .end local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    const/4 v12, 0x4

    move-object v9, v3

    move-object v10, v4

    move v13, v7

    move v14, v8

    invoke-direct/range {v9 .. v14}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/lang/String;III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .restart local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    goto :goto_2

    .line 3452
    .end local v3    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v4    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v7    # "rangeStart":I
    .end local v8    # "rangeEnd":I
    .end local v11    # "uri":Ljava/lang/String;
    .end local v15    # "begin":Lcom/cerience/reader/render/XYPoint;
    .end local v16    # "count":I
    .end local v17    # "end":Lcom/cerience/reader/render/XYPoint;
    .end local v18    # "i":I
    .end local v19    # "kind":I
    .end local v20    # "link":Lcom/cerience/reader/pdf/Link;
    .end local v21    # "links":Lcom/cerience/reader/pdf/Links;
    .end local v22    # "range":Lcom/cerience/reader/blocker/ObjRange;
    .end local v23    # "xyRect":Lcom/cerience/reader/render/XYRect;
    .end local v24    # "yMax":I
    .end local v25    # "yMin":I
    :catch_0
    move-exception v6

    goto/16 :goto_0
.end method

.method private addTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V
    .locals 1
    .param p1, "textLine"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    .line 725
    iget v0, p0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    if-eqz v0, :cond_0

    .line 726
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/blocker/BlockObj;->AddTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V

    .line 738
    :goto_0
    return-void

    .line 728
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-nez v0, :cond_1

    .line 729
    iput-object p1, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 730
    iput-object p1, p0, Lcom/cerience/reader/blocker/Blocker;->lastTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_0

    .line 733
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->lastTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iput-object p1, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 734
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->lastTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iput-object v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 735
    iput-object p1, p0, Lcom/cerience/reader/blocker/Blocker;->lastTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_0
.end method

.method private combineTextLines(Lcom/cerience/reader/blocker/TextLineObj;Lcom/cerience/reader/blocker/TextLineObj;)V
    .locals 3
    .param p1, "leftTextLine"    # Lcom/cerience/reader/blocker/TextLineObj;
    .param p2, "rightTextLine"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    const/4 v2, 0x0

    .line 894
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    .line 895
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    iget v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 896
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    iget v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 897
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    iget v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 898
    iget-object v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v1, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 899
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v1, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    .line 900
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    .line 902
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v0, :cond_1

    .line 903
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget-object v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iput-object v1, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 904
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v0, :cond_0

    .line 905
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget-object v1, p2, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iput-object v1, v0, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 913
    :cond_0
    :goto_0
    iput v2, p2, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    .line 914
    iput v2, p2, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 915
    iput v2, p2, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 916
    iput v2, p2, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 917
    return-void

    .line 909
    :cond_1
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 910
    iget-object v0, p2, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_0
.end method

.method private filterLinks(Ljava/util/Vector;Ljava/util/Vector;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 3457
    .local p1, "primaryLinks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .local p2, "secondaryLinks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    .line 3458
    .local v0, "count1":I
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v1

    .line 3459
    .local v1, "count2":I
    if-eqz v0, :cond_0

    if-nez v1, :cond_1

    .line 3476
    :cond_0
    return-void

    .line 3461
    :cond_1
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v0, :cond_0

    .line 3462
    invoke-virtual {p1, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/PageRect;

    iget v6, v8, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    .line 3463
    .local v6, "start1":I
    invoke-virtual {p1, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/PageRect;

    iget v2, v8, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    .line 3465
    .local v2, "end1":I
    add-int/lit8 v5, v1, -0x1

    .local v5, "j":I
    :goto_1
    if-gez v5, :cond_2

    .line 3461
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3466
    :cond_2
    invoke-virtual {p2, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/PageRect;

    iget v7, v8, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    .line 3467
    .local v7, "start2":I
    if-ge v7, v2, :cond_3

    .line 3468
    invoke-virtual {p2, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/PageRect;

    iget v3, v8, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    .line 3469
    .local v3, "end2":I
    if-ge v6, v3, :cond_3

    .line 3470
    invoke-virtual {p2, v5}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    .line 3471
    add-int/lit8 v1, v1, -0x1

    .line 3465
    .end local v3    # "end2":I
    :cond_3
    add-int/lit8 v5, v5, -0x1

    goto :goto_1
.end method

.method private findBlockBackgrounds()V
    .locals 15

    .prologue
    .line 2522
    iget-object v13, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v13}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v5

    .local v5, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13

    if-nez v13, :cond_1

    .line 2574
    return-void

    .line 2523
    :cond_1
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/BlockObj;

    .line 2524
    .local v2, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v14, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    add-int/2addr v13, v14

    div-int/lit8 v3, v13, 0x2

    .line 2525
    .local v3, "blockMiddleX":I
    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    iget v14, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    add-int/2addr v13, v14

    div-int/lit8 v4, v13, 0x2

    .line 2526
    .local v4, "blockMiddleY":I
    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v14, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v13, v14

    mul-int/lit8 v9, v13, 0x1e

    .line 2528
    .local v9, "minBackgroundSize":I
    const/4 v1, 0x0

    .line 2529
    .local v1, "backgroundPathColl":Lcom/cerience/reader/blocker/PathColl;
    iget-object v13, p0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v13}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v7

    .local v7, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    :cond_2
    :goto_1
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13

    if-nez v13, :cond_6

    .line 2543
    const/4 v0, 0x0

    .line 2544
    .local v0, "backgroundImageColl":Lcom/cerience/reader/blocker/ImageColl;
    iget-object v13, p0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v13}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v6

    .local v6, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ImageColl;>;"
    :cond_3
    :goto_2
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13

    if-nez v13, :cond_8

    .line 2558
    if-eqz v1, :cond_4

    .line 2559
    iget-object v13, v1, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cerience/reader/render/PathObj;

    iget v13, v13, Lcom/cerience/reader/render/PathObj;->color:I

    iput v13, v2, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    .line 2562
    :cond_4
    if-nez v0, :cond_5

    if-eqz v1, :cond_0

    :cond_5
    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_0

    .line 2563
    iget-object v13, v2, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cerience/reader/blocker/TextLineObj;

    .line 2564
    .local v12, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget-object v13, v12, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v13, v13, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-object v13, v13, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    iget v11, v13, Lcom/cerience/reader/render/TextObj;->color:I

    .line 2565
    .local v11, "textColor":I
    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    if-ne v11, v13, :cond_0

    .line 2566
    const/4 v13, -0x1

    if-ne v11, v13, :cond_a

    .line 2567
    const/high16 v13, -0x1000000

    iput v13, v2, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    goto :goto_0

    .line 2530
    .end local v0    # "backgroundImageColl":Lcom/cerience/reader/blocker/ImageColl;
    .end local v6    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ImageColl;>;"
    .end local v11    # "textColor":I
    .end local v12    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_6
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/blocker/PathColl;

    .line 2532
    .local v10, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    iget-boolean v13, v10, Lcom/cerience/reader/blocker/PathColl;->bFilled:Z

    if-eqz v13, :cond_2

    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-gt v13, v3, :cond_2

    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-lt v13, v3, :cond_2

    .line 2533
    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    if-gt v13, v4, :cond_2

    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    if-lt v13, v4, :cond_2

    .line 2535
    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->area:I

    if-le v13, v9, :cond_2

    .line 2536
    if-eqz v1, :cond_7

    iget v13, v10, Lcom/cerience/reader/blocker/PathColl;->layer:I

    iget v14, v1, Lcom/cerience/reader/blocker/PathColl;->layer:I

    if-le v13, v14, :cond_2

    .line 2537
    :cond_7
    move-object v1, v10

    goto :goto_1

    .line 2545
    .end local v10    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .restart local v0    # "backgroundImageColl":Lcom/cerience/reader/blocker/ImageColl;
    .restart local v6    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ImageColl;>;"
    :cond_8
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/ImageColl;

    .line 2547
    .local v8, "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    if-gt v13, v3, :cond_3

    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    if-lt v13, v3, :cond_3

    .line 2548
    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    if-gt v13, v4, :cond_3

    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    if-lt v13, v4, :cond_3

    .line 2550
    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->area:I

    if-le v13, v9, :cond_3

    .line 2551
    if-eqz v0, :cond_9

    iget v13, v8, Lcom/cerience/reader/blocker/ImageColl;->layer:I

    iget v14, v0, Lcom/cerience/reader/blocker/ImageColl;->layer:I

    if-le v13, v14, :cond_3

    .line 2552
    :cond_9
    move-object v0, v8

    goto/16 :goto_2

    .line 2569
    .end local v8    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    .restart local v11    # "textColor":I
    .restart local v12    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_a
    const/4 v13, -0x1

    iput v13, v2, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    goto/16 :goto_0
.end method

.method private findGraphics()V
    .locals 17

    .prologue
    .line 2611
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v12

    .local v12, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ImageColl;>;"
    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2645
    return-void

    .line 2612
    :cond_1
    invoke-interface {v12}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/blocker/ImageColl;

    .line 2613
    .local v15, "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->width:I

    const/16 v3, 0x96

    if-le v2, v3, :cond_0

    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->height:I

    const/16 v3, 0x96

    if-le v2, v3, :cond_0

    .line 2614
    const/4 v11, 0x1

    .line 2615
    .local v11, "bAdd":Z
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bHasHiddenText:Z

    if-eqz v2, :cond_3

    .line 2617
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v13

    .local v13, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_2
    :goto_1
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez v11, :cond_4

    .line 2637
    .end local v13    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_3
    if-eqz v11, :cond_0

    .line 2639
    new-instance v1, Lcom/cerience/reader/blocker/BlockObj;

    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    iget v4, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    iget v5, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    iget v6, v15, Lcom/cerience/reader/blocker/ImageColl;->layer:I

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    .line 2640
    .local v1, "block":Lcom/cerience/reader/blocker/BlockObj;
    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 2641
    invoke-virtual {v1, v15}, Lcom/cerience/reader/blocker/BlockObj;->AddObj(Ljava/lang/Object;)V

    goto :goto_0

    .line 2618
    .end local v1    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .restart local v13    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_4
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/BlockObj;

    .line 2619
    .restart local v1    # "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v2, v1, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 2621
    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    iget v3, v1, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-le v2, v3, :cond_2

    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    iget v3, v1, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-ge v2, v3, :cond_2

    .line 2622
    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    iget v3, v1, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    if-le v2, v3, :cond_2

    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    iget v3, v1, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-ge v2, v3, :cond_2

    .line 2624
    iget-object v2, v1, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_5
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2626
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/cerience/reader/blocker/TextLineObj;

    .line 2627
    .local v16, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v16

    iget-object v2, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    iget-object v2, v2, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->style:I

    and-int/lit8 v2, v2, 0x30

    if-nez v2, :cond_5

    .line 2628
    const/4 v11, 0x0

    .line 2629
    goto :goto_1
.end method

.method private findParagraphs()V
    .locals 28

    .prologue
    .line 925
    const/16 v15, 0x64

    .line 928
    .local v15, "maxTextLineSpacing":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 929
    .local v18, "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_0
    if-nez v18, :cond_0

    .line 1000
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 1001
    :goto_1
    if-nez v18, :cond_8

    .line 1013
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 1014
    :goto_2
    if-nez v18, :cond_b

    .line 1039
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 1040
    :goto_3
    if-nez v18, :cond_f

    .line 1051
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 1052
    :goto_4
    if-nez v18, :cond_11

    .line 1070
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    .line 1071
    :goto_5
    if-nez v18, :cond_15

    .line 1212
    return-void

    .line 930
    :cond_0
    const/4 v6, 0x0

    .line 931
    .local v6, "closestTextLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    const/4 v7, 0x0

    .line 932
    .local v7, "closestTextLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    add-int/lit8 v4, v15, 0x1

    .line 933
    .local v4, "closestDistanceAbove":I
    add-int/lit8 v5, v15, 0x1

    .line 934
    .local v5, "closestDistanceBelow":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    .line 935
    .local v19, "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    if-nez v26, :cond_6

    .line 937
    :goto_6
    if-nez v19, :cond_1

    .line 995
    :goto_7
    move-object/from16 v0, v18

    iput-object v6, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 996
    move-object/from16 v0, v18

    iput-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 997
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto :goto_0

    .line 939
    :cond_1
    move-object/from16 v0, v18

    move-object/from16 v1, v19

    if-eq v0, v1, :cond_2

    .line 941
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-ge v0, v1, :cond_2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_2

    .line 943
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-ge v0, v1, :cond_3

    .line 945
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v8, v26, v27

    .line 946
    .local v8, "distance":I
    if-ge v8, v4, :cond_2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    if-nez v26, :cond_2

    .line 947
    move v4, v8

    .line 948
    move-object/from16 v6, v19

    .line 962
    .end local v8    # "distance":I
    :cond_2
    :goto_8
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    goto :goto_6

    .line 954
    :cond_3
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v8, v26, v27

    .line 955
    .restart local v8    # "distance":I
    if-ge v8, v5, :cond_2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    if-nez v26, :cond_2

    .line 956
    move v5, v8

    .line 957
    move-object/from16 v7, v19

    goto :goto_8

    .line 969
    .end local v8    # "distance":I
    :cond_4
    move-object/from16 v0, v18

    move-object/from16 v1, v19

    if-eq v0, v1, :cond_5

    .line 971
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-ge v0, v1, :cond_5

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_5

    .line 973
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_7

    .line 975
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v8, v26, v27

    .line 976
    .restart local v8    # "distance":I
    if-ge v8, v4, :cond_5

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    const/16 v27, 0x1

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_5

    .line 977
    move v4, v8

    .line 978
    move-object/from16 v6, v19

    .line 992
    .end local v8    # "distance":I
    :cond_5
    :goto_9
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    .line 967
    :cond_6
    if-nez v19, :cond_4

    goto/16 :goto_7

    .line 984
    :cond_7
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v8, v26, v27

    .line 985
    .restart local v8    # "distance":I
    if-ge v8, v5, :cond_5

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    const/16 v27, 0x1

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_5

    .line 986
    move v5, v8

    .line 987
    move-object/from16 v7, v19

    goto :goto_9

    .line 1002
    .end local v4    # "closestDistanceAbove":I
    .end local v5    # "closestDistanceBelow":I
    .end local v6    # "closestTextLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v7    # "closestTextLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v8    # "distance":I
    .end local v19    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_8
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1003
    .local v20, "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v20, :cond_9

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_9

    .line 1004
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1006
    :cond_9
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v21, v0

    .line 1007
    .local v21, "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v21, :cond_a

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_a

    .line 1008
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1010
    :cond_a
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto/16 :goto_1

    .line 1015
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_b
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1016
    .restart local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v21, v0

    .line 1017
    .restart local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v20, :cond_d

    if-eqz v21, :cond_d

    .line 1018
    const/4 v9, 0x0

    .line 1019
    .local v9, "distanceAbove":I
    const/4 v10, 0x0

    .line 1020
    .local v10, "distanceBelow":I
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    if-nez v26, :cond_e

    .line 1021
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v9, v26, v27

    .line 1022
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v10, v26, v27

    .line 1027
    :goto_a
    div-int/lit8 v26, v10, 0x4

    add-int v26, v26, v10

    move/from16 v0, v26

    if-le v9, v0, :cond_c

    .line 1028
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v20

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1029
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1031
    :cond_c
    div-int/lit8 v26, v9, 0x4

    add-int v26, v26, v9

    move/from16 v0, v26

    if-le v10, v0, :cond_d

    .line 1032
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1033
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1036
    .end local v9    # "distanceAbove":I
    .end local v10    # "distanceBelow":I
    :cond_d
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto/16 :goto_2

    .line 1024
    .restart local v9    # "distanceAbove":I
    .restart local v10    # "distanceBelow":I
    :cond_e
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v9, v26, v27

    .line 1025
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v10, v26, v27

    goto :goto_a

    .line 1041
    .end local v9    # "distanceAbove":I
    .end local v10    # "distanceBelow":I
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_f
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1042
    .restart local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v20, :cond_10

    .line 1043
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/Blocker;->IsBulleted(Lcom/cerience/reader/blocker/TextLineObj;)Z

    move-result v26

    if-eqz v26, :cond_10

    .line 1044
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v20

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1045
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1048
    :cond_10
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto/16 :goto_3

    .line 1053
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_11
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1054
    .restart local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v21, v0

    .line 1055
    .restart local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    if-nez v20, :cond_12

    if-eqz v21, :cond_14

    .line 1056
    :cond_12
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/Blocker;->IsDotLeader(Lcom/cerience/reader/blocker/TextLineObj;)Z

    move-result v26

    if-eqz v26, :cond_14

    .line 1057
    if-eqz v20, :cond_13

    .line 1058
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v20

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1059
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1061
    :cond_13
    if-eqz v21, :cond_14

    .line 1062
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1063
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, v18

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1067
    :cond_14
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto/16 :goto_4

    .line 1072
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_15
    const/4 v2, 0x1

    .line 1073
    .local v2, "bFound":Z
    :cond_16
    if-nez v2, :cond_17

    .line 1210
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v18, v0

    goto/16 :goto_5

    .line 1074
    :cond_17
    const/4 v2, 0x0

    .line 1075
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    if-nez v26, :cond_16

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    if-eqz v26, :cond_16

    .line 1076
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    move/from16 v26, v0

    if-nez v26, :cond_22

    .line 1079
    new-instance v13, Ljava/util/Vector;

    const/16 v26, 0x1e

    const/16 v27, 0x14

    move/from16 v0, v26

    move/from16 v1, v27

    invoke-direct {v13, v0, v1}, Ljava/util/Vector;-><init>(II)V

    .line 1080
    .local v13, "lineMergeInfoArray":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;>;"
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    move/from16 v22, v0

    .line 1081
    .local v22, "xBegin":I
    const/16 v23, 0x0

    .line 1082
    .local v23, "xEnd":I
    const/16 v17, 0x0

    .line 1083
    .local v17, "numberLines":I
    move-object/from16 v19, v18

    .line 1084
    .restart local v19    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_b
    if-nez v19, :cond_1a

    .line 1112
    const/4 v14, 0x0

    .local v14, "lineNumber":I
    :goto_c
    move/from16 v0, v17

    if-lt v14, v0, :cond_1f

    .line 1121
    const/4 v14, 0x1

    :goto_d
    move/from16 v0, v17

    if-ge v14, v0, :cond_16

    .line 1122
    const/4 v3, 0x0

    .line 1123
    .local v3, "bUnlinkAbove":Z
    add-int/lit8 v26, v14, -0x1

    move/from16 v0, v26

    invoke-virtual {v13, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1124
    .local v12, "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1125
    .local v11, "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromAboveLine:I

    move/from16 v26, v0

    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    move/from16 v27, v0

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 1127
    .local v16, "minRightSpace":I
    const/16 v26, 0x1

    move/from16 v0, v26

    if-ne v14, v0, :cond_20

    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    move/from16 v26, v0

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    move/from16 v27, v0

    add-int/lit8 v27, v27, 0x14

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_20

    .line 1128
    const/4 v3, 0x1

    .line 1134
    :cond_18
    :goto_e
    if-eqz v3, :cond_19

    .line 1136
    const/4 v2, 0x1

    .line 1137
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1138
    iget-object v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1121
    :cond_19
    add-int/lit8 v14, v14, 0x1

    goto :goto_d

    .line 1085
    .end local v3    # "bUnlinkAbove":Z
    .end local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v14    # "lineNumber":I
    .end local v16    # "minRightSpace":I
    :cond_1a
    new-instance v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    invoke-direct {v11}, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;-><init>()V

    .line 1086
    .restart local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    move-object/from16 v0, v19

    iput-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1087
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move/from16 v0, v26

    move/from16 v1, v22

    if-ge v0, v1, :cond_1b

    .line 1088
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v22, v0

    .line 1089
    :cond_1b
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v26, v0

    move/from16 v0, v26

    move/from16 v1, v23

    if-le v0, v1, :cond_1c

    .line 1090
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v23, v0

    .line 1091
    :cond_1c
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    .line 1092
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1093
    .restart local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v20, :cond_1d

    .line 1095
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromAboveLine:I

    .line 1097
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromAboveLine:I

    .line 1099
    :cond_1d
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v21, v0

    .line 1100
    .restart local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v21, :cond_1e

    .line 1102
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromBelowLine:I

    .line 1104
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    .line 1107
    :cond_1e
    invoke-virtual {v13, v11}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1108
    add-int/lit8 v17, v17, 0x1

    .line 1109
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    goto/16 :goto_b

    .line 1113
    .end local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    .restart local v14    # "lineNumber":I
    :cond_1f
    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1115
    .restart local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v26, v0

    sub-int v26, v26, v22

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromMaxLine:I

    .line 1117
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v26, v0

    sub-int v26, v23, v26

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromMaxLine:I

    .line 1112
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_c

    .line 1130
    .restart local v3    # "bUnlinkAbove":Z
    .restart local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .restart local v16    # "minRightSpace":I
    :cond_20
    const/16 v26, 0x1

    move/from16 v0, v26

    if-le v14, v0, :cond_21

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    move/from16 v26, v0

    add-int/lit8 v26, v26, 0x14

    move/from16 v0, v16

    move/from16 v1, v26

    if-le v0, v1, :cond_21

    .line 1131
    const/4 v3, 0x1

    goto/16 :goto_e

    .line 1132
    :cond_21
    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromAboveLine:I

    move/from16 v26, v0

    const/16 v27, 0x1e

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_18

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromBelowLine:I

    move/from16 v26, v0

    const/16 v27, 0x1e

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_18

    .line 1133
    const/4 v3, 0x1

    goto/16 :goto_e

    .line 1144
    .end local v3    # "bUnlinkAbove":Z
    .end local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v13    # "lineMergeInfoArray":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;>;"
    .end local v14    # "lineNumber":I
    .end local v16    # "minRightSpace":I
    .end local v17    # "numberLines":I
    .end local v19    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v22    # "xBegin":I
    .end local v23    # "xEnd":I
    :cond_22
    new-instance v13, Ljava/util/Vector;

    const/16 v26, 0x1e

    const/16 v27, 0x14

    move/from16 v0, v26

    move/from16 v1, v27

    invoke-direct {v13, v0, v1}, Ljava/util/Vector;-><init>(II)V

    .line 1145
    .restart local v13    # "lineMergeInfoArray":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;>;"
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/blocker/Blocker;->pageHeight:I

    move/from16 v24, v0

    .line 1146
    .local v24, "yBegin":I
    const/16 v25, 0x0

    .line 1147
    .local v25, "yEnd":I
    const/16 v17, 0x0

    .line 1148
    .restart local v17    # "numberLines":I
    move-object/from16 v19, v18

    .line 1149
    .restart local v19    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_f
    if-nez v19, :cond_25

    .line 1178
    const/4 v14, 0x0

    .restart local v14    # "lineNumber":I
    :goto_10
    move/from16 v0, v17

    if-lt v14, v0, :cond_2a

    .line 1187
    const/4 v14, 0x1

    :goto_11
    move/from16 v0, v17

    if-ge v14, v0, :cond_16

    .line 1188
    const/4 v3, 0x0

    .line 1189
    .restart local v3    # "bUnlinkAbove":Z
    add-int/lit8 v26, v14, -0x1

    move/from16 v0, v26

    invoke-virtual {v13, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1190
    .restart local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1191
    .restart local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromAboveLine:I

    move/from16 v26, v0

    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    move/from16 v27, v0

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 1193
    .restart local v16    # "minRightSpace":I
    const/16 v26, 0x1

    move/from16 v0, v26

    if-ne v14, v0, :cond_2b

    iget v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    move/from16 v26, v0

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    move/from16 v27, v0

    add-int/lit8 v27, v27, 0x14

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_2b

    .line 1194
    const/4 v3, 0x1

    .line 1200
    :cond_23
    :goto_12
    if-eqz v3, :cond_24

    .line 1202
    const/4 v2, 0x1

    .line 1203
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1204
    iget-object v0, v12, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    iput-object v0, v1, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1187
    :cond_24
    add-int/lit8 v14, v14, 0x1

    goto :goto_11

    .line 1150
    .end local v3    # "bUnlinkAbove":Z
    .end local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v14    # "lineNumber":I
    .end local v16    # "minRightSpace":I
    :cond_25
    new-instance v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    invoke-direct {v11}, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;-><init>()V

    .line 1151
    .restart local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    move-object/from16 v0, v19

    iput-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1152
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move/from16 v0, v26

    move/from16 v1, v24

    if-ge v0, v1, :cond_26

    .line 1153
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v24, v0

    .line 1154
    :cond_26
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v26, v0

    move/from16 v0, v26

    move/from16 v1, v25

    if-le v0, v1, :cond_27

    .line 1155
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v25, v0

    .line 1157
    :cond_27
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    .line 1158
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v20, v0

    .line 1159
    .restart local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v20, :cond_28

    .line 1161
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromAboveLine:I

    .line 1163
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromAboveLine:I

    .line 1165
    :cond_28
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v21, v0

    .line 1166
    .restart local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    if-eqz v21, :cond_29

    .line 1168
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromBelowLine:I

    .line 1170
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromBelowLine:I

    .line 1173
    :cond_29
    invoke-virtual {v13, v11}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1174
    add-int/lit8 v17, v17, 0x1

    .line 1175
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    goto/16 :goto_f

    .line 1179
    .end local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .end local v20    # "textLineAbove":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v21    # "textLineBelow":Lcom/cerience/reader/blocker/TextLineObj;
    .restart local v14    # "lineNumber":I
    :cond_2a
    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;

    .line 1181
    .restart local v11    # "lineMergeInfo":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v26, v0

    sub-int v26, v26, v24

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromMaxLine:I

    .line 1183
    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->textLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v26, v0

    sub-int v26, v25, v26

    move/from16 v0, v26

    iput v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtRightFromMaxLine:I

    .line 1178
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_10

    .line 1196
    .restart local v3    # "bUnlinkAbove":Z
    .restart local v12    # "lineMergeInfoAbove":Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
    .restart local v16    # "minRightSpace":I
    :cond_2b
    const/16 v26, 0x1

    move/from16 v0, v26

    if-le v14, v0, :cond_2c

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->LeftWordWidth:I

    move/from16 v26, v0

    add-int/lit8 v26, v26, 0x14

    move/from16 v0, v16

    move/from16 v1, v26

    if-le v0, v1, :cond_2c

    .line 1197
    const/4 v3, 0x1

    goto/16 :goto_12

    .line 1198
    :cond_2c
    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromAboveLine:I

    move/from16 v26, v0

    const/16 v27, 0x1e

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_23

    iget v0, v11, Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;->SpaceAtLeftFromBelowLine:I

    move/from16 v26, v0

    const/16 v27, 0x1e

    move/from16 v0, v26

    move/from16 v1, v27

    if-le v0, v1, :cond_23

    .line 1199
    const/4 v3, 0x1

    goto/16 :goto_12
.end method

.method private findTables()V
    .locals 20

    .prologue
    .line 2798
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v13

    .local v13, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    :cond_0
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_1

    .line 2878
    return-void

    .line 2799
    :cond_1
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/blocker/PathColl;

    .line 2800
    .local v17, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v17

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bVertLine:Z

    if-eqz v7, :cond_0

    move-object/from16 v0, v17

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    if-nez v7, :cond_0

    .line 2802
    move-object/from16 v0, v17

    iget v3, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 2803
    .local v3, "xMin":I
    move-object/from16 v0, v17

    iget v4, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 2804
    .local v4, "yMin":I
    move-object/from16 v0, v17

    iget v5, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 2805
    .local v5, "xMax":I
    move-object/from16 v0, v17

    iget v6, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 2807
    .local v6, "yMax":I
    const/16 v16, 0x1

    .line 2808
    .local v16, "numVertLines":I
    const/4 v15, 0x0

    .line 2810
    .local v15, "numHorLines":I
    const/4 v12, 0x0

    .line 2811
    .local v12, "bDone":Z
    :cond_2
    if-eqz v12, :cond_7

    .line 2843
    const/4 v7, 0x2

    if-lt v15, v7, :cond_0

    const/4 v7, 0x2

    move/from16 v0, v16

    if-lt v0, v7, :cond_0

    add-int v7, v15, v16

    const/4 v8, 0x5

    if-le v7, v8, :cond_0

    sub-int v7, v5, v3

    const/16 v8, 0xaf

    if-le v7, v8, :cond_0

    sub-int v7, v6, v4

    const/16 v8, 0x64

    if-le v7, v8, :cond_0

    .line 2845
    new-instance v2, Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, v17

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->layer:I

    const/4 v8, -0x1

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    .line 2846
    .local v2, "block":Lcom/cerience/reader/blocker/BlockObj;
    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 2849
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    :cond_3
    :goto_0
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_f

    .line 2857
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    .line 2858
    .local v19, "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_1
    if-eqz v19, :cond_0

    .line 2859
    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    add-int/lit8 v8, v3, -0xa

    if-lt v7, v8, :cond_6

    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    if-lt v7, v4, :cond_6

    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    add-int/lit8 v8, v5, 0xa

    if-gt v7, v8, :cond_6

    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    add-int/lit8 v8, v6, 0xa

    if-gt v7, v8, :cond_6

    move-object/from16 v0, v19

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->bInBlock:Z

    if-nez v7, :cond_6

    .line 2862
    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v7, :cond_4

    .line 2863
    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    const/4 v8, 0x0

    iput-object v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 2864
    const/4 v7, 0x0

    move-object/from16 v0, v19

    iput-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 2866
    :cond_4
    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v7, :cond_5

    .line 2867
    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    const/4 v8, 0x0

    iput-object v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 2868
    const/4 v7, 0x0

    move-object/from16 v0, v19

    iput-object v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 2870
    :cond_5
    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Lcom/cerience/reader/blocker/BlockObj;->AddObj(Ljava/lang/Object;)V

    .line 2871
    const/4 v7, 0x1

    move-object/from16 v0, v19

    iput-boolean v7, v0, Lcom/cerience/reader/blocker/TextLineObj;->bInBlock:Z

    .line 2873
    :cond_6
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v19, v0

    goto :goto_1

    .line 2812
    .end local v2    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v14    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    .end local v19    # "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_7
    const/4 v12, 0x1

    .line 2813
    const/16 v16, 0x1

    .line 2814
    const/4 v15, 0x0

    .line 2815
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .restart local v14    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    :cond_8
    :goto_2
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2816
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/blocker/PathColl;

    .line 2817
    .local v18, "pathColl2":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    if-nez v7, :cond_8

    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bHorLine:Z

    if-nez v7, :cond_9

    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bVertLine:Z

    if-eqz v7, :cond_8

    :cond_9
    move-object/from16 v0, v18

    move-object/from16 v1, v17

    if-eq v0, v1, :cond_8

    .line 2819
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    add-int/lit8 v8, v5, 0xa

    if-gt v7, v8, :cond_8

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    add-int/lit8 v8, v6, 0xa

    if-gt v7, v8, :cond_8

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    add-int/lit8 v8, v3, -0xa

    if-lt v7, v8, :cond_8

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    add-int/lit8 v8, v4, -0xa

    if-lt v7, v8, :cond_8

    .line 2821
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-ge v7, v3, :cond_a

    .line 2822
    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 2823
    const/4 v12, 0x0

    .line 2825
    :cond_a
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    if-ge v7, v4, :cond_b

    .line 2826
    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 2827
    const/4 v12, 0x0

    .line 2829
    :cond_b
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-le v7, v5, :cond_c

    .line 2830
    move-object/from16 v0, v18

    iget v5, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 2831
    const/4 v12, 0x0

    .line 2833
    :cond_c
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    if-le v7, v6, :cond_d

    .line 2834
    move-object/from16 v0, v18

    iget v6, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 2835
    const/4 v12, 0x0

    .line 2837
    :cond_d
    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bHorLine:Z

    if-eqz v7, :cond_e

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 2838
    :cond_e
    add-int/lit8 v16, v16, 0x1

    goto :goto_2

    .line 2850
    .end local v18    # "pathColl2":Lcom/cerience/reader/blocker/PathColl;
    .restart local v2    # "block":Lcom/cerience/reader/blocker/BlockObj;
    :cond_f
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/blocker/PathColl;

    .line 2851
    .restart local v18    # "pathColl2":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-lt v7, v3, :cond_3

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    if-lt v7, v4, :cond_3

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-gt v7, v5, :cond_3

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    if-gt v7, v6, :cond_3

    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    if-nez v7, :cond_3

    .line 2852
    move-object/from16 v0, v18

    invoke-virtual {v2, v0}, Lcom/cerience/reader/blocker/BlockObj;->AddObj(Ljava/lang/Object;)V

    .line 2853
    const/4 v7, 0x1

    move-object/from16 v0, v18

    iput-boolean v7, v0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    goto/16 :goto_0
.end method

.method private findTextPos(II)Lcom/cerience/reader/blocker/ObjRange;
    .locals 23
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 3572
    const/4 v11, 0x0

    .line 3576
    .local v11, "minChar":Lcom/cerience/reader/blocker/CharObj;
    new-instance v9, Ljava/util/Vector;

    invoke-direct {v9}, Ljava/util/Vector;-><init>()V

    .line 3577
    .local v9, "list":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v14

    .line 3578
    .local v14, "numBlocks":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-lt v6, v14, :cond_0

    .line 3590
    const v12, 0x7fffffff

    .line 3591
    .local v12, "minDist":I
    invoke-virtual {v9}, Ljava/util/Vector;->size()I

    move-result v4

    .line 3592
    .local v4, "count":I
    const/4 v6, 0x0

    :goto_1
    if-lt v6, v4, :cond_3

    .line 3644
    if-eqz v11, :cond_e

    .line 3645
    new-instance v20, Lcom/cerience/reader/blocker/ObjRange;

    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v21, v0

    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v22, v0

    add-int/lit8 v22, v22, 0x1

    invoke-direct/range {v20 .. v22}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    .line 3647
    :goto_2
    return-object v20

    .line 3579
    .end local v4    # "count":I
    .end local v12    # "minDist":I
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/BlockObj;

    .line 3581
    .local v2, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move/from16 v20, v0

    const/16 v21, 0x1

    move/from16 v0, v20

    move/from16 v1, v21

    if-eq v0, v1, :cond_2

    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move/from16 v20, v0

    const/16 v21, 0x3

    move/from16 v0, v20

    move/from16 v1, v21

    if-eq v0, v1, :cond_2

    .line 3578
    :cond_1
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3585
    :cond_2
    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    move/from16 v20, v0

    move/from16 v0, p2

    move/from16 v1, v20

    if-ge v0, v1, :cond_1

    .line 3586
    new-instance v20, Ljava/lang/Integer;

    move-object/from16 v0, v20

    invoke-direct {v0, v6}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v20

    invoke-virtual {v9, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 3594
    .end local v2    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .restart local v4    # "count":I
    .restart local v12    # "minDist":I
    :cond_3
    invoke-virtual {v9, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 3595
    .local v7, "index":Ljava/lang/Integer;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/BlockObj;

    .line 3596
    .restart local v2    # "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v3, v2, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    .line 3597
    .local v3, "blockObjs":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Object;>;"
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v13

    .line 3598
    .local v13, "numBlockObjs":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_4
    if-lt v8, v13, :cond_5

    .line 3592
    :cond_4
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 3599
    :cond_5
    invoke-virtual {v3, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/blocker/TextLineObj;

    .line 3601
    .local v15, "object":Lcom/cerience/reader/blocker/TextLineObj;
    instance-of v0, v15, Lcom/cerience/reader/blocker/TextLineObj;

    move/from16 v20, v0

    if-eqz v20, :cond_7

    move-object/from16 v18, v15

    .line 3602
    check-cast v18, Lcom/cerience/reader/blocker/TextLineObj;

    .line 3603
    .local v18, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v20, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v21, v0

    add-int v20, v20, v21

    div-int/lit8 v19, v20, 0x2

    .line 3607
    .local v19, "textLineY":I
    move/from16 v0, p2

    move/from16 v1, v19

    if-ge v0, v1, :cond_7

    .line 3609
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v17, v0

    .line 3610
    .local v17, "startWord":Lcom/cerience/reader/blocker/WordObj;
    :goto_6
    if-nez v17, :cond_8

    .line 3615
    :cond_6
    if-nez v17, :cond_9

    .line 3598
    .end local v17    # "startWord":Lcom/cerience/reader/blocker/WordObj;
    .end local v18    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v19    # "textLineY":I
    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 3611
    .restart local v17    # "startWord":Lcom/cerience/reader/blocker/WordObj;
    .restart local v18    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .restart local v19    # "textLineY":I
    :cond_8
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    move/from16 v20, v0

    move/from16 v0, p1

    move/from16 v1, v20

    if-le v0, v1, :cond_6

    .line 3613
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v17, v0

    goto :goto_6

    .line 3617
    :cond_9
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v16, v0

    .line 3618
    .local v16, "startChar":Lcom/cerience/reader/blocker/CharObj;
    :goto_7
    if-nez v16, :cond_c

    .line 3627
    :cond_a
    if-nez v16, :cond_b

    .line 3628
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v20, v0

    if-eqz v20, :cond_d

    .line 3629
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v16, v0

    .line 3634
    :cond_b
    :goto_8
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v20, v0

    sub-int v20, v20, p1

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move/from16 v21, v0

    sub-int v21, v21, p2

    add-int v5, v20, v21

    .line 3635
    .local v5, "dist":I
    if-ge v5, v12, :cond_4

    .line 3636
    move-object/from16 v11, v16

    .line 3637
    move v12, v5

    .line 3639
    goto :goto_5

    .line 3619
    .end local v5    # "dist":I
    :cond_c
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v20, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v21, v0

    add-int v20, v20, v21

    div-int/lit8 v10, v20, 0x2

    .line 3620
    .local v10, "midptX":I
    move/from16 v0, p1

    if-le v0, v10, :cond_a

    .line 3623
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v16, v0

    goto :goto_7

    .line 3631
    .end local v10    # "midptX":I
    :cond_d
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v16, v0

    goto :goto_8

    .line 3647
    .end local v2    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v3    # "blockObjs":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Object;>;"
    .end local v7    # "index":Ljava/lang/Integer;
    .end local v8    # "j":I
    .end local v13    # "numBlockObjs":I
    .end local v15    # "object":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v16    # "startChar":Lcom/cerience/reader/blocker/CharObj;
    .end local v17    # "startWord":Lcom/cerience/reader/blocker/WordObj;
    .end local v18    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v19    # "textLineY":I
    :cond_e
    const/16 v20, 0x0

    goto/16 :goto_2
.end method

.method private findTextPos(IIII)Lcom/cerience/reader/blocker/ObjRange;
    .locals 21
    .param p1, "x1"    # I
    .param p2, "y1"    # I
    .param p3, "x2"    # I
    .param p4, "y2"    # I

    .prologue
    .line 3482
    const/4 v12, 0x0

    .line 3483
    .local v12, "range":Lcom/cerience/reader/blocker/ObjRange;
    const/4 v13, 0x0

    .line 3484
    .local v13, "startChar":Lcom/cerience/reader/blocker/CharObj;
    const/4 v4, 0x0

    .line 3487
    .local v4, "endChar":Lcom/cerience/reader/blocker/CharObj;
    add-int v19, p1, p3

    div-int/lit8 v17, v19, 0x2

    .line 3488
    .local v17, "x":I
    add-int v19, p2, p4

    div-int/lit8 v18, v19, 0x2

    .line 3489
    .local v18, "y":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/util/Vector;->size()I

    move-result v10

    .line 3490
    .local v10, "numBlocks":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-lt v6, v10, :cond_1

    .line 3561
    :goto_1
    if-eqz v4, :cond_0

    .line 3562
    new-instance v12, Lcom/cerience/reader/blocker/ObjRange;

    .end local v12    # "range":Lcom/cerience/reader/blocker/ObjRange;
    iget v0, v13, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v19, v0

    iget v0, v4, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    add-int/lit8 v20, v20, 0x1

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v12, v0, v1}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    .line 3564
    .restart local v12    # "range":Lcom/cerience/reader/blocker/ObjRange;
    :cond_0
    return-object v12

    .line 3491
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/BlockObj;

    .line 3493
    .local v2, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move/from16 v19, v0

    const/16 v20, 0x1

    move/from16 v0, v19

    move/from16 v1, v20

    if-eq v0, v1, :cond_3

    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move/from16 v19, v0

    const/16 v20, 0x3

    move/from16 v0, v19

    move/from16 v1, v20

    if-eq v0, v1, :cond_3

    .line 3490
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3497
    :cond_3
    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-le v0, v1, :cond_2

    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_2

    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_2

    iget v0, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_2

    .line 3498
    iget-object v3, v2, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    .line 3499
    .local v3, "blockObjs":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Object;>;"
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v9

    .line 3500
    .local v9, "numBlockObjs":I
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_2
    if-lt v7, v9, :cond_5

    .line 3557
    :cond_4
    :goto_3
    if-eqz v4, :cond_2

    goto :goto_1

    .line 3501
    :cond_5
    invoke-virtual {v3, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    .line 3503
    .local v11, "object":Ljava/lang/Object;
    instance-of v0, v11, Lcom/cerience/reader/blocker/TextLineObj;

    move/from16 v19, v0

    if-eqz v19, :cond_7

    move-object v15, v11

    .line 3504
    check-cast v15, Lcom/cerience/reader/blocker/TextLineObj;

    .line 3505
    .local v15, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget v0, v15, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v19, v0

    iget v0, v15, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v20, v0

    add-int v19, v19, v20

    div-int/lit8 v16, v19, 0x2

    .line 3508
    .local v16, "textLineY":I
    move/from16 v0, v16

    move/from16 v1, p2

    if-le v0, v1, :cond_7

    move/from16 v0, v16

    move/from16 v1, p4

    if-ge v0, v1, :cond_7

    iget v0, v15, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v19, v0

    move/from16 v0, p1

    move/from16 v1, v19

    if-ge v0, v1, :cond_7

    iget v0, v15, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v19, v0

    move/from16 v0, p3

    move/from16 v1, v19

    if-le v0, v1, :cond_7

    .line 3510
    iget-object v14, v15, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3511
    .local v14, "startWord":Lcom/cerience/reader/blocker/WordObj;
    :goto_4
    if-nez v14, :cond_8

    .line 3516
    :cond_6
    if-nez v14, :cond_9

    .line 3500
    .end local v14    # "startWord":Lcom/cerience/reader/blocker/WordObj;
    .end local v15    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v16    # "textLineY":I
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 3512
    .restart local v14    # "startWord":Lcom/cerience/reader/blocker/WordObj;
    .restart local v15    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .restart local v16    # "textLineY":I
    :cond_8
    iget v0, v14, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    move/from16 v19, v0

    move/from16 v0, p1

    move/from16 v1, v19

    if-le v0, v1, :cond_6

    .line 3514
    iget-object v14, v14, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_4

    .line 3518
    :cond_9
    iget-object v13, v14, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3519
    :goto_5
    if-nez v13, :cond_d

    .line 3527
    :cond_a
    if-nez v13, :cond_b

    .line 3528
    iget-object v0, v14, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v19, v0

    if-eqz v19, :cond_e

    .line 3529
    iget-object v0, v14, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v13, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3534
    :cond_b
    :goto_6
    iget-object v5, v15, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3535
    .local v5, "endWord":Lcom/cerience/reader/blocker/WordObj;
    :goto_7
    iget v0, v5, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move/from16 v19, v0

    move/from16 v0, p3

    move/from16 v1, v19

    if-lt v0, v1, :cond_f

    .line 3538
    iget-object v4, v5, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3539
    :goto_8
    if-nez v4, :cond_10

    .line 3547
    :cond_c
    if-nez v4, :cond_4

    .line 3548
    iget-object v0, v5, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v19, v0

    if-eqz v19, :cond_11

    .line 3549
    iget-object v0, v5, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    goto/16 :goto_3

    .line 3520
    .end local v5    # "endWord":Lcom/cerience/reader/blocker/WordObj;
    :cond_d
    iget v0, v13, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v19, v0

    iget v0, v13, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v20, v0

    add-int v19, v19, v20

    div-int/lit8 v8, v19, 0x2

    .line 3521
    .local v8, "midptX":I
    move/from16 v0, p1

    if-le v0, v8, :cond_a

    .line 3523
    iget-object v13, v13, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_5

    .line 3531
    .end local v8    # "midptX":I
    :cond_e
    iget-object v13, v14, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_6

    .line 3536
    .restart local v5    # "endWord":Lcom/cerience/reader/blocker/WordObj;
    :cond_f
    iget-object v5, v5, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_7

    .line 3540
    :cond_10
    iget v0, v4, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v19, v0

    iget v0, v4, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v20, v0

    add-int v19, v19, v20

    div-int/lit8 v8, v19, 0x2

    .line 3541
    .restart local v8    # "midptX":I
    move/from16 v0, p3

    if-le v8, v0, :cond_c

    .line 3543
    iget-object v4, v4, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_8

    .line 3551
    .end local v8    # "midptX":I
    :cond_11
    iget-object v4, v5, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3553
    goto/16 :goto_3
.end method

.method private findUnderlines()V
    .locals 10

    .prologue
    .line 2579
    iget-object v8, p0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PathColl;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-nez v8, :cond_1

    .line 2606
    return-void

    .line 2580
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/PathColl;

    .line 2581
    .local v4, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    iget-boolean v8, v4, Lcom/cerience/reader/blocker/PathColl;->bHorLine:Z

    if-eqz v8, :cond_0

    .line 2582
    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    add-int/lit8 v6, v8, 0x6

    .line 2583
    .local v6, "xPathBegin":I
    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    add-int/lit8 v7, v8, -0x6

    .line 2584
    .local v7, "xPathEnd":I
    iget-object v8, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 2585
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 2586
    .local v0, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v8, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_2

    .line 2588
    iget v8, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-lt v6, v8, :cond_2

    iget v8, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-gt v7, v8, :cond_2

    .line 2589
    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    iget v9, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    if-lt v8, v9, :cond_2

    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iget v9, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-gt v8, v9, :cond_2

    .line 2591
    iget-object v8, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v3

    .local v3, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_3
    :goto_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 2592
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/blocker/TextLineObj;

    .line 2594
    .local v5, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget v8, v5, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    if-lt v6, v8, :cond_3

    iget v8, v5, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    if-gt v7, v8, :cond_3

    .line 2595
    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    iget v9, v5, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    add-int/lit8 v9, v9, -0x6

    if-lt v8, v9, :cond_3

    iget v8, v4, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iget v9, v5, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    add-int/lit8 v9, v9, 0x6

    if-gt v8, v9, :cond_3

    .line 2597
    invoke-virtual {v5, v4}, Lcom/cerience/reader/blocker/TextLineObj;->AddUnderline(Lcom/cerience/reader/blocker/PathColl;)V

    goto :goto_0
.end method

.method private fixUpWordsInTextLine()V
    .locals 10

    .prologue
    .line 829
    iget-object v6, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 830
    .local v6, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_0
    if-nez v6, :cond_0

    .line 886
    return-void

    .line 831
    :cond_0
    const/4 v0, 0x0

    .line 832
    .local v0, "bDone":Z
    const/16 v2, 0x14

    .line 833
    .local v2, "count":I
    :goto_1
    if-nez v0, :cond_1

    if-gtz v2, :cond_2

    .line 884
    :cond_1
    iget-object v6, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_0

    .line 834
    :cond_2
    const/4 v0, 0x1

    .line 835
    iget-object v7, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 836
    .local v7, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_2
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    if-nez v8, :cond_3

    .line 882
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 837
    :cond_3
    iget-object v5, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 839
    .local v5, "nextWord":Lcom/cerience/reader/blocker/WordObj;
    iget v8, v7, Lcom/cerience/reader/blocker/WordObj;->fontSize:I

    div-int/lit8 v4, v8, 0x7

    .line 840
    .local v4, "maxDiff":I
    iget v8, v5, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    iget v9, v7, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    sub-int/2addr v8, v9

    if-gt v8, v4, :cond_9

    .line 841
    iget v8, v7, Lcom/cerience/reader/blocker/WordObj;->baseline:I

    iget v9, v5, Lcom/cerience/reader/blocker/WordObj;->baseline:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 842
    .local v1, "baselineDiff":I
    iget v8, v7, Lcom/cerience/reader/blocker/WordObj;->fontSize:I

    iget v9, v5, Lcom/cerience/reader/blocker/WordObj;->fontSize:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 843
    .local v3, "fontSizeDiff":I
    if-gt v1, v4, :cond_8

    if-gt v3, v4, :cond_8

    .line 844
    iget v8, v5, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    iget v9, v7, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    if-lt v8, v9, :cond_5

    .line 846
    iget v8, v5, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    iput v8, v7, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    .line 847
    iget v8, v7, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    iget v9, v5, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    .line 848
    iget v8, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    iget v9, v5, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    iput v8, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    .line 849
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget-object v9, v5, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iput-object v9, v8, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 850
    iget-object v8, v5, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-object v9, v7, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iput-object v9, v8, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    .line 851
    iget-object v8, v5, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iput-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 852
    iget-object v8, v5, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 853
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v8, :cond_4

    .line 854
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v7, v8, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_2

    .line 856
    :cond_4
    iput-object v7, v6, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_2

    .line 860
    :cond_5
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v8, :cond_6

    .line 861
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v5, v8, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 865
    :goto_3
    iget-object v8, v5, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 866
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v8, :cond_7

    .line 867
    iget-object v8, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v7, v8, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    .line 871
    :goto_4
    iput-object v7, v5, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 872
    iput-object v5, v7, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    .line 873
    const/4 v0, 0x0

    .line 875
    goto/16 :goto_2

    .line 863
    :cond_6
    iput-object v5, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_3

    .line 869
    :cond_7
    iput-object v7, v6, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_4

    .line 876
    :cond_8
    move-object v7, v5

    .line 878
    goto/16 :goto_2

    .line 879
    .end local v1    # "baselineDiff":I
    .end local v3    # "fontSizeDiff":I
    :cond_9
    move-object v7, v5

    goto/16 :goto_2
.end method

.method private getCharObjArray()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1791
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 1792
    invoke-virtual {p0}, Lcom/cerience/reader/blocker/Blocker;->makeCharObjArray()Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    .line 1794
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    return-object v0
.end method

.method private getCharValArray()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1784
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charValArray:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1785
    invoke-virtual {p0}, Lcom/cerience/reader/blocker/Blocker;->makeCharValArray()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charValArray:Ljava/lang/String;

    .line 1787
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charValArray:Ljava/lang/String;

    return-object v0
.end method

.method private mergeTextLines(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 13
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/16 v12, 0x9ff

    const/16 v11, 0x900

    .line 744
    const/4 v5, 0x0

    .line 747
    .local v5, "progressCount":I
    iget-object v6, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 748
    .local v6, "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_0
    :goto_0
    if-nez v6, :cond_1

    .line 820
    :goto_1
    return-void

    .line 749
    :cond_1
    iget v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    if-nez v8, :cond_f

    .line 750
    iget v3, v6, Lcom/cerience/reader/blocker/TextLineObj;->fontSize:I

    .line 751
    .local v3, "maxSpacing":I
    add-int/lit8 v1, v3, 0x1

    .line 752
    .local v1, "closestSpacing":I
    const/4 v2, 0x0

    .line 753
    .local v2, "closestTextLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget-object v7, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 754
    .local v7, "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_2
    if-nez v7, :cond_3

    .line 792
    const/4 v4, 0x0

    .line 793
    .local v4, "merge":Z
    if-eqz v2, :cond_2

    .line 795
    const/4 v4, 0x1

    .line 796
    const/16 v8, 0x1e

    if-lt v1, v8, :cond_2

    .line 797
    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v8, :cond_2

    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-eq v8, v2, :cond_2

    .line 798
    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    iget v8, v8, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    iget v9, v2, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    iget v10, v6, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    sub-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-ge v8, v9, :cond_2

    .line 799
    const/4 v4, 0x0

    .line 804
    :cond_2
    if-eqz v4, :cond_e

    iget v8, v2, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    if-nez v8, :cond_e

    .line 805
    invoke-direct {p0, v6, v2}, Lcom/cerience/reader/blocker/Blocker;->combineTextLines(Lcom/cerience/reader/blocker/TextLineObj;Lcom/cerience/reader/blocker/TextLineObj;)V

    .line 809
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 810
    const/16 v8, 0x14

    if-ne v5, v8, :cond_0

    .line 811
    const/4 v5, 0x0

    .line 812
    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    .line 755
    .end local v4    # "merge":Z
    :cond_3
    if-eq v7, v6, :cond_7

    .line 757
    const/4 v4, 0x1

    .line 759
    .restart local v4    # "merge":Z
    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    if-gt v8, v9, :cond_4

    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    if-ge v8, v9, :cond_8

    .line 760
    :cond_4
    const/4 v4, 0x0

    .line 785
    :cond_5
    :goto_4
    if-eqz v4, :cond_7

    if-eqz v2, :cond_6

    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    sub-int/2addr v8, v9

    if-ge v8, v1, :cond_7

    .line 786
    :cond_6
    move-object v2, v7

    .line 787
    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    sub-int v1, v8, v9

    .line 790
    .end local v4    # "merge":Z
    :cond_7
    iget-object v7, v7, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_2

    .line 763
    .restart local v4    # "merge":Z
    :cond_8
    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    add-int/lit8 v9, v9, -0x14

    if-ge v8, v9, :cond_d

    .line 764
    iget v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    iget v9, v7, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    if-eq v8, v9, :cond_9

    .line 765
    const/4 v4, 0x0

    .line 766
    goto :goto_4

    :cond_9
    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    if-ge v8, v9, :cond_a

    .line 767
    const/4 v4, 0x0

    .line 768
    goto :goto_4

    .line 770
    :cond_a
    const/4 v0, 0x0

    .line 771
    .local v0, "bHindi":Z
    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-char v8, v8, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-lt v8, v11, :cond_c

    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-char v8, v8, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-gt v8, v12, :cond_c

    .line 772
    const/4 v0, 0x1

    .line 776
    :cond_b
    :goto_5
    if-nez v0, :cond_5

    .line 777
    const/4 v4, 0x0

    .line 780
    goto :goto_4

    .line 773
    :cond_c
    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-char v8, v8, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-lt v8, v11, :cond_b

    iget-object v8, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget-char v8, v8, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-gt v8, v12, :cond_b

    .line 774
    const/4 v0, 0x1

    goto :goto_5

    .line 782
    .end local v0    # "bHindi":Z
    :cond_d
    iget v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v9, v6, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    sub-int/2addr v8, v9

    if-le v8, v3, :cond_5

    .line 783
    const/4 v4, 0x0

    goto :goto_4

    .line 808
    :cond_e
    iget-object v6, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_3

    .line 817
    .end local v1    # "closestSpacing":I
    .end local v2    # "closestTextLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v3    # "maxSpacing":I
    .end local v4    # "merge":Z
    .end local v7    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_f
    iget-object v6, v6, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto/16 :goto_0
.end method

.method public static setLinksEnabled(Z)V
    .locals 0
    .param p0, "linksEnabledA"    # Z

    .prologue
    .line 2902
    sput-boolean p0, Lcom/cerience/reader/blocker/Blocker;->bLinksEnabled:Z

    .line 2903
    return-void
.end method

.method private sortBlocks(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 23
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 2652
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/util/Vector;->size()I

    move-result v17

    .line 2656
    .local v17, "numberBlocks":I
    const/16 v21, 0x64

    move/from16 v0, v17

    move/from16 v1, v21

    if-le v0, v1, :cond_1

    .line 2792
    :cond_0
    return-void

    .line 2659
    :cond_1
    const/16 v18, 0x0

    .line 2660
    .local v18, "numberVertBlocks":I
    const/4 v9, 0x1

    .local v9, "i":I
    :goto_0
    move/from16 v0, v17

    if-lt v9, v0, :cond_5

    .line 2666
    div-int/lit8 v21, v17, 0x2

    move/from16 v0, v18

    move/from16 v1, v21

    if-le v0, v1, :cond_7

    const/16 v20, 0x1

    .line 2668
    .local v20, "vertTextPage":Z
    :goto_1
    move/from16 v2, v20

    .line 2669
    .local v2, "bDone":Z
    const/4 v11, 0x0

    .line 2671
    .local v11, "loopCount":I
    :goto_2
    if-nez v2, :cond_2

    const/16 v21, 0x32

    move/from16 v0, v21

    if-lt v11, v0, :cond_8

    .line 2690
    :cond_2
    const/16 v7, 0x1e

    .line 2691
    .local v7, "histCellSize":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    move/from16 v21, v0

    add-int v21, v21, v7

    add-int/lit8 v21, v21, -0x1

    div-int v15, v21, v7

    .line 2692
    .local v15, "numCols":I
    new-array v8, v15, [I

    .line 2693
    .local v8, "histogram":[I
    const/4 v9, 0x0

    :goto_3
    move/from16 v0, v17

    if-lt v9, v0, :cond_c

    .line 2722
    const/16 v12, 0xa

    .line 2723
    .local v12, "max":I
    const/4 v13, 0x0

    .line 2724
    .local v13, "maxLoc1":I
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_4
    if-lt v10, v15, :cond_13

    .line 2731
    add-int/lit8 v21, v13, -0xf

    const/16 v22, 0x0

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2732
    .local v19, "start":I
    add-int/lit8 v21, v13, 0xf

    add-int/lit8 v22, v15, -0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2733
    .local v6, "end":I
    move/from16 v10, v19

    :goto_5
    if-le v10, v6, :cond_15

    .line 2736
    mul-int/2addr v13, v7

    .line 2738
    const/16 v12, 0xa

    .line 2739
    const/4 v14, 0x0

    .line 2740
    .local v14, "maxLoc2":I
    const/4 v10, 0x0

    :goto_6
    if-lt v10, v15, :cond_16

    .line 2746
    mul-int/2addr v14, v7

    .line 2748
    move/from16 v2, v20

    .line 2749
    const/4 v11, 0x0

    .line 2750
    :goto_7
    if-nez v2, :cond_3

    const/16 v21, 0x32

    move/from16 v0, v21

    if-lt v11, v0, :cond_18

    .line 2770
    :cond_3
    move/from16 v2, v20

    .line 2771
    const/4 v11, 0x0

    .line 2772
    :goto_8
    if-nez v2, :cond_0

    const/16 v21, 0x32

    move/from16 v0, v21

    if-ge v11, v0, :cond_0

    .line 2773
    const/4 v9, 0x1

    :goto_9
    move/from16 v0, v17

    if-lt v9, v0, :cond_1f

    .line 2788
    if-eqz p1, :cond_4

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v21

    if-nez v21, :cond_0

    .line 2790
    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 2661
    .end local v2    # "bDone":Z
    .end local v6    # "end":I
    .end local v7    # "histCellSize":I
    .end local v8    # "histogram":[I
    .end local v10    # "j":I
    .end local v11    # "loopCount":I
    .end local v12    # "max":I
    .end local v13    # "maxLoc1":I
    .end local v14    # "maxLoc2":I
    .end local v15    # "numCols":I
    .end local v19    # "start":I
    .end local v20    # "vertTextPage":Z
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 2662
    .local v3, "block1":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    move/from16 v21, v0

    const/16 v22, 0x1

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_6

    .line 2663
    add-int/lit8 v18, v18, 0x1

    .line 2660
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 2666
    .end local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    :cond_7
    const/16 v20, 0x0

    goto/16 :goto_1

    .line 2672
    .restart local v2    # "bDone":Z
    .restart local v11    # "loopCount":I
    .restart local v20    # "vertTextPage":Z
    :cond_8
    const/4 v2, 0x1

    .line 2673
    const/4 v9, 0x0

    .line 2674
    :goto_a
    add-int/lit8 v21, v17, -0x1

    move/from16 v0, v21

    if-lt v9, v0, :cond_a

    .line 2685
    if-eqz p1, :cond_9

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v21

    if-nez v21, :cond_0

    .line 2687
    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_2

    .line 2675
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 2676
    .restart local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    add-int/lit8 v22, v9, 0x1

    invoke-virtual/range {v21 .. v22}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/BlockObj;

    .line 2677
    .local v4, "block2":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->layer:I

    move/from16 v21, v0

    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->layer:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_b

    .line 2679
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v9}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 2680
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    add-int/lit8 v22, v9, 0x1

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v0, v3, v1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 2681
    const/4 v2, 0x0

    .line 2683
    :cond_b
    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 2694
    .end local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    .end local v4    # "block2":Lcom/cerience/reader/blocker/BlockObj;
    .restart local v7    # "histCellSize":I
    .restart local v8    # "histogram":[I
    .restart local v15    # "numCols":I
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 2696
    .restart local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    const/16 v16, 0x0

    .line 2697
    .local v16, "numTextLines":I
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move/from16 v21, v0

    const/16 v22, 0x1

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_e

    .line 2699
    iget-object v0, v3, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v5

    .local v5, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_d
    :goto_b
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v21

    if-nez v21, :cond_10

    .line 2706
    .end local v5    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_e
    if-lez v16, :cond_f

    .line 2708
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v21, v0

    move/from16 v0, v21

    add-int/lit16 v0, v0, -0x96

    move/from16 v21, v0

    const/16 v22, 0x0

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->max(II)I

    move-result v21

    div-int v19, v21, v7

    .line 2709
    .restart local v19    # "start":I
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v21, v0

    div-int v6, v21, v7

    .line 2710
    .restart local v6    # "end":I
    move/from16 v10, v19

    .restart local v10    # "j":I
    :goto_c
    if-lt v10, v6, :cond_11

    .line 2714
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v21, v0

    div-int v21, v21, v7

    const/16 v22, 0x0

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2715
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v21, v0

    move/from16 v0, v21

    add-int/lit16 v0, v0, 0x96

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    move/from16 v22, v0

    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->min(II)I

    move-result v21

    div-int v6, v21, v7

    .line 2716
    move/from16 v10, v19

    :goto_d
    if-lt v10, v6, :cond_12

    .line 2693
    .end local v6    # "end":I
    .end local v10    # "j":I
    .end local v19    # "start":I
    :cond_f
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    .line 2701
    .restart local v5    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_10
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v0, v21

    instance-of v0, v0, Lcom/cerience/reader/blocker/TextLineObj;

    move/from16 v21, v0

    if-eqz v21, :cond_d

    .line 2702
    add-int/lit8 v16, v16, 0x1

    goto :goto_b

    .line 2711
    .end local v5    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .restart local v6    # "end":I
    .restart local v10    # "j":I
    .restart local v19    # "start":I
    :cond_11
    aget v21, v8, v10

    add-int v21, v21, v16

    aput v21, v8, v10

    .line 2710
    add-int/lit8 v10, v10, 0x1

    goto :goto_c

    .line 2717
    :cond_12
    aget v21, v8, v10

    add-int v21, v21, v16

    aput v21, v8, v10

    .line 2716
    add-int/lit8 v10, v10, 0x1

    goto :goto_d

    .line 2725
    .end local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    .end local v6    # "end":I
    .end local v16    # "numTextLines":I
    .end local v19    # "start":I
    .restart local v12    # "max":I
    .restart local v13    # "maxLoc1":I
    :cond_13
    aget v21, v8, v10

    move/from16 v0, v21

    if-le v0, v12, :cond_14

    .line 2726
    aget v12, v8, v10

    .line 2727
    move v13, v10

    .line 2724
    :cond_14
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_4

    .line 2734
    .restart local v6    # "end":I
    .restart local v19    # "start":I
    :cond_15
    const/16 v21, 0x0

    aput v21, v8, v10

    .line 2733
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_5

    .line 2741
    .restart local v14    # "maxLoc2":I
    :cond_16
    aget v21, v8, v10

    move/from16 v0, v21

    if-le v0, v12, :cond_17

    .line 2742
    aget v12, v8, v10

    .line 2743
    move v14, v10

    .line 2740
    :cond_17
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_6

    .line 2751
    :cond_18
    const/4 v9, 0x1

    :goto_e
    move/from16 v0, v17

    if-lt v9, v0, :cond_1a

    .line 2765
    if-eqz p1, :cond_19

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v21

    if-nez v21, :cond_0

    .line 2767
    :cond_19
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_7

    .line 2752
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 2753
    .restart local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    const/4 v10, 0x0

    :goto_f
    if-lt v10, v9, :cond_1b

    .line 2751
    :goto_10
    add-int/lit8 v9, v9, 0x1

    goto :goto_e

    .line 2754
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/BlockObj;

    .line 2755
    .restart local v4    # "block2":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v21, v0

    sub-int v21, v21, v7

    move/from16 v0, v21

    if-gt v0, v13, :cond_1c

    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-ge v0, v13, :cond_1d

    .line 2756
    :cond_1c
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v21, v0

    sub-int v21, v21, v7

    move/from16 v0, v21

    if-gt v0, v14, :cond_1e

    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v0, v14, :cond_1e

    .line 2758
    :cond_1d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->removeElementAt(I)V

    .line 2759
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v3, v10}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 2760
    const/4 v2, 0x0

    .line 2761
    goto :goto_10

    .line 2753
    :cond_1e
    add-int/lit8 v10, v10, 0x1

    goto :goto_f

    .line 2774
    .end local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    .end local v4    # "block2":Lcom/cerience/reader/blocker/BlockObj;
    :cond_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 2775
    .restart local v3    # "block1":Lcom/cerience/reader/blocker/BlockObj;
    const/4 v10, 0x0

    :goto_11
    if-lt v10, v9, :cond_20

    .line 2773
    :goto_12
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_9

    .line 2776
    :cond_20
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/BlockObj;

    .line 2777
    .restart local v4    # "block2":Lcom/cerience/reader/blocker/BlockObj;
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    move/from16 v21, v0

    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_21

    .line 2778
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v21, v0

    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ge v0, v1, :cond_21

    .line 2779
    iget v0, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move/from16 v21, v0

    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-le v0, v1, :cond_21

    .line 2781
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Ljava/util/Vector;->removeElementAt(I)V

    .line 2782
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v3, v10}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 2783
    const/4 v2, 0x0

    .line 2784
    goto :goto_12

    .line 2775
    :cond_21
    add-int/lit8 v10, v10, 0x1

    goto :goto_11
.end method

.method private validPhoneNumber(Ljava/util/Vector;II)Z
    .locals 11
    .param p2, "start"    # I
    .param p3, "end"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;II)Z"
        }
    .end annotation

    .prologue
    .line 3203
    .local p1, "spanRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v9

    const/4 v10, 0x1

    if-le v9, v10, :cond_0

    .line 3204
    const/4 v9, 0x0

    .line 3234
    :goto_0
    return v9

    .line 3206
    :cond_0
    const/4 v7, 0x0

    .line 3207
    .local v7, "numDigits":I
    const/4 v2, 0x0

    .line 3208
    .local v2, "charWidths":I
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharValArray()Ljava/lang/String;

    move-result-object v4

    .line 3209
    .local v4, "chrValueArray":Ljava/lang/String;
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v3

    .line 3210
    .local v3, "chrObjArray":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    move v5, p2

    .local v5, "j":I
    :goto_1
    if-lt v5, p3, :cond_2

    .line 3218
    const/4 v9, 0x7

    if-lt v7, v9, :cond_1

    const/16 v9, 0xf

    if-le v7, v9, :cond_5

    .line 3219
    :cond_1
    const/4 v9, 0x0

    goto :goto_0

    .line 3211
    :cond_2
    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 3212
    .local v0, "ch":C
    const/16 v9, 0x30

    if-lt v0, v9, :cond_3

    const/16 v9, 0x39

    if-gt v0, v9, :cond_3

    .line 3213
    add-int/lit8 v7, v7, 0x1

    .line 3214
    :cond_3
    invoke-virtual {v3, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 3215
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    if-eqz v1, :cond_4

    .line 3216
    iget v9, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v10, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v9, v10

    add-int/2addr v2, v9

    .line 3210
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 3221
    .end local v0    # "ch":C
    .end local v1    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_5
    sub-int v9, p3, p2

    add-int/lit8 v9, v9, 0x1

    div-int v9, v2, v9

    mul-int/lit8 v6, v9, 0x2

    .line 3222
    .local v6, "largeSpaceThreshold":I
    invoke-virtual {v3, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/blocker/CharObj;

    .line 3223
    .local v8, "prevCharObj":Lcom/cerience/reader/blocker/CharObj;
    add-int/lit8 v5, p2, 0x1

    :goto_2
    if-lt v5, p3, :cond_6

    .line 3234
    const/4 v9, 0x1

    goto :goto_0

    .line 3224
    :cond_6
    invoke-virtual {v3, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 3225
    .restart local v1    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    if-eqz v1, :cond_8

    .line 3228
    iget v9, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v10, v8, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int/2addr v9, v10

    if-le v9, v6, :cond_7

    .line 3229
    const/4 v9, 0x0

    goto :goto_0

    .line 3231
    :cond_7
    move-object v8, v1

    .line 3223
    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_2
.end method


# virtual methods
.method public IsBulleted(Lcom/cerience/reader/blocker/TextLineObj;)Z
    .locals 23
    .param p1, "textLine"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    .line 3245
    const/4 v2, 0x0

    .local v2, "bBracketed":Z
    move v9, v2

    .local v9, "bPeriodAtEnd":I
    move v7, v2

    .local v7, "bParenAtEnd":I
    move v8, v2

    .local v8, "bParened":I
    move v3, v2

    .line 3246
    .local v3, "bBulleted":I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v21, v0

    .line 3247
    .local v21, "word":Lcom/cerience/reader/blocker/WordObj;
    move-object/from16 v0, v21

    iget-object v12, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3248
    .local v12, "charObj":Lcom/cerience/reader/blocker/CharObj;
    const/4 v15, 0x0

    .line 3249
    .local v15, "numberChars":I
    iget-char v14, v12, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    .line 3250
    .local v14, "firstUnicodeValue":C
    :goto_0
    iget-object v0, v12, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v22, v0

    if-nez v22, :cond_7

    .line 3254
    add-int/lit8 v15, v15, 0x1

    .line 3257
    const/16 v17, -0x1

    .line 3258
    .local v17, "rightBracketOffset":I
    const/16 v18, -0x1

    .line 3259
    .local v18, "rightParenOffset":I
    const/16 v16, 0x0

    .line 3260
    .local v16, "offset":I
    move-object/from16 v0, v21

    iget-object v12, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3261
    :goto_1
    if-nez v12, :cond_8

    .line 3273
    const/16 v22, 0x2022

    move/from16 v0, v22

    if-eq v14, v0, :cond_0

    const/16 v22, 0x2d

    move/from16 v0, v22

    if-eq v14, v0, :cond_0

    const/16 v22, 0x3e

    move/from16 v0, v22

    if-eq v14, v0, :cond_0

    const/16 v22, 0x2a

    move/from16 v0, v22

    if-eq v14, v0, :cond_0

    const/16 v22, 0x96

    move/from16 v0, v22

    if-eq v14, v0, :cond_0

    const/16 v22, 0x97

    move/from16 v0, v22

    if-ne v14, v0, :cond_b

    .line 3274
    :cond_0
    const/4 v3, 0x1

    .line 3279
    .end local v3    # "bBulleted":I
    :cond_1
    :goto_2
    if-nez v3, :cond_6

    .line 3281
    const/16 v19, 0x0

    .line 3282
    .local v19, "startOffset":I
    add-int/lit8 v13, v15, -0x1

    .line 3283
    .local v13, "endOffset":I
    const/16 v22, 0x2

    move/from16 v0, v22

    if-le v15, v0, :cond_2

    .line 3284
    const/16 v22, 0x5b

    move/from16 v0, v22

    if-ne v14, v0, :cond_c

    const/16 v22, 0x2

    move/from16 v0, v17

    move/from16 v1, v22

    if-lt v0, v1, :cond_c

    .line 3285
    const/16 v19, 0x1

    .line 3286
    add-int/lit8 v13, v17, -0x1

    .line 3287
    const/4 v2, 0x1

    .line 3294
    .end local v8    # "bParened":I
    :cond_2
    :goto_3
    const/16 v22, 0x2

    move/from16 v0, v22

    if-lt v15, v0, :cond_3

    const/16 v22, -0x1

    move/from16 v0, v18

    move/from16 v1, v22

    if-eq v0, v1, :cond_3

    if-nez v8, :cond_3

    .line 3295
    add-int/lit8 v13, v18, -0x1

    .line 3296
    const/4 v7, 0x1

    .line 3301
    .end local v7    # "bParenAtEnd":I
    :cond_3
    const/4 v6, 0x0

    .line 3302
    .local v6, "bNumeric":Z
    const/4 v4, 0x0

    .line 3303
    .local v4, "bLowerAlpha":Z
    const/4 v10, 0x0

    .line 3304
    .local v10, "bUpperAlpha":Z
    const/4 v5, 0x0

    .line 3305
    .local v5, "bLowerRoman":Z
    const/4 v11, 0x0

    .line 3306
    .local v11, "bUpperRoman":Z
    const/16 v16, 0x0

    .line 3307
    move-object/from16 v0, v21

    iget-object v12, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3308
    .end local v9    # "bPeriodAtEnd":I
    :goto_4
    if-nez v12, :cond_d

    .line 3333
    const/16 v16, 0x0

    .line 3334
    move-object/from16 v0, v21

    iget-object v12, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3335
    :goto_5
    if-nez v12, :cond_14

    .line 3354
    if-nez v2, :cond_4

    if-nez v8, :cond_4

    if-eqz v7, :cond_20

    .line 3356
    :cond_4
    if-nez v6, :cond_5

    if-nez v5, :cond_5

    if-eqz v11, :cond_1d

    .line 3357
    :cond_5
    const/4 v3, 0x1

    .line 3374
    .end local v4    # "bLowerAlpha":Z
    .end local v5    # "bLowerRoman":Z
    .end local v6    # "bNumeric":Z
    .end local v10    # "bUpperAlpha":Z
    .end local v11    # "bUpperRoman":Z
    .end local v13    # "endOffset":I
    .end local v19    # "startOffset":I
    :cond_6
    :goto_6
    return v3

    .line 3251
    .end local v16    # "offset":I
    .end local v17    # "rightBracketOffset":I
    .end local v18    # "rightParenOffset":I
    .restart local v3    # "bBulleted":I
    .restart local v7    # "bParenAtEnd":I
    .restart local v8    # "bParened":I
    .restart local v9    # "bPeriodAtEnd":I
    :cond_7
    add-int/lit8 v15, v15, 0x1

    .line 3252
    iget-object v12, v12, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto/16 :goto_0

    .line 3262
    .restart local v16    # "offset":I
    .restart local v17    # "rightBracketOffset":I
    .restart local v18    # "rightParenOffset":I
    :cond_8
    iget-char v0, v12, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v20, v0

    .line 3263
    .local v20, "unicodeValue":C
    const/16 v22, 0x5d

    move/from16 v0, v20

    move/from16 v1, v22

    if-ne v0, v1, :cond_a

    const/16 v22, -0x1

    move/from16 v0, v17

    move/from16 v1, v22

    if-ne v0, v1, :cond_a

    .line 3264
    move/from16 v17, v16

    .line 3267
    :cond_9
    :goto_7
    iget-object v12, v12, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3268
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_1

    .line 3265
    :cond_a
    const/16 v22, 0x29

    move/from16 v0, v20

    move/from16 v1, v22

    if-ne v0, v1, :cond_9

    const/16 v22, -0x1

    move/from16 v0, v18

    move/from16 v1, v22

    if-ne v0, v1, :cond_9

    .line 3266
    move/from16 v18, v16

    goto :goto_7

    .line 3275
    .end local v20    # "unicodeValue":C
    :cond_b
    const/16 v22, 0x1

    move/from16 v0, v22

    if-ne v15, v0, :cond_1

    const/16 v22, 0x6f

    move/from16 v0, v22

    if-ne v14, v0, :cond_1

    .line 3276
    const/4 v3, 0x1

    .local v3, "bBulleted":Z
    goto/16 :goto_2

    .line 3288
    .end local v3    # "bBulleted":Z
    .restart local v13    # "endOffset":I
    .restart local v19    # "startOffset":I
    :cond_c
    const/16 v22, 0x28

    move/from16 v0, v22

    if-ne v14, v0, :cond_2

    const/16 v22, 0x2

    move/from16 v0, v18

    move/from16 v1, v22

    if-lt v0, v1, :cond_2

    .line 3289
    const/16 v19, 0x1

    .line 3290
    add-int/lit8 v13, v18, -0x1

    .line 3291
    const/4 v8, 0x1

    .local v8, "bParened":Z
    goto/16 :goto_3

    .line 3309
    .end local v7    # "bParenAtEnd":I
    .end local v8    # "bParened":Z
    .end local v9    # "bPeriodAtEnd":I
    .restart local v4    # "bLowerAlpha":Z
    .restart local v5    # "bLowerRoman":Z
    .restart local v6    # "bNumeric":Z
    .restart local v10    # "bUpperAlpha":Z
    .restart local v11    # "bUpperRoman":Z
    :cond_d
    move/from16 v0, v16

    move/from16 v1, v19

    if-lt v0, v1, :cond_e

    move/from16 v0, v16

    if-gt v0, v13, :cond_e

    .line 3310
    iget-char v0, v12, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v20, v0

    .line 3311
    .restart local v20    # "unicodeValue":C
    const/16 v22, 0x30

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_f

    const/16 v22, 0x39

    move/from16 v0, v20

    move/from16 v1, v22

    if-gt v0, v1, :cond_f

    .line 3312
    const/4 v6, 0x1

    .line 3326
    .end local v20    # "unicodeValue":C
    :cond_e
    :goto_8
    iget-object v12, v12, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3327
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_4

    .line 3313
    .restart local v20    # "unicodeValue":C
    :cond_f
    const/16 v22, 0x61

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_11

    const/16 v22, 0x7a

    move/from16 v0, v20

    move/from16 v1, v22

    if-gt v0, v1, :cond_11

    .line 3314
    const/4 v4, 0x1

    .line 3315
    const/16 v22, 0x69

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_10

    const/16 v22, 0x76

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_10

    const/16 v22, 0x78

    move/from16 v0, v20

    move/from16 v1, v22

    if-ne v0, v1, :cond_e

    .line 3316
    :cond_10
    const/4 v5, 0x1

    .line 3317
    goto :goto_8

    .line 3318
    :cond_11
    const/16 v22, 0x41

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_13

    const/16 v22, 0x5a

    move/from16 v0, v20

    move/from16 v1, v22

    if-gt v0, v1, :cond_13

    .line 3319
    const/4 v10, 0x1

    .line 3320
    const/16 v22, 0x49

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_12

    const/16 v22, 0x56

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_12

    const/16 v22, 0x58

    move/from16 v0, v20

    move/from16 v1, v22

    if-ne v0, v1, :cond_e

    .line 3321
    :cond_12
    const/4 v11, 0x1

    .line 3322
    goto :goto_8

    .line 3323
    :cond_13
    const/16 v22, 0x2e

    move/from16 v0, v20

    move/from16 v1, v22

    if-ne v0, v1, :cond_e

    move/from16 v0, v16

    if-ne v0, v13, :cond_e

    .line 3324
    const/4 v9, 0x1

    .local v9, "bPeriodAtEnd":Z
    goto :goto_8

    .line 3336
    .end local v9    # "bPeriodAtEnd":Z
    .end local v20    # "unicodeValue":C
    :cond_14
    move/from16 v0, v16

    move/from16 v1, v19

    if-lt v0, v1, :cond_1c

    move/from16 v0, v16

    if-gt v0, v13, :cond_1c

    .line 3337
    iget-char v0, v12, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v20, v0

    .line 3338
    .restart local v20    # "unicodeValue":C
    const/16 v22, 0x2e

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1c

    .line 3339
    const/16 v22, 0x30

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_15

    const/16 v22, 0x39

    move/from16 v0, v20

    move/from16 v1, v22

    if-le v0, v1, :cond_16

    .line 3340
    :cond_15
    const/4 v6, 0x0

    .line 3341
    :cond_16
    const/16 v22, 0x61

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_17

    const/16 v22, 0x7a

    move/from16 v0, v20

    move/from16 v1, v22

    if-le v0, v1, :cond_18

    .line 3342
    :cond_17
    const/4 v4, 0x0

    .line 3343
    :cond_18
    const/16 v22, 0x41

    move/from16 v0, v20

    move/from16 v1, v22

    if-lt v0, v1, :cond_19

    const/16 v22, 0x5a

    move/from16 v0, v20

    move/from16 v1, v22

    if-le v0, v1, :cond_1a

    .line 3344
    :cond_19
    const/4 v10, 0x0

    .line 3345
    :cond_1a
    const/16 v22, 0x69

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1b

    const/16 v22, 0x76

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1b

    const/16 v22, 0x78

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1b

    .line 3346
    const/4 v5, 0x0

    .line 3347
    :cond_1b
    const/16 v22, 0x49

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1c

    const/16 v22, 0x56

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1c

    const/16 v22, 0x58

    move/from16 v0, v20

    move/from16 v1, v22

    if-eq v0, v1, :cond_1c

    .line 3348
    const/4 v11, 0x0

    .line 3351
    .end local v20    # "unicodeValue":C
    :cond_1c
    iget-object v12, v12, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3352
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_5

    .line 3360
    :cond_1d
    if-nez v4, :cond_1e

    if-eqz v10, :cond_6

    :cond_1e
    move/from16 v0, v19

    if-eq v0, v13, :cond_1f

    add-int/lit8 v22, v19, 0x1

    move/from16 v0, v22

    if-ne v13, v0, :cond_6

    if-eqz v9, :cond_6

    .line 3361
    :cond_1f
    const/4 v3, 0x1

    .line 3363
    .restart local v3    # "bBulleted":Z
    goto/16 :goto_6

    .line 3364
    .end local v3    # "bBulleted":Z
    :cond_20
    if-eqz v6, :cond_21

    if-eqz v9, :cond_21

    add-int/lit8 v22, v19, 0x2

    move/from16 v0, v22

    if-gt v13, v0, :cond_21

    .line 3365
    const/4 v3, 0x1

    .line 3366
    .restart local v3    # "bBulleted":Z
    goto/16 :goto_6

    .line 3367
    .end local v3    # "bBulleted":Z
    :cond_21
    if-nez v4, :cond_22

    if-eqz v10, :cond_23

    :cond_22
    if-eqz v9, :cond_23

    add-int/lit8 v22, v19, 0x1

    move/from16 v0, v22

    if-ne v13, v0, :cond_23

    .line 3368
    const/4 v3, 0x1

    .line 3369
    .restart local v3    # "bBulleted":Z
    goto/16 :goto_6

    .end local v3    # "bBulleted":Z
    :cond_23
    if-nez v5, :cond_24

    if-eqz v11, :cond_6

    :cond_24
    if-eqz v9, :cond_6

    .line 3370
    const/4 v3, 0x1

    .restart local v3    # "bBulleted":Z
    goto/16 :goto_6
.end method

.method public IsDotLeader(Lcom/cerience/reader/blocker/TextLineObj;)Z
    .locals 6
    .param p1, "textLine"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    .line 3378
    const/4 v0, 0x0

    .line 3379
    .local v0, "bIsDotLeader":Z
    iget-object v3, p1, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3380
    .local v3, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_0
    if-nez v3, :cond_0

    .line 3395
    :goto_1
    return v0

    .line 3381
    :cond_0
    const/4 v2, 0x0

    .line 3382
    .local v2, "numPeriods":I
    iget-object v1, v3, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3383
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-nez v1, :cond_1

    .line 3389
    const/4 v4, 0x5

    if-lt v2, v4, :cond_3

    .line 3390
    const/4 v0, 0x1

    .line 3391
    goto :goto_1

    .line 3384
    :cond_1
    iget-char v4, v1, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_2

    .line 3385
    add-int/lit8 v2, v2, 0x1

    .line 3387
    :cond_2
    iget-object v1, v1, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_2

    .line 3393
    :cond_3
    iget-object v3, v3, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_0
.end method

.method public addImage(Lcom/cerience/reader/render/ImageObj;I)V
    .locals 21
    .param p1, "imageObjA"    # Lcom/cerience/reader/render/ImageObj;
    .param p2, "specialBlockNumberA"    # I

    .prologue
    .line 652
    if-eqz p2, :cond_2

    .line 653
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    move/from16 v0, p2

    if-eq v0, v2, :cond_0

    .line 655
    new-instance v2, Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    .line 656
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 657
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 658
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 659
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    .line 661
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    if-nez v2, :cond_1

    .line 663
    new-instance v2, Lcom/cerience/reader/blocker/ImageColl;

    const/4 v3, 0x0

    move-object/from16 v0, p1

    invoke-direct {v2, v0, v3}, Lcom/cerience/reader/blocker/ImageColl;-><init>(Lcom/cerience/reader/render/ImageObj;I)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    .line 664
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/blocker/BlockObj;->AddImageColl(Lcom/cerience/reader/blocker/ImageColl;)V

    .line 666
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/cerience/reader/blocker/ImageColl;->addImageObj(Lcom/cerience/reader/render/ImageObj;)V

    .line 668
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    iget v3, v3, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 669
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    iget v3, v3, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 670
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    iget v3, v3, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 671
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    iget v3, v3, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 672
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 673
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    .line 722
    :goto_0
    return-void

    .line 676
    :cond_2
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 680
    const/4 v15, 0x0

    .line 681
    .local v15, "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    const/4 v13, 0x0

    .line 682
    .local v13, "bOverlap":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 683
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v15

    .end local v15    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    check-cast v15, Lcom/cerience/reader/blocker/ImageColl;

    .line 684
    .restart local v15    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    move-object/from16 v0, p1

    iget-object v14, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    .line 686
    .local v14, "bbox":Lcom/cerience/reader/render/XYRect;
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    if-lt v2, v3, :cond_4

    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    if-lt v2, v3, :cond_4

    .line 687
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    if-gt v2, v3, :cond_4

    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    if-gt v2, v3, :cond_4

    .line 688
    const/4 v13, 0x1

    .line 709
    .end local v14    # "bbox":Lcom/cerience/reader/render/XYRect;
    :cond_3
    :goto_1
    if-eqz v13, :cond_5

    .line 711
    move-object/from16 v0, p1

    iget-object v14, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    .line 712
    .restart local v14    # "bbox":Lcom/cerience/reader/render/XYRect;
    iget-object v2, v15, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 713
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    .line 714
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    .line 715
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    .line 716
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    goto :goto_0

    .line 691
    :cond_4
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    if-ge v2, v3, :cond_3

    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    if-ge v2, v3, :cond_3

    .line 692
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    if-le v2, v3, :cond_3

    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    if-le v2, v3, :cond_3

    .line 694
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 695
    .local v17, "xBegin":I
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 696
    .local v19, "yBegin":I
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v18

    .line 697
    .local v18, "xEnd":I
    iget v2, v14, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 698
    .local v20, "yEnd":I
    sub-int v2, v18, v17

    sub-int v3, v20, v19

    mul-int v12, v2, v3

    .line 699
    .local v12, "area":I
    iget v2, v15, Lcom/cerience/reader/blocker/ImageColl;->area:I

    if-lez v2, :cond_3

    .line 700
    int-to-float v2, v12

    iget v3, v15, Lcom/cerience/reader/blocker/ImageColl;->area:I

    int-to-float v3, v3

    div-float v16, v2, v3

    .line 702
    .local v16, "ratio":F
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v16, v2

    if-lez v2, :cond_3

    move/from16 v0, v16

    float-to-double v2, v0

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    cmpg-double v2, v2, v4

    if-gez v2, :cond_3

    .line 703
    const/4 v13, 0x1

    goto/16 :goto_1

    .line 719
    .end local v12    # "area":I
    .end local v14    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v16    # "ratio":F
    .end local v17    # "xBegin":I
    .end local v18    # "xEnd":I
    .end local v19    # "yBegin":I
    .end local v20    # "yEnd":I
    :cond_5
    new-instance v15, Lcom/cerience/reader/blocker/ImageColl;

    .end local v15    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, p1

    invoke-direct {v15, v0, v2}, Lcom/cerience/reader/blocker/ImageColl;-><init>(Lcom/cerience/reader/render/ImageObj;I)V

    .line 720
    .restart local v15    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v2, v15}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public addPath(Lcom/cerience/reader/render/PathObj;I)V
    .locals 22
    .param p1, "pathObjA"    # Lcom/cerience/reader/render/PathObj;
    .param p2, "specialBlockNumberA"    # I

    .prologue
    .line 524
    const/4 v13, 0x0

    .line 525
    .local v13, "bHorLine":Z
    const/4 v14, 0x0

    .line 529
    .local v14, "bVertLine":Z
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/render/PathObj;->getGroupNum()I

    move-result v2

    if-eqz v2, :cond_0

    .line 644
    :goto_0
    return-void

    .line 533
    :cond_0
    if-eqz p2, :cond_3

    .line 534
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    move/from16 v0, p2

    if-eq v0, v2, :cond_1

    .line 536
    new-instance v2, Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    .line 537
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 538
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 539
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    .line 541
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    if-nez v2, :cond_2

    .line 543
    new-instance v2, Lcom/cerience/reader/blocker/PathColl;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p1

    invoke-direct {v2, v0, v3, v4, v5}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    .line 544
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/blocker/BlockObj;->AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V

    .line 546
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/cerience/reader/blocker/PathColl;->addPathObj(Lcom/cerience/reader/render/PathObj;)V

    .line 548
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    iget v3, v3, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 549
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    iget v3, v3, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 550
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    iget v3, v3, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 551
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    iget v3, v3, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 552
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 553
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    goto/16 :goto_0

    .line 557
    :cond_3
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 560
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v2, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    .line 561
    .local v19, "width":I
    if-gtz v19, :cond_4

    const/16 v19, 0x1

    .line 562
    :cond_4
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v15, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 563
    .local v15, "height":I
    if-gtz v15, :cond_5

    const/4 v15, 0x1

    .line 564
    :cond_5
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v20, v0

    .line 565
    .local v20, "xBegin":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v21, v0

    .line 570
    .local v21, "yBegin":I
    const/16 v2, 0x1e

    if-ge v15, v2, :cond_6

    .line 571
    mul-int/lit8 v2, v15, 0x64

    div-int v12, v2, v19

    .line 572
    .local v12, "aspectRatio":I
    const/16 v2, 0x22

    if-gt v12, v2, :cond_6

    .line 573
    if-ltz v21, :cond_6

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->pageHeight:I

    move/from16 v0, v21

    if-ge v0, v2, :cond_6

    .line 574
    const/4 v13, 0x1

    .line 578
    .end local v12    # "aspectRatio":I
    :cond_6
    const/16 v2, 0x1e

    move/from16 v0, v19

    if-ge v0, v2, :cond_7

    .line 579
    mul-int/lit8 v2, v19, 0x64

    div-int v12, v2, v15

    .line 580
    .restart local v12    # "aspectRatio":I
    const/16 v2, 0x22

    if-gt v12, v2, :cond_7

    .line 581
    if-ltz v20, :cond_7

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->pageWidth:I

    move/from16 v0, v20

    if-ge v0, v2, :cond_7

    .line 582
    const/4 v14, 0x1

    .line 586
    .end local v12    # "aspectRatio":I
    :cond_7
    if-eqz v13, :cond_c

    .line 587
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lineArray:Lcom/cerience/reader/blocker/LineArray;

    iget-object v0, v2, Lcom/cerience/reader/blocker/LineArray;->horLines:[Ljava/util/Vector;

    move-object/from16 v16, v0

    .line 588
    .local v16, "horLines":[Ljava/util/Vector;
    aget-object v2, v16, v21

    if-eqz v2, :cond_b

    .line 589
    aget-object v2, v16, v21

    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/blocker/PathColl;

    .line 590
    .local v17, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    add-int/lit8 v2, v2, 0x1e

    move/from16 v0, v20

    if-lt v2, v0, :cond_a

    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    add-int/lit8 v2, v2, -0x1e

    add-int v3, v20, v19

    if-ge v2, v3, :cond_a

    .line 592
    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    move/from16 v0, v20

    if-ge v0, v2, :cond_8

    .line 593
    move/from16 v0, v20

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 595
    :cond_8
    add-int v2, v20, v19

    move-object/from16 v0, v17

    iget v3, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-le v2, v3, :cond_9

    .line 596
    add-int v2, v20, v19

    move-object/from16 v0, v17

    iput v2, v0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 598
    :cond_9
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 601
    :cond_a
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13, v14, v2}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    .line 602
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 603
    aget-object v2, v16, v21

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 607
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    :cond_b
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13, v14, v2}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    .line 608
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 609
    new-instance v2, Ljava/util/Vector;

    const/4 v3, 0x5

    const/4 v4, 0x5

    invoke-direct {v2, v3, v4}, Ljava/util/Vector;-><init>(II)V

    aput-object v2, v16, v21

    .line 610
    aget-object v2, v16, v21

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 613
    .end local v16    # "horLines":[Ljava/util/Vector;
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    :cond_c
    if-eqz v14, :cond_11

    .line 614
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lineArray:Lcom/cerience/reader/blocker/LineArray;

    iget-object v0, v2, Lcom/cerience/reader/blocker/LineArray;->vertLines:[Ljava/util/Vector;

    move-object/from16 v18, v0

    .line 615
    .local v18, "vertLines":[Ljava/util/Vector;
    aget-object v2, v18, v20

    if-eqz v2, :cond_10

    .line 616
    aget-object v2, v18, v20

    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/blocker/PathColl;

    .line 617
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    add-int/lit8 v2, v2, 0x1e

    move/from16 v0, v21

    if-lt v2, v0, :cond_f

    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    add-int/lit8 v2, v2, -0x1e

    add-int v3, v21, v15

    if-ge v2, v3, :cond_f

    .line 619
    move-object/from16 v0, v17

    iget v2, v0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    move/from16 v0, v21

    if-ge v0, v2, :cond_d

    .line 620
    move/from16 v0, v21

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 622
    :cond_d
    add-int v2, v21, v15

    move-object/from16 v0, v17

    iget v3, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    if-le v2, v3, :cond_e

    .line 623
    add-int v2, v21, v15

    move-object/from16 v0, v17

    iput v2, v0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 625
    :cond_e
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 628
    :cond_f
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13, v14, v2}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    .line 629
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 630
    aget-object v2, v18, v20

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 634
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    :cond_10
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13, v14, v2}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    .line 635
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 636
    new-instance v2, Ljava/util/Vector;

    const/4 v3, 0x5

    const/4 v4, 0x5

    invoke-direct {v2, v3, v4}, Ljava/util/Vector;-><init>(II)V

    aput-object v2, v18, v20

    .line 637
    aget-object v2, v18, v20

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 641
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v18    # "vertLines":[Ljava/util/Vector;
    :cond_11
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    add-int/lit8 v3, v2, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/blocker/Blocker;->layerCount:I

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13, v14, v2}, Lcom/cerience/reader/blocker/PathColl;-><init>(Lcom/cerience/reader/render/PathObj;ZZI)V

    .line 642
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public addTextObj(Lcom/cerience/reader/render/TextObj;I)V
    .locals 65
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "specialBlockNumberA"    # I

    .prologue
    .line 212
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    if-eqz v2, :cond_1

    .line 213
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    const/4 v4, 0x0

    aget-char v2, v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v4, v4, Lcom/cerience/reader/render/TextObj;->text:[C

    const/4 v8, 0x0

    aget-char v4, v4, v8

    if-ne v2, v4, :cond_1

    .line 214
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v2, v2, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v2, v2, 0x10

    const/4 v4, 0x4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v57

    .line 215
    .local v57, "offset":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v4, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    move/from16 v0, v57

    if-gt v2, v0, :cond_1

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v4, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    move/from16 v0, v57

    if-gt v2, v0, :cond_1

    .line 216
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v4, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v4, 0x2

    if-gt v2, v4, :cond_1

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v4, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v4, 0x2

    if-gt v2, v4, :cond_1

    .line 217
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v2, :cond_0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    if-eqz v2, :cond_0

    .line 218
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v2, v2, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v0, p1

    iput-object v0, v2, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    .line 454
    .end local v57    # "offset":I
    :cond_0
    :goto_0
    return-void

    .line 225
    :cond_1
    if-eqz p2, :cond_18

    .line 226
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    move/from16 v0, p2

    if-eq v0, v2, :cond_2

    .line 228
    new-instance v2, Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v9, v9, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v5, v8, v9

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v9, v9, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v6, v8, v9

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    .line 229
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 230
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 231
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 233
    :cond_2
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-ge v2, v4, :cond_3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iput v4, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 234
    :cond_3
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    if-ge v2, v4, :cond_4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iput v4, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 235
    :cond_4
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-le v2, v4, :cond_5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v8

    iput v4, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 236
    :cond_5
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-le v2, v4, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlock:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v8

    iput v4, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 237
    :cond_6
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialPathColl:Lcom/cerience/reader/blocker/PathColl;

    .line 238
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialImageColl:Lcom/cerience/reader/blocker/ImageColl;

    .line 244
    :cond_7
    :goto_1
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/blocker/Blocker;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 245
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/render/TextObj;->getStringBuffer()[C

    move-result-object v61

    .line 246
    .local v61, "textObjBuf":[C
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/render/TextObj;->getGlyphBuffer()[C

    move-result-object v46

    .line 247
    .local v46, "glyphBuf":[C
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/render/TextObj;->getFontSize()I

    move-result v6

    .line 248
    .local v6, "fontSize":I
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/cerience/reader/blocker/Blocker;->bHasHiddenText:Z

    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->style:I

    and-int/lit8 v2, v2, 0x30

    if-nez v2, :cond_19

    const/4 v2, 0x1

    :goto_2
    or-int/2addr v2, v4

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bHasHiddenText:Z

    .line 251
    move-object/from16 v0, v61

    array-length v2, v0

    move-object/from16 v0, v46

    array-length v4, v0

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 252
    .local v5, "len":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/render/TextObj;->getXYUserPts()[I

    move-result-object v64

    .line 253
    .local v64, "xyPts":[I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v0, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    move-object/from16 v44, v0

    .line 254
    .local v44, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    if-eqz v44, :cond_1a

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/16 v34, 0x1

    .line 255
    .local v34, "bIsCID":Z
    :goto_3
    if-eqz v44, :cond_1b

    if-nez v34, :cond_1b

    const/16 v33, 0x1

    .line 256
    .local v33, "bIs8Bit":Z
    :goto_4
    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GfxFont;->getType()I

    move-result v2

    const/4 v4, 0x5

    if-ne v2, v4, :cond_1c

    const/16 v35, 0x1

    .line 257
    .local v35, "bIsType3":Z
    :goto_5
    const-wide/16 v41, 0x0

    .line 258
    .local v41, "fontHeight":D
    if-eqz v35, :cond_8

    .line 259
    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GfxFont;->getFontMatrix()[F

    move-result-object v43

    .line 260
    .local v43, "fontMat":[F
    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GfxFont;->getFontBBox()[F

    move-result-object v40

    .line 261
    .local v40, "fontBBox":[F
    const/4 v2, 0x3

    aget v2, v40, v2

    const/4 v4, 0x1

    aget v4, v40, v4

    sub-float/2addr v2, v4

    const/4 v4, 0x0

    aget v4, v43, v4

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v0, v2

    move-wide/from16 v41, v0

    .line 263
    .end local v40    # "fontBBox":[F
    .end local v43    # "fontMat":[F
    :cond_8
    if-nez v34, :cond_9

    if-eqz v33, :cond_36

    :cond_9
    move-object/from16 v0, p1

    iget-char v2, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    if-nez v2, :cond_36

    .line 264
    const/16 v62, 0x0

    .line 265
    .local v62, "widths":[I
    if-eqz v33, :cond_a

    move-object/from16 v2, v44

    .line 267
    check-cast v2, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidthsArray()[I

    move-result-object v62

    .line 269
    :cond_a
    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v2

    if-eqz v2, :cond_1d

    const/16 v32, 0x1

    .line 270
    .local v32, "bHasEncoding":Z
    :goto_6
    move-object/from16 v0, v44

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v38, v0

    .line 271
    .local v38, "charToGlyphTable":[I
    move-object/from16 v0, v44

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v48, v0

    .line 273
    .local v48, "glyphPaths":[Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v2, :cond_1e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curWord:Lcom/cerience/reader/blocker/WordObj;

    iget v0, v2, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    move/from16 v51, v0

    .line 274
    .local v51, "lastX":I
    :goto_7
    new-array v0, v5, [I

    move-object/from16 v39, v0

    .line 275
    .local v39, "charWidths":[I
    new-array v0, v5, [I

    move-object/from16 v37, v0

    .line 276
    .local v37, "charSpacing":[I
    div-int/lit8 v53, v6, 0x5

    .line 279
    .local v53, "minSpaceWidth":I
    const/16 v56, 0x0

    .line 280
    .local v56, "numberSpaces":I
    const/16 v54, 0x0

    .line 281
    .local v54, "numCJKChars":I
    div-int/lit8 v59, v6, 0x8

    .line 282
    .local v59, "smallDistanceThreshold":I
    const/16 v55, 0x0

    .line 283
    .local v55, "numberSmallDistances":I
    const/16 v52, 0x0

    .line 284
    .local v52, "maxDistBetweenChars":I
    const/16 v49, 0x0

    .local v49, "i":I
    :goto_8
    move/from16 v0, v49

    if-lt v0, v5, :cond_1f

    .line 318
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    if-eqz v2, :cond_b

    if-nez v33, :cond_b

    if-eqz v38, :cond_b

    .line 320
    new-array v3, v5, [C

    .line 321
    .local v3, "indexes":[C
    const/16 v49, 0x0

    :goto_9
    move/from16 v0, v49

    if-lt v0, v5, :cond_28

    .line 325
    new-array v7, v5, [F

    .line 326
    .local v7, "gfxFontWidths":[F
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/pdf/GfxFont;->getGlyphWidths([CIII[F)V

    .line 327
    const/16 v49, 0x0

    :goto_a
    move/from16 v0, v49

    if-lt v0, v5, :cond_29

    .line 330
    const/16 v49, 0x1

    :goto_b
    move/from16 v0, v49

    if-lt v0, v5, :cond_2a

    .line 334
    .end local v3    # "indexes":[C
    .end local v7    # "gfxFontWidths":[F
    :cond_b
    if-lez v56, :cond_2b

    div-int v30, v5, v56

    .line 335
    .local v30, "avgWordSize":I
    :goto_c
    const/16 v2, 0x8

    move/from16 v0, v30

    if-lt v0, v2, :cond_d

    .line 337
    add-int/lit8 v2, v53, 0x1

    move/from16 v0, v52

    if-le v0, v2, :cond_c

    mul-int/lit8 v2, v5, 0x2

    div-int/lit8 v2, v2, 0x3

    move/from16 v0, v55

    if-le v0, v2, :cond_d

    .line 338
    :cond_c
    div-int/lit8 v53, v6, 0x7

    .line 341
    :cond_d
    if-eqz v56, :cond_e

    const/16 v2, 0x8

    move/from16 v0, v30

    if-lt v0, v2, :cond_2c

    :cond_e
    move/from16 v0, v54

    if-ge v0, v5, :cond_2c

    const/16 v31, 0x1

    .line 343
    .local v31, "bAddSpaces":Z
    :goto_d
    const/16 v16, 0x0

    .line 344
    .local v16, "bNewWord":Z
    const/16 v49, 0x0

    :goto_e
    move/from16 v0, v49

    if-ge v0, v5, :cond_0

    .line 345
    mul-int/lit8 v63, v49, 0x2

    .line 346
    .local v63, "xyIndex":I
    if-eqz v32, :cond_31

    .line 347
    if-nez v31, :cond_f

    if-nez v49, :cond_11

    .line 349
    :cond_f
    aget v2, v37, v49

    move/from16 v0, v53

    if-lt v2, v0, :cond_11

    add-int/lit8 v2, v5, -0x1

    move/from16 v0, v49

    if-eq v0, v2, :cond_10

    add-int/lit8 v2, v49, 0x1

    aget v2, v37, v2

    aget v4, v37, v49

    add-int/2addr v2, v4

    move/from16 v0, v53

    if-le v2, v0, :cond_11

    .line 350
    :cond_10
    const/16 v16, 0x1

    .line 354
    :cond_11
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    if-nez v2, :cond_12

    if-lez v54, :cond_14

    .line 355
    :cond_12
    aget-char v36, v61, v49

    .line 356
    .local v36, "ch":C
    const/16 v2, 0x3040

    move/from16 v0, v36

    if-lt v0, v2, :cond_2f

    const v2, 0xfa6a

    move/from16 v0, v36

    if-gt v0, v2, :cond_2f

    .line 358
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    if-nez v2, :cond_2d

    .line 360
    const/16 v16, 0x1

    .line 365
    :cond_13
    :goto_f
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    .line 375
    .end local v36    # "ch":C
    :cond_14
    :goto_10
    aget v11, v39, v49

    .line 376
    .local v11, "w":I
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    if-eqz v2, :cond_15

    add-int/lit8 v2, v6, 0x2

    if-le v11, v2, :cond_15

    add-int/lit8 v2, v5, -0x1

    move/from16 v0, v49

    if-ge v0, v2, :cond_15

    add-int/lit8 v2, v49, 0x1

    aget-char v2, v61, v2

    const/16 v4, 0x2e

    if-le v2, v4, :cond_15

    .line 379
    move v11, v6

    .line 382
    :cond_15
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    if-eqz v2, :cond_17

    aget-char v2, v61, v49

    const/16 v4, 0x20

    if-ne v2, v4, :cond_17

    if-eqz v38, :cond_17

    .line 385
    aget-char v2, v46, v49

    aget v50, v38, v2

    .line 387
    .local v50, "index":I
    move-object/from16 v0, v44

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    monitor-enter v4

    .line 388
    :try_start_0
    move-object/from16 v0, v44

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    aget-boolean v2, v2, v50

    if-nez v2, :cond_16

    .line 389
    move-object/from16 v0, v44

    move/from16 v1, v50

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxFont;->loadGlyphPath(I)V

    .line 387
    :cond_16
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 392
    aget-object v58, v48, v50

    .line 393
    .local v58, "path":Landroid/graphics/Path;
    if-eqz v58, :cond_17

    .line 394
    const/16 v2, 0xa0

    aput-char v2, v61, v49

    .line 397
    .end local v50    # "index":I
    .end local v58    # "path":Landroid/graphics/Path;
    :cond_17
    aget v9, v64, v63

    add-int/lit8 v2, v63, 0x1

    aget v2, v64, v2

    sub-int v10, v2, v6

    mul-int/lit8 v2, v6, 0x4

    div-int/lit8 v12, v2, 0x3

    aget-char v13, v61, v49

    aget-char v14, v46, v49

    move-object/from16 v8, p0

    move-object/from16 v15, p1

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    .line 398
    const/16 v16, 0x0

    .line 344
    .end local v11    # "w":I
    :goto_11
    add-int/lit8 v49, v49, 0x1

    goto/16 :goto_e

    .line 239
    .end local v5    # "len":I
    .end local v6    # "fontSize":I
    .end local v16    # "bNewWord":Z
    .end local v30    # "avgWordSize":I
    .end local v31    # "bAddSpaces":Z
    .end local v32    # "bHasEncoding":Z
    .end local v33    # "bIs8Bit":Z
    .end local v34    # "bIsCID":Z
    .end local v35    # "bIsType3":Z
    .end local v37    # "charSpacing":[I
    .end local v38    # "charToGlyphTable":[I
    .end local v39    # "charWidths":[I
    .end local v41    # "fontHeight":D
    .end local v44    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v46    # "glyphBuf":[C
    .end local v48    # "glyphPaths":[Landroid/graphics/Path;
    .end local v49    # "i":I
    .end local v51    # "lastX":I
    .end local v52    # "maxDistBetweenChars":I
    .end local v53    # "minSpaceWidth":I
    .end local v54    # "numCJKChars":I
    .end local v55    # "numberSmallDistances":I
    .end local v56    # "numberSpaces":I
    .end local v59    # "smallDistanceThreshold":I
    .end local v61    # "textObjBuf":[C
    .end local v62    # "widths":[I
    .end local v63    # "xyIndex":I
    .end local v64    # "xyPts":[I
    :cond_18
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    if-eqz v2, :cond_7

    .line 240
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/blocker/Blocker;->lastSpecialBlockNumber:I

    .line 241
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/blocker/Blocker;->curTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto/16 :goto_1

    .line 248
    .restart local v6    # "fontSize":I
    .restart local v46    # "glyphBuf":[C
    .restart local v61    # "textObjBuf":[C
    :cond_19
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 254
    .restart local v5    # "len":I
    .restart local v44    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v64    # "xyPts":[I
    :cond_1a
    const/16 v34, 0x0

    goto/16 :goto_3

    .line 255
    .restart local v34    # "bIsCID":Z
    :cond_1b
    const/16 v33, 0x0

    goto/16 :goto_4

    .line 256
    .restart local v33    # "bIs8Bit":Z
    :cond_1c
    const/16 v35, 0x0

    goto/16 :goto_5

    .line 269
    .restart local v35    # "bIsType3":Z
    .restart local v41    # "fontHeight":D
    .restart local v62    # "widths":[I
    :cond_1d
    const/16 v32, 0x0

    goto/16 :goto_6

    .line 273
    .restart local v32    # "bHasEncoding":Z
    .restart local v38    # "charToGlyphTable":[I
    .restart local v48    # "glyphPaths":[Landroid/graphics/Path;
    :cond_1e
    const/4 v2, 0x0

    aget v51, v64, v2

    goto/16 :goto_7

    .line 285
    .restart local v37    # "charSpacing":[I
    .restart local v39    # "charWidths":[I
    .restart local v49    # "i":I
    .restart local v51    # "lastX":I
    .restart local v52    # "maxDistBetweenChars":I
    .restart local v53    # "minSpaceWidth":I
    .restart local v54    # "numCJKChars":I
    .restart local v55    # "numberSmallDistances":I
    .restart local v56    # "numberSpaces":I
    .restart local v59    # "smallDistanceThreshold":I
    :cond_1f
    mul-int/lit8 v63, v49, 0x2

    .line 286
    .restart local v63    # "xyIndex":I
    aget-char v45, v46, v49

    .line 287
    .local v45, "glyph":C
    if-eqz v33, :cond_24

    const/16 v2, 0x100

    move/from16 v0, v45

    if-ge v0, v2, :cond_24

    .line 288
    if-eqz v35, :cond_23

    .line 289
    aget v2, v62, v45

    mul-int/2addr v2, v6

    int-to-double v8, v2

    const-wide v12, 0x408f400000000000L    # 1000.0

    mul-double v12, v12, v41

    div-double/2addr v8, v12

    double-to-int v0, v8

    move/from16 v20, v0

    .line 298
    .local v20, "charWidth":I
    :goto_12
    aput v20, v39, v49

    .line 299
    aget v2, v64, v63

    sub-int v60, v2, v51

    .line 300
    .local v60, "spacing":I
    aput v60, v37, v49

    .line 301
    aget v2, v64, v63

    add-int v51, v2, v20

    .line 303
    if-eqz v32, :cond_20

    .line 304
    aget-char v36, v61, v49

    .line 305
    .restart local v36    # "ch":C
    aget-char v2, v61, v49

    const/16 v4, 0x20

    if-ne v2, v4, :cond_26

    .line 306
    add-int/lit8 v56, v56, 0x1

    .line 313
    .end local v36    # "ch":C
    :cond_20
    :goto_13
    move/from16 v0, v60

    move/from16 v1, v52

    if-le v0, v1, :cond_21

    .line 314
    move/from16 v52, v60

    .line 315
    :cond_21
    move/from16 v0, v60

    move/from16 v1, v59

    if-ge v0, v1, :cond_22

    if-lez v49, :cond_22

    .line 316
    add-int/lit8 v55, v55, 0x1

    .line 284
    :cond_22
    add-int/lit8 v49, v49, 0x1

    goto/16 :goto_8

    .line 291
    .end local v20    # "charWidth":I
    .end local v60    # "spacing":I
    :cond_23
    aget v2, v62, v45

    mul-int/2addr v2, v6

    add-int/lit16 v2, v2, 0x3e7

    div-int/lit16 v0, v2, 0x3e8

    move/from16 v20, v0

    .line 293
    .restart local v20    # "charWidth":I
    goto :goto_12

    .end local v20    # "charWidth":I
    :cond_24
    add-int/lit8 v2, v5, -0x1

    move/from16 v0, v49

    if-ge v0, v2, :cond_25

    .line 294
    add-int/lit8 v2, v63, 0x2

    aget v2, v64, v2

    aget v4, v64, v63

    sub-int v20, v2, v4

    .line 295
    .restart local v20    # "charWidth":I
    goto :goto_12

    .line 296
    .end local v20    # "charWidth":I
    :cond_25
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v4

    aget v4, v64, v63

    sub-int v20, v2, v4

    .restart local v20    # "charWidth":I
    goto :goto_12

    .line 307
    .restart local v36    # "ch":C
    .restart local v60    # "spacing":I
    :cond_26
    const/16 v2, 0x3040

    move/from16 v0, v36

    if-lt v0, v2, :cond_27

    const v2, 0xfa6a

    move/from16 v0, v36

    if-gt v0, v2, :cond_27

    .line 308
    add-int/lit8 v54, v54, 0x1

    .line 309
    goto :goto_13

    :cond_27
    aget-char v2, v61, v49

    const/16 v4, 0x900

    if-lt v2, v4, :cond_20

    aget-char v2, v61, v49

    const/16 v4, 0x97f

    if-gt v2, v4, :cond_20

    .line 310
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    goto :goto_13

    .line 323
    .end local v20    # "charWidth":I
    .end local v36    # "ch":C
    .end local v45    # "glyph":C
    .end local v60    # "spacing":I
    .end local v63    # "xyIndex":I
    .restart local v3    # "indexes":[C
    :cond_28
    aget-char v2, v46, v49

    aget v2, v38, v2

    int-to-char v2, v2

    aput-char v2, v3, v49

    .line 321
    add-int/lit8 v49, v49, 0x1

    goto/16 :goto_9

    .line 328
    .restart local v7    # "gfxFontWidths":[F
    :cond_29
    aget v2, v7, v49

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v2, v4

    float-to-int v2, v2

    aput v2, v39, v49

    .line 327
    add-int/lit8 v49, v49, 0x1

    goto/16 :goto_a

    .line 331
    :cond_2a
    mul-int/lit8 v2, v49, 0x2

    aget v2, v64, v2

    add-int/lit8 v4, v49, -0x1

    mul-int/lit8 v4, v4, 0x2

    aget v4, v64, v4

    add-int/lit8 v8, v49, -0x1

    aget v8, v39, v8

    add-int/2addr v4, v8

    sub-int/2addr v2, v4

    aput v2, v37, v49

    .line 330
    add-int/lit8 v49, v49, 0x1

    goto/16 :goto_b

    .end local v3    # "indexes":[C
    .end local v7    # "gfxFontWidths":[F
    :cond_2b
    move/from16 v30, v5

    .line 334
    goto/16 :goto_c

    .line 341
    .restart local v30    # "avgWordSize":I
    :cond_2c
    const/16 v31, 0x0

    goto/16 :goto_d

    .line 361
    .restart local v16    # "bNewWord":Z
    .restart local v31    # "bAddSpaces":Z
    .restart local v36    # "ch":C
    .restart local v63    # "xyIndex":I
    :cond_2d
    if-eqz v49, :cond_2e

    add-int/lit8 v2, v49, -0x1

    aget v2, v39, v2

    add-int/lit8 v4, v6, 0x2

    if-le v2, v4, :cond_13

    .line 363
    :cond_2e
    const/16 v16, 0x1

    goto/16 :goto_f

    .line 368
    :cond_2f
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    if-eqz v2, :cond_30

    const/16 v2, 0x2e

    move/from16 v0, v36

    if-le v0, v2, :cond_30

    .line 370
    const/16 v16, 0x1

    .line 372
    :cond_30
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/cerience/reader/blocker/Blocker;->bLastCJKChar:Z

    goto/16 :goto_10

    .line 387
    .end local v36    # "ch":C
    .restart local v11    # "w":I
    .restart local v50    # "index":I
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 401
    .end local v11    # "w":I
    .end local v50    # "index":I
    :cond_31
    const/16 v47, 0x0

    .line 402
    .local v47, "glyphIndex":I
    if-eqz v38, :cond_33

    .line 403
    aget-char v2, v46, v49

    aget v47, v38, v2

    .line 405
    move-object/from16 v0, v44

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    monitor-enter v4

    .line 406
    :try_start_2
    move-object/from16 v0, v44

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    aget-boolean v2, v2, v47

    if-nez v2, :cond_32

    .line 407
    move-object/from16 v0, v44

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxFont;->loadGlyphPath(I)V

    .line 405
    :cond_32
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 411
    :cond_33
    if-eqz v38, :cond_34

    aget-object v2, v48, v47

    if-nez v2, :cond_34

    .line 412
    const/16 v16, 0x1

    .line 413
    goto/16 :goto_11

    .line 405
    :catchall_1
    move-exception v2

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v2

    .line 414
    :cond_34
    aget v2, v37, v49

    move/from16 v0, v53

    if-lt v2, v0, :cond_35

    .line 415
    const/16 v16, 0x1

    .line 417
    :cond_35
    aget v18, v64, v63

    add-int/lit8 v2, v63, 0x1

    aget v2, v64, v2

    sub-int v19, v2, v6

    aget v20, v39, v49

    mul-int/lit8 v2, v6, 0x4

    div-int/lit8 v21, v2, 0x3

    aget-char v22, v61, v49

    aget-char v23, v46, v49

    move-object/from16 v17, p0

    move-object/from16 v24, p1

    move/from16 v25, v16

    invoke-direct/range {v17 .. v25}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    .line 418
    const/16 v16, 0x0

    goto/16 :goto_11

    .line 422
    .end local v16    # "bNewWord":Z
    .end local v30    # "avgWordSize":I
    .end local v31    # "bAddSpaces":Z
    .end local v32    # "bHasEncoding":Z
    .end local v37    # "charSpacing":[I
    .end local v38    # "charToGlyphTable":[I
    .end local v39    # "charWidths":[I
    .end local v47    # "glyphIndex":I
    .end local v48    # "glyphPaths":[Landroid/graphics/Path;
    .end local v49    # "i":I
    .end local v51    # "lastX":I
    .end local v52    # "maxDistBetweenChars":I
    .end local v53    # "minSpaceWidth":I
    .end local v54    # "numCJKChars":I
    .end local v55    # "numberSmallDistances":I
    .end local v56    # "numberSpaces":I
    .end local v59    # "smallDistanceThreshold":I
    .end local v62    # "widths":[I
    .end local v63    # "xyIndex":I
    :cond_36
    move-object/from16 v0, p1

    iget-char v2, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    const/4 v4, 0x1

    if-ne v2, v4, :cond_37

    .line 424
    const/16 v16, 0x0

    .line 425
    .restart local v16    # "bNewWord":Z
    move/from16 v20, v6

    .line 426
    .restart local v20    # "charWidth":I
    const/16 v49, 0x0

    .restart local v49    # "i":I
    :goto_14
    move/from16 v0, v49

    if-ge v0, v5, :cond_0

    .line 427
    mul-int/lit8 v63, v49, 0x2

    .line 428
    .restart local v63    # "xyIndex":I
    aget v18, v64, v63

    add-int/lit8 v2, v63, 0x1

    aget v2, v64, v2

    sub-int v19, v2, v6

    mul-int/lit8 v2, v6, 0x4

    div-int/lit8 v21, v2, 0x3

    aget-char v22, v61, v49

    aget-char v23, v46, v49

    move-object/from16 v17, p0

    move-object/from16 v24, p1

    move/from16 v25, v16

    invoke-direct/range {v17 .. v25}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    .line 426
    add-int/lit8 v49, v49, 0x1

    goto :goto_14

    .line 433
    .end local v16    # "bNewWord":Z
    .end local v20    # "charWidth":I
    .end local v49    # "i":I
    .end local v63    # "xyIndex":I
    :cond_37
    const/4 v2, 0x1

    if-le v5, v2, :cond_39

    .line 434
    const/16 v49, 0x0

    .restart local v49    # "i":I
    :goto_15
    move/from16 v0, v49

    if-ge v0, v5, :cond_0

    .line 435
    mul-int/lit8 v63, v49, 0x2

    .line 436
    .restart local v63    # "xyIndex":I
    add-int/lit8 v2, v5, -0x1

    move/from16 v0, v49

    if-ge v0, v2, :cond_38

    .line 439
    aget v22, v64, v63

    add-int/lit8 v2, v63, 0x1

    aget v2, v64, v2

    mul-int/lit8 v4, v6, 0x2

    div-int/lit8 v4, v4, 0x3

    sub-int v23, v2, v4

    .line 440
    add-int/lit8 v2, v63, 0x2

    aget v2, v64, v2

    aget v4, v64, v63

    sub-int v24, v2, v4

    aget-char v26, v61, v49

    aget-char v27, v46, v49

    const/16 v29, 0x0

    move-object/from16 v21, p0

    move/from16 v25, v6

    move-object/from16 v28, p1

    .line 439
    invoke-direct/range {v21 .. v29}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    .line 434
    :goto_16
    add-int/lit8 v49, v49, 0x1

    goto :goto_15

    .line 443
    :cond_38
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v4

    aget v4, v64, v63

    sub-int v20, v2, v4

    .line 444
    .restart local v20    # "charWidth":I
    aget v18, v64, v63

    add-int/lit8 v2, v63, 0x1

    aget v2, v64, v2

    mul-int/lit8 v4, v6, 0x2

    div-int/lit8 v4, v4, 0x3

    sub-int v19, v2, v4

    .line 445
    aget-char v22, v61, v49

    aget-char v23, v46, v49

    const/16 v25, 0x0

    move-object/from16 v17, p0

    move/from16 v21, v6

    move-object/from16 v24, p1

    .line 444
    invoke-direct/range {v17 .. v25}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    goto :goto_16

    .line 448
    .end local v20    # "charWidth":I
    .end local v49    # "i":I
    .end local v63    # "xyIndex":I
    :cond_39
    const/4 v2, 0x1

    if-ne v5, v2, :cond_0

    .line 451
    const/4 v2, 0x0

    aget v22, v64, v2

    const/4 v2, 0x1

    aget v2, v64, v2

    mul-int/lit8 v4, v6, 0x2

    div-int/lit8 v4, v4, 0x3

    sub-int v23, v2, v4

    mul-int/lit8 v2, v6, 0x2

    div-int/lit8 v24, v2, 0x3

    const/4 v2, 0x0

    aget-char v26, v61, v2

    const/4 v2, 0x0

    aget-char v27, v46, v2

    const/16 v29, 0x0

    move-object/from16 v21, p0

    move/from16 v25, v6

    move-object/from16 v28, p1

    invoke-direct/range {v21 .. v29}, Lcom/cerience/reader/blocker/Blocker;->addChar(IIIICCLcom/cerience/reader/render/TextObj;Z)V

    goto/16 :goto_0
.end method

.method public calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;
    .locals 14
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;IIZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 3135
    .local p1, "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8}, Ljava/util/Vector;-><init>()V

    .line 3136
    .local v8, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    move/from16 v6, p2

    .line 3137
    .local v6, "pos":I
    :cond_0
    :goto_0
    move/from16 v0, p3

    if-lt v6, v0, :cond_1

    .line 3199
    return-object v8

    .line 3138
    :cond_1
    invoke-virtual {p1, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/CharObj;

    .line 3140
    .local v2, "firstCharMatch":Lcom/cerience/reader/blocker/CharObj;
    :goto_1
    if-nez v2, :cond_2

    move/from16 v0, p3

    if-lt v6, v0, :cond_4

    .line 3144
    :cond_2
    move-object v3, v2

    .line 3146
    .local v3, "lastCharMatch":Lcom/cerience/reader/blocker/CharObj;
    const/4 v1, 0x0

    .line 3147
    .local v1, "done":Z
    :cond_3
    :goto_2
    if-eqz v1, :cond_5

    .line 3186
    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    .line 3187
    if-eqz p4, :cond_d

    .line 3188
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    iget v9, v2, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    iget v10, v2, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    .line 3189
    iget v11, v3, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    iget v12, v2, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    sub-int/2addr v11, v12

    .line 3190
    iget v12, v3, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    iget v13, v2, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    sub-int/2addr v12, v13

    .line 3188
    invoke-direct {v7, v9, v10, v11, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 3196
    .local v7, "rect":Lcom/cerience/reader/render/XYRect;
    :goto_3
    invoke-virtual {v8, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 3141
    .end local v1    # "done":Z
    .end local v3    # "lastCharMatch":Lcom/cerience/reader/blocker/CharObj;
    .end local v7    # "rect":Lcom/cerience/reader/render/XYRect;
    :cond_4
    add-int/lit8 v6, v6, 0x1

    .line 3142
    invoke-virtual {p1, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "firstCharMatch":Lcom/cerience/reader/blocker/CharObj;
    check-cast v2, Lcom/cerience/reader/blocker/CharObj;

    .restart local v2    # "firstCharMatch":Lcom/cerience/reader/blocker/CharObj;
    goto :goto_1

    .line 3148
    .restart local v1    # "done":Z
    .restart local v3    # "lastCharMatch":Lcom/cerience/reader/blocker/CharObj;
    :cond_5
    add-int/lit8 v6, v6, 0x1

    .line 3149
    move/from16 v0, p3

    if-ge v6, v0, :cond_c

    .line 3150
    invoke-virtual {p1, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/blocker/CharObj;

    .line 3151
    .local v5, "nextCharObj":Lcom/cerience/reader/blocker/CharObj;
    if-eqz v5, :cond_3

    .line 3152
    if-eqz p4, :cond_8

    .line 3153
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    iget v10, v3, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    if-ge v9, v10, :cond_6

    .line 3154
    const/4 v1, 0x1

    .line 3155
    goto :goto_2

    :cond_6
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    iget v10, v3, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    if-ge v9, v10, :cond_7

    .line 3156
    const/4 v1, 0x1

    .line 3157
    goto :goto_2

    .line 3158
    :cond_7
    move-object v3, v5

    .line 3160
    goto :goto_2

    .line 3161
    :cond_8
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iget v10, v3, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    if-ge v9, v10, :cond_a

    .line 3163
    const/4 v1, 0x1

    .line 3176
    :cond_9
    :goto_4
    if-nez v1, :cond_3

    .line 3177
    move-object v3, v5

    .line 3181
    goto :goto_2

    .line 3164
    :cond_a
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iget v10, v3, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-le v9, v10, :cond_b

    .line 3166
    const/4 v1, 0x1

    .line 3167
    goto :goto_4

    :cond_b
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v10, v3, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-ge v9, v10, :cond_9

    .line 3171
    iget v9, v5, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iget v10, v5, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    add-int/2addr v9, v10

    div-int/lit8 v4, v9, 0x2

    .line 3172
    .local v4, "midPoint":I
    iget v9, v3, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-le v4, v9, :cond_9

    .line 3173
    const/4 v1, 0x1

    goto :goto_4

    .line 3182
    .end local v4    # "midPoint":I
    .end local v5    # "nextCharObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_c
    const/4 v1, 0x1

    goto :goto_2

    .line 3192
    :cond_d
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    iget v9, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v10, v2, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    .line 3193
    iget v11, v3, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v12, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v11, v12

    .line 3194
    iget v12, v3, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iget v13, v2, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    sub-int/2addr v12, v13

    .line 3192
    invoke-direct {v7, v9, v10, v11, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .restart local v7    # "rect":Lcom/cerience/reader/render/XYRect;
    goto :goto_3
.end method

.method public findReflowPoint(II)Lcom/cerience/reader/render/XYPoint;
    .locals 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v7, 0x0

    .line 3036
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v0

    .line 3037
    .local v0, "chrObjArray":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->findTextPos(II)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    .line 3038
    .local v1, "range":Lcom/cerience/reader/blocker/ObjRange;
    if-eqz v1, :cond_0

    .line 3039
    iget v4, v1, Lcom/cerience/reader/blocker/ObjRange;->start:I

    iget v5, v1, Lcom/cerience/reader/blocker/ObjRange;->end:I

    const/4 v6, 0x1

    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/cerience/reader/blocker/Blocker;->calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;

    move-result-object v3

    .line 3040
    .local v3, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v3, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/XYRect;

    .line 3041
    .local v2, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Lcom/cerience/reader/render/XYPoint;

    iget v5, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 3043
    .end local v2    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v3    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :goto_0
    return-object v4

    :cond_0
    new-instance v4, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v4, v7, v7}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    goto :goto_0
.end method

.method public findScrollOffset(Lcom/cerience/reader/blocker/ObjRange;Z)Lcom/cerience/reader/render/XYPoint;
    .locals 5
    .param p1, "range"    # Lcom/cerience/reader/blocker/ObjRange;
    .param p2, "readMode"    # Z

    .prologue
    .line 3052
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v2

    iget v3, p1, Lcom/cerience/reader/blocker/ObjRange;->start:I

    iget v4, p1, Lcom/cerience/reader/blocker/ObjRange;->end:I

    invoke-virtual {p0, v2, v3, v4, p2}, Lcom/cerience/reader/blocker/Blocker;->calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;

    move-result-object v1

    .line 3053
    .local v1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/XYRect;

    .line 3054
    .local v0, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v2, Lcom/cerience/reader/render/XYPoint;

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v2
.end method

.method public getBlockObjFromPoint(Landroid/graphics/Point;Z)Lcom/cerience/reader/blocker/BlockObj;
    .locals 4
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z

    .prologue
    .line 1253
    iget-object v2, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1269
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 1254
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 1255
    .local v0, "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    iget v2, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    .line 1256
    iget v2, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    .line 1257
    iget v2, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 1258
    :cond_2
    if-eqz p2, :cond_3

    .line 1259
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    if-le v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    if-le v2, v3, :cond_0

    .line 1260
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    if-ge v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    if-ge v2, v3, :cond_0

    goto :goto_0

    .line 1263
    :cond_3
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-le v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    if-le v2, v3, :cond_0

    .line 1264
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-ge v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-ge v2, v3, :cond_0

    goto :goto_0
.end method

.method public getBlocks()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/BlockObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1241
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    return-object v0
.end method

.method public getImageBlockObjFromPoint(Landroid/graphics/Point;Z)Lcom/cerience/reader/blocker/BlockObj;
    .locals 4
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z

    .prologue
    .line 1273
    iget-object v2, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1287
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 1274
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 1275
    .local v0, "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    iget v2, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 1276
    if-eqz p2, :cond_2

    .line 1277
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    if-le v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    if-le v2, v3, :cond_0

    .line 1278
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    if-ge v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    if-ge v2, v3, :cond_0

    goto :goto_0

    .line 1281
    :cond_2
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-le v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    if-le v2, v3, :cond_0

    .line 1282
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-ge v2, v3, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    iget v3, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-ge v2, v3, :cond_0

    goto :goto_0
.end method

.method public getLinkRects(IZ)Ljava/util/Vector;
    .locals 1
    .param p1, "pageNum"    # I
    .param p2, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1772
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->makeLinkRects(IZ)Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZ)Lcom/cerience/reader/blocker/ObjRange;
    .locals 41
    .param p1, "pt1"    # Landroid/graphics/Point;
    .param p2, "pt2"    # Landroid/graphics/Point;
    .param p3, "allInsiders"    # Z
    .param p4, "readMode"    # Z
    .param p5, "singleLine"    # Z
    .param p6, "singleWord"    # Z

    .prologue
    .line 1302
    const/16 v22, 0x0

    .line 1303
    .local v22, "index":I
    const/4 v5, 0x0

    .line 1304
    .local v5, "char1":Lcom/cerience/reader/blocker/CharObj;
    const/4 v6, 0x0

    .line 1305
    .local v6, "char2":Lcom/cerience/reader/blocker/CharObj;
    const-wide v10, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 1306
    .local v10, "dist1":D
    const-wide v12, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 1307
    .local v12, "dist2":D
    const/4 v14, 0x0

    .line 1308
    .local v14, "dx1":I
    const/4 v15, 0x0

    .line 1309
    .local v15, "dx2":I
    const/16 v16, 0x0

    .line 1310
    .local v16, "dy1":I
    const/16 v17, 0x0

    .line 1311
    .local v17, "dy2":I
    const/16 v29, 0x0

    .line 1312
    .local v29, "wMode1":I
    const/16 v30, 0x0

    .line 1313
    .local v30, "wMode2":I
    const/16 v25, -0x1

    .line 1314
    .local v25, "start":I
    const/16 v20, -0x1

    .line 1315
    .local v20, "end":I
    const/16 v27, 0x0

    .line 1316
    .local v27, "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    const/16 v28, 0x0

    .line 1317
    .local v28, "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    const/4 v3, 0x0

    .line 1318
    .local v3, "backwardSelection":Z
    if-eqz p5, :cond_5

    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v24, v0

    .line 1320
    .local v24, "pt2y":I
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v38, v0

    invoke-virtual/range {v38 .. v38}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v18

    .local v18, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v38

    if-nez v38, :cond_6

    .line 1386
    if-eqz v5, :cond_23

    if-eqz v6, :cond_23

    .line 1387
    if-eqz p6, :cond_13

    .line 1389
    :goto_1
    iget-object v0, v5, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v38, v0

    if-eqz v38, :cond_1

    iget-object v0, v5, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v38, v0

    move-object/from16 v0, v38

    iget-char v0, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v38, v0

    invoke-static/range {v38 .. v38}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v38

    if-nez v38, :cond_11

    .line 1391
    :cond_1
    :goto_2
    iget-object v0, v6, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v38, v0

    if-eqz v38, :cond_2

    iget-object v0, v6, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v38, v0

    move-object/from16 v0, v38

    iget-char v0, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v38, v0

    invoke-static/range {v38 .. v38}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v38

    if-nez v38, :cond_12

    .line 1393
    :cond_2
    iget v0, v5, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v25, v0

    .line 1394
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    .line 1425
    :cond_3
    :goto_3
    if-eqz p5, :cond_4

    if-eqz v27, :cond_4

    if-eqz v28, :cond_4

    move-object/from16 v0, v27

    move-object/from16 v1, v28

    if-eq v0, v1, :cond_4

    .line 1427
    if-nez v3, :cond_22

    .line 1428
    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v31, v0

    .line 1429
    .local v31, "wordObj":Lcom/cerience/reader/blocker/WordObj;
    move-object/from16 v0, v31

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1430
    .local v7, "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    .line 1438
    .end local v7    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v31    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :cond_4
    :goto_4
    const/16 v38, -0x1

    move/from16 v0, v25

    move/from16 v1, v38

    if-eq v0, v1, :cond_23

    const/16 v38, -0x1

    move/from16 v0, v20

    move/from16 v1, v38

    if-eq v0, v1, :cond_23

    move/from16 v0, v25

    move/from16 v1, v20

    if-gt v0, v1, :cond_23

    .line 1439
    new-instance v38, Lcom/cerience/reader/blocker/ObjRange;

    move-object/from16 v0, v38

    move/from16 v1, v25

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    .line 1441
    :goto_5
    return-object v38

    .line 1318
    .end local v18    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    .end local v24    # "pt2y":I
    :cond_5
    move-object/from16 v0, p2

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v24, v0

    goto/16 :goto_0

    .line 1321
    .restart local v18    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    .restart local v24    # "pt2y":I
    :cond_6
    invoke-interface/range {v18 .. v18}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/BlockObj;

    .line 1322
    .local v4, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v0, v4, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    move-object/from16 v38, v0

    invoke-virtual/range {v38 .. v38}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v19

    .local v19, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_7
    invoke-interface/range {v19 .. v19}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v38

    if-eqz v38, :cond_0

    .line 1323
    invoke-interface/range {v19 .. v19}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v23

    .line 1324
    .local v23, "obj":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v0, v0, Lcom/cerience/reader/blocker/TextLineObj;

    move/from16 v38, v0

    if-eqz v38, :cond_7

    move-object/from16 v26, v23

    .line 1325
    check-cast v26, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1326
    .local v26, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v31, v0

    .line 1327
    .restart local v31    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :goto_6
    if-eqz v31, :cond_7

    .line 1328
    move-object/from16 v0, v31

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1329
    .restart local v7    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_7
    if-nez v7, :cond_8

    .line 1379
    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v31, v0

    .line 1380
    add-int/lit8 v22, v22, 0x1

    goto :goto_6

    .line 1330
    :cond_8
    move/from16 v0, v22

    iput v0, v7, Lcom/cerience/reader/blocker/CharObj;->index:I

    .line 1333
    if-eqz p4, :cond_b

    .line 1334
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->flags:I

    move/from16 v38, v0

    and-int/lit8 v38, v38, 0x40

    if-eqz v38, :cond_a

    const/16 v21, 0x1

    .line 1335
    .local v21, "hyphen":Z
    :goto_8
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    move/from16 v32, v0

    .line 1336
    .local v32, "xBegin":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    move/from16 v35, v0

    .line 1337
    .local v35, "yBegin":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    move/from16 v34, v0

    .line 1338
    .local v34, "xEnd":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    move/from16 v37, v0

    .line 1346
    .local v37, "yEnd":I
    :goto_9
    if-nez v21, :cond_9

    .line 1347
    add-int v38, v32, v34

    div-int/lit8 v33, v38, 0x2

    .line 1348
    .local v33, "xCenter":I
    add-int v38, v35, v37

    div-int/lit8 v36, v38, 0x2

    .line 1349
    .local v36, "yCenter":I
    if-eqz p3, :cond_d

    .line 1350
    if-nez v5, :cond_c

    .line 1351
    move-object v5, v7

    .line 1376
    .end local v33    # "xCenter":I
    .end local v36    # "yCenter":I
    :cond_9
    :goto_a
    iget-object v7, v7, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1377
    add-int/lit8 v22, v22, 0x1

    goto :goto_7

    .line 1334
    .end local v21    # "hyphen":Z
    .end local v32    # "xBegin":I
    .end local v34    # "xEnd":I
    .end local v35    # "yBegin":I
    .end local v37    # "yEnd":I
    :cond_a
    const/16 v21, 0x0

    goto :goto_8

    .line 1340
    :cond_b
    const/16 v21, 0x0

    .line 1341
    .restart local v21    # "hyphen":Z
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v32, v0

    .line 1342
    .restart local v32    # "xBegin":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    move/from16 v35, v0

    .line 1343
    .restart local v35    # "yBegin":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v34, v0

    .line 1344
    .restart local v34    # "xEnd":I
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move/from16 v37, v0

    .restart local v37    # "yEnd":I
    goto :goto_9

    .line 1353
    .restart local v33    # "xCenter":I
    .restart local v36    # "yCenter":I
    :cond_c
    move-object v6, v7

    .line 1355
    goto :goto_a

    .line 1356
    :cond_d
    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v38, v0

    sub-int v38, v33, v38

    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v39, v0

    sub-int v39, v33, v39

    mul-int v38, v38, v39

    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v39, v0

    sub-int v39, v36, v39

    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v40, v0

    sub-int v40, v36, v40

    mul-int v39, v39, v40

    add-int v38, v38, v39

    move/from16 v0, v38

    int-to-double v0, v0

    move-wide/from16 v38, v0

    invoke-static/range {v38 .. v39}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    .line 1357
    .local v8, "dist":D
    cmpg-double v38, v8, v10

    if-gez v38, :cond_e

    .line 1358
    move-object v5, v7

    .line 1359
    move-wide v10, v8

    .line 1360
    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v38, v0

    sub-int v14, v38, v33

    .line 1361
    move-object/from16 v0, p1

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v38, v0

    sub-int v16, v38, v36

    .line 1362
    if-eqz p4, :cond_f

    const/16 v29, 0x0

    .line 1363
    :goto_b
    move-object/from16 v27, v26

    .line 1365
    :cond_e
    move-object/from16 v0, p2

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v38, v0

    sub-int v38, v33, v38

    move-object/from16 v0, p2

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v39, v0

    sub-int v39, v33, v39

    mul-int v38, v38, v39

    sub-int v39, v36, v24

    sub-int v40, v36, v24

    mul-int v39, v39, v40

    add-int v38, v38, v39

    move/from16 v0, v38

    int-to-double v0, v0

    move-wide/from16 v38, v0

    invoke-static/range {v38 .. v39}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    .line 1366
    cmpg-double v38, v8, v12

    if-gez v38, :cond_9

    .line 1367
    move-object v6, v7

    .line 1368
    move-wide v12, v8

    .line 1369
    move-object/from16 v0, p2

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v38, v0

    sub-int v15, v38, v33

    .line 1370
    sub-int v17, v24, v36

    .line 1371
    if-eqz p4, :cond_10

    const/16 v30, 0x0

    .line 1372
    :goto_c
    move-object/from16 v28, v26

    goto/16 :goto_a

    .line 1362
    :cond_f
    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    move/from16 v29, v0

    goto :goto_b

    .line 1371
    :cond_10
    iget v0, v4, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    move/from16 v30, v0

    goto :goto_c

    .line 1390
    .end local v4    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v7    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v8    # "dist":D
    .end local v19    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v21    # "hyphen":Z
    .end local v23    # "obj":Ljava/lang/Object;
    .end local v26    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v31    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    .end local v32    # "xBegin":I
    .end local v33    # "xCenter":I
    .end local v34    # "xEnd":I
    .end local v35    # "yBegin":I
    .end local v36    # "yCenter":I
    .end local v37    # "yEnd":I
    :cond_11
    iget-object v5, v5, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    goto/16 :goto_1

    .line 1392
    :cond_12
    iget-object v6, v6, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto/16 :goto_2

    .line 1395
    :cond_13
    if-ne v5, v6, :cond_16

    .line 1398
    if-gez v14, :cond_14

    if-gtz v15, :cond_15

    :cond_14
    if-lez v14, :cond_3

    if-gez v15, :cond_3

    .line 1399
    :cond_15
    iget v0, v5, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v25, v0

    .line 1400
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    .line 1402
    goto/16 :goto_3

    :cond_16
    iget v0, v5, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v38, v0

    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v39, v0

    move/from16 v0, v38

    move/from16 v1, v39

    if-ge v0, v1, :cond_1c

    .line 1404
    iget v0, v5, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v25, v0

    .line 1405
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    .line 1408
    if-nez v29, :cond_17

    if-gtz v14, :cond_18

    :cond_17
    const/16 v38, 0x1

    move/from16 v0, v29

    move/from16 v1, v38

    if-ne v0, v1, :cond_19

    if-lez v16, :cond_19

    :cond_18
    move/from16 v0, v25

    move/from16 v1, v20

    if-ge v0, v1, :cond_19

    .line 1409
    add-int/lit8 v25, v25, 0x1

    .line 1410
    :cond_19
    if-nez v30, :cond_1a

    if-ltz v15, :cond_1b

    :cond_1a
    const/16 v38, 0x1

    move/from16 v0, v30

    move/from16 v1, v38

    if-ne v0, v1, :cond_3

    if-gez v17, :cond_3

    :cond_1b
    move/from16 v0, v20

    move/from16 v1, v25

    if-le v0, v1, :cond_3

    .line 1411
    add-int/lit8 v20, v20, -0x1

    .line 1412
    goto/16 :goto_3

    .line 1414
    :cond_1c
    const/4 v3, 0x1

    .line 1415
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v25, v0

    .line 1416
    iget v0, v5, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v20, v0

    .line 1419
    if-nez v30, :cond_1d

    if-gtz v15, :cond_1e

    :cond_1d
    const/16 v38, 0x1

    move/from16 v0, v30

    move/from16 v1, v38

    if-ne v0, v1, :cond_1f

    if-lez v17, :cond_1f

    :cond_1e
    move/from16 v0, v25

    move/from16 v1, v20

    if-ge v0, v1, :cond_1f

    .line 1420
    add-int/lit8 v25, v25, 0x1

    .line 1421
    :cond_1f
    if-nez v29, :cond_20

    if-ltz v14, :cond_21

    :cond_20
    const/16 v38, 0x1

    move/from16 v0, v29

    move/from16 v1, v38

    if-ne v0, v1, :cond_3

    if-gez v16, :cond_3

    :cond_21
    move/from16 v0, v20

    move/from16 v1, v25

    if-le v0, v1, :cond_3

    .line 1422
    add-int/lit8 v20, v20, -0x1

    goto/16 :goto_3

    .line 1432
    :cond_22
    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v31, v0

    .line 1433
    .restart local v31    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    move-object/from16 v0, v31

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1434
    .restart local v7    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->index:I

    move/from16 v25, v0

    goto/16 :goto_4

    .line 1441
    .end local v7    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v31    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :cond_23
    const/16 v38, 0x0

    goto/16 :goto_5
.end method

.method public getPageLinks(ILcom/cerience/reader/render/PDFObserver;)V
    .locals 0
    .param p1, "pageNum"    # I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1768
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->makePageLinks(ILcom/cerience/reader/render/PDFObserver;)V

    .line 1769
    return-void
.end method

.method public getPageRectFromImageRects(Ljava/util/Vector;Z)Lcom/cerience/reader/blocker/PageRect;
    .locals 14
    .param p2, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;Z)",
            "Lcom/cerience/reader/blocker/PageRect;"
        }
    .end annotation

    .prologue
    .line 1559
    .local p1, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/4 v1, 0x0

    .line 1560
    .local v1, "bestArea":I
    const/4 v2, 0x0

    .line 1561
    .local v2, "bestBlockObj":Lcom/cerience/reader/blocker/BlockObj;
    invoke-virtual {p1}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/render/XYRect;

    .line 1562
    .local v7, "xyRect":Lcom/cerience/reader/render/XYRect;
    iget-object v8, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v8}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    .local v4, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-nez v8, :cond_1

    .line 1578
    if-eqz v2, :cond_3

    .line 1579
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 1580
    .local v5, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    if-eqz p2, :cond_2

    .line 1581
    new-instance v8, Lcom/cerience/reader/render/XYRect;

    iget v9, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    iget v10, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    .line 1582
    iget v11, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    iget v12, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    sub-int/2addr v11, v12

    .line 1583
    iget v12, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    sub-int/2addr v12, v13

    invoke-direct {v8, v9, v10, v11, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1581
    invoke-virtual {v5, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1589
    :goto_1
    new-instance v8, Lcom/cerience/reader/blocker/PageRect;

    const/4 v9, 0x1

    invoke-direct {v8, v5, v9}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;I)V

    .line 1591
    .end local v5    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :goto_2
    return-object v8

    .line 1563
    :cond_1
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/blocker/BlockObj;

    .line 1564
    .local v3, "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    iget v8, v3, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_0

    .line 1568
    new-instance v6, Lcom/cerience/reader/render/XYRect;

    iget v8, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v9, v3, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 1569
    iget v10, v3, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v11, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v10, v11

    iget v11, v3, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v12, v3, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int/2addr v11, v12

    .line 1568
    invoke-direct {v6, v8, v9, v10, v11}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1570
    .local v6, "temp":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v6, v7}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    .line 1571
    iget v8, v6, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, v6, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int v0, v8, v9

    .line 1572
    .local v0, "area":I
    if-le v0, v1, :cond_0

    .line 1573
    move v1, v0

    .line 1574
    move-object v2, v3

    goto :goto_0

    .line 1585
    .end local v0    # "area":I
    .end local v3    # "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    .end local v6    # "temp":Lcom/cerience/reader/render/XYRect;
    .restart local v5    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_2
    new-instance v8, Lcom/cerience/reader/render/XYRect;

    iget v9, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v10, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 1586
    iget v11, v2, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v12, v2, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v11, v12

    .line 1587
    iget v12, v2, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v13, v2, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int/2addr v12, v13

    invoke-direct {v8, v9, v10, v11, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1585
    invoke-virtual {v5, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1591
    .end local v5    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_3
    new-instance v8, Lcom/cerience/reader/blocker/PageRect;

    invoke-direct {v8}, Lcom/cerience/reader/blocker/PageRect;-><init>()V

    goto :goto_2
.end method

.method public getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZ)Lcom/cerience/reader/blocker/PageRect;
    .locals 33
    .param p1, "range"    # Lcom/cerience/reader/blocker/ObjRange;
    .param p2, "includeText"    # Z
    .param p3, "readMode"    # Z

    .prologue
    .line 1453
    const/16 v27, 0x0

    .line 1454
    .local v27, "wordBreak":Z
    const/16 v16, 0x0

    .line 1455
    .local v16, "index":I
    const/4 v9, 0x0

    .line 1456
    .local v9, "baseline":I
    const/16 v19, 0x25

    .line 1457
    .local v19, "maxBaselineError":I
    const/high16 v17, -0x80000000

    .line 1458
    .local v17, "lastCharXBegin":I
    const/high16 v18, -0x80000000

    .line 1459
    .local v18, "lastCharYBegin":I
    new-instance v12, Ljava/lang/StringBuffer;

    const/16 v3, 0x64

    invoke-direct {v12, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1460
    .local v12, "chars":Ljava/lang/StringBuffer;
    const/16 v25, 0x0

    .line 1461
    .local v25, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 1462
    .local v4, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 1463
    .local v5, "baselines":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    .line 1465
    .local v6, "wModes":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v13

    .local v13, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    move/from16 v0, v16

    if-le v0, v3, :cond_2

    .line 1550
    :cond_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    if-lez v3, :cond_11

    .line 1551
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V

    .line 1552
    :goto_0
    return-object v3

    .line 1466
    :cond_2
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/blocker/BlockObj;

    .line 1467
    .local v10, "block":Lcom/cerience/reader/blocker/BlockObj;
    const/16 v25, 0x0

    .line 1468
    const/16 v27, 0x0

    .line 1469
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    move/from16 v0, v16

    if-lt v0, v3, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 1470
    const/16 v3, 0xa

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1471
    :cond_3
    iget-object v3, v10, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_4
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    move/from16 v0, v16

    if-gt v0, v3, :cond_0

    .line 1472
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v23

    .line 1473
    .local v23, "obj":Ljava/lang/Object;
    move-object/from16 v0, v23

    instance-of v3, v0, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v3, :cond_4

    move-object/from16 v26, v23

    .line 1474
    check-cast v26, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1475
    .local v26, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v28, v0

    .line 1476
    .local v28, "wordObj":Lcom/cerience/reader/blocker/WordObj;
    if-nez p3, :cond_5

    .line 1477
    const/16 v25, 0x0

    .line 1478
    move-object/from16 v0, v26

    iget v9, v0, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    .line 1480
    :cond_5
    :goto_1
    if-eqz v28, :cond_4

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    move/from16 v0, v16

    if-gt v0, v3, :cond_4

    .line 1481
    move-object/from16 v0, v28

    iget-object v11, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1482
    .local v11, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-eqz v11, :cond_6

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    move/from16 v0, v16

    if-le v0, v3, :cond_7

    .line 1544
    :cond_6
    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v28, v0

    .line 1545
    add-int/lit8 v16, v16, 0x1

    goto :goto_1

    .line 1484
    :cond_7
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    move/from16 v0, v16

    if-lt v0, v3, :cond_c

    .line 1487
    if-eqz p3, :cond_e

    .line 1488
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->flags:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_d

    const/4 v15, 0x1

    .line 1489
    .local v15, "hyphen":Z
    :goto_3
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    iget v7, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    sub-int/2addr v3, v7

    div-int/lit8 v24, v3, 0x8

    .line 1490
    .local v24, "pad":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    move/from16 v29, v0

    .line 1491
    .local v29, "xBegin":I
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    sub-int v31, v3, v24

    .line 1492
    .local v31, "yBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    move/from16 v30, v0

    .line 1493
    .local v30, "xEnd":I
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    add-int v32, v3, v24

    .line 1501
    .end local v24    # "pad":I
    .local v32, "yEnd":I
    :goto_4
    if-nez v15, :cond_c

    .line 1502
    const/16 v22, 0x0

    .line 1503
    .local v22, "newBaseline":Z
    if-nez p3, :cond_8

    .line 1505
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    sub-int v3, v9, v3

    move/from16 v0, v19

    if-le v3, v0, :cond_8

    .line 1506
    iget v9, v11, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    .line 1507
    const/16 v22, 0x1

    .line 1513
    :cond_8
    if-eqz v25, :cond_9

    if-nez v22, :cond_9

    .line 1514
    if-eqz p3, :cond_f

    move/from16 v0, v29

    move/from16 v1, v17

    if-lt v0, v1, :cond_9

    move/from16 v0, v31

    move/from16 v1, v18

    if-ge v0, v1, :cond_f

    .line 1515
    :cond_9
    new-instance v25, Lcom/cerience/reader/render/XYRect;

    .end local v25    # "rect":Lcom/cerience/reader/render/XYRect;
    sub-int v3, v30, v29

    sub-int v7, v32, v31

    move-object/from16 v0, v25

    move/from16 v1, v29

    move/from16 v2, v31

    invoke-direct {v0, v1, v2, v3, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1516
    .restart local v25    # "rect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v25

    invoke-virtual {v4, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1517
    if-eqz p3, :cond_a

    .line 1520
    sub-int v3, v32, v31

    mul-int/lit8 v3, v3, 0x3

    div-int/lit8 v3, v3, 0x4

    add-int v9, v31, v3

    .line 1522
    :cond_a
    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v9}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v5, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1523
    new-instance v3, Ljava/lang/Integer;

    iget v7, v10, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    invoke-direct {v3, v7}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1531
    :goto_5
    move/from16 v17, v29

    .line 1532
    move/from16 v18, v31

    .line 1533
    if-eqz p2, :cond_c

    .line 1534
    if-eqz v27, :cond_b

    .line 1535
    const/16 v3, 0x20

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1536
    :cond_b
    iget-char v3, v11, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1537
    move-object/from16 v0, v28

    iget-object v3, v0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    if-ne v11, v3, :cond_10

    const/16 v27, 0x1

    .line 1541
    .end local v15    # "hyphen":Z
    .end local v22    # "newBaseline":Z
    .end local v29    # "xBegin":I
    .end local v30    # "xEnd":I
    .end local v31    # "yBegin":I
    .end local v32    # "yEnd":I
    :cond_c
    :goto_6
    iget-object v11, v11, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1542
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_2

    .line 1488
    :cond_d
    const/4 v15, 0x0

    goto/16 :goto_3

    .line 1495
    :cond_e
    const/4 v15, 0x0

    .line 1496
    .restart local v15    # "hyphen":Z
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v29, v0

    .line 1497
    .restart local v29    # "xBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    move/from16 v31, v0

    .line 1498
    .restart local v31    # "yBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v30, v0

    .line 1499
    .restart local v30    # "xEnd":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move/from16 v32, v0

    .restart local v32    # "yEnd":I
    goto/16 :goto_4

    .line 1525
    .restart local v22    # "newBaseline":Z
    :cond_f
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v0, v31

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 1526
    .local v21, "minY":I
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v25

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v7

    move/from16 v0, v32

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 1527
    .local v20, "maxY":I
    move/from16 v0, v21

    move-object/from16 v1, v25

    iput v0, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1528
    sub-int v3, v20, v21

    move-object/from16 v0, v25

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1529
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, v30, v3

    move-object/from16 v0, v25

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_5

    .line 1537
    .end local v20    # "maxY":I
    .end local v21    # "minY":I
    :cond_10
    const/16 v27, 0x0

    goto :goto_6

    .line 1552
    .end local v10    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v11    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v14    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v15    # "hyphen":Z
    .end local v22    # "newBaseline":Z
    .end local v23    # "obj":Ljava/lang/Object;
    .end local v26    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v28    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    .end local v29    # "xBegin":I
    .end local v30    # "xEnd":I
    .end local v31    # "yBegin":I
    .end local v32    # "yEnd":I
    :cond_11
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    invoke-direct {v3}, Lcom/cerience/reader/blocker/PageRect;-><init>()V

    goto/16 :goto_0
.end method

.method public getPageRectFromTextRects(Ljava/util/Vector;ZZ)Lcom/cerience/reader/blocker/PageRect;
    .locals 39
    .param p2, "includeText"    # Z
    .param p3, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;ZZ)",
            "Lcom/cerience/reader/blocker/PageRect;"
        }
    .end annotation

    .prologue
    .line 1595
    .local p1, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/4 v13, 0x0

    .line 1596
    .local v13, "done":Z
    const/4 v9, 0x0

    .line 1597
    .local v9, "baseline":I
    const/16 v21, 0x25

    .line 1598
    .local v21, "maxBaselineError":I
    const/high16 v19, -0x80000000

    .line 1599
    .local v19, "lastCharXBegin":I
    const/high16 v20, -0x80000000

    .line 1600
    .local v20, "lastCharYBegin":I
    invoke-virtual/range {p1 .. p1}, Ljava/util/Vector;->size()I

    move-result v35

    .line 1601
    .local v35, "xyRectsSize":I
    new-instance v12, Ljava/lang/StringBuffer;

    const/16 v3, 0x64

    invoke-direct {v12, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1602
    .local v12, "chars":Ljava/lang/StringBuffer;
    const/16 v27, 0x0

    .line 1603
    .local v27, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 1604
    .local v4, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 1605
    .local v5, "baselines":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    .line 1606
    .local v6, "wModes":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    const/16 v29, 0x0

    .line 1609
    .local v29, "wordBreak":Z
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v13, :cond_2

    .line 1706
    :cond_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    if-lez v3, :cond_14

    .line 1707
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V

    .line 1708
    :goto_0
    return-object v3

    .line 1610
    :cond_2
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/blocker/BlockObj;

    .line 1611
    .local v10, "block":Lcom/cerience/reader/blocker/BlockObj;
    const/16 v27, 0x0

    .line 1612
    if-eqz p2, :cond_3

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 1613
    const/16 v3, 0xa

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1614
    :cond_3
    iget-object v3, v10, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v15

    .local v15, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_4
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    if-nez v13, :cond_0

    .line 1615
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v25

    .line 1616
    .local v25, "obj":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v3, v0, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v3, :cond_4

    move-object/from16 v28, v25

    .line 1617
    check-cast v28, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1618
    .local v28, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v30, v0

    .line 1619
    .local v30, "wordObj":Lcom/cerience/reader/blocker/WordObj;
    if-nez p3, :cond_5

    .line 1620
    const/16 v27, 0x0

    .line 1621
    move-object/from16 v0, v28

    iget v9, v0, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    .line 1623
    :cond_5
    :goto_1
    if-eqz v30, :cond_4

    if-nez v13, :cond_4

    .line 1624
    move-object/from16 v0, v30

    iget-object v11, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1625
    .local v11, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-eqz v11, :cond_6

    if-eqz v13, :cond_7

    .line 1701
    :cond_6
    move-object/from16 v0, v30

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v30, v0

    goto :goto_1

    .line 1629
    :cond_7
    const/16 v18, 0x0

    .line 1630
    .local v18, "inside":Z
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v7, v11, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    add-int/2addr v3, v7

    div-int/lit8 v32, v3, 0x2

    .line 1631
    .local v32, "xCenter":I
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iget v7, v11, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    add-int/2addr v3, v7

    div-int/lit8 v37, v3, 0x2

    .line 1632
    .local v37, "yCenter":I
    const/16 v17, 0x0

    .local v17, "i":I
    :goto_3
    move/from16 v0, v17

    move/from16 v1, v35

    if-lt v0, v1, :cond_d

    .line 1639
    :goto_4
    if-eqz v18, :cond_13

    .line 1642
    if-eqz p3, :cond_10

    .line 1643
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->flags:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_f

    const/16 v16, 0x1

    .line 1644
    .local v16, "hyphen":Z
    :goto_5
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    iget v7, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    sub-int/2addr v3, v7

    div-int/lit8 v26, v3, 0x8

    .line 1645
    .local v26, "pad":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    move/from16 v31, v0

    .line 1646
    .local v31, "xBegin":I
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    sub-int v36, v3, v26

    .line 1647
    .local v36, "yBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    move/from16 v33, v0

    .line 1648
    .local v33, "xEnd":I
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    add-int v38, v3, v26

    .line 1656
    .end local v26    # "pad":I
    .local v38, "yEnd":I
    :goto_6
    if-nez v16, :cond_c

    .line 1657
    const/16 v24, 0x0

    .line 1658
    .local v24, "newBaseline":Z
    if-nez p3, :cond_8

    .line 1660
    iget v3, v11, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    sub-int v3, v9, v3

    move/from16 v0, v21

    if-le v3, v0, :cond_8

    .line 1661
    iget v9, v11, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    .line 1662
    const/16 v24, 0x1

    .line 1668
    :cond_8
    if-eqz v27, :cond_9

    if-nez v24, :cond_9

    .line 1669
    if-eqz p3, :cond_11

    move/from16 v0, v31

    move/from16 v1, v19

    if-lt v0, v1, :cond_9

    move/from16 v0, v36

    move/from16 v1, v20

    if-ge v0, v1, :cond_11

    .line 1670
    :cond_9
    new-instance v27, Lcom/cerience/reader/render/XYRect;

    .end local v27    # "rect":Lcom/cerience/reader/render/XYRect;
    sub-int v3, v33, v31

    sub-int v7, v38, v36

    move-object/from16 v0, v27

    move/from16 v1, v31

    move/from16 v2, v36

    invoke-direct {v0, v1, v2, v3, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1671
    .restart local v27    # "rect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v27

    invoke-virtual {v4, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1672
    if-eqz p3, :cond_a

    .line 1675
    sub-int v3, v38, v36

    mul-int/lit8 v3, v3, 0x3

    div-int/lit8 v3, v3, 0x4

    add-int v9, v36, v3

    .line 1677
    :cond_a
    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v9}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v5, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1678
    new-instance v3, Ljava/lang/Integer;

    iget v7, v10, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    invoke-direct {v3, v7}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1686
    :goto_7
    move/from16 v19, v31

    .line 1687
    move/from16 v20, v36

    .line 1688
    if-eqz p2, :cond_c

    .line 1689
    if-eqz v29, :cond_b

    .line 1690
    const/16 v3, 0x20

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1691
    :cond_b
    iget-char v3, v11, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    invoke-virtual {v12, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1692
    move-object/from16 v0, v30

    iget-object v3, v0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    if-ne v11, v3, :cond_12

    const/16 v29, 0x1

    .line 1699
    .end local v16    # "hyphen":Z
    .end local v24    # "newBaseline":Z
    .end local v31    # "xBegin":I
    .end local v33    # "xEnd":I
    .end local v36    # "yBegin":I
    .end local v38    # "yEnd":I
    :cond_c
    :goto_8
    iget-object v11, v11, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto/16 :goto_2

    .line 1633
    :cond_d
    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v34

    check-cast v34, Lcom/cerience/reader/render/XYRect;

    .line 1634
    .local v34, "xyRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v34

    move/from16 v1, v32

    move/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 1635
    const/16 v18, 0x1

    .line 1636
    goto/16 :goto_4

    .line 1632
    :cond_e
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_3

    .line 1643
    .end local v34    # "xyRect":Lcom/cerience/reader/render/XYRect;
    :cond_f
    const/16 v16, 0x0

    goto/16 :goto_5

    .line 1650
    :cond_10
    const/16 v16, 0x0

    .line 1651
    .restart local v16    # "hyphen":Z
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v31, v0

    .line 1652
    .restart local v31    # "xBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    move/from16 v36, v0

    .line 1653
    .restart local v36    # "yBegin":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v33, v0

    .line 1654
    .restart local v33    # "xEnd":I
    iget v0, v11, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move/from16 v38, v0

    .restart local v38    # "yEnd":I
    goto/16 :goto_6

    .line 1680
    .restart local v24    # "newBaseline":Z
    :cond_11
    move-object/from16 v0, v27

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v0, v36

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v23

    .line 1681
    .local v23, "minY":I
    move-object/from16 v0, v27

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v27

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v7

    move/from16 v0, v38

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v22

    .line 1682
    .local v22, "maxY":I
    move/from16 v0, v23

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1683
    sub-int v3, v22, v23

    move-object/from16 v0, v27

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1684
    move-object/from16 v0, v27

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, v33, v3

    move-object/from16 v0, v27

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    goto/16 :goto_7

    .line 1692
    .end local v22    # "maxY":I
    .end local v23    # "minY":I
    :cond_12
    const/16 v29, 0x0

    goto :goto_8

    .line 1695
    .end local v16    # "hyphen":Z
    .end local v24    # "newBaseline":Z
    .end local v31    # "xBegin":I
    .end local v33    # "xEnd":I
    .end local v36    # "yBegin":I
    .end local v38    # "yEnd":I
    :cond_13
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    if-lez v3, :cond_c

    .line 1697
    const/4 v13, 0x1

    goto :goto_8

    .line 1708
    .end local v10    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v11    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v15    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v17    # "i":I
    .end local v18    # "inside":Z
    .end local v25    # "obj":Ljava/lang/Object;
    .end local v28    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v30    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    .end local v32    # "xCenter":I
    .end local v37    # "yCenter":I
    :cond_14
    new-instance v3, Lcom/cerience/reader/blocker/PageRect;

    invoke-direct {v3}, Lcom/cerience/reader/blocker/PageRect;-><init>()V

    goto/16 :goto_0
.end method

.method public getRectFromTextAnnotRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 24
    .param p1, "xyRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1712
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v20

    if-nez v20, :cond_0

    .line 1713
    const/16 v20, 0x0

    .line 1764
    :goto_0
    return-object v20

    .line 1716
    :cond_0
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v16, v0

    .line 1717
    .local v16, "xLeft":I
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v20, v0

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v21, v0

    add-int v18, v20, v21

    .line 1720
    .local v18, "yBottom":I
    const v10, 0x7fffffff

    .line 1721
    .local v10, "minDist":I
    const/4 v11, 0x0

    .line 1722
    .local v11, "minTextLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v7

    .local v7, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_1
    :goto_1
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v20

    if-nez v20, :cond_2

    .line 1746
    const/4 v9, 0x0

    .line 1747
    .local v9, "minCharObj":Lcom/cerience/reader/blocker/CharObj;
    const v10, 0x7fffffff

    .line 1748
    iget-object v14, v11, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 1749
    .local v14, "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :goto_2
    if-nez v14, :cond_7

    .line 1763
    iget v0, v9, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    move/from16 v20, v0

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v21, v0

    sub-int v17, v20, v21

    .line 1764
    .local v17, "yBegin":I
    new-instance v20, Lcom/cerience/reader/render/XYRect;

    iget v0, v9, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    move/from16 v21, v0

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v23, v0

    move-object/from16 v0, v20

    move/from16 v1, v21

    move/from16 v2, v17

    move/from16 v3, v22

    move/from16 v4, v23

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_0

    .line 1723
    .end local v9    # "minCharObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v14    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    .end local v17    # "yBegin":I
    :cond_2
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/blocker/BlockObj;

    .line 1724
    .local v5, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v0, v5, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v8

    .local v8, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_3
    invoke-interface {v8}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v20

    if-eqz v20, :cond_1

    .line 1725
    invoke-interface {v8}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v12

    .line 1726
    .local v12, "obj":Ljava/lang/Object;
    instance-of v0, v12, Lcom/cerience/reader/blocker/TextLineObj;

    move/from16 v20, v0

    if-eqz v20, :cond_3

    move-object v13, v12

    .line 1727
    check-cast v13, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1730
    .local v13, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v20, v0

    move/from16 v0, v20

    move/from16 v1, v16

    if-gt v0, v1, :cond_5

    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v20, v0

    move/from16 v0, v16

    move/from16 v1, v20

    if-gt v0, v1, :cond_5

    .line 1731
    const/4 v15, 0x0

    .line 1733
    .local v15, "xDist":I
    :goto_3
    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v20, v0

    move/from16 v0, v20

    move/from16 v1, v18

    if-gt v0, v1, :cond_6

    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v20, v0

    move/from16 v0, v18

    move/from16 v1, v20

    if-gt v0, v1, :cond_6

    .line 1734
    const/16 v19, 0x0

    .line 1736
    .local v19, "yDist":I
    :goto_4
    add-int v20, v15, v19

    move/from16 v0, v20

    if-ge v0, v10, :cond_4

    .line 1737
    add-int v10, v15, v19

    .line 1738
    move-object v11, v13

    .line 1740
    :cond_4
    if-nez v10, :cond_3

    goto/16 :goto_1

    .line 1732
    .end local v15    # "xDist":I
    .end local v19    # "yDist":I
    :cond_5
    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    move/from16 v20, v0

    sub-int v20, v20, v16

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(I)I

    move-result v20

    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    move/from16 v21, v0

    sub-int v21, v21, v16

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->abs(I)I

    move-result v21

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->min(II)I

    move-result v15

    .restart local v15    # "xDist":I
    goto :goto_3

    .line 1735
    :cond_6
    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    move/from16 v20, v0

    sub-int v20, v20, v18

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(I)I

    move-result v20

    iget v0, v13, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    move/from16 v21, v0

    sub-int v21, v21, v18

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->abs(I)I

    move-result v21

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->min(II)I

    move-result v19

    .restart local v19    # "yDist":I
    goto :goto_4

    .line 1750
    .end local v5    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v8    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v12    # "obj":Ljava/lang/Object;
    .end local v13    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v15    # "xDist":I
    .end local v19    # "yDist":I
    .restart local v9    # "minCharObj":Lcom/cerience/reader/blocker/CharObj;
    .restart local v14    # "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :cond_7
    iget-object v6, v14, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1751
    .local v6, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_5
    if-nez v6, :cond_8

    .line 1760
    iget-object v14, v14, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto/16 :goto_2

    .line 1752
    :cond_8
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v20, v0

    sub-int v20, v20, v16

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(I)I

    move-result v15

    .line 1753
    .restart local v15    # "xDist":I
    iget v0, v6, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    move/from16 v20, v0

    sub-int v20, v20, v18

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(I)I

    move-result v19

    .line 1754
    .restart local v19    # "yDist":I
    add-int v20, v15, v19

    move/from16 v0, v20

    if-ge v0, v10, :cond_9

    .line 1755
    add-int v10, v15, v19

    .line 1756
    move-object v9, v6

    .line 1758
    :cond_9
    iget-object v6, v6, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_5
.end method

.method public getReflowAnnotationBlocks()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1249
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->reflowAnnotBlocks:Ljava/util/Vector;

    return-object v0
.end method

.method public getReflowBlocks()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1245
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->reflowBlocks:Ljava/util/Vector;

    return-object v0
.end method

.method public getReflowPoint(II)Lcom/cerience/reader/render/XYPoint;
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 1776
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->findReflowPoint(II)Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    return-object v0
.end method

.method public getScrollOffset(Lcom/cerience/reader/blocker/ObjRange;Z)Lcom/cerience/reader/render/XYPoint;
    .locals 1
    .param p1, "range"    # Lcom/cerience/reader/blocker/ObjRange;
    .param p2, "readMode"    # Z

    .prologue
    .line 1780
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->findScrollOffset(Lcom/cerience/reader/blocker/ObjRange;Z)Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    return-object v0
.end method

.method public isTextAtPoint(Landroid/graphics/Point;Z)Z
    .locals 13
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z

    .prologue
    .line 1798
    iget-object v12, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v12}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v12

    if-nez v12, :cond_1

    .line 1832
    const/4 v12, 0x0

    :goto_0
    return v12

    .line 1799
    :cond_1
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 1800
    .local v0, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v12, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v12}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v3

    .local v3, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_2
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v12

    if-eqz v12, :cond_0

    .line 1801
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    .line 1802
    .local v5, "obj":Ljava/lang/Object;
    instance-of v12, v5, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v12, :cond_2

    move-object v6, v5

    .line 1803
    check-cast v6, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1804
    .local v6, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget-object v7, v6, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 1805
    .local v7, "wordObj":Lcom/cerience/reader/blocker/WordObj;
    :goto_1
    if-eqz v7, :cond_2

    .line 1806
    iget-object v1, v7, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 1807
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-nez v1, :cond_3

    .line 1827
    iget-object v7, v7, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_1

    .line 1810
    :cond_3
    if-eqz p2, :cond_5

    .line 1811
    iget v12, v1, Lcom/cerience/reader/blocker/CharObj;->flags:I

    and-int/lit8 v12, v12, 0x40

    if-eqz v12, :cond_4

    const/4 v4, 0x1

    .line 1812
    .local v4, "hyphen":Z
    :goto_3
    iget v8, v1, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    .line 1813
    .local v8, "xBegin":I
    iget v10, v1, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    .line 1814
    .local v10, "yBegin":I
    iget v9, v1, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    .line 1815
    .local v9, "xEnd":I
    iget v11, v1, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    .line 1823
    .local v11, "yEnd":I
    :goto_4
    if-nez v4, :cond_6

    iget v12, p1, Landroid/graphics/Point;->x:I

    if-lt v12, v8, :cond_6

    iget v12, p1, Landroid/graphics/Point;->y:I

    if-lt v12, v10, :cond_6

    iget v12, p1, Landroid/graphics/Point;->x:I

    if-gt v12, v9, :cond_6

    iget v12, p1, Landroid/graphics/Point;->y:I

    if-gt v12, v11, :cond_6

    .line 1824
    const/4 v12, 0x1

    goto :goto_0

    .line 1811
    .end local v4    # "hyphen":Z
    .end local v8    # "xBegin":I
    .end local v9    # "xEnd":I
    .end local v10    # "yBegin":I
    .end local v11    # "yEnd":I
    :cond_4
    const/4 v4, 0x0

    goto :goto_3

    .line 1817
    :cond_5
    const/4 v4, 0x0

    .line 1818
    .restart local v4    # "hyphen":Z
    iget v8, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    .line 1819
    .restart local v8    # "xBegin":I
    iget v10, v1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    .line 1820
    .restart local v10    # "yBegin":I
    iget v9, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    .line 1821
    .restart local v9    # "xEnd":I
    iget v11, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    .restart local v11    # "yEnd":I
    goto :goto_4

    .line 1825
    :cond_6
    iget-object v1, v1, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_2
.end method

.method public makeBlocks(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 1
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 171
    invoke-direct {p0, p1}, Lcom/cerience/reader/blocker/Blocker;->mergeTextLines(Lcom/cerience/reader/render/PDFObserver;)V

    .line 172
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->fixUpWordsInTextLine()V

    .line 173
    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 198
    :cond_0
    :goto_0
    return-void

    .line 175
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->findParagraphs()V

    .line 176
    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 178
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->findTables()V

    .line 179
    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 181
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/blocker/Blocker;->makeTextBlockObjs()V

    .line 182
    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 184
    :cond_4
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->findBlockBackgrounds()V

    .line 185
    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 187
    :cond_5
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->findUnderlines()V

    .line 188
    if-eqz p1, :cond_6

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 190
    :cond_6
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->findGraphics()V

    .line 191
    if-eqz p1, :cond_7

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 193
    :cond_7
    invoke-direct {p0, p1}, Lcom/cerience/reader/blocker/Blocker;->sortBlocks(Lcom/cerience/reader/render/PDFObserver;)V

    .line 194
    if-eqz p1, :cond_8

    invoke-interface {p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    :cond_8
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharValArray()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charValArray:Ljava/lang/String;

    goto :goto_0
.end method

.method public makeCharObjArray()Ljava/util/Vector;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation

    .prologue
    const/16 v9, 0x64

    .line 3101
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2, v9, v9}, Ljava/util/Vector;-><init>(II)V

    .line 3103
    .local v2, "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    const/4 v5, 0x0

    .line 3104
    .local v5, "index":I
    iget-object v9, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v9}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v3

    .local v3, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9

    if-nez v9, :cond_1

    .line 3127
    return-object v2

    .line 3105
    :cond_1
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 3107
    .local v0, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v9, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v9}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    .local v4, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_2
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 3108
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    .line 3109
    .local v6, "obj":Ljava/lang/Object;
    instance-of v9, v6, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v9, :cond_2

    move-object v7, v6

    .line 3110
    check-cast v7, Lcom/cerience/reader/blocker/TextLineObj;

    .line 3111
    .local v7, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget-object v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3112
    .local v8, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_0
    if-eqz v8, :cond_2

    .line 3113
    iget-object v1, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3114
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_1
    if-nez v1, :cond_3

    .line 3120
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 3121
    add-int/lit8 v5, v5, 0x1

    .line 3122
    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_0

    .line 3115
    :cond_3
    iput v5, v1, Lcom/cerience/reader/blocker/CharObj;->index:I

    .line 3116
    add-int/lit8 v5, v5, 0x1

    .line 3117
    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 3118
    iget-object v1, v1, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_1
.end method

.method public makeCharValArray()Ljava/lang/String;
    .locals 11

    .prologue
    .line 3065
    new-instance v3, Ljava/lang/StringBuffer;

    const/16 v9, 0x64

    invoke-direct {v3, v9}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 3067
    .local v3, "chars":Ljava/lang/StringBuffer;
    iget-object v9, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v9}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    .local v4, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9

    if-nez v9, :cond_1

    .line 3092
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    return-object v9

    .line 3068
    :cond_1
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/blocker/BlockObj;

    .line 3071
    .local v0, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget-object v9, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v9}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v5

    .local v5, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_2
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9

    if-nez v9, :cond_3

    .line 3088
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    if-lez v9, :cond_0

    .line 3089
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    const/16 v10, 0xa

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    goto :goto_0

    .line 3072
    :cond_3
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    .line 3073
    .local v6, "obj":Ljava/lang/Object;
    instance-of v9, v6, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v9, :cond_2

    move-object v7, v6

    .line 3074
    check-cast v7, Lcom/cerience/reader/blocker/TextLineObj;

    .line 3075
    .local v7, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    iget-object v8, v7, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3076
    .local v8, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_1
    if-eqz v8, :cond_2

    .line 3077
    iget-object v2, v8, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 3078
    .local v2, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-nez v2, :cond_4

    .line 3083
    iget-object v8, v8, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 3084
    const/16 v9, 0x20

    invoke-virtual {v3, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 3079
    :cond_4
    iget-char v1, v2, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    .line 3080
    .local v1, "ch":C
    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 3081
    iget-object v2, v2, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_2
.end method

.method public makeLinkRects(IZ)Ljava/util/Vector;
    .locals 25
    .param p1, "pageNum"    # I
    .param p2, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2954
    const/4 v15, 0x0

    .line 2955
    .local v15, "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    if-eqz v7, :cond_1

    .line 2957
    if-nez p2, :cond_5

    .line 2958
    :try_start_0
    new-instance v16, Ljava/util/Vector;

    invoke-direct/range {v16 .. v16}, Ljava/util/Vector;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 2959
    .end local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .local v16, "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :try_start_1
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v13

    .local v13, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_0
    :goto_0
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result v7

    if-nez v7, :cond_3

    move-object/from16 v15, v16

    .line 3025
    .end local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_1
    :goto_1
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, p1

    invoke-virtual {v7, v0}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v7

    if-nez v7, :cond_2

    .line 3026
    const/4 v15, 0x0

    .line 3027
    .end local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_2
    return-object v15

    .line 2961
    .restart local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_3
    :try_start_2
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/blocker/PageRect;

    .line 2962
    .local v18, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_4

    .line 2963
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v6, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/lang/String;III)V

    .line 2964
    .local v5, "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3020
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v18    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :catch_0
    move-exception v7

    move-object/from16 v15, v16

    .end local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    goto :goto_1

    .line 2965
    .end local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v18    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_4
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_0

    .line 2966
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v6, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Lcom/cerience/reader/pdf/LinkAction;III)V

    .line 2967
    .restart local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 2971
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v18    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .restart local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_5
    :try_start_3
    new-instance v16, Ljava/util/Vector;

    invoke-direct/range {v16 .. v16}, Ljava/util/Vector;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 2972
    .end local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :try_start_4
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v13

    .restart local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_6
    :goto_2
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_7

    move-object/from16 v15, v16

    .line 3020
    .end local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    goto :goto_1

    .line 2973
    .end local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .restart local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :cond_7
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/blocker/PageRect;

    .line 2974
    .restart local v18    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    move-object/from16 v0, v18

    iget v8, v0, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    if-le v7, v8, :cond_9

    .line 2976
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v7

    move-object/from16 v0, v18

    iget v8, v0, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    move-object/from16 v0, v18

    iget v9, v0, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    const/4 v10, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9, v10}, Lcom/cerience/reader/blocker/Blocker;->calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;

    move-result-object v6

    .line 2977
    .local v6, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    if-eqz v6, :cond_6

    .line 2978
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_8

    .line 2979
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/lang/String;III)V

    .line 2980
    .restart local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 2981
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_8
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_6

    .line 2982
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Lcom/cerience/reader/pdf/LinkAction;III)V

    .line 2983
    .restart local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 2989
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_9
    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Lcom/cerience/reader/render/XYRect;

    .line 2990
    .local v24, "xyRect":Lcom/cerience/reader/render/XYRect;
    const/4 v12, 0x0

    .line 2991
    .local v12, "blockNumber":I
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :goto_3
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 2992
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/blocker/BlockObj;

    .line 2993
    .local v11, "block":Lcom/cerience/reader/blocker/BlockObj;
    iget v7, v11, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_a

    .line 2994
    iget v7, v11, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    add-int/lit8 v7, v7, -0x32

    move-object/from16 v0, v24

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->x:I

    if-ge v7, v8, :cond_a

    iget v7, v11, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    add-int/lit8 v7, v7, 0x32

    move-object/from16 v0, v24

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v24

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    if-le v7, v8, :cond_a

    .line 2995
    iget v7, v11, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    add-int/lit8 v7, v7, -0x32

    move-object/from16 v0, v24

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v7, v8, :cond_a

    iget v7, v11, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    add-int/lit8 v7, v7, 0x32

    move-object/from16 v0, v24

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v24

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v8, v9

    if-le v7, v8, :cond_a

    .line 2998
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/blocker/Blocker;->reflowBlocks:Ljava/util/Vector;

    invoke-virtual {v7, v12}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/blocker/ReflowBlockObj;

    .line 2999
    .local v19, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v24

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    add-int v22, v7, v8

    .line 3000
    .local v22, "reflowXBegin":I
    move-object/from16 v0, v24

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    add-int v23, v7, v8

    .line 3001
    .local v23, "reflowYBegin":I
    move-object/from16 v0, v24

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int v21, v7, v8

    .line 3002
    .local v21, "reflowWidth":I
    move-object/from16 v0, v24

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v7, v8

    move-object/from16 v0, v19

    iget v8, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int v20, v7, v8

    .line 3003
    .local v20, "reflowHeight":I
    new-instance v17, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v17

    move/from16 v1, v22

    move/from16 v2, v23

    move/from16 v3, v21

    move/from16 v4, v20

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 3004
    .local v17, "newRect":Lcom/cerience/reader/render/XYRect;
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    .line 3005
    .restart local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 3006
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_b

    .line 3007
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/lang/String;III)V

    .line 3008
    .restart local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 3015
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v17    # "newRect":Lcom/cerience/reader/render/XYRect;
    .end local v19    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v20    # "reflowHeight":I
    .end local v21    # "reflowWidth":I
    .end local v22    # "reflowXBegin":I
    .end local v23    # "reflowYBegin":I
    :cond_a
    :goto_4
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    .line 3009
    .restart local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v17    # "newRect":Lcom/cerience/reader/render/XYRect;
    .restart local v19    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .restart local v20    # "reflowHeight":I
    .restart local v21    # "reflowWidth":I
    .restart local v22    # "reflowXBegin":I
    .restart local v23    # "reflowYBegin":I
    :cond_b
    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_a

    .line 3010
    new-instance v5, Lcom/cerience/reader/blocker/PageRect;

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-direct/range {v5 .. v10}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Lcom/cerience/reader/pdf/LinkAction;III)V

    .line 3011
    .restart local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    .line 3020
    .end local v5    # "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v11    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v12    # "blockNumber":I
    .end local v13    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v14    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    .end local v16    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    .end local v17    # "newRect":Lcom/cerience/reader/render/XYRect;
    .end local v18    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v19    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v20    # "reflowHeight":I
    .end local v21    # "reflowWidth":I
    .end local v22    # "reflowXBegin":I
    .end local v23    # "reflowYBegin":I
    .end local v24    # "xyRect":Lcom/cerience/reader/render/XYRect;
    .restart local v15    # "linkResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :catch_1
    move-exception v7

    goto/16 :goto_1
.end method

.method public makePageLinks(ILcom/cerience/reader/render/PDFObserver;)V
    .locals 13
    .param p1, "pageNum"    # I
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v12, 0x0

    .line 2911
    sget-boolean v2, Lcom/cerience/reader/blocker/Blocker;->bLinksEnabled:Z

    if-eqz v2, :cond_0

    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2945
    :cond_0
    :goto_0
    return-void

    .line 2914
    :cond_1
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    .line 2915
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->addPageLinksFromPDF(ILcom/cerience/reader/render/PDFObserver;)V

    .line 2916
    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2918
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharValArray()Ljava/lang/String;

    move-result-object v6

    .line 2919
    .local v6, "charValueArray":Ljava/lang/String;
    invoke-static {}, Landroid/text/Spannable$Factory;->getInstance()Landroid/text/Spannable$Factory;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/text/Spannable$Factory;->newSpannable(Ljava/lang/CharSequence;)Landroid/text/Spannable;

    move-result-object v10

    .line 2920
    .local v10, "linkifySpans":Landroid/text/Spannable;
    const/4 v2, 0x7

    invoke-static {v10, v2}, Landroid/text/util/Linkify;->addLinks(Landroid/text/Spannable;I)Z

    .line 2921
    invoke-interface {p2}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2923
    invoke-interface {v10}, Landroid/text/Spannable;->length()I

    move-result v2

    const-class v3, Landroid/text/style/URLSpan;

    invoke-interface {v10, v12, v2, v3}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/style/URLSpan;

    .line 2924
    .local v11, "primarys":[Landroid/text/style/URLSpan;
    array-length v7, v11

    .line 2925
    .local v7, "count":I
    if-lez v7, :cond_0

    .line 2926
    new-instance v9, Ljava/util/Vector;

    invoke-direct {v9}, Ljava/util/Vector;-><init>()V

    .line 2927
    .local v9, "linkifyLinks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-lt v8, v7, :cond_2

    .line 2942
    iget-object v2, p0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    invoke-direct {p0, v2, v9}, Lcom/cerience/reader/blocker/Blocker;->filterLinks(Ljava/util/Vector;Ljava/util/Vector;)V

    .line 2943
    iget-object v2, p0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    invoke-virtual {v2, v9}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 2928
    :cond_2
    aget-object v2, v11, v8

    invoke-interface {v10, v2}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    .line 2929
    .local v4, "start":I
    aget-object v2, v11, v8

    invoke-interface {v10, v2}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    .line 2930
    .local v5, "end":I
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {p0, v2, v4, v5, v12}, Lcom/cerience/reader/blocker/Blocker;->calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;

    move-result-object v1

    .line 2931
    .local v1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    if-eqz v1, :cond_3

    .line 2934
    aget-object v2, v11, v8

    invoke-virtual {v2}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v2

    const-string v3, "tel"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2935
    invoke-direct {p0, v1, v4, v5}, Lcom/cerience/reader/blocker/Blocker;->validPhoneNumber(Ljava/util/Vector;II)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2927
    :cond_3
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 2938
    :cond_4
    new-instance v0, Lcom/cerience/reader/blocker/PageRect;

    aget-object v2, v11, v8

    invoke-virtual {v2}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;Ljava/lang/String;III)V

    .line 2939
    .local v0, "newPageRect":Lcom/cerience/reader/blocker/PageRect;
    invoke-virtual {v9, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method public makeReflowAnnotationBlocks(III)V
    .locals 29
    .param p1, "pageNum"    # I
    .param p2, "devRes"    # I
    .param p3, "userRes"    # I

    .prologue
    .line 2389
    new-instance v26, Ljava/util/Vector;

    invoke-direct/range {v26 .. v26}, Ljava/util/Vector;-><init>()V

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/blocker/Blocker;->reflowAnnotBlocks:Ljava/util/Vector;

    .line 2390
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v26

    const/16 v27, 0x1

    move-object/from16 v0, v26

    move/from16 v1, p1

    move/from16 v2, v27

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v6

    .line 2391
    .local v6, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v26

    if-lez v26, :cond_2

    .line 2392
    const/16 v23, 0x0

    .line 2394
    .local v23, "rotate":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRotation(I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v23

    .line 2397
    :goto_0
    invoke-virtual {v6}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v7

    .local v7, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    :cond_0
    :goto_1
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v26

    if-nez v26, :cond_3

    .line 2483
    invoke-virtual {v6}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v7

    :cond_1
    :goto_2
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v26

    if-nez v26, :cond_a

    .line 2516
    .end local v7    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v23    # "rotate":I
    :cond_2
    return-void

    .line 2398
    .restart local v7    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v23    # "rotate":I
    :cond_3
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 2399
    .local v5, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v26

    const/16 v27, 0x2

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_6

    .line 2400
    const/16 v17, 0x0

    .line 2401
    .local v17, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    const v11, 0x7fffffff

    .line 2402
    .local v11, "minX":I
    const/high16 v9, -0x80000000

    .line 2403
    .local v9, "maxX":I
    const v12, 0x7fffffff

    .line 2404
    .local v12, "minY":I
    const/high16 v10, -0x80000000

    .line 2406
    .local v10, "maxY":I
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v25

    .line 2407
    .local v25, "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move/from16 v2, v26

    move/from16 v3, v27

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/blocker/Blocker;->getPageRectFromTextRects(Ljava/util/Vector;ZZ)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v16

    .line 2408
    .local v16, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v20, v0

    .line 2409
    .local v20, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v24

    .line 2410
    .local v24, "size":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_3
    move/from16 v0, v24

    if-lt v8, v0, :cond_4

    .line 2424
    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setReflowRects(Ljava/util/Vector;)V

    .line 2426
    new-instance v21, Lcom/cerience/reader/blocker/ReflowBlockObj;

    const/16 v26, -0x1

    const/16 v27, 0x4

    move-object/from16 v0, v21

    move/from16 v1, v26

    move/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/blocker/ReflowBlockObj;-><init>(II)V

    .line 2427
    .local v21, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V

    .line 2429
    move-object/from16 v0, v21

    iput v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 2430
    move-object/from16 v0, v21

    iput v12, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 2431
    move-object/from16 v0, v21

    iput v9, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 2432
    move-object/from16 v0, v21

    iput v10, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    .line 2434
    const/16 v26, 0x1

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    .line 2435
    const/16 v26, 0x1

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 2436
    const/16 v26, 0x0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    .line 2437
    const/16 v26, 0x0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    .line 2438
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->reflowAnnotBlocks:Ljava/util/Vector;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 2411
    .end local v21    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    :cond_4
    move-object/from16 v0, v20

    invoke-virtual {v0, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/XYRect;

    .line 2412
    .local v19, "rect":Lcom/cerience/reader/render/XYRect;
    const/16 v26, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v26

    invoke-virtual {v5, v0, v8, v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v18

    .line 2413
    .local v18, "pathObjs":Ljava/util/Vector;
    if-nez v17, :cond_5

    .line 2414
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move/from16 v2, v26

    move/from16 v3, v27

    move/from16 v4, v28

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/blocker/PathColl;-><init>(Ljava/util/Vector;ZZI)V

    .line 2419
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    :goto_4
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 2420
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 2421
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-static {v12, v0}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 2422
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 2410
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_3

    .line 2416
    :cond_5
    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/blocker/PathColl;->append(Ljava/util/Vector;)V

    goto :goto_4

    .line 2439
    .end local v8    # "i":I
    .end local v9    # "maxX":I
    .end local v10    # "maxY":I
    .end local v11    # "minX":I
    .end local v12    # "minY":I
    .end local v16    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v18    # "pathObjs":Ljava/util/Vector;
    .end local v19    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v20    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v24    # "size":I
    .end local v25    # "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_6
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v26

    const/16 v27, 0x4

    move/from16 v0, v26

    move/from16 v1, v27

    if-eq v0, v1, :cond_7

    .line 2440
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v26

    const/16 v27, 0x3

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_0

    .line 2441
    :cond_7
    const/16 v17, 0x0

    .line 2442
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    const v11, 0x7fffffff

    .line 2443
    .restart local v11    # "minX":I
    const/high16 v9, -0x80000000

    .line 2444
    .restart local v9    # "maxX":I
    const v12, 0x7fffffff

    .line 2445
    .restart local v12    # "minY":I
    const/high16 v10, -0x80000000

    .line 2447
    .restart local v10    # "maxY":I
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v25

    .line 2448
    .restart local v25    # "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move/from16 v2, v26

    move/from16 v3, v27

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/blocker/Blocker;->getPageRectFromTextRects(Ljava/util/Vector;ZZ)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v16

    .line 2449
    .restart local v16    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v20, v0

    .line 2450
    .restart local v20    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v24

    .line 2451
    .restart local v24    # "size":I
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_5
    move/from16 v0, v24

    if-lt v8, v0, :cond_8

    .line 2465
    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setReflowRects(Ljava/util/Vector;)V

    .line 2467
    new-instance v21, Lcom/cerience/reader/blocker/ReflowBlockObj;

    const/16 v26, -0x1

    const/16 v27, 0x4

    move-object/from16 v0, v21

    move/from16 v1, v26

    move/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/blocker/ReflowBlockObj;-><init>(II)V

    .line 2468
    .restart local v21    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V

    .line 2470
    move-object/from16 v0, v21

    iput v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 2471
    move-object/from16 v0, v21

    iput v12, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 2472
    move-object/from16 v0, v21

    iput v9, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 2473
    move-object/from16 v0, v21

    iput v10, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    .line 2475
    const/16 v26, 0x1

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    .line 2476
    const/16 v26, 0x1

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 2477
    const/16 v26, 0x0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    .line 2478
    const/16 v26, 0x0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    .line 2479
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->reflowAnnotBlocks:Ljava/util/Vector;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 2452
    .end local v21    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    :cond_8
    move-object/from16 v0, v20

    invoke-virtual {v0, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/XYRect;

    .line 2453
    .restart local v19    # "rect":Lcom/cerience/reader/render/XYRect;
    const/16 v26, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v26

    invoke-virtual {v5, v0, v8, v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v18

    .line 2454
    .restart local v18    # "pathObjs":Ljava/util/Vector;
    if-nez v17, :cond_9

    .line 2455
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move/from16 v2, v26

    move/from16 v3, v27

    move/from16 v4, v28

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/blocker/PathColl;-><init>(Ljava/util/Vector;ZZI)V

    .line 2460
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    :goto_6
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 2461
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 2462
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-static {v12, v0}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 2463
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 2451
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5

    .line 2457
    :cond_9
    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/blocker/PathColl;->append(Ljava/util/Vector;)V

    goto :goto_6

    .line 2484
    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v8    # "i":I
    .end local v9    # "maxX":I
    .end local v10    # "maxY":I
    .end local v11    # "minX":I
    .end local v12    # "minY":I
    .end local v16    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v18    # "pathObjs":Ljava/util/Vector;
    .end local v19    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v20    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v24    # "size":I
    .end local v25    # "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_a
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 2485
    .restart local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v26

    const/16 v27, 0x1

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_1

    .line 2486
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v25

    .line 2487
    .restart local v25    # "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/16 v26, 0x0

    invoke-virtual/range {v25 .. v26}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/Blocker;->getRectFromTextAnnotRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v19

    .line 2488
    .restart local v19    # "rect":Lcom/cerience/reader/render/XYRect;
    if-eqz v19, :cond_1

    .line 2489
    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v26

    move/from16 v2, v27

    invoke-virtual {v5, v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v18

    .line 2490
    .restart local v18    # "pathObjs":Ljava/util/Vector;
    new-instance v17, Lcom/cerience/reader/blocker/PathColl;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move/from16 v2, v26

    move/from16 v3, v27

    move/from16 v4, v28

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/blocker/PathColl;-><init>(Ljava/util/Vector;ZZI)V

    .line 2491
    .restart local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    new-instance v22, Ljava/util/Vector;

    invoke-direct/range {v22 .. v22}, Ljava/util/Vector;-><init>()V

    .line 2492
    .local v22, "reflowRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    move-object/from16 v0, v22

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2493
    move-object/from16 v0, v22

    invoke-virtual {v5, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setReflowRects(Ljava/util/Vector;)V

    .line 2495
    new-instance v21, Lcom/cerience/reader/blocker/ReflowBlockObj;

    const/16 v26, -0x1

    const/16 v27, 0x4

    move-object/from16 v0, v21

    move/from16 v1, v26

    move/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/blocker/ReflowBlockObj;-><init>(II)V

    .line 2496
    .restart local v21    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V

    .line 2498
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 2499
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 2500
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 2501
    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v27, v0

    add-int v26, v26, v27

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    .line 2503
    move/from16 v0, p2

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    .line 2504
    move/from16 v0, p3

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 2506
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    move/from16 v26, v0

    mul-int v26, v26, p2

    div-int v14, v26, p3

    .line 2507
    .local v14, "newXBegin":I
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move/from16 v26, v0

    mul-int v26, v26, p2

    div-int v15, v26, p3

    .line 2508
    .local v15, "newYEnd":I
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move/from16 v26, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    move/from16 v27, v0

    sub-int v26, v26, v27

    mul-int v26, v26, p2

    div-int v26, v26, p3

    add-int/lit8 v13, v26, 0x2

    .line 2509
    .local v13, "minYEnd":I
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    move/from16 v26, v0

    sub-int v26, v26, v14

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    .line 2510
    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v26

    sub-int v26, v26, v15

    move/from16 v0, v26

    move-object/from16 v1, v21

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    .line 2511
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker;->reflowAnnotBlocks:Ljava/util/Vector;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 2395
    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v7    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v13    # "minYEnd":I
    .end local v14    # "newXBegin":I
    .end local v15    # "newYEnd":I
    .end local v17    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v18    # "pathObjs":Ljava/util/Vector;
    .end local v19    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v21    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v22    # "reflowRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v25    # "userRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :catch_0
    move-exception v26

    goto/16 :goto_0
.end method

.method public makeReflowBlocks(IIIIIII)I
    .locals 98
    .param p1, "widthA"    # I
    .param p2, "heightA"    # I
    .param p3, "marginA"    # I
    .param p4, "devRes"    # I
    .param p5, "userRes"    # I
    .param p6, "density"    # I
    .param p7, "layout"    # I

    .prologue
    .line 1842
    const/16 v69, 0x0

    .line 1843
    .local v69, "oldTextObj":Lcom/cerience/reader/render/TextObj;
    const/16 v62, 0x0

    .line 1844
    .local v62, "newTextObj":Lcom/cerience/reader/render/TextObj;
    const/4 v6, 0x6

    new-array v0, v6, [I

    move-object/from16 v90, v0

    .line 1845
    .local v90, "transform":[I
    const/16 v44, 0x0

    .line 1846
    .local v44, "baseline":I
    mul-int/lit8 v6, p3, 0x2

    sub-int v59, p1, v6

    .line 1847
    .local v59, "marginedWidth":I
    mul-int/lit8 v6, p3, 0x2

    sub-int v58, p2, v6

    .line 1848
    .local v58, "marginedHeight":I
    add-int v6, p3, v59

    add-int/lit8 v71, v6, 0x1

    .line 1849
    .local v71, "outCurX":I
    move/from16 v72, p3

    .line 1850
    .local v72, "outCurY":I
    move/from16 v73, p3

    .line 1851
    .local v73, "outMarginX":I
    move/from16 v74, p3

    .line 1852
    .local v74, "outMarginY":I
    div-int/lit8 v47, p4, 0xa

    .line 1853
    .local v47, "blockSpacing":I
    new-instance v6, Ljava/util/Vector;

    const/16 v7, 0x32

    const/16 v8, 0x19

    invoke-direct {v6, v7, v8}, Ljava/util/Vector;-><init>(II)V

    move-object/from16 v0, p0

    iput-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->reflowBlocks:Ljava/util/Vector;

    .line 1855
    const/16 v76, 0x0

    .line 1857
    .local v76, "prevBlock":Lcom/cerience/reader/blocker/BlockObj;
    const/16 v42, 0x1

    .line 1858
    .local v42, "bUseGlyphs":Z
    const/high16 v6, 0x10000

    and-int v6, v6, p7

    const/high16 v7, 0x10000

    if-ne v6, v7, :cond_0

    const/16 v54, 0x1

    .line 1859
    .local v54, "horzLayout":Z
    :goto_0
    and-int/lit8 v6, p7, 0x2

    const/4 v7, 0x2

    if-ne v6, v7, :cond_1

    const/16 v85, 0x1

    .line 1863
    .local v85, "singlePage":Z
    :goto_1
    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x1

    aput v8, v90, v7

    aput v8, v90, v6

    .line 1868
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/blocker/TableReflowBuilder;->prepare(Ljava/lang/Object;)Ljava/util/Vector;

    move-result-object v97

    invoke-virtual/range {v97 .. v97}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v52

    .local v52, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    :goto_2
    invoke-interface/range {v52 .. v52}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_2

    .line 2380
    if-eqz v54, :cond_6b

    .line 2381
    add-int v6, v73, v59

    add-int v6, v6, p3

    .line 2382
    :goto_3
    return v6

    .line 1858
    .end local v52    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    .end local v54    # "horzLayout":Z
    .end local v85    # "singlePage":Z
    :cond_0
    const/16 v54, 0x0

    goto :goto_0

    .line 1859
    .restart local v54    # "horzLayout":Z
    :cond_1
    const/16 v85, 0x0

    goto :goto_1

    .line 1869
    .restart local v52    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/BlockObj;>;"
    .restart local v85    # "singlePage":Z
    :cond_2
    const/16 v37, 0x1

    .line 1870
    .local v37, "bNewBlock":Z
    invoke-interface/range {v52 .. v52}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v46

    check-cast v46, Lcom/cerience/reader/blocker/BlockObj;

    .line 1871
    .local v46, "block":Lcom/cerience/reader/blocker/BlockObj;
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x2d

    if-le v6, v7, :cond_3

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x13b

    if-lt v6, v7, :cond_9

    :cond_3
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    if-nez v6, :cond_9

    const/16 v33, 0x1

    .line 1872
    .local v33, "bHorText":Z
    :goto_4
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x5a

    if-ne v6, v7, :cond_a

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_a

    const/16 v43, 0x1

    .line 1876
    .local v43, "bVertText":Z
    :goto_5
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_5d

    if-nez v33, :cond_4

    if-eqz v43, :cond_5d

    .line 1879
    :cond_4
    const/16 v69, 0x0

    .line 1880
    const/4 v4, 0x0

    .line 1881
    .local v4, "fontSize":I
    const/16 v70, 0x0

    .line 1882
    .local v70, "origFontSize":I
    const/16 v86, 0x0

    .line 1883
    .local v86, "spaceSize":I
    const/16 v16, 0x0

    .line 1884
    .local v16, "fontObj":Lcom/cerience/reader/render/FontObj;
    new-instance v81, Ljava/util/Vector;

    const/16 v6, 0x14

    move-object/from16 v0, v81

    invoke-direct {v0, v6}, Ljava/util/Vector;-><init>(I)V

    .line 1885
    .local v81, "reflowInfoTable":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;>;"
    const/16 v83, 0x0

    .line 1886
    .local v83, "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    move-object/from16 v0, v46

    iget-object v6, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v53

    .local v53, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_5
    invoke-interface/range {v53 .. v53}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_b

    .line 2041
    const/16 v62, 0x0

    .line 2042
    const/4 v4, 0x0

    .line 2043
    const/16 v16, 0x0

    .line 2044
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/blocker/Blocker;->bNoBackgrounds:Z

    if-eqz v6, :cond_31

    const/16 v77, -0x1

    .line 2045
    .local v77, "reflowBackgroundColor":I
    :goto_6
    new-instance v78, Lcom/cerience/reader/blocker/ReflowBlockObj;

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move-object/from16 v0, v78

    move/from16 v1, v77

    invoke-direct {v0, v1, v6}, Lcom/cerience/reader/blocker/ReflowBlockObj;-><init>(II)V

    .line 2046
    .local v78, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    const/16 v82, 0x0

    .line 2047
    .local v82, "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    const/16 v41, 0x0

    .line 2048
    .local v41, "bUnderlined":Z
    const/16 v91, 0x0

    .line 2049
    .local v91, "underlineStart":I
    invoke-virtual/range {v81 .. v81}, Ljava/util/Vector;->size()I

    move-result v65

    .line 2050
    .local v65, "numWords":I
    const/16 v93, 0x0

    .line 2051
    .local v93, "wordCount":I
    const/16 v84, 0x0

    .line 2052
    .local v84, "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    const/16 v83, 0x0

    move/from16 v94, v93

    .line 2053
    .end local v93    # "wordCount":I
    .local v94, "wordCount":I
    :goto_7
    move/from16 v0, v94

    move/from16 v1, v65

    if-lt v0, v1, :cond_32

    if-nez v84, :cond_32

    .line 2288
    if-eqz v62, :cond_7

    .line 2289
    move-object/from16 v0, v62

    move/from16 v1, v71

    move/from16 v2, v72

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 2291
    if-nez v82, :cond_6

    .line 2292
    new-instance v82, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    invoke-direct/range {v82 .. v82}, Lcom/cerience/reader/blocker/ReflowTextLineObj;-><init>()V

    .line 2293
    .restart local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    :cond_6
    move-object/from16 v0, v82

    move-object/from16 v1, v62

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowTextLineObj;->AddTextObj(Lcom/cerience/reader/render/TextObj;)V

    .line 2294
    move-object/from16 v0, v78

    move-object/from16 v1, v82

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddReflowTextLine(Lcom/cerience/reader/blocker/ReflowTextLineObj;)V

    .line 2295
    const/16 v82, 0x0

    .line 2296
    const/16 v62, 0x0

.line 2298
:cond_7
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    .line 2299
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    .line 2300
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    .line 2301
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    .line 2302
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->reflowBlocks:Ljava/util/Vector;

    move-object/from16 v0, v78

    invoke-virtual {v6, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    # Append a sibling graphic Reflow block after the synthetic text cell.
    move-object/from16 v0, p0
    move-object/from16 v1, v78
    move-object/from16 v2, v46
    move/from16 v3, p3
    move/from16 v4, p1
    invoke-static/range {v0 .. v4}, Lcom/cerience/reader/blocker/TableReflowBuilder;->addReflowFrame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 2303
    move/from16 v71, v73

    .line 2378
    .end local v4    # "fontSize":I
    .end local v16    # "fontObj":Lcom/cerience/reader/render/FontObj;
    .end local v41    # "bUnderlined":Z
    .end local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v65    # "numWords":I
    .end local v70    # "origFontSize":I
    .end local v77    # "reflowBackgroundColor":I
    .end local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v81    # "reflowInfoTable":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;>;"
    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    .end local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .end local v84    # "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .end local v86    # "spaceSize":I
    .end local v91    # "underlineStart":I
    .end local v94    # "wordCount":I
    :cond_8
    :goto_8
    move-object/from16 v76, v46

    goto/16 :goto_2

    .line 1871
    .end local v33    # "bHorText":Z
    .end local v43    # "bVertText":Z
    :cond_9
    const/16 v33, 0x0

    goto/16 :goto_4

    .line 1872
    .restart local v33    # "bHorText":Z
    :cond_a
    const/16 v43, 0x0

    goto/16 :goto_5

    .line 1887
    .restart local v4    # "fontSize":I
    .restart local v16    # "fontObj":Lcom/cerience/reader/render/FontObj;
    .restart local v43    # "bVertText":Z
    .restart local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .restart local v70    # "origFontSize":I
    .restart local v81    # "reflowInfoTable":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;>;"
    .restart local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .restart local v86    # "spaceSize":I
    :cond_b
    const/16 v36, 0x0

    .line 1888
    .local v36, "bLineEndsWithHyphen":Z
    invoke-interface/range {v53 .. v53}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v88

    check-cast v88, Lcom/cerience/reader/blocker/TextLineObj;

    .line 1889
    .local v88, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    move-object/from16 v0, v88

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v92, v0

    .line 1890
    .local v92, "word":Lcom/cerience/reader/blocker/WordObj;
    :cond_c
    :goto_9
    if-eqz v92, :cond_5

    .line 1891
    const/16 v63, 0x0

    .line 1892
    .local v63, "numCJKChars":I
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    if-nez v6, :cond_10

    const/16 v35, 0x1

    .line 1893
    .local v35, "bLastWordInLine":Z
    :goto_a
    if-nez v83, :cond_d

    .line 1894
    new-instance v83, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;

    .end local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    invoke-direct/range {v83 .. v83}, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;-><init>()V

    .line 1895
    .restart local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    move-object/from16 v0, v81

    move-object/from16 v1, v83

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1896
    move-object/from16 v0, v83

    iput v4, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    .line 1897
    const/4 v6, 0x0

    move-object/from16 v0, v83

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->spaceSize:I

    .line 1900
    :cond_d
    move-object/from16 v0, v92

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v49, v0

    .line 1901
    .local v49, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_b
    if-nez v49, :cond_11

    .line 1988
    if-eqz v42, :cond_e

    .line 1991
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v6, :cond_2a

    .line 1992
    if-eqz v33, :cond_26

    .line 1993
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    sub-int v86, v6, v7

    .line 2022
    :goto_c
    mul-int v6, v86, p4

    mul-int/2addr v6, v4

    mul-int v7, p5, v70

    div-int v86, v6, v7

    .line 2023
    move/from16 v0, v86

    if-le v0, v4, :cond_30

    .line 2025
    move/from16 v86, v4

    .line 2030
    :cond_e
    :goto_d
    move/from16 v0, v86

    move-object/from16 v1, v83

    iput v0, v1, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->spaceSize:I

    .line 2031
    move/from16 v0, v63

    move-object/from16 v1, v83

    iput v0, v1, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->numCJKChars:I

    .line 2032
    move-object/from16 v0, v92

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v92, v0

    .line 2035
    if-nez v92, :cond_f

    if-nez v36, :cond_c

    .line 2036
    :cond_f
    const/16 v83, 0x0

    goto :goto_9

    .line 1892
    .end local v35    # "bLastWordInLine":Z
    .end local v49    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_10
    const/16 v35, 0x0

    goto :goto_a

    .line 1903
    .restart local v35    # "bLastWordInLine":Z
    .restart local v49    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_11
    move-object/from16 v0, v49

    iget-object v6, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    if-nez v6, :cond_13

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x2d

    if-ne v6, v7, :cond_13

    if-eqz v35, :cond_13

    .line 1904
    move-object/from16 v0, v49

    iget-object v6, v0, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    if-nez v6, :cond_12

    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v6, :cond_13

    :cond_12
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    if-nez v6, :cond_13

    .line 1905
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v6, v6, 0x40

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    .line 1906
    const/16 v36, 0x1

    .line 1986
    :goto_e
    move-object/from16 v0, v49

    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v49, v0

    goto :goto_b

    .line 1908
    :cond_13
    new-instance v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    invoke-direct/range {v79 .. v79}, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;-><init>()V

    .line 1909
    .local v79, "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move-object/from16 v0, v79

    invoke-virtual {v6, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1910
    move-object/from16 v0, v49

    move-object/from16 v1, v79

    iput-object v0, v1, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    .line 1911
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x3040

    if-lt v6, v7, :cond_14

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const v7, 0xfa6a

    if-gt v6, v7, :cond_14

    .line 1912
    add-int/lit8 v63, v63, 0x1

    .line 1915
    :cond_14
    if-eqz v69, :cond_15

    move-object/from16 v0, v49

    iget-object v6, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    iget-object v6, v6, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v0, v69

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    if-eq v6, v7, :cond_1d

    .line 1917
    :cond_15
    move-object/from16 v0, v49

    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v62, v0

    .line 1918
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v15, v6, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 1919
    .local v15, "newGfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-virtual {v15}, Lcom/cerience/reader/pdf/GfxFont;->getType()I

    move-result v6

    const/4 v7, 0x5

    if-ne v6, v7, :cond_1f

    const/16 v34, 0x1

    .line 1920
    .local v34, "bIsType3":Z
    :goto_f
    iget-object v6, v15, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    if-nez v6, :cond_20

    if-nez v34, :cond_20

    const/16 v42, 0x0

    .line 1922
    :goto_10
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v6, v6, Lcom/cerience/reader/render/FontObj;->fontSize:I

    mul-int v6, v6, p4

    div-int v6, v6, p5

    const/4 v7, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v70

    .line 1923
    div-int/lit8 v6, p6, 0x2

    move/from16 v0, v70

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1925
    move-object/from16 v0, v49

    iget-object v6, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v6}, Lcom/cerience/reader/render/TextObj;->getColor()I

    move-result v6

    const v7, 0xffffff

    and-int v5, v6, v7

    .line 1926
    .local v5, "reflowTextColor":I
    const v6, 0xffffff

    if-ne v5, v6, :cond_17

    .line 1927
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/blocker/Blocker;->bNoBackgrounds:Z

    if-nez v6, :cond_16

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const v7, 0xffffff

    if-ne v6, v7, :cond_17

    .line 1928
    :cond_16
    const/high16 v5, -0x1000000

    .line 1931
    :cond_17
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x0

    aget v10, v6, v7

    .line 1932
    .local v10, "A":I
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x3

    aget v31, v6, v7

    .line 1933
    .local v31, "D":I
    const/16 v96, 0x1

    .line 1934
    .local v96, "yInvert":I
    if-eqz v34, :cond_18

    if-gez v31, :cond_18

    .line 1936
    const/16 v96, -0x1

    .line 1937
    move/from16 v0, v31

    neg-int v0, v0

    move/from16 v31, v0

    .line 1940
    :cond_18
    if-lez v10, :cond_19

    if-gtz v31, :cond_21

    .line 1941
    :cond_19
    const/16 v31, 0x64

    move/from16 v10, v31

    .line 1948
    :cond_1a
    :goto_11
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    mul-int v13, v96, v31

    const/4 v14, 0x0

    invoke-static/range {v4 .. v15}, Lcom/cerience/reader/render/FontObj;->makeHashCode(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;)I

    move-result v29

    .line 1950
    .local v29, "hashCode":I
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v29

    invoke-virtual {v6, v0}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGet(I)Lcom/cerience/reader/render/FontObj;

    move-result-object v16

    .line 1951
    if-nez v16, :cond_1b

    .line 1952
    new-instance v16, Lcom/cerience/reader/render/FontObj;

    .end local v16    # "fontObj":Lcom/cerience/reader/render/FontObj;
    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    mul-int v26, v96, v31

    const/16 v27, 0x0

    move/from16 v17, v4

    move/from16 v18, v5

    move/from16 v23, v10

    move-object/from16 v28, v15

    invoke-direct/range {v16 .. v29}, Lcom/cerience/reader/render/FontObj;-><init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V

    .line 1954
    .restart local v16    # "fontObj":Lcom/cerience/reader/render/FontObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v29

    move-object/from16 v1, v16

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCachePut(ILcom/cerience/reader/render/FontObj;)V

    .line 1963
    :cond_1b
    div-int/lit8 v86, v4, 0x3

    .line 1965
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    if-le v4, v6, :cond_1c

    .line 1966
    move-object/from16 v0, v83

    iput v4, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    .line 1967
    :cond_1c
    move-object/from16 v69, v62

    .line 1969
    .end local v5    # "reflowTextColor":I
    .end local v10    # "A":I
    .end local v15    # "newGfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v29    # "hashCode":I
    .end local v31    # "D":I
    .end local v34    # "bIsType3":Z
    .end local v96    # "yInvert":I
    :cond_1d
    move-object/from16 v0, v16

    move-object/from16 v1, v79

    iput-object v0, v1, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 1970
    move-object/from16 v0, v79

    iput v4, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->fontSize:I

    .line 1972
    if-nez v33, :cond_1e

    if-eqz v43, :cond_24

    .line 1973
    :cond_1e
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move-object/from16 v0, v49

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v6, v7

    move-object/from16 v0, v79

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    .line 1979
    :goto_12
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    mul-int v6, v6, p4

    mul-int/2addr v6, v4

    mul-int v7, p5, v70

    div-int/2addr v6, v7

    move-object/from16 v0, v79

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    .line 1984
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    move-object/from16 v0, v79

    iget v7, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int/2addr v6, v7

    move-object/from16 v0, v83

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    goto/16 :goto_e

    .line 1919
    .restart local v15    # "newGfxFont":Lcom/cerience/reader/pdf/GfxFont;
    :cond_1f
    const/16 v34, 0x0

    goto/16 :goto_f

    .line 1920
    .restart local v34    # "bIsType3":Z
    :cond_20
    const/16 v42, 0x1

    goto/16 :goto_10

    .line 1942
    .restart local v5    # "reflowTextColor":I
    .restart local v10    # "A":I
    .restart local v31    # "D":I
    .restart local v96    # "yInvert":I
    :cond_21
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    if-nez v6, :cond_22

    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x2

    aget v6, v6, v7

    if-eqz v6, :cond_1a

    .line 1943
    :cond_22
    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    move/from16 v0, v31

    if-gt v6, v0, :cond_23

    move-object/from16 v0, v62

    iget-object v6, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v6, v6, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v7, 0x2

    aget v6, v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-le v6, v10, :cond_1a

    .line 1944
    :cond_23
    const/16 v31, 0x64

    move/from16 v10, v31

    goto/16 :goto_11

    .line 1974
    .end local v5    # "reflowTextColor":I
    .end local v10    # "A":I
    .end local v15    # "newGfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v31    # "D":I
    .end local v34    # "bIsType3":Z
    .end local v96    # "yInvert":I
    :cond_24
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x87

    if-lt v6, v7, :cond_25

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0xe1

    if-gt v6, v7, :cond_25

    .line 1975
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move-object/from16 v0, v49

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v6, v7

    move-object/from16 v0, v79

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    goto :goto_12

    .line 1977
    :cond_25
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    move-object/from16 v0, v49

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    sub-int/2addr v6, v7

    move-object/from16 v0, v79

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    goto/16 :goto_12

    .line 1994
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    :cond_26
    if-eqz v43, :cond_27

    .line 1995
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 1996
    goto/16 :goto_c

    :cond_27
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x87

    if-lt v6, v7, :cond_28

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0xe1

    if-gt v6, v7, :cond_28

    .line 1997
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    sub-int v86, v6, v7

    .line 1998
    goto/16 :goto_c

    .line 1999
    :cond_28
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    if-lt v6, v7, :cond_29

    .line 2000
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 2001
    goto/16 :goto_c

    .line 2002
    :cond_29
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 2005
    goto/16 :goto_c

    :cond_2a
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v6, :cond_2f

    .line 2006
    if-eqz v33, :cond_2b

    .line 2007
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    sub-int v86, v6, v7

    .line 2008
    goto/16 :goto_c

    :cond_2b
    if-eqz v43, :cond_2c

    .line 2009
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 2010
    goto/16 :goto_c

    :cond_2c
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0x87

    if-lt v6, v7, :cond_2d

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    const/16 v7, 0xe1

    if-gt v6, v7, :cond_2d

    .line 2011
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    sub-int v86, v6, v7

    .line 2012
    goto/16 :goto_c

    .line 2013
    :cond_2d
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    if-lt v6, v7, :cond_2e

    .line 2014
    move-object/from16 v0, v92

    iget v6, v0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget-object v7, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v7, v7, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 2015
    goto/16 :goto_c

    .line 2016
    :cond_2e
    move-object/from16 v0, v92

    iget-object v6, v0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget v6, v6, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    move-object/from16 v0, v92

    iget v7, v0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    sub-int v86, v6, v7

    .line 2019
    goto/16 :goto_c

    .line 2020
    :cond_2f
    div-int/lit8 v86, v4, 0x2

    goto/16 :goto_c

    .line 2026
    :cond_30
    if-gez v86, :cond_e

    .line 2027
    div-int/lit8 v86, v4, 0x3

    goto/16 :goto_d

    .line 2044
    .end local v35    # "bLastWordInLine":Z
    .end local v36    # "bLineEndsWithHyphen":Z
    .end local v49    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v63    # "numCJKChars":I
    .end local v88    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v92    # "word":Lcom/cerience/reader/blocker/WordObj;
    :cond_31
    move-object/from16 v0, v46

    iget v0, v0, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    move/from16 v77, v0

    goto/16 :goto_6

    .line 2054
    .restart local v41    # "bUnderlined":Z
    .restart local v65    # "numWords":I
    .restart local v77    # "reflowBackgroundColor":I
    .restart local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .restart local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    .restart local v84    # "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .restart local v91    # "underlineStart":I
    .restart local v94    # "wordCount":I
    :cond_32
    if-eqz v84, :cond_42

    .line 2055
    move-object/from16 v83, v84

    .line 2056
    const/16 v84, 0x0

    move/from16 v93, v94

    .line 2060
    .end local v94    # "wordCount":I
    .restart local v93    # "wordCount":I
    :goto_13
    move-object/from16 v0, v83

    iget v4, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    .line 2061
    move-object/from16 v0, v83

    iget v0, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->spaceSize:I

    move/from16 v86, v0

    .line 2062
    const/16 v38, 0x0

    .line 2063
    .local v38, "bNewReflowTextLine":Z
    if-eqz v37, :cond_33

    .line 2064
    const/16 v38, 0x1

    .line 2066
    :cond_33
    # Synthetic table cells carry 0x80 on the first CharObj of each source
    # TextLineObj. Honor that marker as a hard line boundary before width
    # wrapping, rather than concatenating adjacent table cells/lines.
    move-object/from16 v6, v83
    iget-object v6, v6, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    iget-object v6, v6, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;
    iget v6, v6, Lcom/cerience/reader/blocker/CharObj;->flags:I
    and-int/lit16 v6, v6, 0x80
    if-eqz v6, :cond_table_no_forced_line
    const/16 v38, 0x1
    :cond_table_no_forced_line
    if-eqz v37, :cond_34

    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    move/from16 v0, v59

    if-gt v6, v0, :cond_35

    :cond_34
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    sub-int v7, v71, v73

    sub-int v7, v59, v7

    if-le v6, v7, :cond_3a

    .line 2068
    :cond_35
    const/16 v38, 0x1

    .line 2069
    const/16 v40, 0x0

    .line 2070
    .local v40, "bSplitWord":Z
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    move/from16 v0, v59

    if-le v6, v0, :cond_36

    .line 2071
    const/16 v40, 0x1

    .line 2073
    :cond_36
    if-nez v37, :cond_37

    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->numCJKChars:I

    if-lez v6, :cond_37

    .line 2075
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v79

    check-cast v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2076
    .restart local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    sub-int v7, v71, v73

    sub-int v7, v59, v7

    if-ge v6, v7, :cond_37

    .line 2077
    const/16 v40, 0x1

    .line 2078
    const/16 v38, 0x0

    .line 2081
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    :cond_37
    if-eqz v40, :cond_3a

    .line 2084
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v89

    .line 2085
    .local v89, "totalChars":I
    const/16 v48, 0x0

    .line 2086
    .local v48, "charCount":I
    const/16 v30, 0x0

    .line 2087
    .local v30, "CJKCharCount":I
    const/16 v56, -0x1

    .line 2089
    .local v56, "lastCJKCharIndex":I
    if-eqz v38, :cond_43

    .line 2090
    const/16 v51, 0x0

    .line 2092
    .local v51, "charWidthTotal":I
    :goto_14
    move/from16 v0, v48

    move/from16 v1, v89

    if-lt v0, v1, :cond_44

    .line 2105
    :cond_38
    add-int/lit8 v6, v48, -0x1

    move/from16 v0, v56

    if-ge v0, v6, :cond_39

    move/from16 v0, v48

    move/from16 v1, v89

    if-ge v0, v1, :cond_39

    if-lez v56, :cond_39

    .line 2107
    add-int/lit8 v48, v56, 0x1

    .line 2109
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    add-int/lit8 v7, v56, 0x1

    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v79

    check-cast v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2110
    .restart local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v79

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    iget-char v6, v6, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x2e

    if-ne v6, v7, :cond_39

    .line 2112
    add-int/lit8 v48, v48, 0x1

    .line 2116
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    :cond_39
    new-instance v84, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;

    .end local v84    # "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    invoke-direct/range {v84 .. v84}, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;-><init>()V

    .line 2117
    .restart local v84    # "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    new-instance v6, Ljava/util/Vector;

    sub-int v7, v89, v48

    invoke-direct {v6, v7}, Ljava/util/Vector;-><init>(I)V

    move-object/from16 v0, v84

    iput-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    .line 2118
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    move-object/from16 v0, v84

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->maxFontSize:I

    .line 2119
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->spaceSize:I

    move-object/from16 v0, v84

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->spaceSize:I

    .line 2120
    const/4 v6, 0x0

    move-object/from16 v0, v84

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    .line 2121
    move-object/from16 v0, v83

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->numCJKChars:I

    sub-int v6, v6, v30

    move-object/from16 v0, v84

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->numCJKChars:I

    .line 2122
    move/from16 v87, v48

    .line 2123
    .local v87, "temp":I
    :goto_15
    move/from16 v0, v87

    move/from16 v1, v89

    if-lt v0, v1, :cond_47

    .line 2131
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move/from16 v0, v48

    invoke-virtual {v6, v0}, Ljava/util/Vector;->setSize(I)V

    .line 2134
    .end local v30    # "CJKCharCount":I
    .end local v40    # "bSplitWord":Z
    .end local v48    # "charCount":I
    .end local v51    # "charWidthTotal":I
    .end local v56    # "lastCJKCharIndex":I
    .end local v87    # "temp":I
    .end local v89    # "totalChars":I
    :cond_3a
    if-eqz v38, :cond_41

    .line 2136
    if-eqz v62, :cond_3d

    .line 2137
    move-object/from16 v0, v62

    move/from16 v1, v71

    move/from16 v2, v72

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 2139
    if-nez v82, :cond_3b

    .line 2140
    new-instance v82, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    invoke-direct/range {v82 .. v82}, Lcom/cerience/reader/blocker/ReflowTextLineObj;-><init>()V

    .line 2141
    .restart local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    :cond_3b
    move-object/from16 v0, v82

    move-object/from16 v1, v62

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowTextLineObj;->AddTextObj(Lcom/cerience/reader/render/TextObj;)V

    .line 2142
    if-eqz v41, :cond_3c

    .line 2143
    move-object/from16 v0, v82

    move/from16 v1, v91

    move/from16 v2, v71

    move/from16 v3, v44

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/blocker/ReflowTextLineObj;->AddUnderline(III)V

    .line 2144
    move/from16 v91, v73

    .line 2146
    :cond_3c
    move-object/from16 v0, v78

    move-object/from16 v1, v82

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddReflowTextLine(Lcom/cerience/reader/blocker/ReflowTextLineObj;)V

    .line 2147
    const/16 v82, 0x0

    .line 2148
    const/16 v62, 0x0

    .line 2151
    :cond_3d
    if-eqz v37, :cond_3f

    .line 2152
    move/from16 v0, v72

    move/from16 v1, v74

    if-eq v0, v1, :cond_3e

    .line 2153
    add-int v72, v72, v47

    .line 2154
    :cond_3e
    const/16 v37, 0x0

    .line 2156
    :cond_3f
    mul-int/lit16 v6, v4, 0x87

    div-int/lit8 v57, v6, 0x64

    .line 2157
    .local v57, "lineSpacing":I
    add-int v72, v72, v57

    .line 2158
    add-int v6, v58, v74

    move/from16 v0, v72

    if-le v0, v6, :cond_40

    .line 2159
    if-eqz v54, :cond_48

    .line 2161
    add-int v73, v73, p1

    .line 2162
    add-int v72, v74, v57

    .line 2169
    :cond_40
    :goto_16
    div-int/lit8 v6, v4, 0x4

    sub-int v44, v72, v6

    .line 2170
    move/from16 v71, v73

    .line 2173
    .end local v57    # "lineSpacing":I
    :cond_41
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v64

    .line 2174
    .local v64, "numChars":I
    const/16 v55, 0x0

    .line 2175
    .local v55, "j":I
    :goto_17
    move/from16 v0, v55

    move/from16 v1, v64

    if-lt v0, v1, :cond_49

    .line 2284
    add-int v71, v71, v86

    move/from16 v94, v93

    .end local v93    # "wordCount":I
    .restart local v94    # "wordCount":I
    goto/16 :goto_7

    .line 2058
    .end local v38    # "bNewReflowTextLine":Z
    .end local v55    # "j":I
    .end local v64    # "numChars":I
    :cond_42
    add-int/lit8 v93, v94, 0x1

    .end local v94    # "wordCount":I
    .restart local v93    # "wordCount":I
    move-object/from16 v0, v81

    move/from16 v1, v94

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v83

    .end local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    check-cast v83, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;

    .restart local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    goto/16 :goto_13

    .line 2091
    .restart local v30    # "CJKCharCount":I
    .restart local v38    # "bNewReflowTextLine":Z
    .restart local v40    # "bSplitWord":Z
    .restart local v48    # "charCount":I
    .restart local v56    # "lastCJKCharIndex":I
    .restart local v89    # "totalChars":I
    :cond_43
    sub-int v51, v71, v73

    .line 2092
    .restart local v51    # "charWidthTotal":I
    goto/16 :goto_14

    .line 2093
    :cond_44
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move/from16 v0, v48

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v79

    check-cast v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2094
    .restart local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v6, v6, v51

    move/from16 v0, v59

    if-le v6, v0, :cond_45

    if-gtz v48, :cond_38

    .line 2097
    :cond_45
    move-object/from16 v0, v79

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    iget-char v6, v6, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x3040

    if-lt v6, v7, :cond_46

    .line 2098
    add-int/lit8 v30, v30, 0x1

    .line 2099
    move/from16 v56, v48

    .line 2101
    :cond_46
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v51, v51, v6

    .line 2102
    add-int/lit8 v48, v48, 0x1

    goto/16 :goto_14

    .line 2124
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    .restart local v87    # "temp":I
    :cond_47
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move/from16 v0, v87

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v79

    check-cast v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2125
    .restart local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v84

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move-object/from16 v0, v79

    invoke-virtual {v6, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2126
    move-object/from16 v0, v84

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    move-object/from16 v0, v79

    iget v7, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int/2addr v6, v7

    move-object/from16 v0, v84

    iput v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->width:I

    .line 2127
    add-int/lit8 v87, v87, 0x1

    goto/16 :goto_15

    .line 2163
    .end local v30    # "CJKCharCount":I
    .end local v40    # "bSplitWord":Z
    .end local v48    # "charCount":I
    .end local v51    # "charWidthTotal":I
    .end local v56    # "lastCJKCharIndex":I
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    .end local v87    # "temp":I
    .end local v89    # "totalChars":I
    .restart local v57    # "lineSpacing":I
    :cond_48
    if-eqz v85, :cond_40

    .line 2165
    add-int v74, v74, p2

    .line 2166
    add-int v72, v74, v57

    goto/16 :goto_16

    .line 2176
    .end local v57    # "lineSpacing":I
    .restart local v55    # "j":I
    .restart local v64    # "numChars":I
    :cond_49
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    move/from16 v0, v55

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v79

    check-cast v79, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2178
    .restart local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v79

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v49, v0

    .line 2179
    .restart local v49    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    if-eqz v62, :cond_4a

    move-object/from16 v0, v79

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v0, v16

    if-eq v6, v0, :cond_4d

    .line 2181
    :cond_4a
    if-eqz v62, :cond_4c

    .line 2182
    move-object/from16 v0, v62

    move/from16 v1, v71

    move/from16 v2, v72

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 2184
    if-nez v82, :cond_4b

    .line 2185
    new-instance v82, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    invoke-direct/range {v82 .. v82}, Lcom/cerience/reader/blocker/ReflowTextLineObj;-><init>()V

    .line 2186
    .restart local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    :cond_4b
    move-object/from16 v0, v82

    move-object/from16 v1, v62

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowTextLineObj;->AddTextObj(Lcom/cerience/reader/render/TextObj;)V

    .line 2188
    :cond_4c
    move-object/from16 v0, v79

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v16, v0

    .line 2190
    new-instance v45, Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v6, v4, 0x2

    sub-int v6, v72, v6

    add-int/lit8 v7, v4, 0x4

    move-object/from16 v0, v45

    move/from16 v1, v71

    invoke-direct {v0, v1, v6, v4, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 2191
    .local v45, "bbox":Lcom/cerience/reader/render/XYRect;
    new-instance v62, Lcom/cerience/reader/render/TextObj;

    .end local v62    # "newTextObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v62

    move-object/from16 v1, v45

    move-object/from16 v2, v16

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 2196
    .end local v45    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v62    # "newTextObj":Lcom/cerience/reader/render/TextObj;
    :cond_4d
    if-nez v41, :cond_4e

    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_4e

    .line 2197
    move/from16 v91, v71

    .line 2198
    const/16 v41, 0x1

    .line 2203
    :cond_4e
    mul-int/lit8 v6, v4, 0x3

    div-int/lit8 v6, v6, 0x4

    sub-int v6, v44, v6

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    .line 2204
    div-int/lit8 v6, v4, 0x4

    add-int v6, v6, v44

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    .line 2207
    const/16 v39, 0x0

    .line 2208
    .local v39, "bOutput":Z
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0xb4

    if-lt v6, v7, :cond_51

    .line 2209
    const/16 v32, 0x0

    .line 2210
    .local v32, "bDiacritic":Z
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0xb4

    if-ne v6, v7, :cond_55

    .line 2211
    const/16 v32, 0x1

    .line 2229
    :cond_4f
    :goto_18
    if-eqz v32, :cond_51

    .line 2230
    add-int/lit8 v6, v64, -0x1

    move/from16 v0, v55

    if-ge v0, v6, :cond_50

    .line 2231
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    add-int/lit8 v7, v55, 0x1

    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v80

    check-cast v80, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2233
    .local v80, "reflowCharInfo2":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v80

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v50, v0

    .line 2234
    .local v50, "charObj2":Lcom/cerience/reader/blocker/CharObj;
    move-object/from16 v0, v50

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move-object/from16 v0, v49

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-ge v6, v7, :cond_50

    .line 2236
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    add-int v6, v6, v71

    move-object/from16 v0, v50

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int v75, v6, v7

    .line 2237
    .local v75, "outX":I
    move/from16 v0, v75

    move-object/from16 v1, v49

    iput v0, v1, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    .line 2238
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v6, v6, v75

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    .line 2240
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move-object/from16 v0, v49

    iget-char v7, v0, Lcom/cerience/reader/blocker/CharObj;->glyphValue:C

    move-object/from16 v0, v62

    move/from16 v1, v75

    move/from16 v2, v44

    invoke-virtual {v0, v6, v7, v1, v2}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 2242
    const/16 v39, 0x1

    .line 2245
    .end local v50    # "charObj2":Lcom/cerience/reader/blocker/CharObj;
    .end local v75    # "outX":I
    .end local v80    # "reflowCharInfo2":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    :cond_50
    if-eqz v39, :cond_5c

    const/4 v6, 0x0

    :goto_19
    move-object/from16 v0, p0

    iget-boolean v7, v0, Lcom/cerience/reader/blocker/Blocker;->bPageHasHindiChars:Z

    and-int/2addr v6, v7

    if-eqz v6, :cond_51

    .line 2246
    if-lez v55, :cond_51

    .line 2247
    move-object/from16 v0, v83

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    add-int/lit8 v7, v55, -0x1

    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v80

    check-cast v80, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;

    .line 2249
    .restart local v80    # "reflowCharInfo2":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    move-object/from16 v0, v80

    iget-object v0, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->character:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v50, v0

    .line 2250
    .restart local v50    # "charObj2":Lcom/cerience/reader/blocker/CharObj;
    move-object/from16 v0, v50

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move-object/from16 v0, v49

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-le v6, v7, :cond_51

    .line 2252
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    add-int v6, v6, v71

    move-object/from16 v0, v50

    iget v7, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int v75, v6, v7

    .line 2253
    .restart local v75    # "outX":I
    move/from16 v0, v75

    move-object/from16 v1, v49

    iput v0, v1, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    .line 2254
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v6, v6, v75

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    .line 2256
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move-object/from16 v0, v49

    iget-char v7, v0, Lcom/cerience/reader/blocker/CharObj;->glyphValue:C

    move-object/from16 v0, v62

    move/from16 v1, v75

    move/from16 v2, v44

    invoke-virtual {v0, v6, v7, v1, v2}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 2258
    const/16 v39, 0x1

    .line 2264
    .end local v32    # "bDiacritic":Z
    .end local v50    # "charObj2":Lcom/cerience/reader/blocker/CharObj;
    .end local v75    # "outX":I
    .end local v80    # "reflowCharInfo2":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    :cond_51
    if-nez v39, :cond_52

    .line 2266
    move/from16 v0, v71

    move-object/from16 v1, v49

    iput v0, v1, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    .line 2267
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v6, v6, v71

    move-object/from16 v0, v49

    iput v6, v0, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    .line 2269
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move-object/from16 v0, v49

    iget-char v7, v0, Lcom/cerience/reader/blocker/CharObj;->glyphValue:C

    move-object/from16 v0, v62

    move/from16 v1, v71

    move/from16 v2, v44

    invoke-virtual {v0, v6, v7, v1, v2}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 2270
    move-object/from16 v0, v79

    iget v6, v0, Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;->width:I

    add-int v71, v71, v6

    .line 2273
    :cond_52
    move-object/from16 v0, v49

    iget v6, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_54

    .line 2274
    if-nez v82, :cond_53

    .line 2275
    new-instance v82, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    invoke-direct/range {v82 .. v82}, Lcom/cerience/reader/blocker/ReflowTextLineObj;-><init>()V

    .line 2276
    .restart local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    :cond_53
    move-object/from16 v0, v82

    move/from16 v1, v91

    move/from16 v2, v71

    move/from16 v3, v44

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/blocker/ReflowTextLineObj;->AddUnderline(III)V

    .line 2277
    const/16 v41, 0x0

    .line 2279
    :cond_54
    add-int/lit8 v55, v55, 0x1

    goto/16 :goto_17

    .line 2212
    .restart local v32    # "bDiacritic":Z
    :cond_55
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x2b0

    if-lt v6, v7, :cond_56

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x362

    if-gt v6, v7, :cond_56

    .line 2213
    const/16 v32, 0x1

    .line 2214
    goto/16 :goto_18

    :cond_56
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x901

    if-lt v6, v7, :cond_4f

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x963

    if-gt v6, v7, :cond_4f

    .line 2215
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x901

    if-lt v6, v7, :cond_57

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x903

    if-gt v6, v7, :cond_57

    .line 2216
    const/16 v32, 0x1

    .line 2217
    goto/16 :goto_18

    :cond_57
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x93c

    if-ne v6, v7, :cond_58

    .line 2218
    const/16 v32, 0x1

    .line 2219
    goto/16 :goto_18

    :cond_58
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x941

    if-lt v6, v7, :cond_59

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x948

    if-gt v6, v7, :cond_59

    .line 2220
    const/16 v32, 0x1

    .line 2221
    goto/16 :goto_18

    :cond_59
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x94d

    if-ne v6, v7, :cond_5a

    .line 2222
    const/16 v32, 0x1

    .line 2223
    goto/16 :goto_18

    :cond_5a
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x951

    if-lt v6, v7, :cond_5b

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x954

    if-gt v6, v7, :cond_5b

    .line 2224
    const/16 v32, 0x1

    .line 2225
    goto/16 :goto_18

    :cond_5b
    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x962

    if-lt v6, v7, :cond_4f

    move-object/from16 v0, v49

    iget-char v6, v0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v7, 0x963

    if-gt v6, v7, :cond_4f

    .line 2226
    const/16 v32, 0x1

    goto/16 :goto_18

    .line 2245
    :cond_5c
    const/4 v6, 0x1

    goto/16 :goto_19

    .line 2304
    .end local v4    # "fontSize":I
    .end local v16    # "fontObj":Lcom/cerience/reader/render/FontObj;
    .end local v32    # "bDiacritic":Z
    .end local v38    # "bNewReflowTextLine":Z
    .end local v39    # "bOutput":Z
    .end local v41    # "bUnderlined":Z
    .end local v49    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v55    # "j":I
    .end local v64    # "numChars":I
    .end local v65    # "numWords":I
    .end local v70    # "origFontSize":I
    .end local v77    # "reflowBackgroundColor":I
    .end local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v79    # "reflowCharInfo":Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
    .end local v81    # "reflowInfoTable":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;>;"
    .end local v82    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    .end local v83    # "reflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .end local v84    # "savedReflowWordInfo":Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
    .end local v86    # "spaceSize":I
    .end local v91    # "underlineStart":I
    .end local v93    # "wordCount":I
    :cond_5d
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5e

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/blocker/Blocker;->bNoGraphics:Z

    if-eqz v6, :cond_5f

    :cond_5e
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_8

    .line 2306
    :cond_5f
    if-eqz v76, :cond_60

    move-object/from16 v0, v76

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_60

    .line 2307
    move-object/from16 v0, v76

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move-object/from16 v0, v46

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    if-ne v6, v7, :cond_60

    move-object/from16 v0, v76

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move-object/from16 v0, v46

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    if-ne v6, v7, :cond_60

    .line 2308
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    move-object/from16 v0, v76

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    if-gt v6, v7, :cond_60

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    move-object/from16 v0, v76

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    add-int/lit8 v7, v7, -0x1

    if-lt v6, v7, :cond_60

    .line 2309
    const/16 v37, 0x0

    .line 2315
    :cond_60
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move-object/from16 v0, v46

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int v68, v6, v7

    .line 2316
    .local v68, "oldBlockWidth":I
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    move-object/from16 v0, v46

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int v67, v6, v7

    .line 2317
    .local v67, "oldBlockHeight":I
    move/from16 v61, v68

    .line 2318
    .local v61, "newBlockWidth":I
    move/from16 v60, v67

    .line 2320
    .local v60, "newBlockHeight":I
    move/from16 v0, v68

    move/from16 v1, v59

    if-gt v0, v1, :cond_61

    move/from16 v0, v67

    move/from16 v1, v58

    if-le v0, v1, :cond_62

    .line 2321
    :cond_61
    move/from16 v0, v68

    int-to-float v6, v0

    move/from16 v0, v59

    int-to-float v7, v0

    div-float/2addr v6, v7

    move/from16 v0, v67

    int-to-float v7, v0

    move/from16 v0, v58

    int-to-float v8, v0

    div-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_66

    .line 2323
    move/from16 v61, v59

    .line 2324
    mul-int v6, v67, v59

    div-int v60, v6, v68

    .line 2331
    :cond_62
    :goto_1a
    if-eqz v37, :cond_63

    .line 2332
    move/from16 v0, v72

    move/from16 v1, v74

    if-eq v0, v1, :cond_63

    .line 2333
    add-int v72, v72, v47

    .line 2335
    :cond_63
    add-int v6, v72, v60

    add-int v7, v58, v74

    if-le v6, v7, :cond_64

    .line 2336
    if-eqz v54, :cond_67

    .line 2338
    add-int v73, v73, p1

    .line 2339
    move/from16 v72, v74

    .line 2346
    :cond_64
    :goto_1b
    new-instance v78, Lcom/cerience/reader/blocker/ReflowBlockObj;

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    move-object/from16 v0, v46

    iget v7, v0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    move-object/from16 v0, v78

    invoke-direct {v0, v6, v7}, Lcom/cerience/reader/blocker/ReflowBlockObj;-><init>(II)V

    .line 2348
    .restart local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    sub-int v6, v59, v61

    div-int/lit8 v95, v6, 0x2

    .line 2349
    .local v95, "xOffset":I
    move/from16 v0, v73

    move-object/from16 v1, v78

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 2350
    move/from16 v0, v72

    move-object/from16 v1, v78

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 2351
    add-int v6, v73, v59

    move-object/from16 v0, v78

    iput v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 2352
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    add-int v6, v6, v60

    move-object/from16 v0, v78

    iput v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    .line 2354
    move/from16 v0, v61

    move-object/from16 v1, v78

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    .line 2355
    move/from16 v0, v68

    move-object/from16 v1, v78

    iput v0, v1, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 2356
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    mul-int v6, v6, v61

    div-int v6, v6, v68

    neg-int v6, v6

    move-object/from16 v0, v78

    iget v7, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    add-int v7, v7, v95

    add-int/2addr v6, v7

    move-object/from16 v0, v78

    iput v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    .line 2357
    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    mul-int v6, v6, v61

    div-int v6, v6, v68

    neg-int v6, v6

    move-object/from16 v0, v78

    iget v7, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    add-int/2addr v6, v7

    move-object/from16 v0, v78

    iput v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    .line 2358
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    .line 2359
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    .line 2360
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    .line 2361
    move-object/from16 v0, v78

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move-object/from16 v0, v46

    iput v6, v0, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    .line 2362
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/blocker/Blocker;->reflowBlocks:Ljava/util/Vector;

    move-object/from16 v0, v78

    invoke-virtual {v6, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2364
    move-object/from16 v0, v46

    iget-object v6, v0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v53

    .restart local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_65
    :goto_1c
    invoke-interface/range {v53 .. v53}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_68

    .line 2376
    add-int v72, v72, v60

    goto/16 :goto_8

    .line 2327
    .end local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v95    # "xOffset":I
    :cond_66
    mul-int v6, v68, v58

    div-int v61, v6, v67

    .line 2328
    move/from16 v60, v58

    goto/16 :goto_1a

    .line 2340
    :cond_67
    if-eqz v85, :cond_64

    .line 2342
    add-int v74, v74, p2

    .line 2343
    move/from16 v72, v74

    goto/16 :goto_1b

    .line 2365
    .restart local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .restart local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .restart local v95    # "xOffset":I
    :cond_68
    invoke-interface/range {v53 .. v53}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v66

    .line 2366
    .local v66, "obj":Ljava/lang/Object;
    move-object/from16 v0, v66

    instance-of v6, v0, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v6, :cond_69

    .line 2367
    check-cast v66, Lcom/cerience/reader/blocker/TextLineObj;

    .end local v66    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v78

    move-object/from16 v1, v66

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V

    goto :goto_1c

    .line 2369
    .restart local v66    # "obj":Ljava/lang/Object;
    :cond_69
    move-object/from16 v0, v66

    instance-of v6, v0, Lcom/cerience/reader/blocker/PathColl;

    if-eqz v6, :cond_6a

    .line 2370
    check-cast v66, Lcom/cerience/reader/blocker/PathColl;

    .end local v66    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v78

    move-object/from16 v1, v66

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V

    goto :goto_1c

    .line 2372
    .restart local v66    # "obj":Ljava/lang/Object;
    :cond_6a
    move-object/from16 v0, v66

    instance-of v6, v0, Lcom/cerience/reader/blocker/ImageColl;

    if-eqz v6, :cond_65

    .line 2373
    check-cast v66, Lcom/cerience/reader/blocker/ImageColl;

    .end local v66    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v78

    move-object/from16 v1, v66

    invoke-virtual {v0, v1}, Lcom/cerience/reader/blocker/ReflowBlockObj;->AddImageColl(Lcom/cerience/reader/blocker/ImageColl;)V

    goto :goto_1c

    .line 2382
    .end local v33    # "bHorText":Z
    .end local v37    # "bNewBlock":Z
    .end local v43    # "bVertText":Z
    .end local v46    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v53    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v60    # "newBlockHeight":I
    .end local v61    # "newBlockWidth":I
    .end local v67    # "oldBlockHeight":I
    .end local v68    # "oldBlockWidth":I
    .end local v78    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v95    # "xOffset":I
    :cond_6b
    add-int v6, v72, p3

    goto/16 :goto_3
.end method

.method public makeSearchRects(Ljava/lang/String;ZZZ)Ljava/util/Vector;
    .locals 8
    .param p1, "searchStr"    # Ljava/lang/String;
    .param p2, "caseSensitive"    # Z
    .param p3, "wordOnly"    # Z
    .param p4, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2889
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 2891
    .local v3, "searchResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    const/16 v5, 0x12

    invoke-static {p1, v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 2892
    .local v1, "p":Ljava/util/regex/Pattern;
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharValArray()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 2893
    .local v0, "m":Ljava/util/regex/Matcher;
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_0

    .line 2898
    return-object v3

    .line 2894
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/blocker/Blocker;->getCharObjArray()Ljava/util/Vector;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v7

    invoke-virtual {p0, v5, v6, v7, p4}, Lcom/cerience/reader/blocker/Blocker;->calcSpanRects(Ljava/util/Vector;IIZ)Ljava/util/Vector;

    move-result-object v4

    .line 2895
    .local v4, "spanRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v2, Lcom/cerience/reader/blocker/PageRect;

    const/4 v5, 0x2

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;I)V

    .line 2896
    .local v2, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    invoke-virtual {v3, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public makeTextBlockObjs()V
    .locals 12

    .prologue
    .line 1220
    iget-object v10, p0, Lcom/cerience/reader/blocker/Blocker;->firstTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 1221
    .local v10, "textLine1":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_0
    if-nez v10, :cond_0

    .line 1234
    return-void

    .line 1222
    :cond_0
    iget-object v1, v10, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    if-nez v1, :cond_1

    iget-boolean v1, v10, Lcom/cerience/reader/blocker/TextLineObj;->bInBlock:Z

    if-nez v1, :cond_1

    .line 1224
    new-instance v0, Lcom/cerience/reader/blocker/BlockObj;

    iget v1, v10, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iget v2, v10, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    iget v3, v10, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    iget v4, v10, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    iget v5, v10, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    const/4 v6, -0x1

    const/4 v7, 0x1

    iget v8, v10, Lcom/cerience/reader/blocker/TextLineObj;->direction:I

    iget v9, v10, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/blocker/BlockObj;-><init>(IIIIIIIII)V

    .line 1225
    .local v0, "block":Lcom/cerience/reader/blocker/BlockObj;
    invoke-direct {p0, v0}, Lcom/cerience/reader/blocker/Blocker;->addBlock(Lcom/cerience/reader/blocker/BlockObj;)V

    .line 1226
    move-object v11, v10

    .line 1227
    .local v11, "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :goto_1
    if-nez v11, :cond_2

    .line 1232
    .end local v0    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .end local v11    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_1
    iget-object v10, v10, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_0

    .line 1228
    .restart local v0    # "block":Lcom/cerience/reader/blocker/BlockObj;
    .restart local v11    # "textLine2":Lcom/cerience/reader/blocker/TextLineObj;
    :cond_2
    invoke-virtual {v0, v11}, Lcom/cerience/reader/blocker/BlockObj;->AddTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V

    .line 1229
    iget-object v11, v11, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    goto :goto_1
.end method

.method public recycleObjs()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 153
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 154
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->blocks:Ljava/util/Vector;

    .line 155
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 156
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    .line 157
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 158
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->imageColls:Ljava/util/Vector;

    .line 159
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->charValArray:Ljava/lang/String;

    .line 160
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 162
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->charObjArray:Ljava/util/Vector;

    .line 164
    :cond_0
    iput-object v1, p0, Lcom/cerience/reader/blocker/Blocker;->pageLinks:Ljava/util/Vector;

    .line 165
    return-void
.end method
