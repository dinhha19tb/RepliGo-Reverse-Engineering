.class public Lcom/cerience/reader/render/XYRect;
.super Ljava/lang/Object;
.source "XYRect.java"


# instance fields
.field public height:I

.field public width:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0
    .param p1, "xA"    # I
    .param p2, "yA"    # I
    .param p3, "widthA"    # I
    .param p4, "heightA"    # I

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 29
    iput p2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 30
    iput p3, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 31
    iput p4, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 32
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "rectA"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 36
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 37
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 38
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->height:I

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 39
    return-void
.end method

.method public static intersects(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)Z
    .locals 4
    .param p0, "rectA"    # Lcom/cerience/reader/render/XYRect;
    .param p1, "rectB"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/4 v0, 0x0

    .line 114
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    if-le v1, v2, :cond_1

    .line 126
    :cond_0
    :goto_0
    return v0

    .line 117
    :cond_1
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    if-gt v1, v2, :cond_0

    .line 120
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-lt v1, v2, :cond_0

    .line 123
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-lt v1, v2, :cond_0

    .line 126
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public adjoins(Lcom/cerience/reader/render/XYRect;)Z
    .locals 6
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 70
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-ne v4, v5, :cond_2

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->height:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->height:I

    if-ne v4, v5, :cond_2

    .line 71
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v0, v4, 0x1

    .line 72
    .local v0, "x2":I
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    if-gt v4, v0, :cond_1

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    if-lt v4, v0, :cond_1

    .line 77
    .end local v0    # "x2":I
    :cond_0
    :goto_0
    return v2

    .restart local v0    # "x2":I
    :cond_1
    move v2, v3

    .line 72
    goto :goto_0

    .line 73
    .end local v0    # "x2":I
    :cond_2
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-ne v4, v5, :cond_4

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->width:I

    if-ne v4, v5, :cond_4

    .line 74
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    add-int/lit8 v1, v4, 0x1

    .line 75
    .local v1, "y2":I
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->y:I

    if-gt v4, v1, :cond_3

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    if-ge v4, v1, :cond_0

    :cond_3
    move v2, v3

    goto :goto_0

    .end local v1    # "y2":I
    :cond_4
    move v2, v3

    .line 77
    goto :goto_0
.end method

.method public contains(II)Z
    .locals 2
    .param p1, "xA"    # I
    .param p2, "yA"    # I

    .prologue
    .line 81
    iget v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-lt p2, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    if-le p2, v0, :cond_1

    .line 82
    :cond_0
    const/4 v0, 0x0

    .line 84
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public contains(Lcom/cerience/reader/render/XYRect;)Z
    .locals 3
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 88
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-lt v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-lt v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    .line 89
    const/4 v0, 0x1

    .line 91
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public equals(Lcom/cerience/reader/render/XYRect;)Z
    .locals 2
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 60
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->width:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/cerience/reader/render/XYRect;->height:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->height:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getRect()Landroid/graphics/Rect;
    .locals 3

    .prologue
    .line 42
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 43
    .local v0, "rect":Landroid/graphics/Rect;
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 44
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 45
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 46
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 47
    return-object v0
.end method

.method public getRectF()Landroid/graphics/RectF;
    .locals 3

    .prologue
    .line 51
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 52
    .local v0, "rect":Landroid/graphics/RectF;
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 53
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 54
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 55
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 56
    return-object v0
.end method

.method public intersect(Lcom/cerience/reader/render/XYRect;)V
    .locals 6
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/4 v5, 0x0

    .line 95
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->x:I

    if-lt v2, v3, :cond_0

    .line 96
    iget v2, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v1, v2, v3

    .line 97
    .local v1, "right":I
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 98
    iget v2, p0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v2, v1, v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 100
    .end local v1    # "right":I
    :cond_0
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->y:I

    if-lt v2, v3, :cond_1

    .line 101
    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v0, v2, v3

    .line 102
    .local v0, "bottom":I
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 103
    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v2, v0, v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 105
    .end local v0    # "bottom":I
    :cond_1
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    if-gt v2, v3, :cond_2

    .line 106
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 108
    :cond_2
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    if-gt v2, v3, :cond_3

    .line 109
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 111
    :cond_3
    return-void
.end method

.method public set(IIII)V
    .locals 0
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 130
    iput p1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 131
    iput p2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 132
    iput p3, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 133
    iput p4, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 134
    return-void
.end method

.method public translate(II)V
    .locals 1
    .param p1, "horizontal"    # I
    .param p2, "vertical"    # I

    .prologue
    .line 137
    iget v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 138
    iget v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 139
    return-void
.end method

.method public union(IIII)V
    .locals 6
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 153
    invoke-static {p1, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 154
    .local v0, "x1":I
    invoke-static {p2, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 155
    .local v2, "y1":I
    add-int v4, p1, p3

    add-int v5, p1, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 156
    .local v1, "x2":I
    add-int v4, p2, p4

    add-int v5, p2, p4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 157
    .local v3, "y2":I
    move p1, v0

    .line 158
    move p2, v2

    .line 159
    sub-int p3, v1, v0

    .line 160
    sub-int p4, v3, v2

    .line 161
    return-void
.end method

.method public union(Lcom/cerience/reader/render/XYRect;)V
    .locals 7
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 142
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 143
    .local v0, "x1":I
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 144
    .local v2, "y1":I
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 145
    .local v1, "x2":I
    iget v4, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 146
    .local v3, "y2":I
    iput v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 147
    iput v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 148
    sub-int v4, v1, v0

    iput v4, p0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 149
    sub-int v4, v3, v2

    iput v4, p0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 150
    return-void
.end method
