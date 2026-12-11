.class Lcom/cerience/reader/pdf/PDFRectangle;
.super Ljava/lang/Object;
.source "PDFRectangle.java"


# instance fields
.field x1:I

.field x2:I

.field y1:I

.field y2:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 24
    return-void
.end method

.method constructor <init>(IIII)V
    .locals 0
    .param p1, "x1A"    # I
    .param p2, "y1A"    # I
    .param p3, "x2A"    # I
    .param p4, "y2A"    # I

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 29
    iput p2, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 30
    iput p3, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 31
    iput p4, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    .line 32
    return-void
.end method


# virtual methods
.method clipTo(Lcom/cerience/reader/pdf/PDFRectangle;)V
    .locals 2
    .param p1, "rect"    # Lcom/cerience/reader/pdf/PDFRectangle;

    .prologue
    .line 39
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    if-ge v0, v1, :cond_4

    .line 40
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 44
    :cond_0
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    if-ge v0, v1, :cond_5

    .line 45
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 49
    :cond_1
    :goto_1
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    if-ge v0, v1, :cond_6

    .line 50
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 54
    :cond_2
    :goto_2
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    if-ge v0, v1, :cond_7

    .line 55
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    .line 59
    :cond_3
    :goto_3
    return-void

    .line 41
    :cond_4
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    if-le v0, v1, :cond_0

    .line 42
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    goto :goto_0

    .line 46
    :cond_5
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    if-le v0, v1, :cond_1

    .line 47
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    goto :goto_1

    .line 51
    :cond_6
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    if-le v0, v1, :cond_2

    .line 52
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    goto :goto_2

    .line 56
    :cond_7
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iget v1, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    if-le v0, v1, :cond_3

    .line 57
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto :goto_3
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    .line 62
    move-object v0, p1

    check-cast v0, Lcom/cerience/reader/pdf/PDFRectangle;

    .line 63
    .local v0, "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    if-nez v0, :cond_1

    .line 65
    :cond_0
    :goto_0
    return v1

    :cond_1
    iget v2, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    if-ne v2, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0
.end method

.method isValid()Z
    .locals 1

    .prologue
    .line 35
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    const/high16 v3, 0x42c80000    # 100.0f

    const/16 v2, 0x20

    .line 69
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 70
    .local v0, "sb":Ljava/lang/StringBuffer;
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 72
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    rem-int/lit8 v1, v1, 0x64

    if-nez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    rem-int/lit8 v1, v1, 0x64

    if-nez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    rem-int/lit8 v1, v1, 0x64

    if-nez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    rem-int/lit8 v1, v1, 0x64

    if-nez v1, :cond_0

    .line 74
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 75
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 76
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 78
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 79
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 80
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 91
    :goto_0
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 92
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 83
    :cond_0
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 84
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 85
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 86
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 87
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 88
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 89
    iget v1, p0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    goto :goto_0
.end method
