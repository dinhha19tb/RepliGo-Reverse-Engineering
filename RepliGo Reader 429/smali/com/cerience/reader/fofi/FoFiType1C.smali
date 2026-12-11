.class public Lcom/cerience/reader/fofi/FoFiType1C;
.super Lcom/cerience/reader/fofi/FoFiBase;
.source "FoFiType1C.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;,
        Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;,
        Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;,
        Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;,
        Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;
    }
.end annotation


# static fields
.field private static final nybChars:[C


# instance fields
.field private charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

.field private charset:[I

.field private encoding:[Ljava/lang/String;

.field private fdSelect:[I

.field private firstOp:Z

.field private gsubrBias:I

.field private gsubrIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

.field private nFDs:I

.field private nHints:I

.field private nOps:I

.field private name:Ljava/lang/String;

.field private nameIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

.field private openPath:Z

.field private ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

.field private privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

.field private stringIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

.field private topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

.field private topDictIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

.field private xLoc:I

.field private xLocStart:I

.field private yLoc:I

.field private yLocStart:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 91
    const/16 v0, 0xf

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/fofi/FoFiType1C;->nybChars:[C

    .line 94
    return-void

    .line 91
    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x2es
        0x65s
        0x65s
        0x20s
        0x2ds
    .end array-data
.end method

.method private constructor <init>([BI)V
    .locals 2
    .param p1, "fileA"    # [B
    .param p2, "lenA"    # I

    .prologue
    const/4 v1, 0x0

    .line 158
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;-><init>([BI)V

    .line 115
    const/16 v0, 0x31

    new-array v0, v0, [Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    .line 159
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->name:Ljava/lang/String;

    .line 160
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    .line 161
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    .line 162
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    .line 163
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    .line 164
    return-void
.end method

.method private buildEncoding()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v14, 0x1

    const/16 v13, 0x100

    .line 542
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->encodingOffset:I

    if-nez v11, :cond_1

    .line 543
    sget-object v11, Lcom/cerience/reader/fofi/FoFiEncodings;->type1StandardEncoding:[Ljava/lang/String;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    .line 589
    :cond_0
    :goto_0
    return-void

    .line 545
    :cond_1
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->encodingOffset:I

    if-ne v11, v14, :cond_2

    .line 546
    sget-object v11, Lcom/cerience/reader/fofi/FoFiEncodings;->type1ExpertEncoding:[Ljava/lang/String;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    goto :goto_0

    .line 549
    :cond_2
    new-array v11, v13, [Ljava/lang/String;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    .line 550
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v13, :cond_5

    .line 553
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v8, v11, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->encodingOffset:I

    .line 554
    .local v8, "pos":I
    add-int/lit8 v9, v8, 0x1

    .end local v8    # "pos":I
    .local v9, "pos":I
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v1

    .line 555
    .local v1, "encFormat":I
    and-int/lit8 v11, v1, 0x7f

    if-nez v11, :cond_7

    .line 556
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v11

    add-int/lit8 v4, v11, 0x1

    .line 557
    .local v4, "nCodes":I
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-le v4, v11, :cond_3

    .line 558
    iget v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    .line 560
    :cond_3
    const/4 v2, 0x1

    move v9, v8

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    :goto_2
    if-lt v2, v4, :cond_6

    .line 579
    .end local v4    # "nCodes":I
    :cond_4
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_0

    .line 580
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v7

    .line 581
    .local v7, "nSups":I
    const/4 v2, 0x0

    move v9, v8

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    :goto_3
    if-ge v2, v7, :cond_0

    .line 582
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v0

    .line 583
    .local v0, "c":I
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v10

    .line 584
    .local v10, "sid":I
    add-int/lit8 v8, v8, 0x2

    .line 585
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    invoke-direct {p0, v10}, Lcom/cerience/reader/fofi/FoFiType1C;->getString(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v0

    .line 581
    add-int/lit8 v2, v2, 0x1

    move v9, v8

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    goto :goto_3

    .line 551
    .end local v0    # "c":I
    .end local v1    # "encFormat":I
    .end local v7    # "nSups":I
    .end local v9    # "pos":I
    .end local v10    # "sid":I
    :cond_5
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v12, v11, v2

    .line 550
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 561
    .restart local v1    # "encFormat":I
    .restart local v4    # "nCodes":I
    .restart local v9    # "pos":I
    :cond_6
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v0

    .line 562
    .restart local v0    # "c":I
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v12, v12, v2

    invoke-direct {p0, v12}, Lcom/cerience/reader/fofi/FoFiType1C;->getString(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v0

    .line 560
    add-int/lit8 v2, v2, 0x1

    move v9, v8

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    goto :goto_2

    .line 564
    .end local v0    # "c":I
    .end local v4    # "nCodes":I
    :cond_7
    and-int/lit8 v11, v1, 0x7f

    if-ne v11, v14, :cond_4

    .line 565
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v6

    .line 566
    .local v6, "nRanges":I
    const/4 v4, 0x1

    .line 567
    .restart local v4    # "nCodes":I
    const/4 v2, 0x0

    move v9, v8

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    :goto_4
    if-ge v2, v6, :cond_4

    .line 568
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v0

    .line 569
    .restart local v0    # "c":I
    add-int/lit8 v9, v8, 0x1

    .end local v8    # "pos":I
    .restart local v9    # "pos":I
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v5

    .line 570
    .local v5, "nLeft":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_5
    if-gt v3, v5, :cond_8

    iget v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v4, v11, :cond_9

    .line 567
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 571
    :cond_9
    if-ge v0, v13, :cond_a

    .line 572
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v12, v12, v4

    invoke-direct {p0, v12}, Lcom/cerience/reader/fofi/FoFiType1C;->getString(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v0

    .line 574
    :cond_a
    add-int/lit8 v4, v4, 0x1

    .line 575
    add-int/lit8 v0, v0, 0x1

    .line 570
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method private cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;
    .locals 32
    .param p1, "offset"    # I
    .param p2, "nBytes"    # I
    .param p3, "subrIdx"    # Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    .param p4, "top"    # Z
    .param p5, "inSubr"    # Z
    .param p6, "pathA"    # Landroid/graphics/Path;
    .param p7, "xOffset"    # I
    .param p8, "yOffset"    # I

    .prologue
    .line 874
    if-eqz p4, :cond_5

    .line 876
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 877
    .local v3, "path":Landroid/graphics/Path;
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 878
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 879
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 880
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 881
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 882
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 883
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    .line 884
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    .line 898
    :cond_0
    :goto_0
    move/from16 v29, p1

    .line 899
    .local v29, "pos":I
    add-int v24, p1, p2

    .line 900
    .local v24, "endPos":I
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    move/from16 v0, v29

    if-lt v0, v8, :cond_1

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    move/from16 v0, v24

    if-le v0, v8, :cond_2

    :cond_1
    move/from16 v24, v29

    .line 901
    :cond_2
    :goto_1
    :sswitch_0
    move/from16 v0, v29

    move/from16 v1, v24

    if-lt v0, v1, :cond_6

    .line 1669
    :cond_3
    :goto_2
    if-eqz p4, :cond_4

    .line 1670
    invoke-virtual {v3}, Landroid/graphics/Path;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1671
    const/4 v3, 0x0

    .line 1675
    :cond_4
    return-object v3

    .line 886
    .end local v3    # "path":Landroid/graphics/Path;
    .end local v24    # "endPos":I
    .end local v29    # "pos":I
    :cond_5
    move-object/from16 v3, p6

    .line 887
    .restart local v3    # "path":Landroid/graphics/Path;
    if-nez p5, :cond_0

    .line 888
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 889
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 890
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 891
    move/from16 v0, p7

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 892
    move/from16 v0, p8

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 893
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    .line 894
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    goto :goto_0

    .line 903
    .restart local v24    # "endPos":I
    .restart local v29    # "pos":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, v29

    and-int/lit16 v0, v8, 0xff

    move/from16 v20, v0

    .line 904
    .local v20, "b0":I
    const/16 v8, 0x20

    move/from16 v0, v20

    if-lt v0, v8, :cond_7

    const/16 v8, 0xf6

    move/from16 v0, v20

    if-gt v0, v8, :cond_7

    .line 905
    add-int/lit8 v29, v29, 0x1

    .line 906
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v28, v8, v9

    .line 907
    .local v28, "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    move/from16 v0, v20

    add-int/lit16 v8, v0, -0x8b

    int-to-float v8, v8

    move-object/from16 v0, v28

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 908
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x31

    if-ge v8, v9, :cond_2

    .line 909
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto :goto_1

    .line 911
    .end local v28    # "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    :cond_7
    const/16 v8, 0x20

    move/from16 v0, v20

    if-ge v0, v8, :cond_5d

    const/16 v8, 0x1c

    move/from16 v0, v20

    if-eq v0, v8, :cond_5d

    .line 912
    add-int/lit8 v29, v29, 0x1

    .line 913
    const/16 v8, 0xc

    move/from16 v0, v20

    if-ne v0, v8, :cond_8

    .line 914
    move/from16 v0, v29

    move/from16 v1, v24

    if-ge v0, v1, :cond_3

    .line 915
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, v29

    and-int/lit16 v8, v8, 0xff

    add-int/lit16 v0, v8, 0xc00

    move/from16 v20, v0

    .line 916
    add-int/lit8 v29, v29, 0x1

    .line 921
    :cond_8
    sparse-switch v20, :sswitch_data_0

    .line 1631
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 923
    :sswitch_1
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_9

    .line 924
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_a

    const/4 v8, 0x1

    :goto_3
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 925
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 927
    :cond_9
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 928
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 924
    :cond_a
    const/4 v8, 0x0

    goto :goto_3

    .line 931
    :sswitch_2
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_b

    .line 932
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_c

    const/4 v8, 0x1

    :goto_4
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 933
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 935
    :cond_b
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 936
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 932
    :cond_c
    const/4 v8, 0x0

    goto :goto_4

    .line 939
    :sswitch_3
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_d

    .line 940
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_11

    const/4 v8, 0x1

    :goto_5
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 941
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 943
    :cond_d
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-eqz v8, :cond_10

    .line 945
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    if-ne v8, v9, :cond_e

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    if-eq v8, v9, :cond_f

    .line 946
    :cond_e
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 948
    :cond_f
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 953
    :cond_10
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 955
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    .line 956
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    .line 957
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 940
    :cond_11
    const/4 v8, 0x0

    goto :goto_5

    .line 960
    :sswitch_4
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x2

    if-lt v8, v9, :cond_12

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x2

    .line 963
    :cond_12
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_13

    .line 964
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 965
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 967
    :cond_13
    const/16 v27, 0x0

    .local v27, "k":I
    :goto_6
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_14

    .line 972
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 973
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 968
    :cond_14
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 969
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 970
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 967
    add-int/lit8 v27, v27, 0x2

    goto :goto_6

    .line 979
    .end local v27    # "k":I
    :sswitch_5
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_15

    .line 980
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 981
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 983
    :cond_15
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_7
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_16

    .line 998
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 999
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 984
    :cond_16
    and-int/lit8 v8, v27, 0x1

    if-nez v8, :cond_18

    .line 985
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v8, v8, v27

    iget v0, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move/from16 v22, v0

    .line 986
    .local v22, "dx":F
    const/4 v8, 0x0

    cmpl-float v8, v22, v8

    if-eqz v8, :cond_17

    .line 987
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    add-float v8, v8, v22

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 988
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 983
    .end local v22    # "dx":F
    :cond_17
    :goto_8
    add-int/lit8 v27, v27, 0x1

    goto :goto_7

    .line 991
    :cond_18
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v8, v8, v27

    iget v0, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move/from16 v23, v0

    .line 992
    .local v23, "dy":F
    const/4 v8, 0x0

    cmpl-float v8, v23, v8

    if-eqz v8, :cond_17

    .line 993
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    add-float v8, v8, v23

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 994
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_8

    .line 1005
    .end local v23    # "dy":F
    .end local v27    # "k":I
    :sswitch_6
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_19

    .line 1006
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1007
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1009
    :cond_19
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_9
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_1a

    .line 1024
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1025
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1010
    :cond_1a
    and-int/lit8 v8, v27, 0x1

    if-nez v8, :cond_1c

    .line 1011
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v8, v8, v27

    iget v0, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move/from16 v23, v0

    .line 1012
    .restart local v23    # "dy":F
    const/4 v8, 0x0

    cmpl-float v8, v23, v8

    if-eqz v8, :cond_1b

    .line 1013
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    add-float v8, v8, v23

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1014
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1009
    .end local v23    # "dy":F
    :cond_1b
    :goto_a
    add-int/lit8 v27, v27, 0x1

    goto :goto_9

    .line 1017
    :cond_1c
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v8, v8, v27

    iget v0, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move/from16 v22, v0

    .line 1018
    .restart local v22    # "dx":F
    const/4 v8, 0x0

    cmpl-float v8, v22, v8

    if-eqz v8, :cond_1b

    .line 1019
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    add-float v8, v8, v22

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1020
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_a

    .line 1028
    .end local v22    # "dx":F
    .end local v27    # "k":I
    :sswitch_7
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x6

    if-lt v8, v9, :cond_1d

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x6

    .line 1031
    :cond_1d
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_1e

    .line 1032
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1033
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1035
    :cond_1e
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_b
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_1f

    .line 1048
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1049
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1036
    :cond_1f
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1037
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1038
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1039
    .local v4, "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1040
    .local v5, "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1041
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1042
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1043
    .local v6, "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1044
    .local v7, "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1045
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1046
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1035
    add-int/lit8 v27, v27, 0x6

    goto/16 :goto_b

    .line 1052
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_8
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x1

    if-lt v8, v9, :cond_2

    .line 1053
    move-object/from16 v0, p3

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    const/16 v9, 0x4d8

    if-ge v8, v9, :cond_20

    const/16 v30, 0x6b

    .line 1054
    .local v30, "subrBias":I
    :goto_c
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v9, v9, -0x1

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v8, v8

    add-int v27, v30, v8

    .line 1055
    .restart local v27    # "k":I
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1057
    :try_start_0
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v31

    .line 1058
    .local v31, "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    move-object/from16 v0, v31

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    move-object/from16 v0, v31

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v8, p0

    move-object/from16 v11, p3

    move-object v14, v3

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 1059
    .end local v31    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :catch_0
    move-exception v8

    goto/16 :goto_1

    .line 1053
    .end local v27    # "k":I
    .end local v30    # "subrBias":I
    :cond_20
    move-object/from16 v0, p3

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    const v9, 0x846c

    if-ge v8, v9, :cond_21

    const/16 v30, 0x46b

    goto :goto_c

    :cond_21
    const v30, 0x8000

    goto :goto_c

    .line 1070
    :sswitch_9
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_22

    .line 1071
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x1

    if-eq v8, v9, :cond_27

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x5

    if-eq v8, v9, :cond_27

    const/4 v8, 0x0

    :goto_d
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1072
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1074
    :cond_22
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-eqz v8, :cond_25

    .line 1075
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    if-ne v8, v9, :cond_23

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    if-eq v8, v9, :cond_24

    .line 1076
    :cond_23
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1078
    :cond_24
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1082
    :cond_25
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x4

    if-ne v8, v9, :cond_26

    .line 1084
    :try_start_1
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v9, v9, -0x4

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v0, v8

    move/from16 v18, v0

    .line 1085
    .local v18, "adx":I
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v9, v9, -0x3

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v0, v8

    move/from16 v19, v0

    .line 1086
    .local v19, "ady":I
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v9, v9, -0x2

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v0, v8

    move/from16 v21, v0

    .line 1087
    .local v21, "bchar":I
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v9, v9, -0x1

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v0, v8

    move/from16 v17, v0

    .line 1089
    .local v17, "achar":I
    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->findStdCharStringIndex(I)I

    move-result v26

    .line 1090
    .local v26, "index":I
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-object/from16 v0, p0

    move/from16 v1, v26

    invoke-direct {v0, v8, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v31

    .line 1091
    .restart local v31    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    move-object/from16 v0, v31

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    move-object/from16 v0, v31

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v8, p0

    move-object/from16 v11, p3

    move-object v14, v3

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    .line 1093
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->findStdCharStringIndex(I)I

    move-result v26

    .line 1094
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-object/from16 v0, p0

    move/from16 v1, v26

    invoke-direct {v0, v8, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v31

    .line 1095
    move-object/from16 v0, v31

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    move-object/from16 v0, v31

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v8, p0

    move-object/from16 v11, p3

    move-object v14, v3

    move/from16 v15, v18

    move/from16 v16, v19

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 1099
    .end local v17    # "achar":I
    .end local v18    # "adx":I
    .end local v19    # "ady":I
    .end local v21    # "bchar":I
    .end local v26    # "index":I
    .end local v31    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :cond_26
    :goto_e
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1071
    :cond_27
    const/4 v8, 0x1

    goto/16 :goto_d

    .line 1103
    :sswitch_a
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_28

    .line 1104
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    if-lez v8, :cond_29

    const/4 v8, 0x1

    :goto_f
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1105
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1107
    :cond_28
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1104
    :cond_29
    const/4 v8, 0x0

    goto :goto_f

    .line 1111
    :sswitch_b
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1115
    :sswitch_c
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_2a

    .line 1116
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_2b

    const/4 v8, 0x1

    :goto_10
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1117
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1119
    :cond_2a
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 1120
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1116
    :cond_2b
    const/4 v8, 0x0

    goto :goto_10

    .line 1124
    :sswitch_d
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_2c

    .line 1125
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_2d

    const/4 v8, 0x1

    :goto_11
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1126
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1128
    :cond_2c
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 1129
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    add-int/lit8 v8, v8, 0x7

    shr-int/lit8 v8, v8, 0x3

    add-int v29, v29, v8

    .line 1130
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1125
    :cond_2d
    const/4 v8, 0x0

    goto :goto_11

    .line 1134
    :sswitch_e
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_2e

    .line 1135
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_2f

    const/4 v8, 0x1

    :goto_12
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1136
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1138
    :cond_2e
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 1139
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    add-int/lit8 v8, v8, 0x7

    shr-int/lit8 v8, v8, 0x3

    add-int v29, v29, v8

    .line 1140
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1135
    :cond_2f
    const/4 v8, 0x0

    goto :goto_12

    .line 1143
    :sswitch_f
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_30

    .line 1144
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_34

    const/4 v8, 0x1

    :goto_13
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1145
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1147
    :cond_30
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-eqz v8, :cond_33

    .line 1148
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    if-ne v8, v9, :cond_31

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    if-eq v8, v9, :cond_32

    .line 1149
    :cond_31
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1151
    :cond_32
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1156
    :cond_33
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1157
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1159
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    .line 1160
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    .line 1161
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1144
    :cond_34
    const/4 v8, 0x0

    goto :goto_13

    .line 1164
    :sswitch_10
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_35

    .line 1165
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_39

    const/4 v8, 0x1

    :goto_14
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1166
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1168
    :cond_35
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-eqz v8, :cond_38

    .line 1169
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    if-ne v8, v9, :cond_36

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    if-eq v8, v9, :cond_37

    .line 1170
    :cond_36
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1172
    :cond_37
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1177
    :cond_38
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1179
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLocStart:I

    .line 1180
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLocStart:I

    .line 1181
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1165
    :cond_39
    const/4 v8, 0x0

    goto :goto_14

    .line 1185
    :sswitch_11
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    if-eqz v8, :cond_3a

    .line 1186
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_3b

    const/4 v8, 0x1

    :goto_15
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->skipGlyphWidth(Z)V

    .line 1187
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->firstOp:Z

    .line 1189
    :cond_3a
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nHints:I

    .line 1190
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1186
    :cond_3b
    const/4 v8, 0x0

    goto :goto_15

    .line 1193
    :sswitch_12
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x8

    if-lt v8, v9, :cond_3c

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x2

    rem-int/lit8 v8, v8, 0x6

    .line 1196
    :cond_3c
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_3d

    .line 1197
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1198
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1200
    :cond_3d
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_16
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x2

    move/from16 v0, v27

    if-lt v0, v8, :cond_3e

    .line 1213
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1214
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1215
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1216
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1217
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1201
    :cond_3e
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1202
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1203
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1204
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1205
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1206
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1207
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1208
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1209
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1210
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1211
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1200
    add-int/lit8 v27, v27, 0x6

    goto/16 :goto_16

    .line 1220
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_13
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x8

    if-lt v8, v9, :cond_3f

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x6

    rem-int/lit8 v8, v8, 0x2

    .line 1223
    :cond_3f
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_40

    .line 1224
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1225
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1227
    :cond_40
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_17
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x6

    move/from16 v0, v27

    if-lt v0, v8, :cond_41

    .line 1232
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1233
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1234
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1235
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1236
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1237
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1238
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1239
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1240
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1241
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1242
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1243
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1244
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1228
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_41
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1229
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1230
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1227
    add-int/lit8 v27, v27, 0x2

    goto/16 :goto_17

    .line 1247
    .end local v27    # "k":I
    :sswitch_14
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x4

    if-lt v8, v9, :cond_42

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_42

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    rem-int/lit8 v8, v8, 0x4

    .line 1250
    :cond_42
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_43

    .line 1251
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1252
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1254
    :cond_43
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x2

    const/4 v9, 0x1

    if-ne v8, v9, :cond_44

    .line 1256
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1257
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1258
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1259
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1260
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1261
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1262
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1263
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1264
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1265
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1266
    const/16 v27, 0x5

    .line 1270
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .restart local v27    # "k":I
    :goto_18
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_45

    .line 1282
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1283
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1268
    .end local v27    # "k":I
    :cond_44
    const/16 v27, 0x0

    .line 1270
    .restart local v27    # "k":I
    goto :goto_18

    .line 1272
    :cond_45
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1273
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1274
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1275
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1276
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1277
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1278
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1279
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1280
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1270
    add-int/lit8 v27, v27, 0x4

    goto/16 :goto_18

    .line 1286
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_15
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x4

    if-lt v8, v9, :cond_46

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_46

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    rem-int/lit8 v8, v8, 0x4

    .line 1289
    :cond_46
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_47

    .line 1290
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1291
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1293
    :cond_47
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x2

    const/4 v9, 0x1

    if-ne v8, v9, :cond_48

    .line 1295
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1296
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1297
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1298
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1299
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1300
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1301
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1302
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1303
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1304
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1305
    const/16 v27, 0x5

    .line 1309
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .restart local v27    # "k":I
    :goto_19
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-lt v0, v8, :cond_49

    .line 1321
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1322
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1307
    .end local v27    # "k":I
    :cond_48
    const/16 v27, 0x0

    .line 1309
    .restart local v27    # "k":I
    goto :goto_19

    .line 1311
    :cond_49
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1312
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1313
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1314
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1315
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1316
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1317
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1318
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1319
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1309
    add-int/lit8 v27, v27, 0x4

    goto/16 :goto_19

    .line 1325
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_16
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x1

    if-lt v8, v9, :cond_2

    .line 1326
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrBias:I

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v10, v10, -0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v9, v9

    add-int v27, v8, v9

    .line 1327
    .restart local v27    # "k":I
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1329
    :try_start_2
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-object/from16 v0, p0

    move/from16 v1, v27

    invoke-direct {v0, v8, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v31

    .line 1330
    .restart local v31    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    move-object/from16 v0, v31

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    move-object/from16 v0, v31

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v8, p0

    move-object/from16 v11, p3

    move-object v14, v3

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;
    :try_end_2
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_1

    .line 1331
    .end local v31    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :catch_1
    move-exception v8

    goto/16 :goto_1

    .line 1339
    .end local v27    # "k":I
    :sswitch_17
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x4

    if-lt v8, v9, :cond_4a

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_4a

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    rem-int/lit8 v8, v8, 0x4

    .line 1342
    :cond_4a
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_4b

    .line 1343
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1344
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1346
    :cond_4b
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_1a
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-ge v0, v8, :cond_4c

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x5

    move/from16 v0, v27

    if-ne v0, v8, :cond_4e

    .line 1371
    :cond_4c
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x5

    move/from16 v0, v27

    if-ne v0, v8, :cond_4d

    .line 1372
    rem-int/lit8 v8, v27, 0x8

    if-nez v8, :cond_50

    .line 1374
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1375
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1376
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1377
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1378
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1379
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1380
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1381
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1382
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1383
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1398
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_4d
    :goto_1b
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1399
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1347
    :cond_4e
    rem-int/lit8 v8, v27, 0x8

    if-nez v8, :cond_4f

    .line 1349
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1350
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1351
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1352
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1353
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1354
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1355
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1356
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1357
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1346
    :goto_1c
    add-int/lit8 v27, v27, 0x4

    goto/16 :goto_1a

    .line 1360
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_4f
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1361
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1362
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1363
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1364
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1365
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1366
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1367
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1368
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto :goto_1c

    .line 1386
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_50
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1387
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1388
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1389
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1390
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1391
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1392
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1393
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1394
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1395
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto/16 :goto_1b

    .line 1402
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_18
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v9, 0x4

    if-lt v8, v9, :cond_51

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    rem-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_51

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x1

    rem-int/lit8 v8, v8, 0x4

    .line 1405
    :cond_51
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_52

    .line 1406
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1407
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1409
    :cond_52
    const/16 v27, 0x0

    .restart local v27    # "k":I
    :goto_1d
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    move/from16 v0, v27

    if-ge v0, v8, :cond_53

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x5

    move/from16 v0, v27

    if-ne v0, v8, :cond_55

    .line 1434
    :cond_53
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, -0x5

    move/from16 v0, v27

    if-ne v0, v8, :cond_54

    .line 1435
    rem-int/lit8 v8, v27, 0x8

    if-nez v8, :cond_57

    .line 1437
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1438
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1439
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1440
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1441
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1442
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1443
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1444
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1445
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1446
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1461
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_54
    :goto_1e
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1462
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1410
    :cond_55
    rem-int/lit8 v8, v27, 0x8

    if-nez v8, :cond_56

    .line 1412
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1413
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1414
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1415
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1416
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1417
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1418
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1419
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1420
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1409
    :goto_1f
    add-int/lit8 v27, v27, 0x4

    goto/16 :goto_1d

    .line 1423
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_56
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1424
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1425
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1426
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1427
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1428
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1429
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1430
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1431
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto :goto_1f

    .line 1449
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :cond_57
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v9, v9, v27

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1450
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1451
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1452
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1453
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1454
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1455
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1456
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1457
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v10, v27, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1458
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto/16 :goto_1e

    .line 1466
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v27    # "k":I
    :sswitch_19
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1491
    :sswitch_1a
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1497
    :sswitch_1b
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_58

    .line 1498
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1499
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1502
    :cond_58
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1503
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1504
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1505
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1506
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1507
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1508
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1509
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1510
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1511
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1512
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1513
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1514
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1515
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    sub-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1516
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1517
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1518
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x6

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1519
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1520
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1521
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1527
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :sswitch_1c
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_59

    .line 1528
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1529
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1531
    :cond_59
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1532
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1533
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1534
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1535
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1536
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1537
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1538
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1539
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1540
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1541
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1542
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x6

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1543
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x7

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1544
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1545
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1546
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x8

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1547
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x9

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1548
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1549
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1550
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0xa

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1551
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0xb

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1552
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1553
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1554
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1560
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :sswitch_1d
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_5a

    .line 1561
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1562
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1565
    :cond_5a
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1566
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1567
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1568
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1569
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1570
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1571
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1572
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1573
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1574
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1575
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1576
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1577
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1578
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x6

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1579
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x7

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1580
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1581
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1582
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x8

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1583
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v11, 0x3

    aget-object v10, v10, v11

    iget v10, v10, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v9, v10

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v11, 0x7

    aget-object v10, v10, v11

    iget v10, v10, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v9, v10

    sub-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1584
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1585
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1586
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1592
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    :sswitch_1e
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    if-nez v8, :cond_5b

    .line 1593
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1594
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    .line 1596
    :cond_5b
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1597
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1598
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1599
    .restart local v4    # "x1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1600
    .restart local v5    # "y1":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1601
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1602
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1603
    .restart local v6    # "x2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1604
    .restart local v7    # "y2":F
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1605
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1606
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1607
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x6

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1608
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x7

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1609
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v4, v8

    .line 1610
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v5, v8

    .line 1611
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x8

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1612
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x9

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1613
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v6, v8

    .line 1614
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v7, v8

    .line 1615
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v9, 0x0

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x2

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x6

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x8

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float v22, v8, v9

    .line 1616
    .restart local v22    # "dx":F
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v9, 0x1

    aget-object v8, v8, v9

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x5

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v10, 0x7

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0x9

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float v23, v8, v9

    .line 1617
    .restart local v23    # "dy":F
    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v8, v8, v9

    if-lez v8, :cond_5c

    .line 1618
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0xa

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1619
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    sub-float v8, v8, v23

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    .line 1624
    :goto_20
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v9, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1625
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1626
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput-boolean v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->openPath:Z

    goto/16 :goto_1

    .line 1621
    :cond_5c
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    int-to-float v8, v8

    sub-float v8, v8, v22

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->xLoc:I

    .line 1622
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    int-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/16 v10, 0xa

    aget-object v9, v9, v10

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-float/2addr v8, v9

    float-to-int v8, v8

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->yLoc:I

    goto :goto_20

    .line 1634
    .end local v4    # "x1":F
    .end local v5    # "y1":F
    .end local v6    # "x2":F
    .end local v7    # "y2":F
    .end local v22    # "dx":F
    .end local v23    # "dy":F
    :cond_5d
    const/16 v8, 0xf7

    move/from16 v0, v20

    if-lt v0, v8, :cond_5e

    const/16 v8, 0xfa

    move/from16 v0, v20

    if-gt v0, v8, :cond_5e

    .line 1635
    add-int/lit8 v29, v29, 0x1

    .line 1636
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v28, v8, v9

    .line 1637
    .restart local v28    # "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    move/from16 v0, v20

    add-int/lit16 v8, v0, -0xf7

    shl-int/lit8 v8, v8, 0x8

    add-int/lit8 v20, v8, 0x6c

    .line 1638
    move/from16 v0, v29

    move/from16 v1, v24

    if-ge v0, v1, :cond_3

    .line 1639
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, v29

    and-int/lit16 v8, v8, 0xff

    add-int v8, v8, v20

    int-to-float v8, v8

    move-object/from16 v0, v28

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 1640
    add-int/lit8 v29, v29, 0x1

    .line 1644
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x31

    if-ge v8, v9, :cond_2

    .line 1645
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1647
    .end local v28    # "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    :cond_5e
    const/16 v8, 0xfb

    move/from16 v0, v20

    if-lt v0, v8, :cond_5f

    const/16 v8, 0xfe

    move/from16 v0, v20

    if-gt v0, v8, :cond_5f

    .line 1648
    add-int/lit8 v29, v29, 0x1

    .line 1649
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v28, v8, v9

    .line 1650
    .restart local v28    # "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    move/from16 v0, v20

    add-int/lit16 v8, v0, -0xfb

    shl-int/lit8 v8, v8, 0x8

    neg-int v8, v8

    add-int/lit8 v20, v8, -0x6c

    .line 1651
    move/from16 v0, v29

    move/from16 v1, v24

    if-ge v0, v1, :cond_3

    .line 1652
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, v29

    and-int/lit16 v8, v8, 0xff

    sub-int v8, v20, v8

    int-to-float v8, v8

    move-object/from16 v0, v28

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 1653
    add-int/lit8 v29, v29, 0x1

    .line 1657
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x31

    if-ge v8, v9, :cond_2

    .line 1658
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_1

    .line 1663
    .end local v28    # "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    :cond_5f
    const/4 v8, 0x1

    :try_start_3
    move-object/from16 v0, p0

    move/from16 v1, v29

    invoke-direct {v0, v1, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getOp(IZ)I
    :try_end_3
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_3 .. :try_end_3} :catch_2

    move-result v29

    goto/16 :goto_1

    .line 1664
    :catch_2
    move-exception v25

    .line 1665
    .local v25, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto/16 :goto_2

    .line 1096
    .end local v25    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    :catch_3
    move-exception v8

    goto/16 :goto_e

    .line 921
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x3 -> :sswitch_2
        0x4 -> :sswitch_3
        0x5 -> :sswitch_4
        0x6 -> :sswitch_5
        0x7 -> :sswitch_6
        0x8 -> :sswitch_7
        0xa -> :sswitch_8
        0xb -> :sswitch_0
        0xe -> :sswitch_9
        0xf -> :sswitch_a
        0x10 -> :sswitch_b
        0x12 -> :sswitch_c
        0x13 -> :sswitch_d
        0x14 -> :sswitch_e
        0x15 -> :sswitch_f
        0x16 -> :sswitch_10
        0x17 -> :sswitch_11
        0x18 -> :sswitch_12
        0x19 -> :sswitch_13
        0x1a -> :sswitch_14
        0x1b -> :sswitch_15
        0x1d -> :sswitch_16
        0x1e -> :sswitch_17
        0x1f -> :sswitch_18
        0xc00 -> :sswitch_19
        0xc03 -> :sswitch_1a
        0xc04 -> :sswitch_1a
        0xc05 -> :sswitch_1a
        0xc08 -> :sswitch_1a
        0xc09 -> :sswitch_1a
        0xc0a -> :sswitch_1a
        0xc0b -> :sswitch_1a
        0xc0c -> :sswitch_1a
        0xc0d -> :sswitch_1a
        0xc0e -> :sswitch_1a
        0xc0f -> :sswitch_1a
        0xc12 -> :sswitch_1a
        0xc14 -> :sswitch_1a
        0xc15 -> :sswitch_1a
        0xc16 -> :sswitch_1a
        0xc17 -> :sswitch_1a
        0xc18 -> :sswitch_1a
        0xc1a -> :sswitch_1a
        0xc1b -> :sswitch_1a
        0xc1c -> :sswitch_1a
        0xc1d -> :sswitch_1a
        0xc1e -> :sswitch_1a
        0xc22 -> :sswitch_1b
        0xc23 -> :sswitch_1c
        0xc24 -> :sswitch_1d
        0xc25 -> :sswitch_1e
    .end sparse-switch
.end method

.method private getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    .locals 5
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 760
    new-instance v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {v0}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;-><init>()V

    .line 761
    .local v0, "idx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    iput p1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->pos:I

    .line 762
    invoke-virtual {p0, p1}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v1

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    .line 763
    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    if-nez v1, :cond_1

    .line 765
    const/4 v1, 0x0

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    .line 766
    add-int/lit8 v1, p1, 0x2

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    .line 781
    :cond_0
    return-object v0

    .line 768
    :cond_1
    add-int/lit8 v1, p1, 0x2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v1

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    .line 769
    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_2

    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    const/4 v2, 0x4

    if-le v1, v2, :cond_3

    .line 770
    :cond_2
    new-instance v1, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v1}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v1

    .line 772
    :cond_3
    add-int/lit8 v1, p1, 0x3

    iget v2, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    add-int/lit8 v2, v2, 0x1

    iget v3, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    .line 773
    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    if-ltz v1, :cond_4

    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt v1, v2, :cond_5

    .line 774
    :cond_4
    new-instance v1, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v1}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v1

    .line 776
    :cond_5
    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    add-int/lit8 v2, p1, 0x3

    iget v3, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    iget v4, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    iget v3, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    invoke-virtual {p0, v2, v3}, Lcom/cerience/reader/fofi/FoFiType1C;->getUVarBE(II)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    .line 777
    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    iget v2, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    if-lt v1, v2, :cond_6

    iget v1, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-le v1, v2, :cond_0

    .line 778
    :cond_6
    new-instance v1, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v1}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v1
.end method

.method private getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    .locals 7
    .param p1, "idx"    # Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    .param p2, "i"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 790
    new-instance v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;-><init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;)V

    .line 791
    .local v2, "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    if-ltz p2, :cond_0

    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    if-lt p2, v3, :cond_1

    .line 792
    :cond_0
    new-instance v3, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v3}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v3

    .line 794
    :cond_1
    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    iget v4, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->pos:I

    add-int/lit8 v4, v4, 0x3

    iget v5, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    mul-int/2addr v5, p2

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    invoke-virtual {p0, v4, v5}, Lcom/cerience/reader/fofi/FoFiType1C;->getUVarBE(II)I

    move-result v4

    add-int v0, v3, v4

    .line 795
    .local v0, "pos0":I
    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    iget v4, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->pos:I

    add-int/lit8 v4, v4, 0x3

    add-int/lit8 v5, p2, 0x1

    iget v6, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    mul-int/2addr v5, v6

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->offSize:I

    invoke-virtual {p0, v4, v5}, Lcom/cerience/reader/fofi/FoFiType1C;->getUVarBE(II)I

    move-result v4

    add-int v1, v3, v4

    .line 796
    .local v1, "pos1":I
    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    if-lt v0, v3, :cond_2

    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    if-gt v0, v3, :cond_2

    .line 797
    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->startPos:I

    if-le v1, v3, :cond_2

    iget v3, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    if-gt v1, v3, :cond_2

    .line 798
    if-ge v1, v0, :cond_3

    .line 799
    :cond_2
    new-instance v3, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v3}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v3

    .line 801
    :cond_3
    iput v0, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    .line 802
    sub-int v3, v1, v0

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    .line 803
    return-object v2
.end method

.method private getOp(IZ)I
    .locals 12
    .param p1, "pos"    # I
    .param p2, "charstring"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 647
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_0

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt p1, v8, :cond_1

    .line 648
    :cond_0
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 650
    :cond_1
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v0, v8, 0xff

    .local v0, "b0":I
    add-int/lit8 p1, p1, 0x1

    .line 651
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v6, v8, v9

    .line 653
    .local v6, "op":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    const/4 v8, 0x1

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    .line 654
    const/4 v8, 0x0

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isFP:Z

    .line 656
    const/16 v8, 0x1c

    if-ne v0, v8, :cond_6

    .line 657
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_2

    add-int/lit8 v8, p1, 0x1

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt v8, v9, :cond_3

    .line 658
    :cond_2
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 660
    :cond_3
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v7, v8, 0xff

    .local v7, "x":I
    add-int/lit8 p1, p1, 0x1

    .line 661
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 662
    const v8, 0x8000

    and-int/2addr v8, v7

    if-eqz v8, :cond_4

    .line 663
    const/high16 v8, -0x10000

    or-int/2addr v7, v8

    .line 665
    :cond_4
    int-to-float v8, v7

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 748
    .end local v7    # "x":I
    :goto_0
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/16 v9, 0x31

    if-ge v8, v9, :cond_5

    .line 749
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 752
    :cond_5
    return p1

    .line 667
    :cond_6
    if-nez p2, :cond_9

    const/16 v8, 0x1d

    if-ne v0, v8, :cond_9

    .line 668
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_7

    add-int/lit8 v8, p1, 0x3

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt v8, v9, :cond_8

    .line 669
    :cond_7
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 671
    :cond_8
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v7, v8, 0xff

    .restart local v7    # "x":I
    add-int/lit8 p1, p1, 0x1

    .line 672
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 673
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 674
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 675
    int-to-float v8, v7

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    goto :goto_0

    .line 677
    .end local v7    # "x":I
    :cond_9
    if-nez p2, :cond_11

    const/16 v8, 0x1e

    if-ne v0, v8, :cond_11

    .line 678
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 680
    .local v2, "buf":Ljava/lang/StringBuffer;
    :cond_a
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_b

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt p1, v8, :cond_c

    .line 681
    :cond_b
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 683
    :cond_c
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v1, v8, 0xff

    .local v1, "b1":I
    add-int/lit8 p1, p1, 0x1

    .line 684
    shr-int/lit8 v4, v1, 0x4

    .line 685
    .local v4, "nyb0":I
    and-int/lit8 v5, v1, 0xf

    .line 686
    .local v5, "nyb1":I
    const/16 v8, 0xf

    if-ne v4, v8, :cond_e

    .line 702
    :cond_d
    :goto_1
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 706
    :goto_2
    const/4 v8, 0x1

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isFP:Z

    goto/16 :goto_0

    .line 689
    :cond_e
    sget-object v8, Lcom/cerience/reader/fofi/FoFiType1C;->nybChars:[C

    aget-char v8, v8, v4

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 690
    const/16 v8, 0xc

    if-ne v4, v8, :cond_f

    .line 691
    const/16 v8, 0x2d

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 693
    :cond_f
    const/16 v8, 0xf

    if-eq v5, v8, :cond_d

    .line 696
    sget-object v8, Lcom/cerience/reader/fofi/FoFiType1C;->nybChars:[C

    aget-char v8, v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 697
    const/16 v8, 0xc

    if-ne v5, v8, :cond_10

    .line 698
    const/16 v8, 0x2d

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 700
    :cond_10
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    const/16 v9, 0x40

    .line 679
    if-lt v8, v9, :cond_a

    goto :goto_1

    .line 703
    :catch_0
    move-exception v3

    .line 704
    .local v3, "exc":Ljava/lang/NumberFormatException;
    const/4 v8, 0x0

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    goto :goto_2

    .line 708
    .end local v1    # "b1":I
    .end local v2    # "buf":Ljava/lang/StringBuffer;
    .end local v3    # "exc":Ljava/lang/NumberFormatException;
    .end local v4    # "nyb0":I
    .end local v5    # "nyb1":I
    :cond_11
    const/16 v8, 0x20

    if-lt v0, v8, :cond_12

    const/16 v8, 0xf6

    if-gt v0, v8, :cond_12

    .line 709
    add-int/lit16 v8, v0, -0x8b

    int-to-float v8, v8

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    goto/16 :goto_0

    .line 711
    :cond_12
    const/16 v8, 0xf7

    if-lt v0, v8, :cond_15

    const/16 v8, 0xfa

    if-gt v0, v8, :cond_15

    .line 712
    add-int/lit16 v8, v0, -0xf7

    shl-int/lit8 v8, v8, 0x8

    add-int/lit8 v8, v8, 0x6c

    int-to-float v8, v8

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 713
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_13

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt p1, v8, :cond_14

    .line 714
    :cond_13
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 716
    :cond_14
    iget v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    int-to-float v9, v9

    add-float/2addr v8, v9

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-int/lit8 p1, p1, 0x1

    .line 718
    goto/16 :goto_0

    :cond_15
    const/16 v8, 0xfb

    if-lt v0, v8, :cond_18

    const/16 v8, 0xfe

    if-gt v0, v8, :cond_18

    .line 719
    add-int/lit16 v8, v0, -0xfb

    shl-int/lit8 v8, v8, 0x8

    neg-int v8, v8

    add-int/lit8 v8, v8, -0x6c

    int-to-float v8, v8

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 720
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_16

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt p1, v8, :cond_17

    .line 721
    :cond_16
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 723
    :cond_17
    iget v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    add-int/lit8 p1, p1, 0x1

    .line 725
    goto/16 :goto_0

    :cond_18
    if-eqz p2, :cond_1b

    const/16 v8, 0xff

    if-ne v0, v8, :cond_1b

    .line 726
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_19

    add-int/lit8 v8, p1, 0x3

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt v8, v9, :cond_1a

    .line 727
    :cond_19
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 729
    :cond_1a
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v7, v8, 0xff

    .restart local v7    # "x":I
    add-int/lit8 p1, p1, 0x1

    .line 730
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 731
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 732
    shl-int/lit8 v8, v7, 0x8

    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v9, v9, p1

    and-int/lit16 v9, v9, 0xff

    or-int v7, v8, v9

    add-int/lit8 p1, p1, 0x1

    .line 733
    int-to-float v8, v7

    float-to-double v8, v8

    const-wide/high16 v10, 0x40f0000000000000L    # 65536.0

    div-double/2addr v8, v10

    double-to-float v8, v8

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 734
    const/4 v8, 0x1

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isFP:Z

    goto/16 :goto_0

    .line 736
    .end local v7    # "x":I
    :cond_1b
    const/16 v8, 0xc

    if-ne v0, v8, :cond_1e

    .line 737
    const/4 v8, 0x0

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    .line 738
    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    if-lt p1, v8, :cond_1c

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lt p1, v8, :cond_1d

    .line 739
    :cond_1c
    new-instance v8, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v8}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v8

    .line 741
    :cond_1d
    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v8, v8, p1

    and-int/lit16 v8, v8, 0xff

    add-int/lit16 v8, v8, 0xc00

    iput v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    add-int/lit8 p1, p1, 0x1

    .line 743
    goto/16 :goto_0

    .line 744
    :cond_1e
    const/4 v8, 0x0

    iput-boolean v8, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    .line 745
    iput v0, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    goto/16 :goto_0
.end method

.method private getString(I)Ljava/lang/String;
    .locals 2
    .param p1, "sid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 811
    const/16 v1, 0x187

    if-ge p1, v1, :cond_0

    .line 812
    sget-object v1, Lcom/cerience/reader/fofi/FoFiEncodings;->type1CStdStrings:[Ljava/lang/String;

    aget-object v1, v1, p1

    .line 816
    :goto_0
    return-object v1

    .line 814
    :cond_0
    add-int/lit16 p1, p1, -0x187

    .line 815
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->stringIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {p0, v1, p1}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v0

    .line 816
    .local v0, "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/fofi/FoFiType1C;->makeString(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public static load(Ljava/lang/String;)Lcom/cerience/reader/fofi/FoFiType1C;
    .locals 4
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 147
    invoke-static {p0}, Lcom/cerience/reader/fofi/FoFiBase;->readFile(Ljava/lang/String;)[B

    move-result-object v1

    .local v1, "fileA":[B
    if-nez v1, :cond_1

    move-object v0, v2

    .line 154
    :cond_0
    :goto_0
    return-object v0

    .line 150
    :cond_1
    new-instance v0, Lcom/cerience/reader/fofi/FoFiType1C;

    array-length v3, v1

    invoke-direct {v0, v1, v3}, Lcom/cerience/reader/fofi/FoFiType1C;-><init>([BI)V

    .line 151
    .local v0, "ff":Lcom/cerience/reader/fofi/FoFiType1C;
    invoke-direct {v0}, Lcom/cerience/reader/fofi/FoFiType1C;->parse()Z

    move-result v3

    if-nez v3, :cond_0

    move-object v0, v2

    .line 152
    goto :goto_0
.end method

.method public static make([BI)Lcom/cerience/reader/fofi/FoFiType1C;
    .locals 2
    .param p0, "fileA"    # [B
    .param p1, "lenA"    # I

    .prologue
    .line 133
    new-instance v0, Lcom/cerience/reader/fofi/FoFiType1C;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/fofi/FoFiType1C;-><init>([BI)V

    .line 134
    .local v0, "ff":Lcom/cerience/reader/fofi/FoFiType1C;
    invoke-direct {v0}, Lcom/cerience/reader/fofi/FoFiType1C;->parse()Z

    move-result v1

    if-nez v1, :cond_0

    .line 135
    const/4 v0, 0x0

    .line 137
    .end local v0    # "ff":Lcom/cerience/reader/fofi/FoFiType1C;
    :cond_0
    return-object v0
.end method

.method private parse()Z
    .locals 11

    .prologue
    const/16 v10, 0xc1e

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 261
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v6, 0x31

    if-lt v2, v6, :cond_2

    .line 267
    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    if-lez v6, :cond_0

    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    aget-byte v6, v6, v4

    if-eq v6, v5, :cond_0

    .line 268
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->buffer:[B

    iget v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferStart:I

    sub-int/2addr v8, v9

    add-int/lit8 v8, v8, -0x1

    invoke-static {v6, v5, v7, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 269
    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    add-int/lit8 v6, v6, -0x1

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->bufferEnd:I

    .line 276
    :cond_0
    const/4 v6, 0x2

    :try_start_0
    invoke-virtual {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v6

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nameIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    .line 277
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nameIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDictIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    .line 278
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDictIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->stringIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    .line 279
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->stringIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->endPos:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    .line 280
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    const/16 v7, 0x4d8

    if-ge v6, v7, :cond_3

    const/16 v6, 0x6b

    :goto_1
    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrBias:I

    .line 285
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nameIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    const/4 v7, 0x0

    invoke-direct {p0, v6, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v3

    .line 286
    .local v3, "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    invoke-virtual {p0, v3}, Lcom/cerience/reader/fofi/FoFiType1C;->makeString(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->name:Ljava/lang/String;

    .line 289
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C;->readTopDict()V

    .line 292
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    if-ne v6, v10, :cond_6

    .line 293
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdArrayOffset:I

    if-nez v6, :cond_5

    .line 294
    const/4 v6, 0x1

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nFDs:I

    .line 295
    const/4 v6, 0x1

    new-array v6, v6, [Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    .line 296
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct {p0, v8, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->readPrivateDict(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    move-result-object v8

    aput-object v8, v6, v7

    .line 315
    :cond_1
    :goto_2
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charStringsOffset:I
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    if-gtz v6, :cond_7

    .line 346
    .end local v3    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :goto_3
    return v4

    .line 262
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    new-instance v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;-><init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;)V

    aput-object v7, v6, v2

    .line 261
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 281
    :cond_3
    :try_start_1
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->gsubrIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    const v7, 0x846c

    if-ge v6, v7, :cond_4

    const/16 v6, 0x46b

    goto :goto_1

    .line 282
    :cond_4
    const v6, 0x8000

    goto :goto_1

    .line 298
    .restart local v3    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :cond_5
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdArrayOffset:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v1

    .line 299
    .local v1, "fdIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    iget v6, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nFDs:I

    .line 300
    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nFDs:I

    new-array v6, v6, [Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    .line 301
    const/4 v2, 0x0

    :goto_4
    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nFDs:I

    if-ge v2, v6, :cond_1

    .line 302
    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v3

    .line 303
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iget v7, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    iget v8, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    invoke-direct {p0, v7, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->readFD(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    move-result-object v7

    aput-object v7, v6, v2

    .line 301
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 309
    .end local v1    # "fdIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :cond_6
    const/4 v6, 0x1

    new-array v6, v6, [Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    .line 310
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateOffset:I

    .line 311
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateSize:I

    .line 310
    invoke-direct {p0, v8, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->readPrivateDict(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    move-result-object v8

    aput-object v8, v6, v7

    goto :goto_2

    .line 334
    .end local v3    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :catch_0
    move-exception v0

    .line 335
    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_3

    .line 318
    .end local v0    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    .restart local v3    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :cond_7
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charStringsOffset:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    .line 319
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->len:I

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    .line 322
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    if-ne v6, v10, :cond_8

    .line 323
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C;->readFDSelect()V

    .line 327
    :cond_8
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C;->readCharset()V

    .line 330
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    const/16 v7, 0xc14

    if-eq v6, v7, :cond_9

    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    if-eq v6, v10, :cond_9

    .line 331
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C;->buildEncoding()V
    :try_end_1
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    .line 338
    :cond_9
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    aget-wide v6, v6, v4

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_a

    .line 340
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    iget-object v8, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v8, v8, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    aget-wide v8, v8, v4

    div-double/2addr v6, v8

    double-to-float v4, v6

    iput v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphBoxHeight:F

    .line 344
    :goto_5
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiType1C;->convertToPaths()V

    move v4, v5

    .line 346
    goto/16 :goto_3

    .line 342
    :cond_a
    const/high16 v4, 0x447a0000    # 1000.0f

    iput v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphBoxHeight:F

    goto :goto_5
.end method

.method private readCharset()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v12, 0x2

    const/4 v11, 0x1

    .line 597
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    if-nez v9, :cond_1

    .line 598
    sget-object v9, Lcom/cerience/reader/fofi/FoFiEncodings;->type1CISOAdobeCharset:[I

    iput-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    .line 638
    :cond_0
    :goto_0
    return-void

    .line 599
    :cond_1
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    if-ne v9, v11, :cond_2

    .line 600
    sget-object v9, Lcom/cerience/reader/fofi/FoFiEncodings;->type1CExpertCharset:[I

    iput-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    goto :goto_0

    .line 601
    :cond_2
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    if-ne v9, v12, :cond_3

    .line 602
    sget-object v9, Lcom/cerience/reader/fofi/FoFiEncodings;->type1CExpertSubsetCharset:[I

    iput-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    goto :goto_0

    .line 604
    :cond_3
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    new-array v9, v9, [I

    iput-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    .line 605
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v3, v9, :cond_4

    .line 608
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v7, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    .line 609
    .local v7, "pos":I
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "pos":I
    .local v8, "pos":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v2

    .line 610
    .local v2, "charsetFormat":I
    if-nez v2, :cond_5

    .line 611
    const/4 v3, 0x1

    move v7, v8

    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    :goto_2
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v3, v9, :cond_0

    .line 612
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v10

    aput v10, v9, v3

    .line 613
    add-int/lit8 v7, v7, 0x2

    .line 611
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 606
    .end local v2    # "charsetFormat":I
    .end local v7    # "pos":I
    :cond_4
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    const/4 v10, 0x0

    aput v10, v9, v3

    .line 605
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 615
    .restart local v2    # "charsetFormat":I
    .restart local v8    # "pos":I
    :cond_5
    if-ne v2, v11, :cond_8

    .line 616
    const/4 v3, 0x1

    move v7, v8

    .line 617
    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    :goto_3
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v3, v9, :cond_0

    .line 618
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v0

    .line 619
    .local v0, "c":I
    add-int/lit8 v7, v7, 0x2

    .line 620
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "pos":I
    .restart local v8    # "pos":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v6

    .line 621
    .local v6, "nLeft":I
    const/4 v5, 0x0

    .local v5, "j":I
    move v4, v3

    .end local v3    # "i":I
    .local v4, "i":I
    move v1, v0

    .end local v0    # "c":I
    .local v1, "c":I
    :goto_4
    if-gt v5, v6, :cond_6

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v4, v9, :cond_7

    :cond_6
    move v3, v4

    .end local v4    # "i":I
    .restart local v3    # "i":I
    move v7, v8

    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    goto :goto_3

    .line 622
    .end local v3    # "i":I
    .end local v7    # "pos":I
    .restart local v4    # "i":I
    .restart local v8    # "pos":I
    :cond_7
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "c":I
    .restart local v0    # "c":I
    aput v1, v9, v4

    .line 621
    add-int/lit8 v5, v5, 0x1

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    move v1, v0

    .end local v0    # "c":I
    .restart local v1    # "c":I
    goto :goto_4

    .line 625
    .end local v1    # "c":I
    .end local v4    # "i":I
    .end local v5    # "j":I
    .end local v6    # "nLeft":I
    .restart local v3    # "i":I
    :cond_8
    if-ne v2, v12, :cond_0

    .line 626
    const/4 v3, 0x1

    move v7, v8

    .line 627
    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    :goto_5
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v3, v9, :cond_0

    .line 628
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v0

    .line 629
    .restart local v0    # "c":I
    add-int/lit8 v7, v7, 0x2

    .line 630
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v6

    .line 631
    .restart local v6    # "nLeft":I
    add-int/lit8 v7, v7, 0x2

    .line 632
    const/4 v5, 0x0

    .restart local v5    # "j":I
    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    move v1, v0

    .end local v0    # "c":I
    .restart local v1    # "c":I
    :goto_6
    if-gt v5, v6, :cond_9

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v4, v9, :cond_a

    :cond_9
    move v3, v4

    .end local v4    # "i":I
    .restart local v3    # "i":I
    goto :goto_5

    .line 633
    .end local v3    # "i":I
    .restart local v4    # "i":I
    :cond_a
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "c":I
    .restart local v0    # "c":I
    aput v1, v9, v4

    .line 632
    add-int/lit8 v5, v5, 0x1

    move v4, v3

    .end local v3    # "i":I
    .restart local v4    # "i":I
    move v1, v0

    .end local v0    # "c":I
    .restart local v1    # "c":I
    goto :goto_6
.end method

.method private readFD(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
    .locals 10
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 417
    const/4 v6, 0x6

    new-array v0, v6, [D

    .line 420
    .local v0, "fontMatrix":[D
    const/4 v1, 0x0

    .line 421
    .local v1, "hasFontMatrix":Z
    const/4 v3, 0x0

    .local v3, "pOffset":I
    move v4, v3

    .line 422
    .local v4, "pSize":I
    move v5, p1

    .line 423
    .local v5, "pos":I
    const/4 v6, 0x0

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 424
    :cond_0
    :goto_0
    add-int v6, p1, p2

    if-lt v5, v6, :cond_2

    .line 447
    :goto_1
    invoke-direct {p0, v3, v4}, Lcom/cerience/reader/fofi/FoFiType1C;->readPrivateDict(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    move-result-object v2

    .line 448
    .local v2, "pDict":Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
    if-eqz v1, :cond_1

    .line 449
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x0

    const/4 v8, 0x0

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 450
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x1

    const/4 v8, 0x1

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 451
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x2

    const/4 v8, 0x2

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 452
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x3

    const/4 v8, 0x3

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 453
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x4

    const/4 v8, 0x4

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 454
    iget-object v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    const/4 v7, 0x5

    const/4 v8, 0x5

    aget-wide v8, v0, v8

    aput-wide v8, v6, v7

    .line 456
    :cond_1
    return-object v2

    .line 425
    .end local v2    # "pDict":Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
    :cond_2
    const/4 v6, 0x0

    invoke-direct {p0, v5, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getOp(IZ)I

    move-result v5

    .line 426
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v7, v7, -0x1

    aget-object v6, v6, v7

    iget-boolean v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    if-nez v6, :cond_0

    .line 427
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v7, v7, -0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    const/16 v7, 0x12

    if-ne v6, v7, :cond_4

    .line 428
    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    const/4 v7, 0x3

    if-ge v6, v7, :cond_3

    .line 430
    new-instance v6, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v6}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v6

    .line 432
    :cond_3
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v4, v6

    .line 433
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v6

    .line 434
    goto :goto_1

    .line 435
    :cond_4
    iget-object v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v7, v7, -0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    const/16 v7, 0xc07

    if-ne v6, v7, :cond_5

    .line 436
    const/4 v6, 0x0

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x0

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 437
    const/4 v6, 0x1

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x1

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 438
    const/4 v6, 0x2

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 439
    const/4 v6, 0x3

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x3

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 440
    const/4 v6, 0x4

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x4

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 441
    const/4 v6, 0x5

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v8, 0x5

    aget-object v7, v7, v8

    iget v7, v7, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v7, v7

    aput-wide v7, v0, v6

    .line 442
    const/4 v1, 0x1

    .line 444
    :cond_5
    const/4 v6, 0x0

    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto/16 :goto_0
.end method

.method private readFDSelect()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    .line 495
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    new-array v9, v9, [I

    iput-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    .line 496
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v9, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdSelectOffset:I

    if-nez v9, :cond_2

    .line 497
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v4, v9, :cond_1

    .line 534
    :cond_0
    return-void

    .line 498
    :cond_1
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    aput v10, v9, v4

    .line 497
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 501
    .end local v4    # "i":I
    :cond_2
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v7, v9, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdSelectOffset:I

    .line 502
    .local v7, "pos":I
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "pos":I
    .local v8, "pos":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v1

    .line 503
    .local v1, "fdSelectFmt":I
    if-nez v1, :cond_3

    .line 504
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    invoke-virtual {p0, v8, v9}, Lcom/cerience/reader/fofi/FoFiType1C;->checkRegion(II)V

    .line 505
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_1
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v4, v9, :cond_0

    .line 506
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    add-int v10, v8, v4

    invoke-virtual {p0, v10}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v10

    aput v10, v9, v4

    .line 505
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 508
    .end local v4    # "i":I
    :cond_3
    const/4 v9, 0x3

    if-ne v1, v9, :cond_7

    .line 509
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v6

    .line 510
    .local v6, "nRanges":I
    add-int/lit8 v7, v8, 0x2

    .line 511
    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v2

    .line 512
    .local v2, "gid0":I
    add-int/lit8 v7, v7, 0x2

    .line 513
    const/4 v4, 0x1

    .restart local v4    # "i":I
    move v8, v7

    .end local v7    # "pos":I
    .restart local v8    # "pos":I
    :goto_2
    if-gt v4, v6, :cond_0

    .line 514
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiType1C;->getU8(I)I

    move-result v0

    .line 515
    .local v0, "fd":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiType1C;->getU16BE(I)I

    move-result v3

    .line 516
    .local v3, "gid1":I
    add-int/lit8 v7, v7, 0x2

    .line 517
    if-gt v2, v3, :cond_4

    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-le v3, v9, :cond_5

    .line 520
    :cond_4
    new-instance v9, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v9}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v9

    .line 522
    :cond_5
    move v5, v2

    .local v5, "j":I
    :goto_3
    if-lt v5, v3, :cond_6

    .line 525
    move v2, v3

    .line 513
    add-int/lit8 v4, v4, 0x1

    move v8, v7

    .end local v7    # "pos":I
    .restart local v8    # "pos":I
    goto :goto_2

    .line 523
    .end local v8    # "pos":I
    .restart local v7    # "pos":I
    :cond_6
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    aput v0, v9, v5

    .line 522
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 529
    .end local v0    # "fd":I
    .end local v2    # "gid0":I
    .end local v3    # "gid1":I
    .end local v4    # "i":I
    .end local v5    # "j":I
    .end local v6    # "nRanges":I
    .end local v7    # "pos":I
    .restart local v8    # "pos":I
    :cond_7
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_4
    iget v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v4, v9, :cond_0

    .line 530
    iget-object v9, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    aput v10, v9, v4

    .line 529
    add-int/lit8 v4, v4, 0x1

    goto :goto_4
.end method

.method private readPrivateDict(II)Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
    .locals 5
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 465
    new-instance v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;-><init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;)V

    .line 466
    .local v0, "pDict":Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
    iput v4, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    .line 469
    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 487
    :cond_0
    return-object v0

    .line 473
    :cond_1
    move v1, p1

    .line 474
    .local v1, "pos":I
    iput v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 475
    :cond_2
    :goto_0
    add-int v2, p1, p2

    if-ge v1, v2, :cond_0

    .line 476
    invoke-direct {p0, v1, v4}, Lcom/cerience/reader/fofi/FoFiType1C;->getOp(IZ)I

    move-result v1

    .line 477
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    iget-boolean v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    if-nez v2, :cond_2

    .line 478
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 479
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v2, v2, v3

    iget v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    packed-switch v2, :pswitch_data_0

    .line 484
    :goto_1
    iput v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto :goto_0

    .line 481
    :pswitch_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v2, v2, v4

    iget v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v2, v2

    add-int/2addr v2, p1

    iput v2, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    goto :goto_1

    .line 479
    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
    .end packed-switch
.end method

.method private readTopDict()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x1

    const-wide/16 v7, 0x0

    const/4 v6, 0x0

    .line 355
    new-instance v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;-><init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;)V

    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    .line 356
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    const/4 v3, -0x1

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    .line 357
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    aput-wide v3, v2, v6

    .line 358
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    aput-wide v7, v2, v9

    .line 359
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    aput-wide v7, v2, v10

    .line 360
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    aput-wide v3, v2, v11

    .line 361
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const/4 v3, 0x4

    aput-wide v7, v2, v3

    .line 362
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const/4 v3, 0x5

    aput-wide v7, v2, v3

    .line 363
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    aput-wide v7, v2, v6

    .line 364
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    aput-wide v7, v2, v9

    .line 365
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    aput-wide v7, v2, v10

    .line 366
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    aput-wide v7, v2, v11

    .line 367
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    .line 368
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->encodingOffset:I

    .line 369
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charStringsOffset:I

    .line 370
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateSize:I

    .line 371
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateOffset:I

    .line 372
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdArrayOffset:I

    .line 373
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iput v6, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdSelectOffset:I

    .line 375
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDictIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {p0, v2, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v1

    .line 376
    .local v1, "topDictPtr":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    iget v0, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    .line 377
    .local v0, "pos":I
    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 378
    :cond_0
    :goto_0
    iget v2, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    iget v3, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    add-int/2addr v2, v3

    if-lt v0, v2, :cond_1

    .line 407
    return-void

    .line 379
    :cond_1
    invoke-direct {p0, v0, v6}, Lcom/cerience/reader/fofi/FoFiType1C;->getOp(IZ)I

    move-result v0

    .line 380
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    iget-boolean v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    if-nez v2, :cond_0

    .line 381
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 382
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    if-gez v2, :cond_2

    .line 383
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v3, v3, v4

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    .line 385
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    aget-object v2, v2, v3

    iget v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    sparse-switch v2, :sswitch_data_0

    .line 404
    :goto_1
    iput v6, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    goto :goto_0

    .line 386
    :sswitch_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v6

    .line 387
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v9

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v9

    .line 388
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v10

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v10

    .line 389
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v11

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v11

    .line 390
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const/4 v3, 0x4

    iget-object v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v5, 0x4

    aget-object v4, v4, v5

    iget v4, v4, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v4, v4

    aput-wide v4, v2, v3

    .line 391
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const/4 v3, 0x5

    iget-object v4, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    const/4 v5, 0x5

    aget-object v4, v4, v5

    iget v4, v4, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v4, v4

    aput-wide v4, v2, v3

    goto :goto_1

    .line 392
    :sswitch_1
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v6

    .line 393
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v9

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v9

    .line 394
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v10

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v10

    .line 395
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v2, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v11

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-double v3, v3

    aput-wide v3, v2, v11

    goto/16 :goto_1

    .line 396
    :sswitch_2
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charsetOffset:I

    goto/16 :goto_1

    .line 397
    :sswitch_3
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->encodingOffset:I

    goto/16 :goto_1

    .line 398
    :sswitch_4
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->charStringsOffset:I

    goto/16 :goto_1

    .line 399
    :sswitch_5
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateSize:I

    .line 400
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v9

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->privateOffset:I

    goto/16 :goto_1

    .line 401
    :sswitch_6
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdArrayOffset:I

    goto/16 :goto_1

    .line 402
    :sswitch_7
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v3, v3, v6

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fdSelectOffset:I

    goto/16 :goto_1

    .line 385
    nop

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_1
        0xf -> :sswitch_2
        0x10 -> :sswitch_3
        0x11 -> :sswitch_4
        0x12 -> :sswitch_5
        0xc07 -> :sswitch_0
        0xc24 -> :sswitch_6
        0xc25 -> :sswitch_7
    .end sparse-switch
.end method

.method private skipGlyphWidth(Z)V
    .locals 5
    .param p1, "useOp"    # Z

    .prologue
    .line 1681
    if-eqz p1, :cond_0

    .line 1682
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    if-lt v0, v3, :cond_1

    .line 1691
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nOps:I

    .line 1693
    .end local v0    # "i":I
    :cond_0
    return-void

    .line 1683
    .restart local v0    # "i":I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    add-int/lit8 v4, v0, -0x1

    aget-object v1, v3, v4

    .line 1684
    .local v1, "op1":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->ops:[Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;

    aget-object v2, v3, v0

    .line 1685
    .local v2, "op2":Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;
    iget-boolean v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    iput-boolean v3, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isNum:Z

    .line 1686
    iget-boolean v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isFP:Z

    iput-boolean v3, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->isFP:Z

    .line 1687
    iget v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    iput v3, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->num:F

    .line 1688
    iget v3, v2, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    iput v3, v1, Lcom/cerience/reader/fofi/FoFiType1C$Type1COp;->op:I

    .line 1682
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public convertToPaths()V
    .locals 4

    .prologue
    .line 842
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphNameTable:[Ljava/lang/String;

    .line 843
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v0, v2, :cond_0

    .line 850
    const/16 v1, 0xff

    .line 851
    .local v1, "maxCharSet":I
    const/4 v0, 0x1

    :goto_1
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v0, v2, :cond_1

    .line 857
    add-int/lit8 v2, v1, 0x1

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charToGlyphTable:[I

    .line 858
    const/4 v0, 0x1

    :goto_2
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v0, v2, :cond_3

    .line 863
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    new-array v2, v2, [Landroid/graphics/Path;

    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPaths:[Landroid/graphics/Path;

    .line 864
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    new-array v2, v2, [Z

    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPathLoaded:[Z

    .line 865
    return-void

    .line 845
    .end local v1    # "maxCharSet":I
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphNameTable:[Ljava/lang/String;

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v3, v3, v0

    invoke-direct {p0, v3}, Lcom/cerience/reader/fofi/FoFiType1C;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 843
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 852
    .restart local v1    # "maxCharSet":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v2, v2, v0

    if-le v2, v1, :cond_2

    .line 853
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v1, v2, v0

    .line 851
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 859
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charToGlyphTable:[I

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v3, v3, v0

    aput v0, v2, v3

    .line 858
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 846
    .end local v1    # "maxCharSet":I
    :catch_0
    move-exception v2

    goto :goto_3
.end method

.method public findStdCharStringIndex(I)I
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 1699
    sget-object v2, Lcom/cerience/reader/fofi/FoFiEncodings;->type1StandardEncoding:[Ljava/lang/String;

    aget-object v1, v2, p1

    .line 1701
    .local v1, "name":Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphNameTable:[Ljava/lang/String;

    array-length v2, v2

    if-lt v0, v2, :cond_1

    .line 1708
    :goto_1
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 1702
    .restart local v0    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v2, v2, v0

    invoke-direct {p0, v2}, Lcom/cerience/reader/fofi/FoFiType1C;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_0

    .line 1701
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1706
    :catch_0
    move-exception v2

    goto :goto_1
.end method

.method public getCIDToGIDMap()[I
    .locals 5

    .prologue
    .line 234
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget v3, v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->firstOp:I

    const/16 v4, 0xc1e

    if-eq v3, v4, :cond_1

    .line 235
    const/4 v1, 0x0

    .line 252
    :cond_0
    return-object v1

    .line 240
    :cond_1
    const/4 v2, 0x0

    .line 241
    .local v2, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-lt v0, v3, :cond_2

    .line 246
    add-int/lit8 v2, v2, 0x1

    .line 247
    new-array v1, v2, [I

    .line 248
    .local v1, "map":[I
    const/4 v3, 0x0

    invoke-static {v1, v3}, Ljava/util/Arrays;->fill([II)V

    .line 249
    const/4 v0, 0x0

    :goto_1
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge v0, v3, :cond_0

    .line 250
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v3, v3, v0

    aput v0, v1, v3

    .line 249
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 242
    .end local v1    # "map":[I
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v3, v3, v0

    if-le v3, v2, :cond_3

    .line 243
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charset:[I

    aget v2, v3, v0

    .line 241
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getEncoding()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->encoding:[Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 214
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->name:Ljava/lang/String;

    return-object v0
.end method

.method public loadGlyphPath(I)V
    .locals 14
    .param p1, "glyphIndex"    # I

    .prologue
    const/4 v13, 0x1

    .line 173
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->nGlyphs:I

    if-ge p1, v0, :cond_1

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    if-eqz v0, :cond_3

    .line 177
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    aget v1, v1, p1

    aget-object v0, v0, v1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    if-eqz v0, :cond_2

    .line 178
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1C;->fdSelect:[I

    aget v1, v1, p1

    aget-object v0, v0, v1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    invoke-direct {p0, v0}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    .line 192
    .local v3, "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->charStringsIdx:Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {p0, v0, p1}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndexVal(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;

    move-result-object v12

    .line 193
    .local v12, "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    iget v1, v12, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    iget v2, v12, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/cerience/reader/fofi/FoFiType1C;->cvtGlyphToPath(IILcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;ZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    move-result-object v11

    .line 197
    .local v11, "path":Landroid/graphics/Path;
    if-eqz v11, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->topDict:Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    const/4 v1, 0x3

    aget-wide v0, v0, v1

    const-wide/16 v4, 0x0

    cmpg-double v0, v0, v4

    if-gez v0, :cond_0

    .line 198
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    .line 199
    .local v10, "mat":Landroid/graphics/Matrix;
    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v10, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 200
    invoke-virtual {v11, v10}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 202
    .end local v10    # "mat":Landroid/graphics/Matrix;
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPaths:[Landroid/graphics/Path;

    aput-object v11, v0, p1
    :try_end_1
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 205
    .end local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    .end local v11    # "path":Landroid/graphics/Path;
    .end local v12    # "val":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    :goto_1
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPathLoaded:[Z

    aput-boolean v13, v0, p1

    .line 207
    :cond_1
    return-void

    .line 180
    :cond_2
    :try_start_2
    new-instance v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {v3}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;-><init>()V

    .line 182
    .restart local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    goto :goto_0

    .line 183
    .end local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    if-eqz v0, :cond_4

    .line 184
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C;->privateDicts:[Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->subrsOffset:I

    invoke-direct {p0, v0}, Lcom/cerience/reader/fofi/FoFiType1C;->getIndex(I)Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    move-result-object v3

    .line 185
    .restart local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    goto :goto_0

    .line 186
    .end local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :cond_4
    new-instance v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {v3}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;-><init>()V
    :try_end_2
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_2 .. :try_end_2} :catch_0

    .restart local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    goto :goto_0

    .line 189
    .end local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    :catch_0
    move-exception v9

    .line 190
    .local v9, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    :try_start_3
    new-instance v3, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;

    invoke-direct {v3}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;-><init>()V
    :try_end_3
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_3 .. :try_end_3} :catch_1

    .restart local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    goto :goto_0

    .line 203
    .end local v3    # "subrIdx":Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
    .end local v9    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method makeString(Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;)Ljava/lang/String;
    .locals 3
    .param p1, "val"    # Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 829
    new-instance v0, Ljava/lang/StringBuffer;

    iget v2, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 830
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->len:I

    if-lt v1, v2, :cond_0

    .line 833
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 831
    :cond_0
    iget v2, p1, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndexVal;->pos:I

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lcom/cerience/reader/fofi/FoFiType1C;->getChar(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 830
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
