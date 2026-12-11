.class Lcom/cerience/reader/app/LinkTarget;
.super Ljava/lang/Object;
.source "LinkTarget.java"


# instance fields
.field private dest:Lcom/cerience/reader/pdf/LinkDest;

.field private pageNum:I

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field private scroll:Lcom/cerience/reader/render/XYPoint;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/LinkGoTo;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 2
    .param p1, "gotoLink"    # Lcom/cerience/reader/pdf/LinkGoTo;
    .param p2, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p2, p0, Lcom/cerience/reader/app/LinkTarget;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 26
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    .line 27
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/LinkGoTo;->getDest()Lcom/cerience/reader/pdf/LinkDest;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    .line 28
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    if-nez v1, :cond_0

    .line 29
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/LinkGoTo;->getNamedDest()Ljava/lang/String;

    move-result-object v0

    .line 30
    .local v0, "namedDest":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    .line 34
    .end local v0    # "namedDest":Ljava/lang/String;
    :cond_0
    return-void
.end method


# virtual methods
.method getPageNum()I
    .locals 3

    .prologue
    .line 41
    iget v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 44
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    if-nez v1, :cond_1

    .line 45
    const/4 v1, 0x1

    iput v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    .line 53
    :cond_0
    :goto_0
    iget v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    return v1

    .line 46
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/LinkDest;->isPageRef()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 47
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/LinkDest;->getPageRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 48
    .local v0, "ref":Lcom/cerience/reader/pdf/PDFRef;
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CpdfRender;->findPage(Lcom/cerience/reader/pdf/PDFRef;)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    goto :goto_0

    .line 50
    .end local v0    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/LinkDest;->getPageNum()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/LinkTarget;->pageNum:I

    goto :goto_0
.end method

.method getScrollPoint()Lcom/cerience/reader/render/XYPoint;
    .locals 4

    .prologue
    const/high16 v3, 0x42c80000    # 100.0f

    .line 58
    const/4 v1, 0x0

    .line 61
    .local v1, "top":I
    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    if-nez v2, :cond_1

    .line 62
    const/4 v0, 0x0

    .line 64
    .local v0, "left":I
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {p0}, Lcom/cerience/reader/app/LinkTarget;->getPageNum()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getPageHeight(I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result v1

    .line 78
    :cond_0
    :goto_0
    new-instance v2, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v2, v0, v1}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v2

    .line 67
    .end local v0    # "left":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/LinkDest;->getLeft()F

    move-result v2

    mul-float/2addr v2, v3

    float-to-int v0, v2

    .line 68
    .restart local v0    # "left":I
    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/LinkDest;->getTop()F

    move-result v2

    mul-float/2addr v2, v3

    float-to-int v1, v2

    .line 69
    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/LinkDest;->getChangeTop()Z

    move-result v2

    if-nez v2, :cond_0

    .line 74
    :try_start_1
    iget-object v2, p0, Lcom/cerience/reader/app/LinkTarget;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {p0}, Lcom/cerience/reader/app/LinkTarget;->getPageNum()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getPageHeight(I)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result v1

    goto :goto_0

    .line 75
    :catch_0
    move-exception v2

    goto :goto_0

    .line 65
    :catch_1
    move-exception v2

    goto :goto_0
.end method

.method getXScroll()I
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    if-nez v0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/cerience/reader/app/LinkTarget;->getScrollPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    return v0
.end method

.method getYScroll()I
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    if-nez v0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/cerience/reader/app/LinkTarget;->getScrollPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    return v0
.end method

.method isValid()Z
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/cerience/reader/app/LinkTarget;->dest:Lcom/cerience/reader/pdf/LinkDest;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
