.class public Lcom/cerience/reader/pdf/LinkDest;
.super Ljava/lang/Object;
.source "LinkDest.java"


# static fields
.field static final destFit:I = 0x2

.field static final destFitB:I = 0x6

.field static final destFitBH:I = 0x7

.field static final destFitBV:I = 0x8

.field static final destFitH:I = 0x3

.field static final destFitR:I = 0x5

.field static final destFitV:I = 0x4

.field static final destXYZ:I = 0x1


# instance fields
.field private bottom:F

.field private changeLeft:Z

.field private changeTop:Z

.field private changeZoom:Z

.field private kind:I

.field private left:F

.field private pageNum:I

.field private pageRef:Lcom/cerience/reader/pdf/PDFRef;

.field private right:F

.field private top:F

.field private zoom:F


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFArray;)V
    .locals 9
    .param p1, "a"    # Lcom/cerience/reader/pdf/PDFArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x3

    const/4 v6, 0x0

    const/4 v5, -0x1

    const/4 v4, 0x2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkDest;->pageRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 62
    iput v6, p0, Lcom/cerience/reader/pdf/LinkDest;->pageNum:I

    .line 63
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->zoom:F

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->right:F

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->bottom:F

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    .line 66
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v4, :cond_0

    .line 67
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Annotation destination array is too short"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 69
    :cond_0
    invoke-virtual {p1, v6}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v0

    .line 70
    .local v0, "obj1":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    .line 71
    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "obj1":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->pageNum:I

    .line 79
    :goto_0
    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 82
    .restart local v0    # "obj1":Ljava/lang/Object;
    const-string v2, "/XYZ"

    if-ne v0, v2, :cond_c

    .line 83
    iput v8, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 84
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v7, :cond_3

    .line 85
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeLeft:Z

    .line 97
    :goto_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_6

    .line 98
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeTop:Z

    .line 110
    :goto_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v3, 0x5

    if-ge v2, v3, :cond_9

    .line 111
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeZoom:Z

    .line 229
    :goto_3
    return-void

    .line 72
    :cond_1
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_2

    .line 73
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj1":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkDest;->pageRef:Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0

    .line 75
    .restart local v0    # "obj1":Ljava/lang/Object;
    :cond_2
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Bad annotation destination"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 87
    :cond_3
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 88
    .local v1, "obj2":Ljava/lang/Object;
    if-nez v1, :cond_4

    .line 89
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeLeft:Z

    goto :goto_1

    .line 90
    :cond_4
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_5

    .line 91
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/LinkDest;->changeLeft:Z

    .line 92
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    goto :goto_1

    .line 94
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_5
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Bad annotation destination position"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 100
    .end local v1    # "obj2":Ljava/lang/Object;
    :cond_6
    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 101
    .restart local v1    # "obj2":Ljava/lang/Object;
    if-nez v1, :cond_7

    .line 102
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeTop:Z

    goto :goto_2

    .line 103
    :cond_7
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_8

    .line 104
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/LinkDest;->changeTop:Z

    .line 105
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    goto :goto_2

    .line 107
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_8
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Bad annotation destination position"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 113
    .end local v1    # "obj2":Ljava/lang/Object;
    :cond_9
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 114
    .restart local v1    # "obj2":Ljava/lang/Object;
    if-nez v1, :cond_a

    .line 115
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/LinkDest;->changeZoom:Z

    goto :goto_3

    .line 116
    :cond_a
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_b

    .line 117
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/LinkDest;->changeZoom:Z

    .line 118
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->zoom:F

    goto :goto_3

    .line 120
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_b
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Bad annotation destination position"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 125
    .end local v1    # "obj2":Ljava/lang/Object;
    :cond_c
    const-string v2, "/Fit"

    if-ne v0, v2, :cond_e

    .line 126
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v4, :cond_d

    .line 127
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Annotation destination array is too short"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 129
    :cond_d
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 132
    :cond_e
    const-string v2, "/FitH"

    if-ne v0, v2, :cond_11

    .line 133
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v7, :cond_f

    .line 136
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 137
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 139
    :cond_f
    iput v7, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 140
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_10

    .line 141
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 142
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 144
    :cond_10
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    goto/16 :goto_3

    .line 147
    :cond_11
    const-string v2, "/FitV"

    if-ne v0, v2, :cond_14

    .line 148
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v7, :cond_12

    .line 151
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 152
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 154
    :cond_12
    const/4 v2, 0x4

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 155
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_13

    .line 156
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 157
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 159
    :cond_13
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    goto/16 :goto_3

    .line 161
    :cond_14
    const-string v2, "/FitR"

    if-ne v0, v2, :cond_1a

    .line 162
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v3, 0x6

    if-ge v2, v3, :cond_15

    .line 165
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 166
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 168
    :cond_15
    const/4 v2, 0x5

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 169
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_16

    .line 170
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 171
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 174
    .end local v1    # "obj2":Ljava/lang/Object;
    :goto_4
    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_17

    .line 175
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 176
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 179
    .end local v1    # "obj2":Ljava/lang/Object;
    :goto_5
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_18

    .line 180
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 181
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 184
    .end local v1    # "obj2":Ljava/lang/Object;
    :goto_6
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_19

    .line 185
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 186
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 173
    :cond_16
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    goto :goto_4

    .line 178
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_17
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->bottom:F

    goto :goto_5

    .line 183
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_18
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->right:F

    goto :goto_6

    .line 188
    .restart local v1    # "obj2":Ljava/lang/Object;
    :cond_19
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    goto/16 :goto_3

    .line 190
    :cond_1a
    const-string v2, "/FitB"

    if-ne v0, v2, :cond_1c

    .line 191
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v4, :cond_1b

    .line 192
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Annotation destination array is too short"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 194
    :cond_1b
    const/4 v2, 0x6

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 197
    :cond_1c
    const-string v2, "/FitBH"

    if-ne v0, v2, :cond_1f

    .line 198
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v7, :cond_1d

    .line 201
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 202
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 204
    :cond_1d
    const/4 v2, 0x7

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 205
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_1e

    .line 206
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 207
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 209
    :cond_1e
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    goto/16 :goto_3

    .line 212
    :cond_1f
    const-string v2, "/FitBV"

    if-ne v0, v2, :cond_22

    .line 213
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v2, v7, :cond_20

    .line 216
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 217
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 219
    :cond_20
    const/16 v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    .line 220
    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_21

    .line 221
    const-string v2, "Bad annotation destination position"

    invoke-static {v5, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 222
    iput v4, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    goto/16 :goto_3

    .line 224
    :cond_21
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    goto/16 :goto_3

    .line 227
    :cond_22
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Unknown annotation destination type"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method getBottom()F
    .locals 1

    .prologue
    .line 264
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->bottom:F

    return v0
.end method

.method getChangeLeft()Z
    .locals 1

    .prologue
    .line 286
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/LinkDest;->changeLeft:Z

    return v0
.end method

.method public getChangeTop()Z
    .locals 1

    .prologue
    .line 293
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/LinkDest;->changeTop:Z

    return v0
.end method

.method getChangeZoom()Z
    .locals 1

    .prologue
    .line 300
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/LinkDest;->changeZoom:Z

    return v0
.end method

.method getKind()I
    .locals 1

    .prologue
    .line 235
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->kind:I

    return v0
.end method

.method public getLeft()F
    .locals 1

    .prologue
    .line 260
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->left:F

    return v0
.end method

.method public getPageNum()I
    .locals 1

    .prologue
    .line 249
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->pageNum:I

    return v0
.end method

.method public getPageRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkDest;->pageRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getRight()F
    .locals 1

    .prologue
    .line 268
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->right:F

    return v0
.end method

.method public getTop()F
    .locals 1

    .prologue
    .line 272
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->top:F

    return v0
.end method

.method getZoom()F
    .locals 1

    .prologue
    .line 279
    iget v0, p0, Lcom/cerience/reader/pdf/LinkDest;->zoom:F

    return v0
.end method

.method public isPageRef()Z
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkDest;->pageRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
