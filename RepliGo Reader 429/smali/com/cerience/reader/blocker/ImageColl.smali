.class public Lcom/cerience/reader/blocker/ImageColl;
.super Ljava/lang/Object;
.source "ImageColl.java"


# instance fields
.field public area:I

.field public height:I

.field public imageObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/ImageObj;",
            ">;"
        }
    .end annotation
.end field

.field public layer:I

.field public width:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/ImageObj;I)V
    .locals 4
    .param p1, "imageObjA"    # Lcom/cerience/reader/render/ImageObj;
    .param p2, "layerA"    # I

    .prologue
    const/4 v3, 0x1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xa

    invoke-direct {v0, v3, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    .line 31
    iget-object v0, p0, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 32
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_2

    .line 33
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    .line 34
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    .line 35
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    .line 36
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    .line 43
    :goto_0
    iput p2, p0, Lcom/cerience/reader/blocker/ImageColl;->layer:I

    .line 44
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    .line 45
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    if-gtz v0, :cond_0

    iput v3, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    .line 46
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    .line 47
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    if-gtz v0, :cond_1

    iput v3, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    .line 48
    :cond_1
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->area:I

    .line 49
    return-void

    .line 38
    :cond_2
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    .line 39
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    .line 40
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    .line 41
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    goto :goto_0
.end method


# virtual methods
.method public addImageObj(Lcom/cerience/reader/render/ImageObj;)V
    .locals 4
    .param p1, "imageObjA"    # Lcom/cerience/reader/render/ImageObj;

    .prologue
    const/4 v3, 0x1

    .line 52
    iget-object v0, p0, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 53
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_2

    .line 54
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    .line 55
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    .line 56
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    .line 57
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p1, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    .line 64
    :goto_0
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    .line 65
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    if-gtz v0, :cond_0

    iput v3, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    .line 66
    :cond_0
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    .line 67
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    if-gtz v0, :cond_1

    iput v3, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    .line 68
    :cond_1
    iget v0, p0, Lcom/cerience/reader/blocker/ImageColl;->width:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->height:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->area:I

    .line 69
    return-void

    .line 59
    :cond_2
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xBegin:I

    .line 60
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yBegin:I

    .line 61
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->xEnd:I

    .line 62
    iget-object v0, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p1, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/ImageColl;->yEnd:I

    goto :goto_0
.end method
