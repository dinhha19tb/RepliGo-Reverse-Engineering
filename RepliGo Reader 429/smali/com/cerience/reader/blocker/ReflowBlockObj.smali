.class public Lcom/cerience/reader/blocker/ReflowBlockObj;
.super Ljava/lang/Object;
.source "ReflowBlockObj.java"


# instance fields
.field public backgroundColor:I

.field public objs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public scaleDenominator:I

.field public scaleNumerator:I

.field public translateX:I

.field public translateY:I

.field public type:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(II)V
    .locals 5
    .param p1, "backgroundColorA"    # I
    .param p2, "typeA"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->backgroundColor:I

    .line 32
    iput p2, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I

    .line 33
    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xf

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    .line 34
    iput v4, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    .line 35
    iput v4, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 36
    iput v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    .line 37
    iput v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    .line 38
    return-void
.end method


# virtual methods
.method public AddImageColl(Lcom/cerience/reader/blocker/ImageColl;)V
    .locals 1
    .param p1, "imageColl"    # Lcom/cerience/reader/blocker/ImageColl;

    .prologue
    .line 78
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 79
    return-void
.end method

.method public AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V
    .locals 1
    .param p1, "pathColl"    # Lcom/cerience/reader/blocker/PathColl;

    .prologue
    .line 74
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 75
    return-void
.end method

.method public AddReflowTextLine(Lcom/cerience/reader/blocker/ReflowTextLineObj;)V
    .locals 2
    .param p1, "reflowTextLineObj"    # Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    iget v0, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 43
    iget v0, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 44
    iget v0, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 45
    iget v0, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    .line 53
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 54
    return-void

    .line 48
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 49
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 50
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    .line 51
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    goto :goto_0
.end method

.method public AddTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V
    .locals 4
    .param p1, "textLine"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    .line 58
    iget-object v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    .line 59
    .local v1, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_0
    if-nez v1, :cond_0

    .line 70
    iget-object v2, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v2, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 71
    return-void

    .line 60
    :cond_0
    iget-object v0, v1, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 61
    .local v0, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_1
    if-nez v0, :cond_1

    .line 68
    iget-object v1, v1, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    goto :goto_0

    .line 62
    :cond_1
    iget v2, v0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/blocker/CharObj;->reflowXBegin:I

    .line 63
    iget v2, v0, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/blocker/CharObj;->reflowYBegin:I

    .line 64
    iget v2, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/blocker/CharObj;->reflowXEnd:I

    .line 65
    iget v2, v0, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/blocker/CharObj;->reflowYEnd:I

    .line 66
    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_1
.end method
