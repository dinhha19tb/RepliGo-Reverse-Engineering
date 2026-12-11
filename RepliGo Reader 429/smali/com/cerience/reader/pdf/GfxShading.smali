.class abstract Lcom/cerience/reader/pdf/GfxShading;
.super Ljava/lang/Object;
.source "GfxShading.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private background:Lcom/cerience/reader/pdf/GfxColor;

.field private bbox:Lcom/cerience/reader/pdf/GfxBBox;

.field private colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private hasBBox:Z

.field private hasBackground:Z

.field private type:I


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0
    .param p1, "typeA"    # I

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/cerience/reader/pdf/GfxShading;->type:I

    .line 34
    return-void
.end method

.method static parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxShading;
    .locals 7
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v6, -0x1

    const/4 v2, 0x0

    .line 42
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_1

    move-object v0, p0

    .line 43
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 50
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_0
    const-string v4, "/ShadingType"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj1":Ljava/lang/Object;
    instance-of v4, v1, Ljava/lang/Integer;

    if-nez v4, :cond_2

    .line 51
    const-string v4, "Invalid ShadingType in shading dictionary"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 103
    .end local v1    # "obj1":Ljava/lang/Object;
    .end local p0    # "obj":Ljava/lang/Object;
    .local v3, "typeA":I
    :cond_0
    :goto_1
    return-object v2

    .line 44
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v3    # "typeA":I
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_1
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_0

    move-object v4, p0

    .line 45
    check-cast v4, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 46
    .restart local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    goto :goto_0

    .line 54
    .restart local v1    # "obj1":Ljava/lang/Object;
    :cond_2
    check-cast v1, Ljava/lang/Integer;

    .end local v1    # "obj1":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 56
    .restart local v3    # "typeA":I
    packed-switch v3, :pswitch_data_0

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unimplemented shading type "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 58
    :pswitch_0
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxFunctionShading;->parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFunctionShading;

    move-result-object v2

    .line 59
    .local v2, "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 61
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_1
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxAxialShading;->parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxAxialShading;

    move-result-object v2

    .line 62
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 64
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_2
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxRadialShading;->parse(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxRadialShading;

    move-result-object v2

    .line 65
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 67
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_3
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_3

    .line 68
    const/4 v4, 0x4

    check-cast p0, Lcom/cerience/reader/pdf/PDFStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-static {v4, v0, p0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    move-result-object v2

    .line 69
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 70
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_3
    const-string v4, "Invalid Type 4 shading object"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 75
    :pswitch_4
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_4

    .line 76
    const/4 v4, 0x5

    check-cast p0, Lcom/cerience/reader/pdf/PDFStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-static {v4, v0, p0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    move-result-object v2

    .line 77
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 78
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_4
    const-string v4, "Invalid Type 5 shading object"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 83
    :pswitch_5
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_5

    .line 84
    const/4 v4, 0x6

    check-cast p0, Lcom/cerience/reader/pdf/PDFStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-static {v4, v0, p0}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    move-result-object v2

    .line 85
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 86
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_5
    const-string v4, "Invalid Type 6 shading object"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 91
    :pswitch_6
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_6

    .line 92
    const/4 v4, 0x7

    check-cast p0, Lcom/cerience/reader/pdf/PDFStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-static {v4, v0, p0}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->parse(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFStream;)Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    move-result-object v2

    .line 93
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    goto :goto_1

    .line 94
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_6
    const-string v4, "Invalid Type 7 shading object"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 56
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 164
    const/4 v0, 0x0

    return-object v0
.end method

.method protected clone(Lcom/cerience/reader/pdf/GfxShading;)V
    .locals 1
    .param p1, "newObj"    # Lcom/cerience/reader/pdf/GfxShading;

    .prologue
    .line 176
    iget v0, p0, Lcom/cerience/reader/pdf/GfxShading;->type:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxShading;->type:I

    .line 177
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 178
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->background:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxColor;

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxShading;->background:Lcom/cerience/reader/pdf/GfxColor;

    .line 179
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBackground:Z

    iput-boolean v0, p1, Lcom/cerience/reader/pdf/GfxShading;->hasBackground:Z

    .line 180
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->bbox:Lcom/cerience/reader/pdf/GfxBBox;

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->bbox:Lcom/cerience/reader/pdf/GfxBBox;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxBBox;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxBBox;

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxShading;->bbox:Lcom/cerience/reader/pdf/GfxBBox;

    .line 183
    :cond_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBBox:Z

    iput-boolean v0, p1, Lcom/cerience/reader/pdf/GfxShading;->hasBBox:Z

    .line 184
    return-void
.end method

.method getBBox()Lcom/cerience/reader/pdf/GfxBBox;
    .locals 1

    .prologue
    .line 203
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->bbox:Lcom/cerience/reader/pdf/GfxBBox;

    return-object v0
.end method

.method getBackground()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 195
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->background:Lcom/cerience/reader/pdf/GfxColor;

    return-object v0
.end method

.method getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 191
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getHasBBox()Z
    .locals 1

    .prologue
    .line 207
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBBox:Z

    return v0
.end method

.method getHasBackground()Z
    .locals 1

    .prologue
    .line 199
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBackground:Z

    return v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 187
    iget v0, p0, Lcom/cerience/reader/pdf/GfxShading;->type:I

    return v0
.end method

.method init(Lcom/cerience/reader/pdf/PDFDict;)Z
    .locals 14
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v13, -0x1

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 112
    const-string v10, "/ColorSpace"

    invoke-virtual {p1, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 113
    .local v2, "obj1":Ljava/lang/Object;
    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v10

    iput-object v10, p0, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    if-nez v10, :cond_0

    .line 114
    const-string v9, "Bad color space in shading dictionary"

    invoke-static {v13, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 158
    :goto_0
    return v8

    .line 118
    :cond_0
    new-instance v10, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v10}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    iput-object v10, p0, Lcom/cerience/reader/pdf/GfxShading;->background:Lcom/cerience/reader/pdf/GfxColor;

    .line 119
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBackground:Z

    .line 120
    const-string v10, "/Background"

    invoke-virtual {p1, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v10, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v10, :cond_1

    move-object v0, v2

    .line 121
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 122
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v10

    iget-object v11, p0, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v11

    if-ne v10, v11, :cond_9

    .line 123
    iput-boolean v9, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBackground:Z

    .line 124
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxShading;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v10

    if-lt v1, v10, :cond_7

    .line 134
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    :cond_1
    :goto_2
    const/4 v6, 0x0

    .local v6, "yMax":F
    move v4, v6

    .local v4, "xMax":F
    move v7, v6

    .local v7, "yMin":F
    move v5, v6

    .line 135
    .local v5, "xMin":F
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBBox:Z

    .line 136
    const-string v10, "/BBox"

    invoke-virtual {p1, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v10, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v10, :cond_6

    move-object v0, v2

    .line 137
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 138
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_a

    .line 139
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v8, v3, Ljava/lang/Number;

    if-eqz v8, :cond_2

    .line 140
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v5

    .line 142
    :cond_2
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v8, v3, Ljava/lang/Number;

    if-eqz v8, :cond_3

    .line 143
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 145
    :cond_3
    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v8, v3, Ljava/lang/Number;

    if-eqz v8, :cond_4

    .line 146
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 148
    :cond_4
    const/4 v8, 0x3

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v8, v3, Ljava/lang/Number;

    if-eqz v8, :cond_5

    .line 149
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 151
    :cond_5
    iput-boolean v9, p0, Lcom/cerience/reader/pdf/GfxShading;->hasBBox:Z

    .line 152
    new-instance v8, Lcom/cerience/reader/pdf/GfxBBox;

    invoke-direct {v8, v5, v7, v4, v6}, Lcom/cerience/reader/pdf/GfxBBox;-><init>(FFFF)V

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxShading;->bbox:Lcom/cerience/reader/pdf/GfxBBox;

    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_6
    :goto_3
    move v8, v9

    .line 158
    goto/16 :goto_0

    .line 125
    .end local v4    # "xMax":F
    .end local v5    # "xMin":F
    .end local v6    # "yMax":F
    .end local v7    # "yMin":F
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v1    # "i":I
    :cond_7
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v10, v3, Ljava/lang/Number;

    if-eqz v10, :cond_8

    .line 126
    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxShading;->background:Lcom/cerience/reader/pdf/GfxColor;

    iget-object v10, v10, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v11

    aput v11, v10, v1

    .line 124
    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 130
    .end local v1    # "i":I
    :cond_9
    const-string v10, "Bad Background in shading dictionary"

    invoke-static {v13, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 154
    .restart local v4    # "xMax":F
    .restart local v5    # "xMin":F
    .restart local v6    # "yMax":F
    .restart local v7    # "yMin":F
    :cond_a
    const-string v8, "Bad BBox in shading dictionary"

    invoke-static {v13, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3
.end method
