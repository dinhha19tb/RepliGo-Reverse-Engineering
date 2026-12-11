.class public Lcom/cerience/reader/blocker/TextLineObj;
.super Ljava/lang/Object;
.source "TextLineObj.java"


# instance fields
.field public aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field bInBlock:Z

.field public baseline:I

.field public belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field public direction:I

.field public firstWord:Lcom/cerience/reader/blocker/WordObj;

.field public fontSize:I

.field public lastWord:Lcom/cerience/reader/blocker/WordObj;

.field public layer:I

.field public nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field public prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

.field public wMode:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(IIIIIIIII)V
    .locals 1
    .param p1, "xBeginA"    # I
    .param p2, "yBeginA"    # I
    .param p3, "xEndA"    # I
    .param p4, "yEndA"    # I
    .param p5, "baselineA"    # I
    .param p6, "layerA"    # I
    .param p7, "fontSizeA"    # I
    .param p8, "directionA"    # I
    .param p9, "wModeA"    # I

    .prologue
    const/4 v0, 0x0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->nextTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 27
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->prevTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 28
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 29
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    .line 30
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->aboveTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 31
    iput-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->belowTextLine:Lcom/cerience/reader/blocker/TextLineObj;

    .line 34
    iput p1, p0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    .line 35
    iput p2, p0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 36
    iput p3, p0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 37
    iput p4, p0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 38
    iput p6, p0, Lcom/cerience/reader/blocker/TextLineObj;->layer:I

    .line 39
    iput p5, p0, Lcom/cerience/reader/blocker/TextLineObj;->baseline:I

    .line 40
    iput p7, p0, Lcom/cerience/reader/blocker/TextLineObj;->fontSize:I

    .line 41
    iput p8, p0, Lcom/cerience/reader/blocker/TextLineObj;->direction:I

    .line 42
    iput p9, p0, Lcom/cerience/reader/blocker/TextLineObj;->wMode:I

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->bInBlock:Z

    .line 44
    return-void
.end method


# virtual methods
.method public AddUnderline(Lcom/cerience/reader/blocker/PathColl;)V
    .locals 6
    .param p1, "pathColl"    # Lcom/cerience/reader/blocker/PathColl;

    .prologue
    .line 68
    iget-object v3, p0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 69
    .local v3, "word":Lcom/cerience/reader/blocker/WordObj;
    const/4 v2, 0x0

    .line 70
    .local v2, "foundStart":Z
    const/4 v1, 0x0

    .line 71
    .local v1, "foundEnd":Z
    :goto_0
    if-eqz v3, :cond_0

    if-eqz v1, :cond_2

    .line 109
    :cond_0
    if-eqz v2, :cond_1

    if-nez v1, :cond_1

    .line 110
    iget-object v4, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v4, v4, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v5, v5, 0x20

    iput v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    .line 112
    :cond_1
    return-void

    .line 72
    :cond_2
    if-nez v2, :cond_3

    iget v4, v3, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-le v4, v5, :cond_3

    .line 74
    iget-object v0, v3, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 75
    .local v0, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_1
    if-nez v0, :cond_5

    .line 86
    .end local v0    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_3
    :goto_2
    if-eqz v2, :cond_4

    iget v4, v3, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    add-int/lit8 v4, v4, 0xa

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-le v4, v5, :cond_4

    .line 88
    iget-object v0, v3, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 89
    .restart local v0    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_3
    if-nez v0, :cond_7

    .line 99
    :goto_4
    if-nez v1, :cond_4

    .line 100
    iget-object v4, v3, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    if-eqz v4, :cond_9

    .line 101
    iget-object v4, v3, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    iget-object v4, v4, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v5, v5, 0x20

    iput v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    .line 104
    :goto_5
    const/4 v1, 0x1

    .line 107
    .end local v0    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_4
    iget-object v3, v3, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_0

    .line 76
    .restart local v0    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_5
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-le v4, v5, :cond_6

    .line 77
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v5, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    if-lt v4, v5, :cond_6

    .line 78
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    .line 79
    const/4 v2, 0x1

    .line 80
    goto :goto_2

    .line 83
    :cond_6
    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_1

    .line 90
    :cond_7
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-ge v4, v5, :cond_8

    .line 91
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v5, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    iget v5, p1, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    if-gt v4, v5, :cond_8

    .line 92
    iget v4, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v4, v4, 0x20

    iput v4, v0, Lcom/cerience/reader/blocker/CharObj;->flags:I

    .line 93
    const/4 v1, 0x1

    .line 94
    goto :goto_4

    .line 97
    :cond_8
    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_3

    .line 103
    :cond_9
    iget-object v4, v3, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    iget v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    or-int/lit8 v5, v5, 0x20

    iput v5, v4, Lcom/cerience/reader/blocker/CharObj;->flags:I

    goto :goto_5
.end method

.method public AddWord(Lcom/cerience/reader/blocker/WordObj;)V
    .locals 2
    .param p1, "word"    # Lcom/cerience/reader/blocker/WordObj;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    if-nez v0, :cond_0

    .line 48
    iput-object p1, p0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 49
    iput-object p1, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    .line 50
    iget v0, p1, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    .line 51
    iget v0, p1, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 52
    iget v0, p1, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 53
    iget v0, p1, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    .line 63
    :goto_0
    return-void

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object p1, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 57
    iget-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iput-object v0, p1, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    .line 58
    iput-object p1, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    .line 59
    iget v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    .line 60
    iget-object v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->lastWord:Lcom/cerience/reader/blocker/WordObj;

    iget v0, v0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    .line 61
    iget v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    goto :goto_0
.end method
