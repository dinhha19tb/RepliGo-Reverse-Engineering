.class public Lcom/cerience/reader/blocker/PathColl;
.super Ljava/lang/Object;
.source "PathColl.java"


# instance fields
.field public area:I

.field bFilled:Z

.field bHorLine:Z

.field bInBlock:Z

.field bVertLine:Z

.field public height:I

.field public layer:I

.field public pathObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/PathObj;",
            ">;"
        }
    .end annotation
.end field

.field public width:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/PathObj;ZZI)V
    .locals 4
    .param p1, "pathObjA"    # Lcom/cerience/reader/render/PathObj;
    .param p2, "bHorLineA"    # Z
    .param p3, "bVertLineA"    # Z
    .param p4, "layerA"    # I

    .prologue
    const/4 v3, 0x1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x19

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    .line 35
    iget-object v0, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 36
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_3

    .line 37
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 38
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 39
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 40
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 47
    :goto_0
    iput-boolean p2, p0, Lcom/cerience/reader/blocker/PathColl;->bHorLine:Z

    .line 48
    iput-boolean p3, p0, Lcom/cerience/reader/blocker/PathColl;->bVertLine:Z

    .line 49
    iput p4, p0, Lcom/cerience/reader/blocker/PathColl;->layer:I

    .line 50
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 51
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    if-gtz v0, :cond_0

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 52
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 53
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    if-gtz v0, :cond_1

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 54
    :cond_1
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->area:I

    .line 56
    iget-short v0, p1, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 57
    iget-short v0, p1, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_4

    .line 58
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/PathColl;->bFilled:Z

    .line 64
    :cond_2
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    .line 65
    return-void

    .line 42
    :cond_3
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 43
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 44
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 45
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    goto :goto_0

    .line 60
    :cond_4
    iget-short v0, p1, Lcom/cerience/reader/render/PathObj;->numSegments:S

    const/4 v1, 0x5

    if-gt v0, v1, :cond_2

    .line 61
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/PathColl;->bFilled:Z

    goto :goto_1
.end method

.method public constructor <init>(Ljava/util/Vector;ZZI)V
    .locals 5
    .param p2, "bHorLineA"    # Z
    .param p3, "bVertLineA"    # Z
    .param p4, "layerA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/PathObj;",
            ">;ZZI)V"
        }
    .end annotation

    .prologue
    .local p1, "pathObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/PathObj;>;"
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    .line 73
    iget-object v1, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v1, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/PathObj;

    .line 74
    .local v0, "pathObj":Lcom/cerience/reader/render/PathObj;
    iget-object v1, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 75
    iget-object v1, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 76
    iget-object v1, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 77
    iget-object v1, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 78
    iput-boolean p2, p0, Lcom/cerience/reader/blocker/PathColl;->bHorLine:Z

    .line 79
    iput-boolean p3, p0, Lcom/cerience/reader/blocker/PathColl;->bVertLine:Z

    .line 80
    iput p4, p0, Lcom/cerience/reader/blocker/PathColl;->layer:I

    .line 81
    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    iget v2, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 82
    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    if-gtz v1, :cond_0

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 83
    :cond_0
    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iget v2, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 84
    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    if-gtz v1, :cond_1

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 85
    :cond_1
    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    iget v2, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    mul-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/blocker/PathColl;->area:I

    .line 87
    iget-short v1, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_2

    .line 88
    iget-short v1, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_3

    .line 89
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/PathColl;->bFilled:Z

    .line 95
    :cond_2
    :goto_0
    iput-boolean v4, p0, Lcom/cerience/reader/blocker/PathColl;->bInBlock:Z

    .line 96
    return-void

    .line 91
    :cond_3
    iget-short v1, v0, Lcom/cerience/reader/render/PathObj;->numSegments:S

    const/4 v2, 0x5

    if-gt v1, v2, :cond_2

    .line 92
    iput-boolean v3, p0, Lcom/cerience/reader/blocker/PathColl;->bFilled:Z

    goto :goto_0
.end method


# virtual methods
.method public addPathObj(Lcom/cerience/reader/render/PathObj;)V
    .locals 4
    .param p1, "pathObjA"    # Lcom/cerience/reader/render/PathObj;

    .prologue
    const/4 v3, 0x1

    .line 99
    iget-object v0, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 100
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_2

    .line 101
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 102
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 103
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 104
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p1, Lcom/cerience/reader/render/PathObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    .line 111
    :goto_0
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 112
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    if-gtz v0, :cond_0

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    .line 113
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 114
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    if-gtz v0, :cond_1

    iput v3, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    .line 115
    :cond_1
    iget v0, p0, Lcom/cerience/reader/blocker/PathColl;->width:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->height:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->area:I

    .line 116
    return-void

    .line 106
    :cond_2
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    .line 107
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    .line 108
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    .line 109
    iget-object v0, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/PathObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    goto :goto_0
.end method

.method public append(Ljava/util/Vector;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/PathObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 119
    .local p1, "newPathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/PathObj;>;"
    iget-object v0, p0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    .line 120
    return-void
.end method
