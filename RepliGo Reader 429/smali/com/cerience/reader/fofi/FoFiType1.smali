.class public Lcom/cerience/reader/fofi/FoFiType1;
.super Lcom/cerience/reader/fofi/FoFiBase;
.source "FoFiType1.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/fofi/FoFiType1$Type1Op;
    }
.end annotation


# static fields
.field private static final c1:I = 0xce6d

.field private static final c2:I = 0x58bf

.field private static final invalidInt:I = -0x7d01

.field private static final maxStackSize:I = 0x7


# instance fields
.field private bInFlex:Z

.field private charStrings:[[B

.field private encoding:[Ljava/lang/String;

.field private nOps:I

.field private name:Ljava/lang/String;

.field private openPath:Z

.field private ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

.field private parsed:Z

.field private subrs:[[B

.field private tokEnd:I

.field private tokPtr:I

.field private xLoc:I

.field private xLocStart:I

.field private yLoc:I

.field private yLocStart:I


# direct methods
.method constructor <init>([BI)V
    .locals 2
    .param p1, "fileA"    # [B
    .param p2, "lenA"    # I

    .prologue
    const/4 v1, 0x0

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;-><init>([BI)V

    .line 56
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    .line 82
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;

    .line 83
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    .line 84
    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    .line 85
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->parsed:Z

    .line 86
    return-void
.end method

.method private cvtGlyphToPath([BI[[BZZLandroid/graphics/Path;II)Landroid/graphics/Path;
    .locals 31
    .param p1, "buf"    # [B
    .param p2, "bufLength"    # I
    .param p3, "subrs"    # [[B
    .param p4, "top"    # Z
    .param p5, "inSubr"    # Z
    .param p6, "pathA"    # Landroid/graphics/Path;
    .param p7, "xOffset"    # I
    .param p8, "yOffset"    # I

    .prologue
    .line 617
    if-eqz p4, :cond_3

    .line 619
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 620
    .local v4, "path":Landroid/graphics/Path;
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 621
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 622
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 623
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 624
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    .line 625
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    .line 626
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    .line 640
    :cond_0
    :goto_0
    const/16 v24, 0x0

    .line 641
    .local v24, "index":I
    :cond_1
    :goto_1
    :sswitch_0
    move/from16 v0, v24

    move/from16 v1, p2

    if-lt v0, v1, :cond_4

    .line 927
    :goto_2
    if-eqz p4, :cond_2

    .line 928
    invoke-virtual {v4}, Landroid/graphics/Path;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 929
    const/4 v4, 0x0

    .line 933
    :cond_2
    return-object v4

    .line 628
    .end local v4    # "path":Landroid/graphics/Path;
    .end local v24    # "index":I
    :cond_3
    move-object/from16 v4, p6

    .line 629
    .restart local v4    # "path":Landroid/graphics/Path;
    if-nez p5, :cond_0

    .line 630
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 631
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 632
    move/from16 v0, p7

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 633
    move/from16 v0, p8

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 634
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    .line 635
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    .line 636
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    goto :goto_0

    .line 643
    .restart local v24    # "index":I
    :cond_4
    :try_start_0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/fofi/FoFiType1;->getOp([BII)I
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v24

    .line 647
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    iget-boolean v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->isNum:Z

    if-nez v5, :cond_1

    .line 648
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 649
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    aget-object v5, v5, v6

    iget v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->op:I

    sparse-switch v5, :sswitch_data_0

    .line 922
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto :goto_1

    .line 644
    :catch_0
    move-exception v23

    .line 645
    .local v23, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_2

    .line 651
    .end local v23    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    :sswitch_1
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 654
    :sswitch_2
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 657
    :sswitch_3
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-eqz v5, :cond_7

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_7

    .line 659
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    if-ne v5, v6, :cond_5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    if-eq v5, v6, :cond_6

    .line 660
    :cond_5
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 662
    :cond_6
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 667
    :cond_7
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 669
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_8

    .line 670
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    .line 671
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    .line 673
    :cond_8
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 679
    :sswitch_4
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_9

    .line 680
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 681
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 683
    :cond_9
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 684
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 685
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 686
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 692
    :sswitch_5
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_a

    .line 693
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 694
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 696
    :cond_a
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v21, v0

    .line 697
    .local v21, "dx":I
    if-eqz v21, :cond_b

    .line 698
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    add-int v5, v5, v21

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 699
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 701
    :cond_b
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 707
    .end local v21    # "dx":I
    :sswitch_6
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_c

    .line 708
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 709
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 711
    :cond_c
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v22, v0

    .line 712
    .local v22, "dy":I
    if-eqz v22, :cond_d

    .line 713
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    add-int v5, v5, v22

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 714
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 716
    :cond_d
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 722
    .end local v22    # "dy":I
    :sswitch_7
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_e

    .line 723
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 724
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 726
    :cond_e
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 727
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 728
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v27, v0

    .line 729
    .local v27, "x1":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v29, v0

    .line 730
    .local v29, "y1":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x2

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 731
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x3

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 732
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v28, v0

    .line 733
    .local v28, "x2":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v30, v0

    .line 734
    .local v30, "y2":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x4

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 735
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x5

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 736
    move/from16 v0, v27

    int-to-float v5, v0

    move/from16 v0, v29

    int-to-float v6, v0

    move/from16 v0, v28

    int-to-float v7, v0

    move/from16 v0, v30

    int-to-float v8, v0

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v9, v9

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v10, v10

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 737
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 740
    .end local v27    # "x1":I
    .end local v28    # "x2":I
    .end local v29    # "y1":I
    .end local v30    # "y2":I
    :sswitch_8
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-eqz v5, :cond_11

    .line 741
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    if-ne v5, v6, :cond_f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    if-eq v5, v6, :cond_10

    .line 742
    :cond_f
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 744
    :cond_10
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 746
    :cond_11
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 749
    :sswitch_9
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    const/4 v6, 0x1

    if-lt v5, v6, :cond_1

    .line 750
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v25, v0

    .line 751
    .local v25, "k":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 752
    aget-object v6, p3, v25

    aget-object v5, p3, v25

    array-length v7, v5

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v5, p0

    move-object/from16 v8, p3

    move-object v11, v4

    invoke-direct/range {v5 .. v13}, Lcom/cerience/reader/fofi/FoFiType1;->cvtGlyphToPath([BI[[BZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    goto/16 :goto_1

    .line 762
    .end local v25    # "k":I
    :sswitch_a
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 763
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 766
    :sswitch_b
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-eqz v5, :cond_14

    .line 767
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    if-ne v5, v6, :cond_12

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    if-eq v5, v6, :cond_13

    .line 768
    :cond_12
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 770
    :cond_13
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 772
    :cond_14
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 775
    :sswitch_c
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-eqz v5, :cond_17

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_17

    .line 776
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    if-ne v5, v6, :cond_15

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    if-eq v5, v6, :cond_16

    .line 777
    :cond_15
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 779
    :cond_16
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 784
    :cond_17
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 785
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 787
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_18

    .line 788
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    .line 789
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    .line 791
    :cond_18
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 794
    :sswitch_d
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-eqz v5, :cond_1b

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_1b

    .line 795
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    if-ne v5, v6, :cond_19

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    if-eq v5, v6, :cond_1a

    .line 796
    :cond_19
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 798
    :cond_1a
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 803
    :cond_1b
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 805
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    if-nez v5, :cond_1c

    .line 806
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLocStart:I

    .line 807
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLocStart:I

    .line 809
    :cond_1c
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 815
    :sswitch_e
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_1d

    .line 816
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 817
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 820
    :cond_1d
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 821
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v27, v0

    .line 822
    .restart local v27    # "x1":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v29, v0

    .line 823
    .restart local v29    # "y1":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 824
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x2

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 825
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v28, v0

    .line 826
    .restart local v28    # "x2":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v30, v0

    .line 827
    .restart local v30    # "y2":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x3

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 828
    move/from16 v0, v27

    int-to-float v5, v0

    move/from16 v0, v29

    int-to-float v6, v0

    move/from16 v0, v28

    int-to-float v7, v0

    move/from16 v0, v30

    int-to-float v8, v0

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v9, v9

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v10, v10

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 829
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 835
    .end local v27    # "x1":I
    .end local v28    # "x2":I
    .end local v29    # "y1":I
    .end local v30    # "y2":I
    :sswitch_f
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    if-nez v5, :cond_1e

    .line 836
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 837
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->openPath:Z

    .line 840
    :cond_1e
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 841
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v27, v0

    .line 842
    .restart local v27    # "x1":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v29, v0

    .line 843
    .restart local v29    # "y1":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 844
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x2

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 845
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v28, v0

    .line 846
    .restart local v28    # "x2":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move/from16 v30, v0

    .line 847
    .restart local v30    # "y2":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x3

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 848
    move/from16 v0, v27

    int-to-float v5, v0

    move/from16 v0, v29

    int-to-float v6, v0

    move/from16 v0, v28

    int-to-float v7, v0

    move/from16 v0, v30

    int-to-float v8, v0

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v9, v9

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v10, v10

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 849
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 853
    .end local v27    # "x1":I
    .end local v28    # "x2":I
    .end local v29    # "y1":I
    .end local v30    # "y2":I
    :sswitch_10
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 859
    :sswitch_11
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move/from16 v19, v0

    .line 860
    .local v19, "bsb":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x5

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v17, v0

    .line 861
    .local v17, "asb":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x4

    aget-object v5, v5, v6

    iget v15, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    .line 862
    .local v15, "adx":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x3

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v16, v0

    .line 863
    .local v16, "ady":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x2

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v18, v0

    .line 864
    .local v18, "bchar":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    iget v14, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    .line 866
    .local v14, "achar":I
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiType1;->findCharStringIndex(I)I

    move-result v25

    .line 867
    .restart local v25    # "k":I
    if-lez v25, :cond_1f

    .line 868
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v6, v5, v25

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v5, v5, v25

    array-length v7, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v5, p0

    move-object/from16 v8, p3

    move-object v11, v4

    invoke-direct/range {v5 .. v13}, Lcom/cerience/reader/fofi/FoFiType1;->cvtGlyphToPath([BI[[BZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    .line 871
    :cond_1f
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiType1;->findCharStringIndex(I)I

    move-result v25

    .line 872
    if-lez v25, :cond_20

    .line 873
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v6, v5, v25

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v5, v5, v25

    array-length v7, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    add-int v5, v19, v15

    sub-int v12, v5, v17

    move-object/from16 v5, p0

    move-object/from16 v8, p3

    move-object v11, v4

    move/from16 v13, v16

    invoke-direct/range {v5 .. v13}, Lcom/cerience/reader/fofi/FoFiType1;->cvtGlyphToPath([BI[[BZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    .line 875
    :cond_20
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 880
    .end local v14    # "achar":I
    .end local v15    # "adx":I
    .end local v16    # "ady":I
    .end local v17    # "asb":I
    .end local v18    # "bchar":I
    .end local v19    # "bsb":I
    .end local v25    # "k":I
    :sswitch_12
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 883
    :sswitch_13
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 884
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v6, v6, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 885
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 888
    :sswitch_14
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v26, v0

    .line 889
    .local v26, "numerator":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    iget v0, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move/from16 v20, v0

    .line 890
    .local v20, "denominator":I
    if-eqz v20, :cond_21

    .line 891
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    div-int v6, v26, v20

    iput v6, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    .line 895
    :goto_3
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 893
    :cond_21
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    const/4 v6, 0x0

    iput v6, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    goto :goto_3

    .line 898
    .end local v20    # "denominator":I
    .end local v26    # "numerator":I
    :sswitch_15
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    const/4 v6, 0x5

    if-lt v5, v6, :cond_22

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    iget v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    if-nez v5, :cond_22

    .line 899
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 900
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x4

    aget-object v5, v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    iput v6, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    .line 901
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x3

    aget-object v5, v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    iput v6, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    .line 902
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 903
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    goto/16 :goto_1

    .line 904
    :cond_22
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    const/4 v6, 0x2

    if-lt v5, v6, :cond_23

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    iget v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    const/4 v6, 0x3

    if-ge v5, v6, :cond_23

    .line 905
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x2

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    .line 906
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->bInFlex:Z

    goto/16 :goto_1

    .line 908
    :cond_23
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x2

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 912
    :sswitch_16
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 915
    :sswitch_17
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    iget v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->xLoc:I

    .line 916
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    iget v5, v5, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->yLoc:I

    .line 917
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    goto/16 :goto_1

    .line 649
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
        0x9 -> :sswitch_8
        0xa -> :sswitch_9
        0xb -> :sswitch_0
        0xd -> :sswitch_a
        0xe -> :sswitch_b
        0x15 -> :sswitch_c
        0x16 -> :sswitch_d
        0x1e -> :sswitch_e
        0x1f -> :sswitch_f
        0xc00 -> :sswitch_10
        0xc01 -> :sswitch_12
        0xc02 -> :sswitch_12
        0xc06 -> :sswitch_11
        0xc07 -> :sswitch_13
        0xc0c -> :sswitch_14
        0xc10 -> :sswitch_15
        0xc11 -> :sswitch_16
        0xc21 -> :sswitch_17
    .end sparse-switch
.end method

.method private getOp([BII)I
    .locals 8
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 534
    move v1, p2

    .line 535
    .local v1, "newIndex":I
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "newIndex":I
    .local v2, "newIndex":I
    aget-byte v5, p1, v1

    and-int/lit16 v0, v5, 0xff

    .line 536
    .local v0, "b0":I
    new-instance v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    const/4 v5, 0x0

    invoke-direct {v3, v5}, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;-><init>(Lcom/cerience/reader/fofi/FoFiType1$Type1Op;)V

    .line 537
    .local v3, "op":Lcom/cerience/reader/fofi/FoFiType1$Type1Op;
    const/4 v5, 0x1

    iput-boolean v5, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->isNum:Z

    .line 539
    const/16 v5, 0x20

    if-lt v0, v5, :cond_1

    const/16 v5, 0xf6

    if-gt v0, v5, :cond_1

    .line 540
    add-int/lit16 v5, v0, -0x8b

    iput v5, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move v1, v2

    .line 564
    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    :goto_0
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    const/4 v6, 0x7

    if-ge v5, v6, :cond_0

    .line 565
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->ops:[Lcom/cerience/reader/fofi/FoFiType1$Type1Op;

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/cerience/reader/fofi/FoFiType1;->nOps:I

    aput-object v3, v5, v6

    .line 568
    :cond_0
    return v1

    .line 542
    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    :cond_1
    const/16 v5, 0xf7

    if-lt v0, v5, :cond_2

    const/16 v5, 0xfa

    if-gt v0, v5, :cond_2

    .line 543
    add-int/lit16 v5, v0, -0xf7

    shl-int/lit8 v5, v5, 0x8

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x6c

    iput v5, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    goto :goto_0

    .line 545
    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    :cond_2
    const/16 v5, 0xfb

    if-lt v0, v5, :cond_3

    const/16 v5, 0xfe

    if-gt v0, v5, :cond_3

    .line 546
    add-int/lit16 v5, v0, -0xfb

    shl-int/lit8 v5, v5, 0x8

    neg-int v5, v5

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x6c

    iput v5, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    goto :goto_0

    .line 548
    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    :cond_3
    const/16 v5, 0xff

    if-ne v0, v5, :cond_4

    .line 549
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    aget-byte v5, p1, v2

    and-int/lit16 v4, v5, 0xff

    .line 550
    .local v4, "x":I
    shl-int/lit8 v5, v4, 0x8

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    aget-byte v6, p1, v1

    and-int/lit16 v6, v6, 0xff

    or-int v4, v5, v6

    .line 551
    shl-int/lit8 v5, v4, 0x8

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    or-int v4, v5, v6

    .line 552
    shl-int/lit8 v5, v4, 0x8

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    aget-byte v6, p1, v1

    and-int/lit16 v6, v6, 0xff

    or-int v4, v5, v6

    .line 553
    iput v4, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->num:I

    move v1, v2

    .line 555
    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    goto :goto_0

    .end local v1    # "newIndex":I
    .end local v4    # "x":I
    .restart local v2    # "newIndex":I
    :cond_4
    const/16 v5, 0xc

    if-ne v0, v5, :cond_5

    .line 556
    iput-boolean v6, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->isNum:Z

    .line 557
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    add-int/lit16 v5, v5, 0xc00

    iput v5, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->op:I

    goto :goto_0

    .line 560
    .end local v1    # "newIndex":I
    .restart local v2    # "newIndex":I
    :cond_5
    iput-boolean v6, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->isNum:Z

    .line 561
    iput v0, v3, Lcom/cerience/reader/fofi/FoFiType1$Type1Op;->op:I

    move v1, v2

    .end local v2    # "newIndex":I
    .restart local v1    # "newIndex":I
    goto/16 :goto_0
.end method

.method public static load(Ljava/lang/String;)Lcom/cerience/reader/fofi/FoFiType1;
    .locals 3
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    .line 74
    invoke-static {p0}, Lcom/cerience/reader/fofi/FoFiBase;->readFile(Ljava/lang/String;)[B

    move-result-object v0

    .local v0, "fileA":[B
    if-nez v0, :cond_0

    .line 75
    const/4 v1, 0x0

    .line 77
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/cerience/reader/fofi/FoFiType1;

    array-length v2, v0

    invoke-direct {v1, v0, v2}, Lcom/cerience/reader/fofi/FoFiType1;-><init>([BI)V

    goto :goto_0
.end method

.method public static make([BI)Lcom/cerience/reader/fofi/FoFiType1;
    .locals 1
    .param p0, "fileA"    # [B
    .param p1, "lenA"    # I

    .prologue
    .line 67
    new-instance v0, Lcom/cerience/reader/fofi/FoFiType1;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/fofi/FoFiType1;-><init>([BI)V

    return-object v0
.end method


# virtual methods
.method UnencryptBuffer([BIII)[B
    .locals 7
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I
    .param p4, "rndBytes"    # I

    .prologue
    .line 510
    if-le p3, p4, :cond_2

    .line 511
    sub-int v5, p3, p4

    new-array v4, v5, [B

    .line 512
    .local v4, "unencryptedBuf":[B
    const/16 v3, 0x10ea

    .line 513
    .local v3, "r":I
    neg-int v2, p4

    .line 514
    .local v2, "output":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_0
    if-lt v1, p3, :cond_0

    .line 524
    .end local v1    # "j":I
    .end local v2    # "output":I
    .end local v3    # "r":I
    .end local v4    # "unencryptedBuf":[B
    :goto_1
    return-object v4

    .line 515
    .restart local v1    # "j":I
    .restart local v2    # "output":I
    .restart local v3    # "r":I
    .restart local v4    # "unencryptedBuf":[B
    :cond_0
    add-int v5, p2, v1

    aget-byte v5, p1, v5

    and-int/lit16 v0, v5, 0xff

    .line 516
    .local v0, "cipher":I
    if-ltz v2, :cond_1

    .line 517
    shr-int/lit8 v5, v3, 0x8

    xor-int/2addr v5, v0

    int-to-byte v5, v5

    aput-byte v5, v4, v2

    .line 519
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 520
    add-int v5, v0, v3

    const v6, 0xce6d

    mul-int/2addr v5, v6

    add-int/lit16 v3, v5, 0x58bf

    .line 514
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 524
    .end local v0    # "cipher":I
    .end local v1    # "j":I
    .end local v2    # "output":I
    .end local v3    # "r":I
    .end local v4    # "unencryptedBuf":[B
    :cond_2
    const/4 v4, 0x0

    goto :goto_1
.end method

.method cmpBytes(ILjava/lang/String;)Z
    .locals 5
    .param p1, "pos"    # I
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 288
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_1

    .line 296
    const/4 v2, 0x1

    :cond_0
    :goto_1
    return v2

    .line 289
    :cond_1
    add-int v3, p1, v1

    invoke-virtual {p0, v3}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v3

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    if-ne v3, v4, :cond_0

    .line 288
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 293
    :catch_0
    move-exception v0

    .line 294
    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_1
.end method

.method public convertToPaths()V
    .locals 3

    .prologue
    .line 591
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    array-length v1, v1

    iput v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    .line 593
    const/16 v1, 0x100

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    .line 596
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    new-array v1, v1, [Landroid/graphics/Path;

    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphPaths:[Landroid/graphics/Path;

    .line 597
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphPathLoaded:[Z

    .line 598
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    if-lt v0, v1, :cond_0

    .line 601
    return-void

    .line 599
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    aput v0, v1, v0

    .line 598
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public findCharStringIndex(I)I
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 940
    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    aget-object v1, v2, p1

    .line 941
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 942
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphNameTable:[Ljava/lang/String;

    array-length v2, v2

    if-lt v0, v2, :cond_2

    .line 948
    .end local v0    # "i":I
    :cond_0
    const/4 v0, -0x1

    :cond_1
    return v0

    .line 943
    .restart local v0    # "i":I
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphNameTable:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    .line 942
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method findNextLineStart([BII)I
    .locals 4
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I

    .prologue
    const/16 v3, 0xd

    const/16 v2, 0xa

    .line 465
    move v0, p2

    .line 466
    .local v0, "newLineIndex":I
    :goto_0
    if-ge v0, p3, :cond_0

    aget-byte v1, p1, v0

    if-eq v1, v3, :cond_0

    aget-byte v1, p1, v0

    if-ne v1, v2, :cond_2

    .line 469
    :cond_0
    :goto_1
    if-ge v0, p3, :cond_1

    aget-byte v1, p1, v0

    if-eq v1, v3, :cond_3

    aget-byte v1, p1, v0

    if-eq v1, v2, :cond_3

    .line 472
    :cond_1
    return v0

    .line 467
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 470
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method findNextTokenStart([BII)I
    .locals 3
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I

    .prologue
    .line 477
    move v0, p2

    .line 478
    .local v0, "newIndex":I
    :goto_0
    if-ge v0, p3, :cond_0

    aget-byte v1, p1, v0

    const/16 v2, 0x20

    if-eq v1, v2, :cond_1

    aget-byte v1, p1, v0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_1

    .line 481
    :cond_0
    return v0

    .line 479
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method findTokenLength([BII)I
    .locals 3
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I

    .prologue
    .line 486
    move v0, p2

    .line 487
    .local v0, "newIndex":I
    :goto_0
    if-ge v0, p3, :cond_0

    aget-byte v1, p1, v0

    const/16 v2, 0x20

    if-eq v1, v2, :cond_0

    aget-byte v1, p1, v0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    aget-byte v1, p1, v0

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    aget-byte v1, p1, v0

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 490
    :cond_0
    sub-int v1, v0, p2

    return v1

    .line 488
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getEncoding()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 114
    iget-boolean v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->parsed:Z

    if-nez v0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiType1;->parse()V

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    return-object v0
.end method

.method getIntTokenValue([BII)I
    .locals 4
    .param p1, "buf"    # [B
    .param p2, "index"    # I
    .param p3, "tokenLength"    # I

    .prologue
    .line 496
    const/4 v1, 0x0

    .line 497
    .local v1, "value":I
    add-int v0, p2, p3

    .line 498
    .local v0, "maxIndex":I
    :goto_0
    if-lt p2, v0, :cond_0

    .line 506
    .end local v1    # "value":I
    :goto_1
    return v1

    .line 499
    .restart local v1    # "value":I
    :cond_0
    aget-byte v2, p1, p2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_1

    aget-byte v2, p1, p2

    const/16 v3, 0x39

    if-le v2, v3, :cond_2

    .line 500
    :cond_1
    const/16 v1, -0x7d01

    goto :goto_1

    .line 502
    :cond_2
    mul-int/lit8 v2, v1, 0xa

    aget-byte v3, p1, p2

    add-int/lit8 v3, v3, -0x30

    add-int v1, v2, v3

    .line 504
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 106
    iget-boolean v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->parsed:Z

    if-nez v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiType1;->parse()V

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;

    return-object v0
.end method

.method getNextLine(I)I
    .locals 3
    .param p1, "line"    # I

    .prologue
    const/16 v2, 0xd

    const/16 v1, 0xa

    .line 248
    :goto_0
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->buffer:[B

    aget-byte v0, v0, p1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->buffer:[B

    aget-byte v0, v0, p1

    if-ne v0, v2, :cond_3

    .line 251
    :cond_0
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->buffer:[B

    aget-byte v0, v0, p1

    if-ne v0, v2, :cond_1

    .line 252
    add-int/lit8 p1, p1, 0x1

    .line 254
    :cond_1
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->buffer:[B

    aget-byte v0, v0, p1

    if-ne v0, v1, :cond_2

    .line 255
    add-int/lit8 p1, p1, 0x1

    .line 257
    :cond_2
    return p1

    .line 249
    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method getToken()Ljava/lang/String;
    .locals 10

    .prologue
    const/4 v4, 0x0

    const/16 v9, 0x2f

    const/16 v8, 0x20

    const/16 v7, 0x9

    .line 263
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 265
    .local v0, "buf":Ljava/lang/StringBuffer;
    :goto_0
    :try_start_0
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokEnd:I

    if-ge v5, v6, :cond_0

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    if-eq v5, v8, :cond_1

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    if-eq v5, v7, :cond_1

    .line 266
    :cond_0
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokEnd:I

    if-lt v5, v6, :cond_2

    .line 281
    :goto_1
    return-object v4

    .line 265
    :cond_1
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    goto :goto_0

    .line 278
    :catch_0
    move-exception v2

    .line 279
    .local v2, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_1

    .line 269
    .end local v2    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    :cond_2
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    .line 270
    .local v3, "tokPtrStart":I
    :goto_2
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokEnd:I

    if-ge v5, v6, :cond_3

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    if-eq v5, v8, :cond_3

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    if-eq v5, v7, :cond_3

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    const/16 v6, 0xd

    if-eq v5, v6, :cond_3

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_4

    .line 281
    :cond_3
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 271
    :cond_4
    :try_start_1
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v1

    .line 272
    .local v1, "c":C
    const/16 v5, 0x5b

    if-eq v1, v5, :cond_7

    const/16 v5, 0x5d

    if-eq v1, v5, :cond_7

    if-ne v1, v9, :cond_5

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    if-ne v5, v3, :cond_7

    .line 273
    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 270
    :cond_6
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I
    :try_end_1
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 274
    :cond_7
    if-ne v1, v9, :cond_6

    goto :goto_3
.end method

.method public loadGlyphPath(I)V
    .locals 10
    .param p1, "glyphIndex"    # I

    .prologue
    .line 91
    :try_start_0
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->nGlyphs:I

    if-ge p1, v0, :cond_1

    .line 92
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v1, v0, p1

    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    aget-object v0, v0, p1

    array-length v2, v0

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiType1;->subrs:[[B

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/cerience/reader/fofi/FoFiType1;->cvtGlyphToPath([BI[[BZZLandroid/graphics/Path;II)Landroid/graphics/Path;

    move-result-object v9

    .line 95
    .local v9, "path":Landroid/graphics/Path;
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphPaths:[Landroid/graphics/Path;

    aput-object v9, v0, p1

    .line 98
    .end local v9    # "path":Landroid/graphics/Path;
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1;->glyphPathLoaded:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    :cond_1
    :goto_0
    return-void

    .line 100
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method makeString([BII)Ljava/lang/String;
    .locals 3
    .param p1, "buf"    # [B
    .param p2, "bufIndex"    # I
    .param p3, "bufLength"    # I

    .prologue
    .line 578
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p3}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 579
    .local v1, "strBuf":Ljava/lang/StringBuffer;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p3, :cond_0

    .line 582
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 580
    :cond_0
    add-int v2, p2, v0

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 579
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public parse()V
    .locals 24

    .prologue
    .line 125
    const/4 v3, 0x0

    .line 128
    .local v3, "bTypePFB":Z
    const/16 v22, 0x0

    move/from16 v0, v22

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F

    .line 129
    const/4 v11, 0x0

    .line 132
    .local v11, "line":I
    const/16 v22, 0x0

    :try_start_0
    move-object/from16 v0, p0

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v22

    const/16 v23, 0x80

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_0

    .line 133
    const/4 v3, 0x1

    .line 134
    add-int/lit8 v11, v11, 0x6

    .line 139
    :cond_0
    const/4 v9, 0x1

    .local v9, "i":I
    :goto_0
    const/16 v22, 0x64

    move/from16 v0, v22

    if-gt v9, v0, :cond_1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    move/from16 v22, v0

    move/from16 v0, v22

    if-ge v11, v0, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;

    move-object/from16 v22, v0

    if-eqz v22, :cond_4

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F

    move/from16 v22, v0

    const/16 v23, 0x0

    cmpl-float v22, v22, v23

    if-eqz v22, :cond_4

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    move-object/from16 v22, v0

    if-eqz v22, :cond_4

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    move-object/from16 v22, v0

    if-eqz v22, :cond_4

    .line 237
    :cond_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F

    move/from16 v22, v0

    const/16 v23, 0x0

    cmpl-float v22, v22, v23

    if-nez v22, :cond_2

    .line 238
    const/high16 v22, 0x447a0000    # 1000.0f

    move/from16 v0, v22

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F

    .line 241
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    move-object/from16 v22, v0

    if-eqz v22, :cond_3

    .line 242
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->convertToPaths()V

    .line 244
    :cond_3
    const/16 v22, 0x1

    move/from16 v0, v22

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->parsed:Z

    .line 245
    .end local v9    # "i":I
    :goto_1
    return-void

    .line 136
    :catch_0
    move-exception v8

    .line 137
    .local v8, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_1

    .line 141
    .end local v8    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    .restart local v9    # "i":I
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;

    move-object/from16 v22, v0

    if-nez v22, :cond_9

    const-string v22, "/FontName"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-virtual {v0, v11, v1}, Lcom/cerience/reader/fofi/FoFiType1;->cmpBytes(ILjava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_9

    .line 143
    add-int/lit8 v15, v11, 0x9

    .local v15, "p":I
    :goto_2
    :try_start_1
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v22

    const/16 v23, 0x2f

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_7

    .line 144
    add-int/lit8 v15, v15, 0x1

    move/from16 v16, v15

    .line 146
    .local v16, "p2":I
    :goto_3
    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v4

    .line 147
    .local v4, "c":C
    const/16 v22, 0x20

    move/from16 v0, v22

    if-eq v4, v0, :cond_5

    const/16 v22, 0x9

    move/from16 v0, v22

    if-eq v4, v0, :cond_5

    const/16 v22, 0xa

    move/from16 v0, v22

    if-eq v4, v0, :cond_5

    const/16 v22, 0xd

    move/from16 v0, v22

    if-ne v4, v0, :cond_8

    .line 152
    :cond_5
    sub-int v22, v16, v15

    move-object/from16 v0, p0

    move/from16 v1, v22

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/fofi/FoFiType1;->getString(II)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;
    :try_end_1
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 156
    .end local v4    # "c":C
    .end local v16    # "p2":I
    :goto_4
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getNextLine(I)I

    move-result v11

    .line 139
    .end local v15    # "p":I
    :cond_6
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 143
    .restart local v15    # "p":I
    :cond_7
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 150
    .restart local v4    # "c":C
    .restart local v16    # "p2":I
    :cond_8
    add-int/lit8 v16, v16, 0x1

    .line 145
    goto :goto_3

    .line 153
    .end local v4    # "c":C
    .end local v16    # "p2":I
    :catch_1
    move-exception v8

    .line 154
    .restart local v8    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    const/16 v22, 0x0

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->name:Ljava/lang/String;

    goto :goto_4

    .line 158
    .end local v8    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    .end local v15    # "p":I
    :cond_9
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F

    move/from16 v22, v0

    const/16 v23, 0x0

    cmpl-float v22, v22, v23

    if-nez v22, :cond_b

    const-string v22, "/FontMatrix"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-virtual {v0, v11, v1}, Lcom/cerience/reader/fofi/FoFiType1;->cmpBytes(ILjava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_b

    .line 159
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getNextLine(I)I

    move-result v12

    .line 161
    .local v12, "line1":I
    add-int/lit8 v22, v11, 0xb

    :try_start_2
    move/from16 v0, v22

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    .line 162
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiType1;->tokEnd:I

    .line 163
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->getToken()Ljava/lang/String;

    move-result-object v19

    .line 164
    .local v19, "tok":Ljava/lang/String;
    invoke-static/range {v19 .. v19}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 165
    .local v13, "matrix1":D
    const-wide/16 v22, 0x0

    cmpl-double v22, v13, v22

    if-lez v22, :cond_a

    .line 166
    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    div-double v22, v22, v13

    move-wide/from16 v0, v22

    double-to-float v0, v0

    move/from16 v22, v0

    move/from16 v0, v22

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->glyphBoxHeight:F
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    .line 170
    .end local v13    # "matrix1":D
    .end local v19    # "tok":Ljava/lang/String;
    :cond_a
    :goto_6
    move v11, v12

    .line 172
    goto :goto_5

    .end local v12    # "line1":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    move-object/from16 v22, v0

    if-nez v22, :cond_c

    const-string v22, "/Encoding StandardEncoding def"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-virtual {v0, v11, v1}, Lcom/cerience/reader/fofi/FoFiType1;->cmpBytes(ILjava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_c

    .line 173
    sget-object v22, Lcom/cerience/reader/fofi/FoFiEncodings;->type1StandardEncoding:[Ljava/lang/String;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    goto :goto_5

    .line 174
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    move-object/from16 v22, v0

    if-nez v22, :cond_11

    const-string v22, "/Encoding 256 array"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-virtual {v0, v11, v1}, Lcom/cerience/reader/fofi/FoFiType1;->cmpBytes(ILjava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_11

    .line 175
    const/16 v22, 0x100

    move/from16 v0, v22

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    .line 176
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_7
    const/16 v22, 0x100

    move/from16 v0, v22

    if-lt v10, v0, :cond_e

    .line 179
    const/4 v10, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getNextLine(I)I

    move-result v11

    :goto_8
    const/16 v22, 0x12c

    move/from16 v0, v22

    if-ge v10, v0, :cond_6

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    move/from16 v22, v0

    move/from16 v0, v22

    if-ge v11, v0, :cond_6

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getNextLine(I)I

    move-result v12

    .restart local v12    # "line1":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    move/from16 v22, v0

    move/from16 v0, v22

    if-ge v12, v0, :cond_6

    .line 181
    :try_start_3
    move-object/from16 v0, p0

    iput v11, v0, Lcom/cerience/reader/fofi/FoFiType1;->tokPtr:I

    .line 182
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiType1;->tokEnd:I

    .line 183
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->getToken()Ljava/lang/String;

    move-result-object v19

    .line 184
    .restart local v19    # "tok":Ljava/lang/String;
    if-eqz v19, :cond_10

    const-string v22, "dup"

    move-object/from16 v0, v19

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_10

    .line 185
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->getToken()Ljava/lang/String;

    move-result-object v19

    .line 186
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v22

    const/16 v23, 0x2

    move/from16 v0, v22

    move/from16 v1, v23

    if-le v0, v1, :cond_f

    const/16 v22, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v22

    const/16 v23, 0x38

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_f

    const/16 v22, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v22

    const/16 v23, 0x23

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_f

    .line 187
    const/16 v22, 0x2

    move-object/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x8

    invoke-static/range {v22 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    .line 191
    .local v6, "code":I
    :goto_9
    const/16 v22, 0x100

    move/from16 v0, v22

    if-ge v6, v0, :cond_d

    .line 192
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->getToken()Ljava/lang/String;

    move-result-object v19

    .line 193
    if-eqz v19, :cond_d

    const-string v22, "/"

    move-object/from16 v0, v19

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_d

    .line 194
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    move-object/from16 v22, v0

    const/16 v23, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v23

    aput-object v23, v22, v6
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 179
    .end local v6    # "code":I
    .end local v19    # "tok":Ljava/lang/String;
    :cond_d
    :goto_a
    add-int/lit8 v10, v10, 0x1

    move v11, v12

    goto/16 :goto_8

    .line 177
    .end local v12    # "line1":I
    :cond_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->encoding:[Ljava/lang/String;

    move-object/from16 v22, v0

    const/16 v23, 0x0

    aput-object v23, v22, v10

    .line 176
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_7

    .line 189
    .restart local v12    # "line1":I
    .restart local v19    # "tok":Ljava/lang/String;
    :cond_f
    :try_start_4
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .restart local v6    # "code":I
    goto :goto_9

    .line 198
    .end local v6    # "code":I
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/fofi/FoFiType1;->getToken()Ljava/lang/String;

    move-result-object v19

    .line 199
    if-eqz v19, :cond_d

    const-string v22, "def"

    move-object/from16 v0, v19

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3

    move-result v22

    if-eqz v22, :cond_d

    goto/16 :goto_5

    .line 207
    .end local v10    # "j":I
    .end local v12    # "line1":I
    .end local v19    # "tok":Ljava/lang/String;
    :cond_11
    const-string v22, "currentfile eexec"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-virtual {v0, v11, v1}, Lcom/cerience/reader/fofi/FoFiType1;->cmpBytes(ILjava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_14

    .line 210
    if-eqz v3, :cond_12

    const/16 v18, 0x18

    .line 211
    .local v18, "skippedBytes":I
    :goto_b
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->bufferEnd:I

    move/from16 v22, v0

    add-int v23, v11, v18

    sub-int v7, v22, v23

    .line 212
    .local v7, "encryptedDataSize":I
    new-array v0, v7, [B

    move-object/from16 v20, v0

    .line 213
    .local v20, "unencryptedData":[B
    const/16 v21, 0x0

    .line 214
    .local v21, "unencryptedDataSize":I
    add-int v11, v11, v18

    .line 216
    const v17, 0xd971

    .line 217
    .local v17, "r":I
    const/4 v10, 0x0

    .restart local v10    # "j":I
    :goto_c
    if-lt v10, v7, :cond_13

    .line 229
    :goto_d
    if-lez v21, :cond_6

    .line 231
    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move/from16 v2, v21

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/fofi/FoFiType1;->parseUnencrypted([BI)V

    goto/16 :goto_5

    .line 210
    .end local v7    # "encryptedDataSize":I
    .end local v10    # "j":I
    .end local v17    # "r":I
    .end local v18    # "skippedBytes":I
    .end local v20    # "unencryptedData":[B
    .end local v21    # "unencryptedDataSize":I
    :cond_12
    const/16 v18, 0x12

    goto :goto_b

    .line 219
    .restart local v7    # "encryptedDataSize":I
    .restart local v10    # "j":I
    .restart local v17    # "r":I
    .restart local v18    # "skippedBytes":I
    .restart local v20    # "unencryptedData":[B
    .restart local v21    # "unencryptedDataSize":I
    :cond_13
    :try_start_5
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getChar(I)C

    move-result v5

    .line 220
    .local v5, "cipher":I
    add-int/lit8 v11, v11, 0x1

    .line 221
    shr-int/lit8 v22, v17, 0x8

    xor-int v22, v22, v5

    move/from16 v0, v22

    int-to-byte v0, v0

    move/from16 v22, v0

    aput-byte v22, v20, v21
    :try_end_5
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_5 .. :try_end_5} :catch_2

    .line 222
    add-int/lit8 v21, v21, 0x1

    .line 223
    add-int v22, v5, v17

    const v23, 0xce6d

    mul-int v22, v22, v23

    move/from16 v0, v22

    add-int/lit16 v0, v0, 0x58bf

    move/from16 v17, v0

    .line 217
    add-int/lit8 v10, v10, 0x1

    goto :goto_c

    .line 224
    .end local v5    # "cipher":I
    :catch_2
    move-exception v8

    .line 225
    .restart local v8    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    const/16 v21, 0x0

    .line 226
    goto :goto_d

    .line 234
    .end local v7    # "encryptedDataSize":I
    .end local v8    # "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    .end local v10    # "j":I
    .end local v17    # "r":I
    .end local v18    # "skippedBytes":I
    .end local v20    # "unencryptedData":[B
    .end local v21    # "unencryptedDataSize":I
    :cond_14
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/fofi/FoFiType1;->getNextLine(I)I

    move-result v11

    goto/16 :goto_5

    .line 203
    .restart local v10    # "j":I
    .restart local v12    # "line1":I
    :catch_3
    move-exception v22

    goto/16 :goto_a

    .line 168
    .end local v10    # "j":I
    :catch_4
    move-exception v22

    goto/16 :goto_6
.end method

.method parseUnencrypted([BI)V
    .locals 18
    .param p1, "buf"    # [B
    .param p2, "bufLength"    # I

    .prologue
    .line 301
    const/4 v11, 0x4

    .line 302
    .local v11, "rndBytes":I
    const/4 v10, 0x0

    .line 303
    .local v10, "numSubrs":I
    const/4 v9, 0x0

    .line 304
    .local v9, "numCharStrings":I
    const/4 v7, 0x4

    .line 307
    .local v7, "index":I
    const/4 v3, 0x0

    .line 308
    .local v3, "bDone":Z
    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    .line 461
    return-void

    .line 309
    :cond_1
    aget-byte v16, p1, v7

    const/16 v17, 0x25

    move/from16 v0, v16

    move/from16 v1, v17

    if-eq v0, v1, :cond_2

    .line 311
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    move-object/from16 v16, v0

    if-eqz v16, :cond_3

    aget-byte v16, p1, v7

    const/16 v17, 0x65

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3

    add-int/lit8 v16, v7, 0x1

    aget-byte v16, p1, v16

    const/16 v17, 0x6e

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3

    add-int/lit8 v16, v7, 0x2

    aget-byte v16, p1, v16

    const/16 v17, 0x64

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_3

    .line 312
    const/4 v3, 0x1

    .line 456
    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextLineStart([BII)I

    move-result v7

    .line 457
    move/from16 v0, p2

    if-ne v7, v0, :cond_0

    .line 458
    const/4 v3, 0x1

    goto :goto_0

    .line 315
    :cond_3
    const/4 v4, 0x0

    .line 316
    .local v4, "bDoneWithLine":Z
    :cond_4
    :goto_1
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .local v14, "tokenLength":I
    if-lez v14, :cond_2

    if-nez v4, :cond_2

    if-nez v3, :cond_2

    .line 317
    aget-byte v16, p1, v7

    const/16 v17, 0x2f

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_7

    .line 319
    add-int/lit8 v16, v7, 0x1

    aget-byte v16, p1, v16

    const/16 v17, 0x6c

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_9

    add-int/lit8 v16, v7, 0x2

    aget-byte v16, p1, v16

    const/16 v17, 0x65

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_9

    add-int/lit8 v16, v7, 0x3

    aget-byte v16, p1, v16

    const/16 v17, 0x6e

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_9

    add-int/lit8 v16, v7, 0x4

    aget-byte v16, p1, v16

    const/16 v17, 0x49

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_9

    add-int/lit8 v16, v7, 0x5

    aget-byte v16, p1, v16

    const/16 v17, 0x56

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_9

    .line 321
    add-int/lit8 v16, v14, 0x1

    add-int v7, v7, v16

    .line 322
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 323
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 324
    if-lez v14, :cond_6

    .line 325
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v15

    .line 326
    .local v15, "value":I
    const/16 v16, -0x7d01

    move/from16 v0, v16

    if-eq v15, v0, :cond_5

    if-ltz v15, :cond_5

    const/16 v16, 0x4

    move/from16 v0, v16

    if-le v15, v0, :cond_8

    .line 327
    :cond_5
    const/4 v3, 0x1

    .line 332
    .end local v15    # "value":I
    :cond_6
    :goto_2
    const/4 v4, 0x1

    .line 447
    :cond_7
    :goto_3
    if-nez v4, :cond_4

    .line 449
    add-int/2addr v7, v14

    .line 450
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    goto/16 :goto_1

    .line 329
    .restart local v15    # "value":I
    :cond_8
    move v11, v15

    goto :goto_2

    .line 334
    .end local v15    # "value":I
    :cond_9
    add-int/lit8 v16, v7, 0x1

    aget-byte v16, p1, v16

    const/16 v17, 0x53

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    add-int/lit8 v16, v7, 0x2

    aget-byte v16, p1, v16

    const/16 v17, 0x75

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    add-int/lit8 v16, v7, 0x3

    aget-byte v16, p1, v16

    const/16 v17, 0x62

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    add-int/lit8 v16, v7, 0x4

    aget-byte v16, p1, v16

    const/16 v17, 0x72

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    add-int/lit8 v16, v7, 0x5

    aget-byte v16, p1, v16

    const/16 v17, 0x73

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    .line 336
    add-int/lit8 v16, v14, 0x1

    add-int v7, v7, v16

    .line 337
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 338
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 339
    if-lez v14, :cond_b

    .line 340
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v10

    .line 341
    const/16 v16, -0x7d01

    move/from16 v0, v16

    if-eq v10, v0, :cond_a

    if-gez v10, :cond_c

    .line 342
    :cond_a
    const/4 v3, 0x1

    .line 343
    const/4 v10, 0x0

    .line 386
    :cond_b
    const/4 v4, 0x1

    .line 388
    goto :goto_3

    .line 345
    :cond_c
    new-array v0, v10, [[B

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->subrs:[[B

    .line 347
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextLineStart([BII)I

    move-result v7

    .line 348
    const/4 v12, 0x0

    .line 349
    .local v12, "subrCount":I
    const/4 v5, 0x1

    .line 350
    .local v5, "bInSubrs":Z
    :goto_4
    if-ge v12, v10, :cond_b

    if-eqz v5, :cond_b

    .line 351
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 352
    const/16 v16, 0x3

    move/from16 v0, v16

    if-ne v14, v0, :cond_11

    aget-byte v16, p1, v7

    const/16 v17, 0x64

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_11

    add-int/lit8 v16, v7, 0x1

    aget-byte v16, p1, v16

    const/16 v17, 0x75

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_11

    add-int/lit8 v16, v7, 0x2

    aget-byte v16, p1, v16

    const/16 v17, 0x70

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_11

    .line 353
    add-int/lit8 v7, v7, 0x3

    .line 354
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 355
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 356
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v13

    .line 357
    .local v13, "subrIndex":I
    add-int/2addr v7, v14

    .line 358
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 359
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 360
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v8

    .line 361
    .local v8, "numBinaryBytes":I
    const/16 v16, -0x7d01

    move/from16 v0, v16

    if-eq v8, v0, :cond_d

    if-gez v8, :cond_f

    .line 362
    :cond_d
    const/4 v3, 0x1

    .line 382
    .end local v8    # "numBinaryBytes":I
    .end local v13    # "subrIndex":I
    :cond_e
    :goto_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 364
    .restart local v8    # "numBinaryBytes":I
    .restart local v13    # "subrIndex":I
    :cond_f
    add-int/2addr v7, v14

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 366
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v16

    add-int v7, v7, v16

    .line 367
    add-int/lit8 v7, v7, 0x1

    .line 368
    if-ge v13, v10, :cond_10

    .line 369
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->subrs:[[B

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v8, v11}, Lcom/cerience/reader/fofi/FoFiType1;->UnencryptBuffer([BIII)[B

    move-result-object v17

    aput-object v17, v16, v13

    .line 371
    :cond_10
    add-int/2addr v7, v8

    .line 373
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextLineStart([BII)I

    move-result v7

    .line 374
    move/from16 v0, p2

    if-ne v7, v0, :cond_e

    .line 375
    const/4 v5, 0x0

    .line 376
    const/4 v3, 0x1

    .line 379
    goto :goto_5

    .line 380
    .end local v8    # "numBinaryBytes":I
    .end local v13    # "subrIndex":I
    :cond_11
    const/4 v5, 0x0

    goto :goto_5

    .line 388
    .end local v5    # "bInSubrs":Z
    .end local v12    # "subrCount":I
    :cond_12
    add-int/lit8 v16, v7, 0x1

    aget-byte v16, p1, v16

    const/16 v17, 0x43

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x2

    aget-byte v16, p1, v16

    const/16 v17, 0x68

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x3

    aget-byte v16, p1, v16

    const/16 v17, 0x61

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x4

    aget-byte v16, p1, v16

    const/16 v17, 0x72

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x5

    aget-byte v16, p1, v16

    const/16 v17, 0x53

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x6

    aget-byte v16, p1, v16

    const/16 v17, 0x74

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    .line 389
    add-int/lit8 v16, v7, 0x7

    aget-byte v16, p1, v16

    const/16 v17, 0x72

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x8

    aget-byte v16, p1, v16

    const/16 v17, 0x69

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0x9

    aget-byte v16, p1, v16

    const/16 v17, 0x6e

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0xa

    aget-byte v16, p1, v16

    const/16 v17, 0x67

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    add-int/lit8 v16, v7, 0xb

    aget-byte v16, p1, v16

    const/16 v17, 0x73

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1b

    .line 391
    add-int/lit8 v16, v14, 0x1

    add-int v7, v7, v16

    .line 393
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 394
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 395
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v9

    .line 396
    const/16 v16, -0x7d01

    move/from16 v0, v16

    if-eq v9, v0, :cond_13

    if-ltz v9, :cond_13

    const/16 v16, 0x3e8

    move/from16 v0, v16

    if-le v9, v0, :cond_15

    .line 397
    :cond_13
    const/4 v9, 0x0

    .line 398
    const/4 v3, 0x1

    .line 440
    :cond_14
    const/4 v3, 0x1

    .line 441
    goto/16 :goto_3

    .line 400
    :cond_15
    new-array v0, v9, [[B

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    .line 401
    new-array v0, v9, [Ljava/lang/String;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/fofi/FoFiType1;->glyphNameTable:[Ljava/lang/String;

    .line 403
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextLineStart([BII)I

    move-result v7

    .line 404
    move/from16 v0, p2

    if-ne v7, v0, :cond_16

    .line 405
    const/4 v3, 0x1

    .line 408
    :cond_16
    const/4 v6, 0x0

    .line 409
    .local v6, "charStringCount":I
    :goto_6
    if-ge v6, v9, :cond_14

    if-nez v3, :cond_14

    .line 410
    aget-byte v16, p1, v7

    const/16 v17, 0x2f

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_1a

    .line 411
    add-int/lit8 v7, v7, 0x1

    .line 412
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 414
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->glyphNameTable:[Ljava/lang/String;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->makeString([BII)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v16, v6

    .line 415
    add-int/2addr v7, v14

    .line 416
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 417
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v14

    .line 418
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v14}, Lcom/cerience/reader/fofi/FoFiType1;->getIntTokenValue([BII)I

    move-result v8

    .line 419
    .restart local v8    # "numBinaryBytes":I
    const/16 v16, -0x7d01

    move/from16 v0, v16

    if-eq v8, v0, :cond_17

    if-gez v8, :cond_19

    .line 420
    :cond_17
    const/4 v3, 0x1

    .line 437
    .end local v8    # "numBinaryBytes":I
    :cond_18
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 422
    .restart local v8    # "numBinaryBytes":I
    :cond_19
    add-int/2addr v7, v14

    .line 423
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextTokenStart([BII)I

    move-result v7

    .line 424
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findTokenLength([BII)I

    move-result v16

    add-int v7, v7, v16

    .line 425
    add-int/lit8 v7, v7, 0x1

    .line 426
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1;->charStrings:[[B

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v7, v8, v11}, Lcom/cerience/reader/fofi/FoFiType1;->UnencryptBuffer([BIII)[B

    move-result-object v17

    aput-object v17, v16, v6

    .line 427
    add-int/2addr v7, v8

    .line 429
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v0, v1, v7, v2}, Lcom/cerience/reader/fofi/FoFiType1;->findNextLineStart([BII)I

    move-result v7

    .line 430
    move/from16 v0, p2

    if-ne v7, v0, :cond_18

    .line 431
    const/4 v3, 0x1

    .line 434
    goto :goto_7

    .line 435
    .end local v8    # "numBinaryBytes":I
    :cond_1a
    const/4 v3, 0x1

    goto :goto_7

    .line 444
    .end local v6    # "charStringCount":I
    :cond_1b
    const/4 v4, 0x1

    goto/16 :goto_3
.end method
