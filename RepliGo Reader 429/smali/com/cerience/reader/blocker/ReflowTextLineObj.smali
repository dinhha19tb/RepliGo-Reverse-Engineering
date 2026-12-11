.class public Lcom/cerience/reader/blocker/ReflowTextLineObj;
.super Ljava/lang/Object;
.source "ReflowTextLineObj.java"


# instance fields
.field public textObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/TextObj;",
            ">;"
        }
    .end annotation
.end field

.field public underlines:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->textObjs:Ljava/util/Vector;

    .line 29
    return-void
.end method


# virtual methods
.method public AddTextObj(Lcom/cerience/reader/render/TextObj;)V
    .locals 3
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    .line 32
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->textObjs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    .line 34
    iget-object v0, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    .line 35
    iget-object v0, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    .line 36
    iget-object v0, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    .line 44
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->textObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 45
    return-void

    .line 39
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    .line 40
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    .line 41
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    .line 42
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    iget-object v1, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    goto :goto_0
.end method

.method public AddUnderline(III)V
    .locals 4
    .param p1, "xBeginA"    # I
    .param p2, "xEndA"    # I
    .param p3, "baselineA"    # I

    .prologue
    const/4 v2, 0x3

    .line 47
    iget-object v1, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->underlines:Ljava/util/Vector;

    if-nez v1, :cond_0

    .line 48
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1, v2, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v1, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->underlines:Ljava/util/Vector;

    .line 50
    :cond_0
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v1, p3, 0x1

    sub-int v2, p2, p1

    const/4 v3, 0x2

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 51
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    iget-object v1, p0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->underlines:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 52
    return-void
.end method
