.class public Lcom/cerience/reader/blocker/BlockObj;
.super Ljava/lang/Object;
.source "BlockObj.java"


# static fields
.field public static final BLOCKTYPEANNOTATION:I = 0x4

.field public static final BLOCKTYPEGRAPHIC:I = 0x2

.field public static final BLOCKTYPETABLE:I = 0x3

.field public static final BLOCKTYPETEXT:I = 0x1


# instance fields
.field public backgroundColor:I

.field public direction:I

.field public layer:I

.field public nextBlock:Lcom/cerience/reader/blocker/BlockObj;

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

.field public prevBlock:Lcom/cerience/reader/blocker/BlockObj;

.field public reflowXBegin:I

.field public reflowXEnd:I

.field public reflowYBegin:I

.field public reflowYEnd:I

.field public type:I

.field public wMode:I

.field public tableReflowMarker:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(IIIIIIIII)V
    .locals 3
    .param p1, "xBeginA"    # I
    .param p2, "yBeginA"    # I
    .param p3, "xEndA"    # I
    .param p4, "yEndA"    # I
    .param p5, "layerA"    # I
    .param p6, "backgroundColorA"    # I
    .param p7, "typeA"    # I
    .param p8, "directionA"    # I
    .param p9, "wModeA"    # I

    .prologue
    const/4 v0, 0x0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->nextBlock:Lcom/cerience/reader/blocker/BlockObj;

    .line 30
    iput-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->prevBlock:Lcom/cerience/reader/blocker/BlockObj;

    .line 38
    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xf

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    .line 39
    iput p1, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 40
    iput p2, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 41
    iput p3, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 42
    iput p4, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 43
    iput p5, p0, Lcom/cerience/reader/blocker/BlockObj;->layer:I

    .line 44
    iput p7, p0, Lcom/cerience/reader/blocker/BlockObj;->type:I

    .line 45
    iput p8, p0, Lcom/cerience/reader/blocker/BlockObj;->direction:I

    .line 46
    iput p9, p0, Lcom/cerience/reader/blocker/BlockObj;->wMode:I

    .line 47
    iput p6, p0, Lcom/cerience/reader/blocker/BlockObj;->backgroundColor:I

    .line 48
    return-void
.end method


# virtual methods
.method public AddImageColl(Lcom/cerience/reader/blocker/ImageColl;)V
    .locals 2
    .param p1, "imageCollA"    # Lcom/cerience/reader/blocker/ImageColl;

    .prologue
    .line 86
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget v0, p1, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 88
    iget v0, p1, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 89
    iget v0, p1, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 90
    iget v0, p1, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 98
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 99
    return-void

    .line 93
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 94
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 95
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 96
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    goto :goto_0
.end method

.method public AddObj(Ljava/lang/Object;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 102
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 103
    return-void
.end method

.method public AddPathColl(Lcom/cerience/reader/blocker/PathColl;)V
    .locals 2
    .param p1, "pathCollA"    # Lcom/cerience/reader/blocker/PathColl;

    .prologue
    .line 69
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget v0, p1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 71
    iget v0, p1, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 72
    iget v0, p1, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 73
    iget v0, p1, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 81
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 82
    return-void

    .line 76
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/PathColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 77
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/PathColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 78
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/PathColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 79
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/PathColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    goto :goto_0
.end method

.method public AddTextLine(Lcom/cerience/reader/blocker/TextLineObj;)V
    .locals 2
    .param p1, "textLineObj"    # Lcom/cerience/reader/blocker/TextLineObj;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 54
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 55
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 56
    iget v0, p1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    .line 64
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/blocker/BlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 65
    return-void

    .line 59
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    .line 60
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    .line 61
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    iget v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 62
    iget v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v1, p1, Lcom/cerience/reader/blocker/TextLineObj;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    goto :goto_0
.end method
