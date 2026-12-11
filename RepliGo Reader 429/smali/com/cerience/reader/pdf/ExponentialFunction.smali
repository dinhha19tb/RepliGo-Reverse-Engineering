.class Lcom/cerience/reader/pdf/ExponentialFunction;
.super Lcom/cerience/reader/pdf/Function;
.source "ExponentialFunction.java"


# instance fields
.field private c0:[D

.field private c1:[D

.field private e:D


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 104
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Function;-><init>()V

    .line 105
    return-void
.end method

.method static parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/ExponentialFunction;
    .locals 12
    .param p0, "funcObj"    # Ljava/lang/Object;
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v11, 0x0

    const/4 v10, 0x1

    const/4 v9, -0x1

    const/4 v5, 0x0

    .line 34
    new-instance v1, Lcom/cerience/reader/pdf/ExponentialFunction;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/ExponentialFunction;-><init>()V

    .line 37
    .local v1, "func":Lcom/cerience/reader/pdf/ExponentialFunction;
    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/ExponentialFunction;->init(Lcom/cerience/reader/pdf/PDFDict;)Z

    move-result v6

    if-nez v6, :cond_0

    move-object v1, v5

    .line 101
    .end local v1    # "func":Lcom/cerience/reader/pdf/ExponentialFunction;
    :goto_0
    return-object v1

    .line 40
    .restart local v1    # "func":Lcom/cerience/reader/pdf/ExponentialFunction;
    :cond_0
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->m:I

    if-eq v6, v10, :cond_1

    .line 41
    const-string v6, "Exponential function with more than one input"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 42
    goto :goto_0

    .line 46
    :cond_1
    const-string v6, "/C0"

    invoke-virtual {p1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v6, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_5

    move-object v0, v3

    .line 47
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 48
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    iget-boolean v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->hasRange:Z

    if-eqz v6, :cond_2

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    iget v7, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-eq v6, v7, :cond_2

    .line 49
    const-string v6, "Function\'s C0 array is wrong length"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 50
    goto :goto_0

    .line 52
    :cond_2
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    iput v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    .line 53
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    new-array v6, v6, [D

    iput-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    .line 54
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-lt v2, v6, :cond_3

    .line 72
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "i":I
    :goto_2
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    new-array v6, v6, [D

    iput-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    .line 73
    const-string v6, "/C1"

    invoke-virtual {p1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v6, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_a

    move-object v0, v3

    .line 74
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 75
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    iget v7, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-eq v6, v7, :cond_7

    .line 76
    const-string v6, "Function\'s C1 array is wrong length"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 77
    goto :goto_0

    .line 55
    .restart local v2    # "i":I
    :cond_3
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj2":Ljava/lang/Object;
    instance-of v6, v4, Ljava/lang/Number;

    if-nez v6, :cond_4

    .line 56
    const-string v6, "Illegal value in function C0 array"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 57
    goto :goto_0

    .line 59
    :cond_4
    iget-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v6, v2

    .line 54
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 62
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "i":I
    :cond_5
    iget-boolean v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->hasRange:Z

    if-eqz v6, :cond_6

    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-eq v6, v10, :cond_6

    .line 63
    const-string v6, "Function\'s C0 array is wrong length"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 64
    goto/16 :goto_0

    .line 66
    :cond_6
    iput v10, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    .line 67
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    new-array v6, v6, [D

    iput-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    .line 68
    iget-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    const-wide/16 v7, 0x0

    aput-wide v7, v6, v11

    goto :goto_2

    .line 79
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_7
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_3
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-lt v2, v6, :cond_8

    .line 95
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "i":I
    :goto_4
    const-string v6, "/N"

    invoke-virtual {p1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v6, v3, Ljava/lang/Number;

    if-nez v6, :cond_c

    .line 96
    const-string v6, "Function has missing or invalid N"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 97
    goto/16 :goto_0

    .line 80
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v2    # "i":I
    :cond_8
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj2":Ljava/lang/Object;
    instance-of v6, v4, Ljava/lang/Number;

    if-nez v6, :cond_9

    .line 81
    const-string v6, "Illegal value in function C1 array"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 82
    goto/16 :goto_0

    .line 84
    :cond_9
    iget-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v6, v2

    .line 79
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 87
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "i":I
    :cond_a
    iget v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-eq v6, v10, :cond_b

    .line 88
    const-string v6, "Function\'s C1 array is wrong length"

    invoke-static {v9, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v1, v5

    .line 89
    goto/16 :goto_0

    .line 91
    :cond_b
    iget-object v6, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    aput-wide v7, v6, v11

    goto :goto_4

    .line 99
    :cond_c
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/ExponentialFunction;->e:D

    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 154
    new-instance v0, Lcom/cerience/reader/pdf/ExponentialFunction;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/ExponentialFunction;-><init>()V

    .line 155
    .local v0, "newObj":Lcom/cerience/reader/pdf/ExponentialFunction;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/Function;->clone(Lcom/cerience/reader/pdf/Function;)V

    .line 157
    iget-object v1, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    .line 158
    iget-object v1, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    .line 159
    iget-wide v1, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->e:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/ExponentialFunction;->e:D

    .line 161
    return-object v0
.end method

.method getC0()[D
    .locals 1

    .prologue
    .line 138
    iget-object v0, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    return-object v0
.end method

.method getC1()[D
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    return-object v0
.end method

.method getE()D
    .locals 2

    .prologue
    .line 146
    iget-wide v0, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->e:D

    return-wide v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 108
    const/4 v0, 0x2

    return v0
.end method

.method transform([D[D)V
    .locals 13
    .param p1, "in"    # [D
    .param p2, "out"    # [D

    .prologue
    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 118
    aget-wide v3, p1, v11

    iget-object v5, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->domain:[[D

    aget-object v5, v5, v11

    aget-wide v5, v5, v11

    cmpg-double v3, v3, v5

    if-gez v3, :cond_0

    .line 119
    iget-object v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->domain:[[D

    aget-object v3, v3, v11

    aget-wide v1, v3, v11

    .line 125
    .local v1, "x":D
    :goto_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->n:I

    if-lt v0, v3, :cond_2

    .line 135
    return-void

    .line 120
    .end local v0    # "i":I
    .end local v1    # "x":D
    :cond_0
    aget-wide v3, p1, v11

    iget-object v5, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->domain:[[D

    aget-object v5, v5, v11

    aget-wide v5, v5, v12

    cmpl-double v3, v3, v5

    if-lez v3, :cond_1

    .line 121
    iget-object v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->domain:[[D

    aget-object v3, v3, v11

    aget-wide v1, v3, v12

    .line 122
    .restart local v1    # "x":D
    goto :goto_0

    .line 123
    .end local v1    # "x":D
    :cond_1
    aget-wide v1, p1, v11

    .restart local v1    # "x":D
    goto :goto_0

    .line 126
    .restart local v0    # "i":I
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    aget-wide v3, v3, v0

    iget-wide v5, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->e:D

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    iget-object v7, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c1:[D

    aget-wide v7, v7, v0

    iget-object v9, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->c0:[D

    aget-wide v9, v9, v0

    sub-double/2addr v7, v9

    mul-double/2addr v5, v7

    add-double/2addr v3, v5

    aput-wide v3, p2, v0

    .line 127
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->hasRange:Z

    if-eqz v3, :cond_3

    .line 128
    aget-wide v3, p2, v0

    iget-object v5, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->range:[[D

    aget-object v5, v5, v0

    aget-wide v5, v5, v11

    cmpg-double v3, v3, v5

    if-gez v3, :cond_4

    .line 129
    iget-object v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->range:[[D

    aget-object v3, v3, v0

    aget-wide v3, v3, v11

    aput-wide v3, p2, v0

    .line 125
    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 130
    :cond_4
    aget-wide v3, p2, v0

    iget-object v5, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->range:[[D

    aget-object v5, v5, v0

    aget-wide v5, v5, v12

    cmpl-double v3, v3, v5

    if-lez v3, :cond_3

    .line 131
    iget-object v3, p0, Lcom/cerience/reader/pdf/ExponentialFunction;->range:[[D

    aget-object v3, v3, v0

    aget-wide v3, v3, v12

    aput-wide v3, p2, v0

    goto :goto_2
.end method
