.class Lcom/cerience/reader/pdf/GfxLabColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxLabColorSpace.java"


# static fields
.field private static final xyzrgb:[[D


# instance fields
.field private aMax:D

.field private aMin:D

.field private bMax:D

.field private bMin:D

.field private blackX:D

.field private blackY:D

.field private blackZ:D

.field private kb:D

.field private kg:D

.field private kr:D

.field private whiteX:D

.field private whiteY:D

.field private whiteZ:D


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x3

    .line 23
    new-array v0, v3, [[D

    const/4 v1, 0x0

    .line 24
    new-array v2, v3, [D

    fill-array-data v2, :array_0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 25
    new-array v2, v3, [D

    fill-array-data v2, :array_1

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 26
    new-array v2, v3, [D

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    .line 23
    sput-object v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    .line 27
    return-void

    .line 24
    :array_0
    .array-data 8
        0x4009ec70867ad8e4L    # 3.240449
        -0x400767e414e7ee91L    # -1.537136
        -0x402018116ebd4cfdL    # -0.498531
    .end array-data

    .line 25
    :array_1
    .array-data 8
        -0x4010fbc7f77af640L    # -0.969265
        0x3ffe04241c3efae8L    # 1.876011
        0x3fa546d3f9e7b80bL    # 0.041556
    .end array-data

    .line 26
    :array_2
    .array-data 8
        0x3fac7d3d4280ae10L    # 0.055643
        -0x4035e279dd3bafd9L    # -0.204026
        0x3ff0ea68f4b61fe2L    # 1.057229
    .end array-data
.end method

.method constructor <init>()V
    .locals 2

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 42
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackZ:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackY:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackX:D

    .line 44
    const-wide/high16 v0, -0x3fa7000000000000L    # -100.0

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    .line 45
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    .line 46
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 13
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 56
    const/4 v5, 0x1

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v5, :cond_0

    .line 57
    const/4 v5, -0x1

    const-string v6, "Bad Lab color space"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 58
    const/4 v1, 0x0

    .line 114
    .end local v2    # "obj1":Ljava/lang/Object;
    :goto_0
    return-object v1

    .line 60
    .restart local v2    # "obj1":Ljava/lang/Object;
    :cond_0
    new-instance v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxLabColorSpace;-><init>()V

    .local v1, "cs":Lcom/cerience/reader/pdf/GfxLabColorSpace;
    move-object v5, v2

    .line 61
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    const-string v6, "/WhitePoint"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_3

    move-object v5, v3

    .line 62
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_3

    move-object v0, v3

    .line 63
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 64
    .local v0, "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_1

    .line 65
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    .line 67
    :cond_1
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_2

    .line 68
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    .line 70
    :cond_2
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_3

    .line 71
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_3
    move-object v5, v2

    .line 74
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    const-string v6, "/BlackPoint"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_6

    move-object v5, v3

    .line 75
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_6

    move-object v0, v3

    .line 76
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 77
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_4

    .line 78
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackX:D

    .line 80
    :cond_4
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_5

    .line 81
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackY:D

    .line 83
    :cond_5
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_6

    .line 84
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackZ:D

    .line 87
    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_6
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj1":Ljava/lang/Object;
    const-string v5, "/Range"

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_a

    move-object v5, v3

    .line 88
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_a

    move-object v0, v3

    .line 89
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 90
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_7

    .line 91
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    .line 93
    :cond_7
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_8

    .line 94
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    .line 96
    :cond_8
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_9

    .line 97
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    .line 99
    :cond_9
    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_a

    .line 100
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    .line 104
    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_a
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sget-object v7, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const/4 v8, 0x0

    aget-wide v7, v7, v8

    iget-wide v9, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    mul-double/2addr v7, v9

    .line 105
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x0

    aget-object v9, v9, v10

    const/4 v10, 0x1

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    .line 106
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x0

    aget-object v9, v9, v10

    const/4 v10, 0x2

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    div-double/2addr v5, v7

    .line 104
    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kr:D

    .line 107
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sget-object v7, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v8, 0x1

    aget-object v7, v7, v8

    const/4 v8, 0x0

    aget-wide v7, v7, v8

    iget-wide v9, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    mul-double/2addr v7, v9

    .line 108
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x1

    aget-object v9, v9, v10

    const/4 v10, 0x1

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    .line 109
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x1

    aget-object v9, v9, v10

    const/4 v10, 0x2

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    div-double/2addr v5, v7

    .line 107
    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kg:D

    .line 110
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sget-object v7, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v8, 0x2

    aget-object v7, v7, v8

    const/4 v8, 0x0

    aget-wide v7, v7, v8

    iget-wide v9, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    mul-double/2addr v7, v9

    .line 111
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x2

    aget-object v9, v9, v10

    const/4 v10, 0x1

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    .line 112
    sget-object v9, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/4 v10, 0x2

    aget-object v9, v9, v10

    const/4 v10, 0x2

    aget-wide v9, v9, v10

    iget-wide v11, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    div-double/2addr v5, v7

    .line 110
    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kb:D

    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 295
    new-instance v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxLabColorSpace;-><init>()V

    .line 297
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxLabColorSpace;
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    .line 298
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    .line 299
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    .line 301
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackX:D

    .line 302
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackY:D

    .line 303
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackZ:D

    .line 305
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    .line 306
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    .line 307
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    .line 308
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    .line 310
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kr:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kr:D

    .line 311
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kg:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kg:D

    .line 312
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kb:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kb:D

    .line 314
    return-object v0
.end method

.method getAMax()D
    .locals 2

    .prologue
    .line 280
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    return-wide v0
.end method

.method getAMin()D
    .locals 2

    .prologue
    .line 276
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    return-wide v0
.end method

.method getBMax()D
    .locals 2

    .prologue
    .line 288
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    return-wide v0
.end method

.method getBMin()D
    .locals 2

    .prologue
    .line 284
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    return-wide v0
.end method

.method getBlackX()D
    .locals 2

    .prologue
    .line 264
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackX:D

    return-wide v0
.end method

.method getBlackY()D
    .locals 2

    .prologue
    .line 268
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackY:D

    return-wide v0
.end method

.method getBlackZ()D
    .locals 2

    .prologue
    .line 272
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->blackZ:D

    return-wide v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 9
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/high16 v6, 0x10000

    .line 183
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    .line 184
    .local v3, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    iget v5, v3, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    sub-int v5, v6, v5

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(I)I

    move-result v0

    .line 185
    .local v0, "c":I
    iget v5, v3, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    sub-int v5, v6, v5

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(I)I

    move-result v2

    .line 186
    .local v2, "m":I
    iget v5, v3, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    sub-int v5, v6, v5

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(I)I

    move-result v4

    .line 187
    .local v4, "y":I
    move v1, v0

    .line 188
    .local v1, "k":I
    if-ge v2, v1, :cond_0

    .line 189
    move v1, v2

    .line 191
    :cond_0
    if-ge v4, v1, :cond_1

    .line 192
    move v1, v4

    .line 194
    :cond_1
    new-instance v5, Lcom/cerience/reader/pdf/GfxCMYK;

    sub-int v6, v0, v1

    sub-int v7, v2, v1

    sub-int v8, v4, v1

    invoke-direct {v5, v6, v7, v8, v1}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v5
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const-wide/16 v4, 0x0

    .line 208
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 210
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    cmpl-double v1, v1, v4

    if-lez v1, :cond_2

    .line 211
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v6

    .line 215
    :cond_0
    :goto_0
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    cmpl-double v1, v1, v4

    if-lez v1, :cond_3

    .line 216
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v7

    .line 220
    :cond_1
    :goto_1
    return-object v0

    .line 212
    :cond_2
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    cmpg-double v1, v1, v4

    if-gez v1, :cond_0

    .line 213
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v6

    goto :goto_0

    .line 217
    :cond_3
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    cmpg-double v1, v1, v4

    if-gez v1, :cond_1

    .line 218
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v7

    goto :goto_1
.end method

.method getDefaultDecodeLow(I)[D
    .locals 4
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 230
    const/4 v1, 0x3

    new-array v0, v1, [D

    .line 231
    .local v0, "a":[D
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    .line 232
    const/4 v1, 0x1

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    aput-wide v2, v0, v1

    .line 233
    const/4 v1, 0x2

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    aput-wide v2, v0, v1

    .line 234
    return-object v0
.end method

.method getDefaultDecodeRange(I)[D
    .locals 6
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 244
    const/4 v1, 0x3

    new-array v0, v1, [D

    .line 245
    .local v0, "a":[D
    const/4 v1, 0x0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    aput-wide v2, v0, v1

    .line 246
    const/4 v1, 0x1

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMax:D

    iget-wide v4, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->aMin:D

    sub-double/2addr v2, v4

    aput-wide v2, v0, v1

    .line 247
    const/4 v1, 0x2

    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMax:D

    iget-wide v4, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->bMin:D

    sub-double/2addr v2, v4

    aput-wide v2, v0, v1

    .line 248
    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 130
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    .line 131
    .local v0, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    const-wide v1, 0x3fd322d0e5604189L    # 0.299

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    int-to-double v3, v3

    mul-double/2addr v1, v3

    .line 132
    const-wide v3, 0x3fe2c8b439581062L    # 0.587

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    int-to-double v5, v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    .line 133
    const-wide v3, 0x3fbd2f1a9fbe76c9L    # 0.114

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    int-to-double v5, v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    add-double/2addr v1, v3

    double-to-int v1, v1

    .line 131
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(I)I

    move-result v1

    return v1
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 121
    const/4 v0, 0x5

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 201
    const/4 v0, 0x3

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 26
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 145
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v19, v0

    const/16 v20, 0x0

    aget v19, v19, v20

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v19

    const-wide/high16 v21, 0x4030000000000000L    # 16.0

    add-double v19, v19, v21

    const-wide/high16 v21, 0x405d000000000000L    # 116.0

    div-double v15, v19, v21

    .line 146
    .local v15, "t1":D
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v19, v0

    const/16 v20, 0x1

    aget v19, v19, v20

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v19

    const-wide v21, 0x407f400000000000L    # 500.0

    div-double v19, v19, v21

    add-double v17, v15, v19

    .line 147
    .local v17, "t2":D
    const-wide v19, 0x3fca7b9611a7b961L    # 0.20689655172413793

    cmpl-double v19, v17, v19

    if-ltz v19, :cond_0

    .line 148
    mul-double v19, v17, v17

    mul-double v3, v19, v17

    .line 152
    .local v3, "X":D
    :goto_0
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    move-wide/from16 v19, v0

    mul-double v3, v3, v19

    .line 153
    const-wide v19, 0x3fca7b9611a7b961L    # 0.20689655172413793

    cmpl-double v19, v15, v19

    if-ltz v19, :cond_1

    .line 154
    mul-double v19, v15, v15

    mul-double v5, v19, v15

    .line 158
    .local v5, "Y":D
    :goto_1
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    move-wide/from16 v19, v0

    mul-double v5, v5, v19

    .line 159
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v19, v0

    const/16 v20, 0x2

    aget v19, v19, v20

    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v19

    const-wide/high16 v21, 0x4069000000000000L    # 200.0

    div-double v19, v19, v21

    sub-double v17, v15, v19

    .line 160
    const-wide v19, 0x3fca7b9611a7b961L    # 0.20689655172413793

    cmpl-double v19, v17, v19

    if-ltz v19, :cond_2

    .line 161
    mul-double v19, v17, v17

    mul-double v7, v19, v17

    .line 165
    .local v7, "Z":D
    :goto_2
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    move-wide/from16 v19, v0

    mul-double v7, v7, v19

    .line 168
    sget-object v19, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v20, 0x0

    aget-object v19, v19, v20

    const/16 v20, 0x0

    aget-wide v19, v19, v20

    mul-double v19, v19, v3

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x0

    aget-object v21, v21, v22

    const/16 v22, 0x1

    aget-wide v21, v21, v22

    mul-double v21, v21, v5

    add-double v19, v19, v21

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x0

    aget-object v21, v21, v22

    const/16 v22, 0x2

    aget-wide v21, v21, v22

    mul-double v21, v21, v7

    add-double v13, v19, v21

    .line 169
    .local v13, "r":D
    sget-object v19, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v20, 0x1

    aget-object v19, v19, v20

    const/16 v20, 0x0

    aget-wide v19, v19, v20

    mul-double v19, v19, v3

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x1

    aget-object v21, v21, v22

    const/16 v22, 0x1

    aget-wide v21, v21, v22

    mul-double v21, v21, v5

    add-double v19, v19, v21

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x1

    aget-object v21, v21, v22

    const/16 v22, 0x2

    aget-wide v21, v21, v22

    mul-double v21, v21, v7

    add-double v11, v19, v21

    .line 170
    .local v11, "g":D
    sget-object v19, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v20, 0x2

    aget-object v19, v19, v20

    const/16 v20, 0x0

    aget-wide v19, v19, v20

    mul-double v19, v19, v3

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x2

    aget-object v21, v21, v22

    const/16 v22, 0x1

    aget-wide v21, v21, v22

    mul-double v21, v21, v5

    add-double v19, v19, v21

    sget-object v21, Lcom/cerience/reader/pdf/GfxLabColorSpace;->xyzrgb:[[D

    const/16 v22, 0x2

    aget-object v21, v21, v22

    const/16 v22, 0x2

    aget-wide v21, v21, v22

    mul-double v21, v21, v7

    add-double v9, v19, v21

    .line 171
    .local v9, "b":D
    new-instance v19, Lcom/cerience/reader/pdf/GfxRGB;

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kr:D

    move-wide/from16 v20, v0

    mul-double v20, v20, v13

    move-object/from16 v0, p0

    move-wide/from16 v1, v20

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(D)D

    move-result-wide v20

    const-wide/high16 v22, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v20

    .line 172
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kg:D

    move-wide/from16 v21, v0

    mul-double v21, v21, v11

    move-object/from16 v0, p0

    move-wide/from16 v1, v21

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(D)D

    move-result-wide v21

    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v21 .. v24}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v21

    .line 173
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->kb:D

    move-wide/from16 v22, v0

    mul-double v22, v22, v9

    move-object/from16 v0, p0

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->clip01(D)D

    move-result-wide v22

    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v22 .. v25}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v22

    .line 171
    invoke-direct/range {v19 .. v22}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v19

    .line 150
    .end local v3    # "X":D
    .end local v5    # "Y":D
    .end local v7    # "Z":D
    .end local v9    # "b":D
    .end local v11    # "g":D
    .end local v13    # "r":D
    :cond_0
    const-wide v19, 0x3fc07004ded20922L    # 0.12841854934601665

    const-wide v21, 0x3fc1a7b9611a7b96L    # 0.13793103448275862

    sub-double v21, v17, v21

    mul-double v3, v19, v21

    .restart local v3    # "X":D
    goto/16 :goto_0

    .line 156
    :cond_1
    const-wide v19, 0x3fc07004ded20922L    # 0.12841854934601665

    const-wide v21, 0x3fc1a7b9611a7b96L    # 0.13793103448275862

    sub-double v21, v15, v21

    mul-double v5, v19, v21

    .restart local v5    # "Y":D
    goto/16 :goto_1

    .line 163
    :cond_2
    const-wide v19, 0x3fc07004ded20922L    # 0.12841854934601665

    const-wide v21, 0x3fc1a7b9611a7b96L    # 0.13793103448275862

    sub-double v21, v17, v21

    mul-double v7, v19, v21

    .restart local v7    # "Z":D
    goto/16 :goto_2
.end method

.method getWhiteX()D
    .locals 2

    .prologue
    .line 252
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteX:D

    return-wide v0
.end method

.method getWhiteY()D
    .locals 2

    .prologue
    .line 256
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteY:D

    return-wide v0
.end method

.method getWhiteZ()D
    .locals 2

    .prologue
    .line 260
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxLabColorSpace;->whiteZ:D

    return-wide v0
.end method
